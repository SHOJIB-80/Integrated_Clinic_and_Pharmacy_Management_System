# V5 page and route coverage

This inventory covers all 59 PHP files in the delivered project, including shared infrastructure and POST processing routes. A processing endpoint is not a standalone visual screen; those endpoints were left unchanged and are marked accordingly. “Rendered” means a browser request or screenshot was recorded. It does not mean every state-changing action was submitted.

| PHP path | Purpose and access | V5 treatment | Behavior and verification |
|---|---|---|---|
| `index.php` | Public homepage | Redesigned | Public desktop and mobile rendered; hero asset loaded. |
| `public/about.php` | Public clinic overview | Redesigned | Rendered; local image loaded. |
| `public/contact.php` | Public configured contact information | Redesigned | Rendered. |
| `public/services.php` | Public services information | Redesigned | Rendered. |
| `public/doctors.php` | Public database-backed doctor directory and search | Redesigned | Empty directory and search request rendered; no doctors remained after QA cleanup. |
| `public/doctor.php` | Public individual doctor profile and visiting hours | Redesigned | Rendered with a synthetic QA doctor; public missing-profile behavior was captured during review but the obsolete 404 screenshot was removed. Live directory content not tested after cleanup. |
| `public/pharmacy.php` | Public pharmacy information | Redesigned | Rendered; local poster/image loaded and video playback reached ready state. |
| `modules/auth/login.php` | Public staff sign-in | Redesigned | Desktop/mobile rendered; invalid-login feedback and successful sandbox admin login tested. |
| `modules/auth/process_login.php` | Sign-in POST handler | Unchanged | Invalid and successful login paths exercised in isolated sandbox database; rate-limit threshold not deliberately tested. |
| `modules/auth/logout.php` | CSRF-protected sign-out handler | Unchanged | CSRF-protected logout exercised. |
| `modules/auth/change_password.php` | Authenticated password update page | Existing workflow retained | Page and CSRF form rendered; password update POST not submitted. |
| `workspace.php` | Role-aware authenticated workspace router | Unchanged | Admin, receptionist, doctor, and pharmacist workspace entry rendered in isolated test session. |
| `modules/admin/dashboard.php` | Administrator dashboard | Shared-shell redesign | Rendered on desktop/mobile. Data values were from the isolated test database. |
| `modules/admin/staff/index.php` | Admin staff-account list and status controls | Shared-shell/list redesign | Rendered; controls and CSRF field names inspected; no status mutation submitted. |
| `modules/admin/staff/create.php` | Admin staff-account form | Shared-shell/form redesign | Rendered; POST field names and CSRF inspected; no account created through the UI. |
| `modules/admin/staff/edit.php` | Admin staff-account editor | Shared-shell/form redesign | Rendered with a synthetic QA account; no update submitted. |
| `modules/admin/staff/store.php` | Create staff POST endpoint | Unchanged | PHP syntax and baseline checksum verified; endpoint not submitted. |
| `modules/admin/staff/update.php` | Update staff POST endpoint | Unchanged | PHP syntax and baseline checksum verified; endpoint not submitted. |
| `modules/admin/staff/toggle_status.php` | Change staff active status | Unchanged | Form/action observed; mutation not submitted. |
| `modules/admin/audit_logs/index.php` | Admin audit log, filters, pagination | Existing screen retained in shared shell | Rendered; filter controls inspected; filter variations and pagination not fully exercised. |
| `modules/doctors/index.php` | Doctor management list/search | Shared-shell/list redesign | Rendered with isolated synthetic doctor data; search input observed. |
| `modules/doctors/create.php` | Admin doctor profile form | Shared-shell/form redesign | Rendered; form fields inspected; no profile created through the UI. |
| `modules/doctors/edit.php` | Admin doctor profile editor | Shared-shell/form redesign | Rendered with synthetic QA doctor; no update submitted. |
| `modules/doctors/view.php` | Protected doctor details | Shared-shell/details presentation | Rendered with synthetic QA doctor. |
| `modules/doctors/store.php` | Create doctor POST endpoint | Unchanged | PHP syntax and baseline checksum verified; endpoint not submitted. |
| `modules/doctors/update.php` | Update doctor POST endpoint | Unchanged | PHP syntax and baseline checksum verified; endpoint not submitted. |
| `modules/doctors/schedules/index.php` | Admin/receptionist schedule list and doctor’s own schedule view | Redesigned | Admin list, mobile/list filter, and doctor-owned view rendered using synthetic schedule fixtures; toggle form inspected, not submitted. |
| `modules/doctors/schedules/create.php` | Admin weekly schedule creation form | Redesigned | Rendered; POST action, CSRF, and expected fields inspected. |
| `modules/doctors/schedules/edit.php` | Admin weekly schedule editor | Redesigned | Rendered with a synthetic schedule; POST action, CSRF, and expected fields inspected. |
| `modules/doctors/schedules/_schedule_form.php` | Shared weekly schedule form markup | Redesigned presentation | Browser evidence confirms create and edit each render three `break_start[]` and three `break_end[]` controls, plus the CSRF field. |
| `modules/doctors/schedules/store.php` | Create schedule POST endpoint | Unchanged | PHP syntax verified; no application POST submitted. |
| `modules/doctors/schedules/update.php` | Update schedule POST endpoint | Unchanged | PHP syntax verified; no application POST submitted. |
| `modules/doctors/schedules/delete.php` | Delete schedule POST endpoint | Unchanged | PHP syntax verified; action not submitted. |
| `modules/doctors/schedules/toggle_status.php` | Activate/deactivate schedule | Unchanged | Form/action observed; mutation not submitted. |
| `modules/doctors/schedules/exceptions.php` | Admin leave, special-hours, and date-limit screen | Redesigned | Rendered with a synthetic doctor; controls and POST contracts inspected, not submitted. |
| `modules/doctors/schedules/exception_store.php` | Store leave/special-hours/date limit | Unchanged | PHP syntax verified; no application POST submitted. |
| `modules/doctors/schedules/exception_delete.php` | Delete an exception or date limit | Unchanged | PHP syntax verified; endpoint not submitted. |
| `modules/patients/index.php` | Admin/receptionist patient list and search | Redesigned | Rendered; no patient rows existed. Empty search and GET field observed. |
| `modules/patients/create.php` | Patient registration form | Existing workflow retained in shared shell | Form rendered and field names inspected; no patient was created. |
| `modules/patients/view.php` | Protected patient profile | Existing workflow retained | No runtime record available; route not opened to avoid creating patient data. |
| `modules/patients/edit.php` | Protected patient editor | Existing workflow retained | No runtime record available; route not opened. |
| `modules/patients/history.php` | Protected patient change history | Existing workflow retained | No runtime record available; route not opened. |
| `modules/patients/store.php` | Create patient POST endpoint | Unchanged | PHP syntax and baseline checksum verified; never submitted. |
| `modules/patients/update.php` | Update patient POST endpoint | Unchanged | PHP syntax and baseline checksum verified; never submitted. |
| `config/app.php` | Dynamic URL and application configuration | Unchanged | Existing dynamic `BASE_URL` retained; favicon path observed on nested project URL. |
| `config/clinic.php` | Clinic configuration values | Unchanged | Static inspection only. |
| `config/database.php` | MySQL connection settings | Restored byte-for-byte | Original default XAMPP values restored and baseline SHA-256 matched. |
| `config/database.example.php` | Example MySQL settings | Unchanged | Baseline SHA-256 matched. |
| `includes/session.php` | Session initialization | Unchanged | Baseline SHA-256 matched; login/logout behavior exercised at page level. |
| `includes/auth_check.php` | Role authorization guard | Unchanged | Baseline SHA-256 matched; role-denied requests returned HTTP 403. |
| `includes/audit.php` | Audit helper | Unchanged | Baseline SHA-256 matched; audit logging implementation not altered. |
| `includes/schedule_helpers.php` | Availability and schedule calculations | Unchanged | Baseline SHA-256 matched; calculation cases were not exhaustively executed. |
| `includes/dashboard_content.php` | Role-specific dashboard content | Existing content retained | Rendered through authenticated workspaces; detailed metric values were not independently recalculated. |
| `includes/footer.php` | Shared footer include | Existing include retained | Static inspection; included through shell/page rendering. |
| `includes/header.php` | Shared header include | Existing include retained | Static inspection; included through shell/page rendering. |
| `includes/navbar.php` | Existing navigation include | Existing behavior retained | Static inspection; role-aware V5 navigation is provided by the shared UI shell. |
| `includes/public_data.php` | Public database reads | Unchanged | Static inspection; directory/profile paths exercised using empty and synthetic states. |
| `includes/public_layout.php` | Public shell and dynamic assets | Redesigned | Public pages rendered; dynamic favicon and local image paths loaded. |
| `includes/ui_shell.php` | Authenticated navigation and page frame | Redesigned | Role navigation and mobile menu interactions exercised; unauthorized routes returned 403. |

## Scope notes

The working modules include authentication, staff, patients, doctors, scheduling, and audit logs. Appointments, prescriptions, inventory, dispensing, billing, queue, and online orders remain unimplemented. The pharmacy page is informational. Patient profile, edit, and history screens could not be runtime-tested because the test database had no patient records; no patient fixtures were created.
