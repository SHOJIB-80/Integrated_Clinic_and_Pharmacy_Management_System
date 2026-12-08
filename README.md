# Integrated Clinic & Pharmacy Management System — V6 Test Build

A PHP/MySQL academic application for clinic and pharmacy operations. The project combines a public information website and existing staff modules with a V6 patient portal and connected appointment, consultation, prescription, inventory, ordering, invoicing, and payment workflows.

The V6 implementation extends the existing application without replacing the original staff accounts, patient records, doctor profiles, or scheduling data.

## Repository Status

This is a functional-code test build for local academic demonstration. It is not a validated production healthcare or pharmacy system.

The repository documentation states that live MySQLi/MariaDB authentication and Windows XAMPP workflows could not be executed in the development environment. SQL execution and live database workflows therefore remain unverified.

See [Test Report](docs/TEST_REPORT.md) and [Preservation Report](docs/v6/PRESERVATION.md) before deployment.

## Features

### Public Website

- Homepage with clinic and pharmacy information
- Public doctor directory and doctor profiles
- About, services, pharmacy, and contact pages
- Database-backed doctor listings when the database is available
- Responsive public presentation and local media assets

### Staff Authentication

- Staff login with CSRF validation
- PHP password verification with bcrypt hashes
- Active/inactive account enforcement
- Per-username and IP login attempt tracking
- Fifteen-minute lockout after repeated failed attempts
- Session regeneration after successful login
- Staff audit logging
- Password-change functionality

### Existing Staff Operations

- Role-based access for administrator, receptionist, doctor, and pharmacist users
- Administrator staff-account creation and account status management
- Patient registration, searching, viewing, editing, and change history
- Doctor profiles and consultation settings
- Weekly doctor schedules with breaks
- Leave and special-hours exceptions
- Date-specific appointment limits
- Audit-log viewing
- Role-specific staff dashboards

### V6 Patient Portal

- Separate patient account registration and login
- Linking of verified existing patient records to patient accounts
- Patient account activation controls
- Patient profile and account information
- Appointment booking and rescheduling
- Personal appointment history
- Medicine ordering
- Printable appointment, invoice, and prescription documents
- Patient password changes
- Patient-session inactivity handling

### Clinic Workflow

- Appointment creation for patients and walk-in staff
- Date and doctor availability selection
- Appointment confirmation and check-in
- Queue token assignment
- Doctor consultation records
- Consultation status transitions
- Digital prescriptions with up to five medicine items
- Prescription quantity and instruction handling
- Role-authorized printable appointment and prescription records

### Pharmacy Workflow

- Medicine catalog management
- Supplier management
- Medicine batches and expiry dates
- Stock adjustments and stock movement history
- Pending purchases and purchase receiving
- Direct batch receiving
- Patient and walk-in medicine orders
- Prescription-reference restrictions for applicable medicines
- Order approval and dispensing
- Prescription dispensing records
- Medicine, invoice, and payment reporting
- Printable invoices

### Reporting and Audit

- Collected-payment summaries
- Invoice totals and recorded-payment totals
- V6 audit events for account, appointment, inventory, order, and billing actions
- Existing staff audit-log functionality

## Technology Stack

| Layer | Technology | Purpose |
|---|---|---|
| Backend | PHP | Application logic, routing, authentication, and database operations |
| Database | MySQL or MariaDB | Relational application data storage |
| Database API | MySQLi | PHP database access using prepared statements |
| Frontend | HTML, CSS, JavaScript | Public pages and staff/V6 interfaces |
| Local server | Apache through XAMPP | Documented Windows development environment |
| Passwords | PHP `password_hash()` / `password_verify()` | Staff and patient password verification |
| Sessions | Native PHP sessions | Staff and patient session management |
| SQL | MySQL-compatible SQL | Database schemas, migration, and seed data |

No Composer, npm, Python, Docker, framework, or build-tool configuration is present in the repository.

## Supported Roles

