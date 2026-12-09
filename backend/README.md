# Distributed Inventory Management — Backend

FastAPI backend connected to **CockroachDB** (`inventory_db`) implementing:
- **ACID Transactions:** Atomic order creation, stock deduction (`Inventory` & `Products`), and audit logging (`InventoryAudit`).
- **Automatic Retry Logic (`SQLSTATE 40001`):** Handles CockroachDB `SERIALIZABLE` contention with exponential backoff.
- **Transactional Idempotency:** Stores `Idempotency-Key` and response payload inside the same transaction to prevent duplicate processing.

## How to Run
1. Install dependencies:
   ```bash
   pip install -r requirements.txt
