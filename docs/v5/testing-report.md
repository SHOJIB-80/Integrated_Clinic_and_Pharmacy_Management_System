# V5 testing report

## Results

The final PHP project contains 59 PHP files. All 59 passed `php -l`. Both JavaScript files passed `node --check`. The three CSS files parsed with `tinycss2` with zero CSS syntax errors, and local CSS `url()` references resolved. The project SQL and 16 protected-file entries matched the supplied baseline after restoring `config/database.php`.

A Playwright browser run recorded 50 page and interaction results against a local PHP server at a nested project URL (`/Clinic_Pharmacy_Management_System`). It reported no browser errors. Tested public and authenticated pages reported HTTP 200 where expected. Public imagery loaded, the favicon used the dynamic project base path, and the pharmacy video reached `readyState` 4 and played after the test initiated playback. The mobile public and staff menus opened and closed on Escape. No horizontal overflow was reported on sampled pages at 390px or 1,440px.

The isolated database contained the seeded administrator and temporary synthetic staff, doctor, and schedule fixtures. The fixtures were removed after testing. No patient fixture was created. A successful sandbox administrator login and invalid-login feedback were checked. Doctor and receptionist role boundaries were checked; unauthorized routes returned HTTP 403. Logout with a CSRF token returned to the login page.

The earlier source comparison appeared to flag the schedule-break field names. A targeted check of the actual rendered forms resolved the discrepancy: create and edit each contained three `break_start[]` and three `break_end[]` controls, as well as a CSRF field. The reusable template source also retains those exact names.

## Commands and evidence

The final source checks were run from the project root:

```sh
find . -type f -name '*.php' -print0 | xargs -0 -n1 php -l
node --check assets/js/script.js
node --check assets/js/public.js
sha256sum -c /home/ubuntu/project-audit/protected-baseline.sha256
```

CSS parsing used Python `tinycss2` 1.5.1 against `assets/css/*.css`, followed by resolution checks for local CSS `url()` paths. Browser results are retained in the audit environment at `/home/ubuntu/project-audit/visual-smoke-results.json`; that environment-only file is not part of the ZIP. Captured browser screenshots are included in `screenshots/` and indexed separately.

The final ZIP passed both `unzip -tq` and Python `zipfile.testzip()`. Its 172 archive entries use one `Clinic_Pharmacy_Management_System/` root. Required documentation, SQL, configuration, and local video were present; temporary fixture helpers were absent. The archive is 58,237,347 bytes. SHA-256: `01369b4ac0b26912281e40cd247b8c5712be0c1ad6a1a4742dd33e300cd2b423`.

## Not tested or limited

- The 390px and 1,440px layouts were checked; every viewport listed in the master prompt was not tested.
- Patient profile, edit, and history routes were not opened because there were no patient records. No patient data was added.
- Staff, doctor, patient, schedule, leave, exception, and password-change POST mutations were not comprehensively submitted. Forms and field contracts were inspected instead.
- Schedule availability and conflict calculations were preserved by checksum, but were not exhaustively rerun against a matrix of edge cases.
- Rate-limit lockout thresholds, full pagination, every search/filter combination, keyboard traversal of every control, and formal WCAG contrast criteria were not exhaustively tested.
- Browser verification used sandbox credentials and an isolated test database, not the user’s Windows/XAMPP installation or production database.
- No full security penetration test or formal accessibility certification was performed.

Use the [page coverage inventory](page-coverage.md) to see route-level verification status. The package is syntactically checked and browser-smoke-tested, but those limits remain relevant before production use.
