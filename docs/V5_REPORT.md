# V5 redesign and verification report

## Scope and design
Contemporary HealthTech: navy #0b1b35, blue #1757d0, white surfaces, system sans-serif typography. Photo-led homepage with a dark navigation band, editorial introduction, live directory area and pharmacy video. Public About, Services, Pharmacy, Contact and doctor profile receive individual markup changes; the doctor directory and error states receive shared component styling. Staff login, dashboards, lists, forms, detail views and timetable inherit the revised shared stylesheet. Private page-specific markup was not comprehensively rewritten or individually runtime-tested. Existing form controls and handlers were deliberately retained.

## Media
All original supplied media retained. Twelve JPGs and six MP4s inspected using thumbnails/representative frames. Four WebP derivatives created from supplied assets (consultation: download (1).jpg; clinician: Front view doctor holding stethoscope _ Premium Photo.jpg; pharmacy: pexels-etatics-inc-252430999-16051964.jpg; workspace: Nurse's station!.jpg). The pharmacy video is a silent, up-to-12-second 960px H.264 derivative of 8666761-uhd_4096_2160_25fps.mp4, with poster, native controls and preload=none. No autoplay. Original imagery is illustrative, not actual clinic or doctor photographs. Licensing/consent of supplied assets was not independently established; the derivatives are for local academic review only. Verify rights and privacy before public deployment or further redistribution; replace any uncleared assets. The other clips/photos were not integrated because they were less appropriate or redundant. No external assets acquired.

## Checks performed
- PHP lint: `find . -name '*.php' -print0 | xargs -0 -n1 php -l` (all passed).
- JS syntax: `node --check assets/js/public.js` and `node --check assets/js/script.js` (passed).
- PHP development server: HTTP public routes and login retrieved, invalid doctor id returns 404.
- Chromium: actual PHP response HTML with local CSS, JS, photos and video embedded because direct localhost browser navigation is blocked; six widths across eight screens, mobile menu and password toggle. See V5_BROWSER_CHECKS.txt. This does not verify live browser network asset paths or video playback.
- No MySQLi or live MySQL server available; no authenticated CRUD, real directory data, live schedule rendering, or Windows XAMPP runtime verified. Original partner schema unavailable. No claim of full regression verification.

## Upgrade / rollback
Back up current folder outside htdocs and export database with phpMyAdmin. Extract the archive into C:\xampp\htdocs so that Clinic_Pharmacy_Management_System/index.php is directly inside the project folder. Retain customized config/database.php if needed. Start Apache/MySQL and open http://localhost/Clinic_Pharmacy_Management_System/. Staff Login is in navigation. Do not import SQL again if your existing compatible database works. Test all staff roles and CRUD/schedule workflows on a backup or synthetic database before replacing the working installation permanently. Restore the old folder if issues occur. Verify media rights before deploying publicly.

## Change manifest
Original files: 95; retained unchanged: 86; modified: 9; missing: 0

Modified:
- assets/css/public.css
- assets/css/style.css
- includes/public_layout.php
- index.php
- public/about.php
- public/contact.php
- public/doctor.php
- public/pharmacy.php
- public/services.php

New media:
- assets/images/v5/clinician.webp
- assets/images/v5/consultation.webp
- assets/images/v5/pharmacy-poster.jpg
- assets/images/v5/pharmacy.mp4
- assets/images/v5/pharmacy.webp
- assets/images/v5/workspace.webp

## Backend preservation
All configuration, SQL, authentication handlers, authorization guards, availability helpers, processing endpoints, staff module PHP files and existing public query helper are byte-for-byte unchanged. Public template changes are presentation changes, and original query blocks are retained.

SQL SHA256:
- database/clinic_pharmacy_management.sql: d10da510b68366aef8493d32053081977c3ac3317b8a7b75bd0f849e253b878c

## Page coverage
Public pages and login: browser rendering checked in the states listed above. Other pages: shared style update only; authenticated runtime not tested. PHP handlers are not standalone UI screens unless they render an error.
- includes/header.php — retained; shared style where applicable; runtime not verified
- includes/public_layout.php — retained; shared style where applicable; runtime not verified
- index.php — public/auth render checked (profile not-found state only)
- modules/admin/audit_logs/index.php — retained; shared style where applicable; runtime not verified
- modules/admin/dashboard.php — retained; shared style where applicable; runtime not verified
- modules/admin/staff/create.php — retained; shared style where applicable; runtime not verified
- modules/admin/staff/edit.php — retained; shared style where applicable; runtime not verified
- modules/admin/staff/index.php — retained; shared style where applicable; runtime not verified
- modules/auth/change_password.php — retained; shared style where applicable; runtime not verified
- modules/auth/login.php — public/auth render checked (profile not-found state only)
- modules/doctors/create.php — retained; shared style where applicable; runtime not verified
- modules/doctors/edit.php — retained; shared style where applicable; runtime not verified
- modules/doctors/index.php — retained; shared style where applicable; runtime not verified
- modules/doctors/schedules/create.php — retained; shared style where applicable; runtime not verified
- modules/doctors/schedules/delete.php — retained; shared style where applicable; runtime not verified
- modules/doctors/schedules/edit.php — retained; shared style where applicable; runtime not verified
- modules/doctors/schedules/exceptions.php — retained; shared style where applicable; runtime not verified
- modules/doctors/schedules/index.php — retained; shared style where applicable; runtime not verified
- modules/doctors/store.php — retained; shared style where applicable; runtime not verified
- modules/doctors/update.php — retained; shared style where applicable; runtime not verified
- modules/doctors/view.php — retained; shared style where applicable; runtime not verified
- modules/patients/create.php — retained; shared style where applicable; runtime not verified
- modules/patients/edit.php — retained; shared style where applicable; runtime not verified
- modules/patients/history.php — retained; shared style where applicable; runtime not verified
- modules/patients/index.php — retained; shared style where applicable; runtime not verified
- modules/patients/store.php — retained; shared style where applicable; runtime not verified
- modules/patients/update.php — retained; shared style where applicable; runtime not verified
- modules/patients/view.php — retained; shared style where applicable; runtime not verified
- public/about.php — public/auth render checked (profile not-found state only)
- public/contact.php — public/auth render checked (profile not-found state only)
- public/doctor.php — public/auth render checked (profile not-found state only)
- public/doctors.php — public/auth render checked (profile not-found state only)
- public/pharmacy.php — public/auth render checked (profile not-found state only)
- public/services.php — public/auth render checked (profile not-found state only)
- workspace.php — retained; shared style where applicable; runtime not verified
