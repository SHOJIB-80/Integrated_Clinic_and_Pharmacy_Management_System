# Database extension

The original ten-table SQL file is byte-identical to the supplied archive. No existing table is altered by the V6 migration. The existing `users`, `patients`, `doctors`, schedules, breaks, exceptions, daily limits and audit tables remain authoritative for staff identity and scheduling.

| New table | Purpose / relationship |
|---|---|
| patient_accounts | Unique patient_id -> patients; unique login email; password hash/status |
| v6_rate_limits | IP-based patient login/registration throttling |
| appointments | Patient + doctor, visit date/time, historical fee, status |
| appointment_status_history | Append-only appointment transitions |
| queue_tokens | Unique appointment and doctor/date/token |
| consultations | Unique appointment, clinical notes |
| medicines | Catalog, category, price, prescription flag, reorder threshold |
| prescriptions | Unique consultation |
| prescription_items | Prescription + medicine + quantity/instructions/dispensed |
| suppliers | Supplier records |
| medicine_batches | Medicine + supplier, batch/expiry/cost, received/available |
| stock_movements | Batch ledger, signed delta, staff actor |
| medicine_orders | Patient or walk-in order, lifecycle state |
| medicine_order_items | Order + medicine + optional prescription item, price snapshot |
| invoices | Unique appointment or order, total and staff actor |
| invoice_items | Invoice item snapshots |
| payments | Invoice, amount, method, staff actor if applicable |
| v6_audit | Staff or patient actor, action/reference |
| purchases | Supplier purchase header/status |
| purchase_items | Purchase line, batch details and cost |
| medicine_order_status_history | Order transitions |
| prescription_dispensing_records | Prescription item + order + batch, quantity/staff |

Completed medicine orders serve as pharmacy sale records, including walk-ins, rather than duplicating the sale in a separate header table. Categories are stored as catalog text. Payment balance is calculated from invoice totals and payment entries. Money calculation uses integer minor units in PHP and DECIMAL in MySQL. Patient login context is separate from the existing staff role enum. Clinical and financial tables use foreign keys without cascade deletes. Core write flows use transactions and locking on doctor/patient, order, prescription item, batch and invoice rows as appropriate.

The upgrade is additive and uses CREATE TABLE IF NOT EXISTS. It is not a schema repair utility: if tables with the same names already exist with a different structure, compare them before import. SQL execution and foreign key compatibility against an actual MySQL/MariaDB instance are not verified in this environment. Back up first.