| Role | Implemented access |
|---|---|
| Admin | Staff and patient management, V6 account controls, appointments, inventory, purchases, billing, and reports |
| Receptionist | Patient and appointment operations, account linking, invoicing, and visit status management |
| Doctor | Doctor schedules and assigned appointments, consultation records, and prescription creation |
| Pharmacist | Inventory, suppliers, purchases, medicine orders, dispensing, pharmacy invoices, and payments |
| Patient | Separate portal account, profile, appointment booking/rescheduling, prescriptions, orders, and invoices |

Role access is enforced within the PHP controllers and action handlers. Staff and patient sessions are distinguished in `modules/v6/core.php`.

## Main Entry Points

| Purpose | Entry point |
|---|---|
| Public homepage | `index.php` |
| Public pages | `public/` |
| Staff login | `modules/auth/login.php` |
| Staff login processing | `modules/auth/process_login.php` |
| Staff workspace | `workspace.php` |
| Administrator dashboard | `modules/admin/dashboard.php` |
| V6 role portal | `modules/v6/index.php` |
| Patient login | `modules/v6/index.php?page=login` |
| Patient registration | `modules/v6/index.php?page=register` |
| Printable V6 documents | `modules/v6/print.php` |

## Project Structure

```text
.
├── assets/
│   ├── css/                   # Public, staff, and V6 stylesheets
│   ├── images/                # Images and local media
│   ├── js/                    # Public and staff JavaScript
│   └── videos/                # Local video assets
├── config/
│   ├── app.php                # Time zone and BASE_URL detection
│   ├── database.php           # Active MySQLi connection
│   └── database.example.php   # Clean database configuration reference
├── database/
│   ├── clinic_pharmacy_management.sql
│   ├── clinic_pharmacy_db.sql
│   ├── fresh_install_v6.sql
│   ├── clinic_demo_data.sql
│   ├── demo/
│   ├── main/
│   └── migrations/
│       └── 001_v6_upgrade.sql
├── docs/
│   ├── UPGRADE_GUIDE.md
│   ├── USER_GUIDE.md
│   ├── DATABASE_DOCUMENTATION.md
│   ├── TEST_REPORT.md
│   ├── DEMO_CREDENTIALS.md
│   └── v5/
├── includes/
│   ├── auth_check.php         # Session and role authorization
│   ├── audit.php              # Existing audit logging
│   ├── schedule_helpers.php   # Schedule and slot validation
│   └── public_layout.php      # Public page layout
├── modules/
│   ├── auth/                  # Login, logout, and password changes
│   ├── admin/                 # Administrator dashboard and staff tools
│   ├── doctors/               # Doctor profiles and schedules
│   ├── patients/              # Patient management
│   └── v6/
│       ├── core.php           # V6 session, role, database, and query helpers
│       ├── index.php          # Role-aware V6 page controller
│       ├── actions.php        # Transactional workflow actions
│       └── print.php          # Authorized printable records
├── public/
│   ├── about.php
│   ├── contact.php
│   ├── doctor.php
│   ├── doctors.php
│   ├── pharmacy.php
│   └── services.php
├── .htaccess
├── index.php
└── workspace.php
```

## System Architecture

```text
Public PHP pages ──► public_data.php / MySQLi ──► clinic_pharmacy_db
                                      │
Staff login ──► PHP session ──► role checks ──► existing staff modules
                                      │
V6 controller ──► core.php
              ──► actions.php
              ──► prepared MySQLi queries
              ──► transaction-based workflow updates
                                      │
                    Existing tables + additive V6 tables
                                      │
                    Printable appointment/invoice/prescription pages
```

The V6 controller uses prepared-query helpers and database transactions for multi-table operations. V6 staff actions can update appointments, consultation records, inventory, orders, invoices, payments, and audit tables within the same database workflow.

## Prerequisites

- PHP with MySQLi enabled
- MySQL or MariaDB
- Apache web server
- Windows XAMPP is the documented environment
- A web browser

The SQL documentation identifies MySQL 5.7+ or MariaDB 10.3+ compatibility for the schema and states that the project is intended for XAMPP.

PHP 8.4 CLI syntax checks are documented in `docs/v6/php-lint.txt`; this does not confirm runtime database availability.

## Installation

The repository includes both upgrade and fresh-install instructions.

### Existing Installation

Read [the upgrade guide](docs/UPGRADE_GUIDE.md) before replacing an existing application.

