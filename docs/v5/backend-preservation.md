# Backend preservation report

## Baseline comparison

The project was compared with the untouched extraction of the supplied archive. Every protected checksum below matches the original SHA-256 baseline after the sandbox database settings were removed.

| Protected file | Result |
|---|---|
| `config/database.example.php` | Match |
| `config/database.php` | Match after restoration |
| `database/clinic_pharmacy_management.sql` | Match |
| `includes/audit.php` | Match |
| `includes/auth_check.php` | Match |
| `includes/schedule_helpers.php` | Match |
| `includes/session.php` | Match |
| `modules/admin/staff/store.php` | Match |
| `modules/admin/staff/update.php` | Match |
| `modules/auth/change_password.php` | Match |
| `modules/auth/logout.php` | Match |
| `modules/auth/process_login.php` | Match |
| `modules/doctors/store.php` | Match |
| `modules/doctors/update.php` | Match |
| `modules/patients/store.php` | Match |
| `modules/patients/update.php` | Match |

The SQL schema SHA-256 is `d10da510b68366aef8493d32053081977c3ac3317b8a7b75bd0f849e253b878c`. The original archive’s schema remains unchanged. No tables, columns, keys, or relationships were added or changed.

## Configuration and architecture

`config/database.php` was temporarily pointed to a sandbox-only test account to run browser checks. Before packaging, it was copied byte-for-byte from the original backup. It now uses the original XAMPP defaults: host `localhost`, user `root`, blank password, database `clinic_pharmacy_db`. Preserve local credentials separately when upgrading an existing installation.

The application remains PHP, MySQLi, HTML, CSS, and vanilla JavaScript. It uses the existing project configuration and dynamic `BASE_URL`; it does not require npm, a frontend build, or a new database engine.

## Authentication, roles, and request contracts

Authentication and processing endpoints listed in the baseline table were not modified. Browser checks covered invalid and successful sign-in, CSRF-protected sign-out, role-specific navigation, and representative forbidden routes that returned HTTP 403. Staff, doctor, patient, and schedule form fields and actions were inspected in rendered pages. The schedule create and edit forms each rendered the existing CSRF token, three `break_start[]` controls, and three `break_end[]` controls.

Not every write endpoint was submitted. The browser checks confirm rendered form contracts and selected authentication/authorization behavior, not full CRUD regression coverage. The detailed status appears in the [testing report](testing-report.md) and [page coverage](page-coverage.md).

## Changes with backend-adjacent markup

The changed shared UI files (`includes/public_layout.php`, `includes/ui_shell.php`) alter presentation and navigation framing. The changed schedule list, exception page, shared schedule form, login form, patient list, and public PHP templates retain their existing business logic and server-side query paths. No verified protected processor or helper was changed. No backend-sensitive change beyond presentation markup was made.
