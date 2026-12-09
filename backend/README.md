# Distributed Inventory Management — Backend

FastAPI backend connected to **CockroachDB** (`inventory_db`) implementing:
- **ACID Transactions:** Atomic order creation, stock deduction (`Inventory` & `Products`), and audit logging (`InventoryAudit`).
- **Automatic Retry Logic (`SQLSTATE 40001`):** Handles CockroachDB `SERIALIZABLE` contention with exponential backoff.
- **Transactional Idempotency:** Stores `Idempotency-Key` and response payload inside the same transaction to prevent duplicate processing.

## How to Run
1. Install dependencies:

       pip install -r requirements.txt

2. Start the server (with CockroachDB running on `localhost:26257`):

       python -m uvicorn main:app --reload

3. Interactive API Docs (Swagger UI): `http://127.0.0.1:8000/docs`