1. Export the existing `clinic_pharmacy_db` database and copy the project directory outside `htdocs`.
2. Stop Apache and MySQL.
3. Extract the project into a directory under `C:\xampp\htdocs\`.
4. Start Apache and MySQL.
5. Import `database/migrations/001_v6_upgrade.sql` through phpMyAdmin.
6. Optionally import the documented demo data.
7. Open the application through the detected localhost URL.

The migration is additive and does not replace existing tables or staff accounts.

### Fresh Installation

From a phpMyAdmin session:

1. Import `database/fresh_install_v6.sql`.
2. Optionally import `database/clinic_demo_data.sql`.
3. Optionally import `database/demo/clinic_v6_demo_data.sql`.
4. Open the project through Apache.

The fresh-install schema creates the `clinic_pharmacy_db` database and initial staff, patient, doctor, and scheduling structure.

## Database Configuration

The active database configuration is in `config/database.php`. The repository reference configuration uses:

| Setting | Value |
|---|---|
| Host | `localhost` |
| Username | `root` |
| Password | Empty in the default XAMPP configuration |
| Database | `clinic_pharmacy_db` |
| Character set | `utf8mb4` |

Change `config/database.php` only when the local XAMPP database configuration differs.

No environment-variable system is present. Database credentials are PHP configuration values rather than `.env` settings.

## Database Import Options

| Scenario | SQL file |
|---|---|
| Existing V5 installation | `database/migrations/001_v6_upgrade.sql` |
| Fresh V6 installation | `database/fresh_install_v6.sql` |
| Original demo dataset | `database/clinic_demo_data.sql` |
| Linked V6 demo dataset | `database/demo/clinic_v6_demo_data.sql` |
| Original main schema reference | `database/clinic_pharmacy_management.sql` |

Detailed database setup and troubleshooting are documented in [DATABASE_SETUP.md](DATABASE_SETUP.md).

## Running the Application

The project is designed to run through Apache rather than through direct filesystem URLs.

With XAMPP:

1. Start Apache.
2. Start MySQL.
3. Place the project in `C:\xampp\htdocs\`.
4. Open the local application URL through Apache.

The application detects its base URL from the project location. The repository documentation commonly uses:

```text
http://localhost/Clinic_Pharmacy_Management_System/
```

The folder name may differ because `config/app.php` detects the installation path.

## Staff Usage

The staff login page is:

```text
http://localhost/<project-folder>/modules/auth/login.php
```

After staff login, `workspace.php` redirects administrators to the administrator dashboard. Other roles receive role-specific workspace content.

Original staff workflows remain available for:

- Staff account management
- Patient management
- Doctor profiles
- Doctor schedules
- Schedule breaks and exceptions
- Audit logs
- Password changes

The V6 portal is accessible from the staff workspace navigation.

## Patient Usage

The patient login is:

```text
http://localhost/<project-folder>/modules/v6/index.php?page=login
```

New patients can register through the patient account form. An existing patient record can be linked to an account only through the administrator or receptionist linking workflow after identity verification.

Patient accounts are independent from the staff `users` table and are stored in the additive V6 tables.

## Demonstration Workflows

The repository provides the following documented demonstration sequence:

1. Sign in as a patient and book an available appointment.
2. Sign in as a receptionist and confirm or check in the appointment.
3. Sign in as the assigned doctor and complete a consultation.
4. Add fictional medicine items to a finalized prescription.
5. Sign in as the patient and place an authorized medicine order.
6. Sign in as a pharmacist and approve or dispense the order.
7. Record payment against the generated invoice.
8. Review reports and audit events as administrator.

The complete role sequence is documented in [USER_GUIDE.md](docs/USER_GUIDE.md).

## Printable Documents

`modules/v6/print.php` generates browser-printable records for:

- Invoices
- Appointments
- Prescriptions

Access is role and ownership constrained by the implementation:

- Patients can access records belonging to their own account.
- Doctors can access prescriptions and appointments assigned to them.
- Receptionists can access consultation invoices and appointment records.
- Pharmacists can access pharmacy invoices.
- Administrators can access authorized V6 invoices and appointment records.

## Authentication and Authorization

Staff authentication uses:

- CSRF-protected login POST requests
- Username length and field validation
- Prepared database queries
- PHP bcrypt password verification
- Account status checks
- Per-IP and username failed-login tracking
- Session ID regeneration
- Server-side role checks
- Audit logging

V6 authentication uses a separate patient account table. The controller prevents staff sessions and patient sessions from operating simultaneously: an active staff session takes precedence and clears patient-specific session context.

V6 POST actions also use CSRF tokens and replay-expiration tracking.

## Database Security and Data Handling

The implementation uses MySQLi prepared statements in staff and V6 database access paths. V6 workflow actions use database transactions for operations that modify multiple tables.

The SQL data model includes:

- Foreign keys
- Unique constraints
- Enum status fields
- Check constraints for selected scheduling and date rules
- Batches and stock-movement history
- Appointment and order status history
- V6 audit records

These controls describe implementation behavior; they do not establish compliance or production-readiness certification.

## Screenshots

Actual browser screenshots are available in [docs/v5/screenshots](docs/v5/screenshots/README.md).

The repository labels synthetic QA captures separately. Temporary screenshot fixtures were not intended to represent real patient or staff data.

Representative interface captures include:

- [Public homepage](docs/v5/screenshots/home.png)
- [Mobile homepage](docs/v5/screenshots/home-mobile.png)
- [Staff login](docs/v5/screenshots/staff-login.png)
- [Administrator dashboard](docs/v5/screenshots/admin-dashboard.png)
- [Patient management](docs/v5/screenshots/patient-management.png)
- [Doctor directory](docs/v5/screenshots/doctor-directory.png)
- [Doctor schedules](docs/v5/screenshots/doctor-schedules.png)
- [Pharmacist workspace](docs/v5/screenshots/pharmacist-workspace.png)

## Testing

Static and environment-level checks documented by the repository include:

- PHP CLI linting for 63 PHP source files
- HTTP checks for public and staff-login routes
- Chromium responsive layout checks at 390, 1024, and 1440 pixels
- Scheduling fixture assertions
- Password hash verification
- Static SQL migration and file-preservation checks

The repository contains no automated test framework or test-runner configuration.

A live MySQLi/MariaDB runtime was unavailable during the recorded test run. Live database login, migration execution, and transaction behavior therefore were not validated in that environment.

## Known Limitations

- The project is explicitly limited to fictional local academic use.
- Live database and Windows XAMPP runtime validation was not available during testing.
- V6 routes depend on the additive migration; running them before migration creates unavailable-section errors.
- Email-based password recovery and verified email delivery are not implemented.
- External prescription document uploads are not implemented.
- Advanced clinical coding, third-party healthcare integration, and regulatory compliance workflows are outside the implemented scope.
- Payment data is recorded locally and is not connected to a real payment gateway.
- The repository states that no live database login or transaction test was executed.

## Future Development

No separate product roadmap is provided in the repository. The implemented test scope and remaining explicit limitations are documented in [TEST_REPORT.md](docs/TEST_REPORT.md).

## Security Considerations

The project implements session-based authentication, CSRF checks, role restrictions, password hashing, active-account checks, login throttling, and prepared database queries.

The repository also documents use of fictional data only and states that the build should not handle real clinical, prescription, pharmacy, or financial operations. The project has not been certified or validated for production healthcare use.

Public demonstration credentials are available only in [DEMO_CREDENTIALS.md](docs/DEMO_CREDENTIALS.md). They are intentionally for local fictional testing.

## License

No license file is present in the repository. No license is claimed.

## Documentation

- [Database setup](DATABASE_SETUP.md)
- [V6 upgrade guide](docs/UPGRADE_GUIDE.md)
- [V6 workflow guide](docs/USER_GUIDE.md)
- [Database documentation](docs/DATABASE_DOCUMENTATION.md)
- [Test report](docs/TEST_REPORT.md)
- [Demonstration credentials](docs/DEMO_CREDENTIALS.md)
- [V6 preservation report](docs/v6/PRESERVATION.md)
- [V5 delivery documentation](docs/v5/README.md)
- [V5 browser screenshot index](docs/v5/screenshots/README.md)
- [Changelog](CHANGELOG.md)
