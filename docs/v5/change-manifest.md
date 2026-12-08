# V5 change manifest

## Modified source files

The redesign changes presentation in these PHP views and shared shells, plus the public and management frontend assets:

- `assets/css/public.css`
- `assets/css/style.css`
- `assets/js/public.js`
- `includes/public_layout.php`
- `includes/ui_shell.php`
- `index.php`
- `modules/auth/login.php`
- `modules/doctors/schedules/_schedule_form.php`
- `modules/doctors/schedules/exceptions.php`
- `modules/doctors/schedules/index.php`
- `modules/patients/index.php`
- `public/about.php`
- `public/contact.php`
- `public/doctor.php`
- `public/pharmacy.php`
- `public/services.php`

`modules/doctors/schedules/_schedule_form.php` changes markup and classes only. The rendered create/edit forms retain their POST endpoints, CSRF tokens, existing control names, and three pairs of break fields. `modules/doctors/schedules/exceptions.php` and `index.php` retain their existing server-side calculations and request contracts.

## New project files

V5 adds six files under `assets/images/v5/`: `consultation-doctor.webp`, `doctor-stethoscope.webp`, `favicon.svg`, `pharmacy-exterior-reference.webp`, `pharmacy-medicines.webp`, and `pharmacy-process-poster.jpg`. It adds `assets/videos/v5/pharmacy-process.mp4`.

Documentation was added under `docs/v5/`: this manifest, design system, media report, page coverage, backend preservation report, testing report, XAMPP upgrade guide, documentation index, and screenshot index. Genuine browser screenshots are stored in `docs/v5/screenshots/`.

## Preserved files and removals

All original PHP routes, SQL, configuration templates, existing images/videos, CSS/JS files, and setup documentation remain in the project. No original project file was removed. One obsolete V5 QA screenshot showing “Profile not found” was removed from the screenshot evidence because it was not a representative final page. No test scripts, fixture helpers, or test databases are included in the archive.

## Implementation decisions

- Retained the existing PHP/MySQLi architecture and dynamic `BASE_URL`; no framework or build step was added.
- Preserved all verified protected backend files and the original SQL schema byte-for-byte.
- Restored `config/database.php` to the supplied XAMPP defaults before packaging.
- Used local selected media and explicit illustrative captions. Pharmacy copy states that live stock, online ordering, dispensing, and pharmacy billing are not implemented.
- Kept screenshots as real browser captures and identified synthetic-data examples in the screenshot index.
