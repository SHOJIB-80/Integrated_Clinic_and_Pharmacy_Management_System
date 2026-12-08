# Frontend redesign — delivery and verification

## Installation (existing XAMPP installation)
1. Back up the existing project directory and export the existing database through phpMyAdmin.
2. Stop using the old project directory, and extract the new ZIP directly into `C:\xampp\htdocs\`. The archive contains one `Clinic_Pharmacy_Management_System` directory. If the previous directory had another name, rename the extracted directory to that same name if desired. Do not nest the extracted folder inside the old one.
3. Start Apache and MySQL. Visit `http://localhost/Clinic_Pharmacy_Management_System/` (adjust the folder name if renamed).
4. If the old project already works with `clinic_pharmacy_db`, keep that database. Do not re-import or delete it. The SQL included here is unchanged. If this is a fresh installation, follow DATABASE_SETUP.md using `database/clinic_pharmacy_management.sql`.
5. If your local database credentials differ from the supplied version, copy your existing local `config/database.php` into the replacement project. The supplied database configuration was not modified.
6. Sign in with your existing account. Test your normal workflows before deleting the backup.

## Design system
- Navy/teal brand, neutral surfaces, local system fonts, CSS variables, consistent forms, buttons, alerts, tables and status chips.
- Role-aware navigation, breadcrumbs, secure POST logout, responsive mobile navigation, keyboard focus and reduced-motion behavior.
- A split-panel login, dashboard quick links, grid-based standard create/edit forms, structured profile information, scrollable tables, audit filters, and a weekly schedule overview derived from existing server data. The weekly overview is a filtered schedule view, not an availability forecast.
- Existing PHP and vanilla JavaScript; no package install, build step or third-party frontend requests.

## Page coverage
The repository contains 25 standalone HTML-rendering module files, plus the root overview. All receive the shared design treatment. Endpoint files that only process requests or return plain-text errors were not converted to new HTML pages, to preserve their response behavior.
- `modules/admin/audit_logs/index.php` — redesigned
- `modules/admin/dashboard.php` — redesigned
- `modules/admin/staff/create.php` — redesigned
- `modules/admin/staff/edit.php` — redesigned
- `modules/admin/staff/index.php` — redesigned
- `modules/auth/change_password.php` — redesigned
- `modules/auth/login.php` — redesigned
- `modules/doctors/create.php` — redesigned
- `modules/doctors/edit.php` — redesigned
- `modules/doctors/index.php` — redesigned
- `modules/doctors/schedules/create.php` — redesigned
- `modules/doctors/schedules/delete.php` — redesigned
- `modules/doctors/schedules/edit.php` — redesigned
- `modules/doctors/schedules/exceptions.php` — redesigned
- `modules/doctors/schedules/index.php` — redesigned
- `modules/doctors/store.php` — redesigned
- `modules/doctors/update.php` — redesigned
- `modules/doctors/view.php` — redesigned
- `modules/patients/create.php` — redesigned
- `modules/patients/edit.php` — redesigned
- `modules/patients/history.php` — redesigned
- `modules/patients/index.php` — redesigned
- `modules/patients/store.php` — redesigned
- `modules/patients/update.php` — redesigned
- `modules/patients/view.php` — redesigned
- `index.php` — redesigned using shared header, navigation and footer
- `modules/doctors/schedules/_schedule_form.php` — shared form styling and accessible break inputs

