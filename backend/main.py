import json
import time
import random
from typing import List, Optional
import psycopg2
from psycopg2.extras import RealDictCursor
from fastapi import FastAPI, Header, HTTPException
from pydantic import BaseModel, Field

app = FastAPI(
    title="Distributed Inventory Management API",
    description="Backend with CockroachDB ACID Transactions, 40001 Retry Logic, and Idempotency",
    version="1.0.0"
)

DB_CONFIG = {
    "host": "localhost",
    "port": 26257,
    "dbname": "inventory_db",
    "user": "root",
    "sslmode": "disable"
}

def get_connection():
    return psycopg2.connect(**DB_CONFIG, cursor_factory=RealDictCursor)


@app.on_event("startup")
def init_idempotency_table():
    conn = get_connection()
    try:
        with conn.cursor() as cur:
            cur.execute("""
                CREATE TABLE IF NOT EXISTS IdempotencyKeys (
                    idempotency_key STRING PRIMARY KEY,
                    response_status INT NOT NULL,
                    response_body STRING NOT NULL,
                    created_at TIMESTAMPTZ DEFAULT now()
                );
            """)
        conn.commit()
    finally:
        conn.close()


def run_transaction_with_retry(tx_callback, max_retries: int = 5):
    conn = get_connection()
    try:
        for attempt in range(1, max_retries + 1):
            try:
                conn.autocommit = False
                with conn.cursor() as cur:
                    result = tx_callback(cur)
                conn.commit()
                return result
            except psycopg2.Error as e:
                conn.rollback()
                if getattr(e, "pgcode", None) == "40001":
                    if attempt == max_retries:
                        raise HTTPException(
                            status_code=503,
                            detail="Transaction failed after max serialization retries (40001)."
                        )
                    sleep_time = (0.1 * (2 ** attempt)) + random.uniform(0, 0.05)
                    print(f"[RETRY] Conflict 40001 detected. Attempt {attempt}/{max_retries} in {sleep_time:.3f}s...")
                    time.sleep(sleep_time)
                else:
                    raise HTTPException(status_code=400, detail=f"Database error: {e.pgerror or str(e)}")
    finally:
        conn.close()


class OrderItemRequest(BaseModel):
    product_id: int
    quantity: int = Field(..., gt=0)
    discount: float = Field(0.0, ge=0.0, le=1.0)

class CreateOrderRequest(BaseModel):
    customer_id: int
    warehouse_id: int
    items: List[OrderItemRequest]


@app.get("/products", tags=["Inventory"])
def get_products():
    conn = get_connection()
    try:
        with conn.cursor() as cur:
            cur.execute("SELECT * FROM vw_ProductInventorySummary ORDER BY ProductID;")
            return cur.fetchall()
    finally:
        conn.close()


@app.get("/orders", tags=["Orders"])
def get_orders():
    conn = get_connection()
    try:
        with conn.cursor() as cur:
            cur.execute("SELECT * FROM vw_OrderSummary ORDER BY OrderDate DESC;")
            return cur.fetchall()
    finally:
        conn.close()


@app.post("/orders", tags=["Orders"])
def create_order(
    order_data: CreateOrderRequest,
    idempotency_key: Optional[str] = Header(None, alias="Idempotency-Key")
):
    if not idempotency_key:
        raise HTTPException(status_code=400, detail="Header 'Idempotency-Key' is required.")

    def transaction_logic(cur):
        cur.execute(
            "SELECT response_body FROM IdempotencyKeys WHERE idempotency_key = %s;",
            (idempotency_key,)
        )
        existing = cur.fetchone()
        if existing:
            cached_response = json.loads(existing["response_body"])
            cached_response["idempotent_replay"] = True
            return cached_response

        total_amount = 0.0
        validated_items = []

        for item in order_data.items:
            cur.execute(
                "SELECT UnitPrice, UnitsInStock FROM Products WHERE ProductID = %s AND Discontinued = false FOR UPDATE;",
                (item.product_id,)
            )
            product = cur.fetchone()
            if not product:
                raise HTTPException(status_code=404, detail=f"Product {item.product_id} not found or discontinued.")

            cur.execute(
                "SELECT Quantity FROM Inventory WHERE ProductID = %s AND WarehouseID = %s FOR UPDATE;",
                (item.product_id, order_data.warehouse_id)
            )
            inv = cur.fetchone()
            if not inv or inv["quantity"] < item.quantity:
                available = inv["quantity"] if inv else 0
                raise HTTPException(
                    status_code=400,
                    detail=f"Insufficient stock for Product {item.product_id} in Warehouse {order_data.warehouse_id}. Available: {available}"
                )

            unit_price = float(product["unitprice"])
            line_total = round(item.quantity * unit_price * (1.0 - item.discount), 2)
            total_amount += line_total

            validated_items.append({
                "product_id": item.product_id,
                "quantity": item.quantity,
                "unit_price": unit_price,
                "discount": item.discount,
                "old_warehouse_qty": inv["quantity"]
            })

        cur.execute(
            """
            INSERT INTO Orders (CustomerID, OrderStatus, TotalAmount)
            VALUES (%s, 'Processing', %s)
            RETURNING OrderID, OrderDate;
            """,
            (order_data.customer_id, round(total_amount, 2))
        )
        new_order = cur.fetchone()
        order_id = new_order["orderid"]

        for v_item in validated_items:
            cur.execute(
                """
                INSERT INTO OrderDetails (OrderID, ProductID, Quantity, UnitPrice, Discount)
                VALUES (%s, %s, %s, %s, %s);
                """,
                (order_id, v_item["product_id"], v_item["quantity"], v_item["unit_price"], v_item["discount"])
            )

            new_warehouse_qty = v_item["old_warehouse_qty"] - v_item["quantity"]
            cur.execute(
                """
                UPDATE Inventory
                SET Quantity = %s, LastUpdated = now()
                WHERE ProductID = %s AND WarehouseID = %s;
                """,
                (new_warehouse_qty, v_item["product_id"], order_data.warehouse_id)
            )

            cur.execute(
                """
                UPDATE Products
                SET UnitsInStock = UnitsInStock - %s, ModifiedDate = now()
                WHERE ProductID = %s;
                """,
                (v_item["quantity"], v_item["product_id"])
            )

            cur.execute(
                """
                INSERT INTO InventoryAudit (ProductID, WarehouseID, OldQuantity, NewQuantity, ChangeType, Reason)
                VALUES (%s, %s, %s, %s, 'Decrease', %s);
                """,
                (
                    v_item["product_id"],
                    order_data.warehouse_id,
                    v_item["old_warehouse_qty"],
                    new_warehouse_qty,
                    f"Order #{order_id} created via API"
                )
            )

        response_payload = {
            "idempotent_replay": False,
            "message": "Order created successfully",
            "order_id": str(order_id),
            "customer_id": order_data.customer_id,
            "warehouse_id": order_data.warehouse_id,
            "total_amount": round(total_amount, 2)
        }

        cur.execute(
            """
            INSERT INTO IdempotencyKeys (idempotency_key, response_status, response_body)
            VALUES (%s, 200, %s);
            """,
            (idempotency_key, json.dumps(response_payload))
        )

        return response_payload

    return run_transaction_with_retry(transaction_logic)
