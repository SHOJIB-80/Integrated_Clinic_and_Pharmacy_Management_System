# V6 workflow guide

All workflows use the existing database plus additive V6 tables. This is a test build for fictional information only.

- Patient: use the public patient portal link, register or sign in with a seeded email. Existing patients should ask reception to verify their identity in person and link an account. Use Book appointment, choose a doctor and date, check available times and confirm. Review appointments, reschedule/cancel eligible unbilled visits, check queue tokens, view released consultations/prescriptions, order catalog medicines (prescription references required for flagged products), and view or print invoices. Simulated online payment never transfers money. Update contact details/password in My account.
- Receptionist: existing patient registration and management are unchanged. Open Clinical & pharmacy operations, link verified existing patients, book visits for walk-ins, confirm visits, check in on the visit date, create consultation invoices, and record payments. A billed visit cannot be cancelled/rescheduled through this prototype; handle exceptions outside the prototype.
- Doctor: use existing schedule management as before. Open V6 appointments, start an assigned checked-in appointment, complete consultation notes, optionally select up to five medicines and enter quantity and instructions, then finalize. Clinical history is limited to this doctor's assigned consultations. The resulting prescription is finalized immediately and printable. No automated prescribing.
- Pharmacist: open V6 inventory, add medicine/supplier, create a purchase with up to five items, receive the purchase to create batches, or receive a direct batch. Record removal for damaged/expired stock. In Orders, review patient orders or create a walk-in order; verify the digital prescription and identity where required, approve, then dispense & create invoice. Stock is deducted at dispensing, earliest expiry first; no reservation at order submission. Order approval alone does not guarantee stock. Billing allows cash/card-recorded/mobile-recorded payments and printing.
- Administrator: original dashboard, accounts, patients, doctors, schedules and audit tools remain. V6 offers patient account activation, appointments, stock/suppliers/purchases, read-only order oversight, invoices/payments, summary reports and audit history. Clinical authoring remains restricted to the assigned doctor.

## Suggested demonstration
1. Sign in as patient and book a future available appointment. Sign out.
2. Sign in as receptionist and confirm the appointment. To demo same-day check-in, choose a slot later today if available, or use a test fixture with a valid same-day visit. Confirm and check in; create invoice.
3. Sign in as the corresponding doctor, start consultation and finalize with a fictional catalog medicine.
4. As patient, view prescription item reference and place an order for the authorized quantity. As pharmacist, verify/approve and dispense it, then record the pharmacy invoice payment. Confirm stock and history.
5. As administrator, compare invoice totals with recorded and simulated payments separately, and review audit events.