## Change inventory
- Modified `assets/css/style.css`
- Modified `assets/js/script.js`
- Modified `includes/footer.php`
- Modified `includes/header.php`
- Modified `includes/navbar.php`
- Modified `index.php`
- Modified `modules/admin/audit_logs/index.php`
- Modified `modules/admin/dashboard.php`
- Modified `modules/admin/staff/create.php`
- Modified `modules/admin/staff/edit.php`
- Modified `modules/admin/staff/index.php`
- Modified `modules/auth/change_password.php`
- Modified `modules/auth/login.php`
- Modified `modules/doctors/create.php`
- Modified `modules/doctors/edit.php`
- Modified `modules/doctors/index.php`
- Modified `modules/doctors/schedules/_schedule_form.php`
- Modified `modules/doctors/schedules/create.php`
- Modified `modules/doctors/schedules/delete.php`
- Modified `modules/doctors/schedules/edit.php`
- Modified `modules/doctors/schedules/exceptions.php`
- Modified `modules/doctors/schedules/index.php`
- Modified `modules/doctors/store.php`
- Modified `modules/doctors/update.php`
- Modified `modules/doctors/view.php`
- Modified `modules/patients/create.php`
- Modified `modules/patients/edit.php`
- Modified `modules/patients/history.php`
- Modified `modules/patients/index.php`
- Modified `modules/patients/store.php`
- Modified `modules/patients/update.php`
- Modified `modules/patients/view.php`
- Added `includes/ui_shell.php` (shared presentation shell)
- Added `docs/FRONTEND_REDESIGN_REPORT.md`
- No original files removed. Existing unused `admin-dashboard.css` retained.

## Backend preservation
- All 25 module pages have identical PHP source before their HTML document begins (line endings normalized). Existing `name`, `method` and `action` attribute sequences were compared on 26 modified module files and matched. Additional shared logout form uses the existing endpoint and session token.
- SQL import, configuration, authentication guard, session configuration, audit helper, scheduling helper, and processing-only endpoints are byte-for-byte unchanged. No database operations were performed.
- Necessary presentation integration: `includes/ui_shell.php` generates the logout CSRF token when it is absent, following the existing navbar's token-generation pattern, so that the added navigation can submit to the unchanged logout handler. The original navbar token initialization is preserved. The weekly schedule overview adds read-only presentation loops over existing results; no queries or scheduling rules changed. Existing flash message condition is used to choose a visual alert class instead of an inline color.
- Original data-dependent outputs and forms are retained; nested link buttons were converted to semantic links where matched. Planned modules were not implemented or linked. The dashboard's nonfunctional coming-soon reports text was omitted.

## Verification performed
| Check | Result |
| --- | --- |
| `find . -name '*.php' -print0 \| xargs -0 -n1 php -l` | 48 PHP files passed (PHP 8.4.24) |
| `node --check assets/js/script.js` | Passed |
| Original SQL byte comparison | Identical |
| Module pre-HTML PHP comparison (25 files) | Identical after line-ending normalization |
| Existing name/method/action attribute sequence comparison (26 modified module files) | Matched |
| Local PHP development server GET login page | HTTP 200, login CSRF token present |
| Chromium responsive rendering at 360, 390, 768, 1024, 1280, 1440 and 1920 px | Passed no-page-overflow checks on actual PHP-rendered login HTML and synthetic shared-shell/table fixture; no JS page errors |
| Mobile menu and Escape interaction | Passed on synthetic shell fixture at 360 and 390 px |
| Full authenticated PHP/MySQL workflows | Not tested: no MySQL server or PHP mysqli extension available in this environment |
| Windows XAMPP | Not tested |
| Full page-by-page browser inspection, WCAG conformance, security penetration testing | Not performed; no compliance or production-readiness claim |

Browser note: direct Chromium navigation to the local server was blocked by the browser environment. The successful rendering checks used HTML retrieved from the local PHP server, with the actual local CSS and JS inlined for offline Chromium testing. The shared-shell fixture used synthetic content only, was not a live patient page, and was removed before packaging. The original application’s existing runtime behavior, including any prior bugs, is not independently certified.

## Remaining acceptance checks on your XAMPP
Sign in with each supported role; verify staff/patient/doctor CRUD, search/pagination, schedule create/edit/delete, exceptions/limits, logout, password change and audit logging against a backed-up test database. Confirm your partner's original database schema separately if he plans to use it rather than the SQL supplied with your own project. No schema compatibility issue has been newly introduced by this frontend work.
