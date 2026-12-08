# V5 browser screenshot index

These are screenshots of the implemented PHP pages captured in a browser, not visual mockups. The captures are evidence of the rendered interface and do not imply that every form submission or backend workflow was tested.

## Public pages

| Screenshot | Page and state |
|---|---|
| [home.png](home.png) | Public homepage, desktop. |
| [home-mobile.png](home-mobile.png) | Public homepage, 390px mobile viewport. |
| [about.png](about.png) | About page. |
| [services.png](services.png) | Services information page. |
| [doctor-directory.png](doctor-directory.png) | Database-backed public directory state. |
| [doctor-directory-search.png](doctor-directory-search.png) | Directory search state. |
| [doctor-directory-mobile.png](doctor-directory-mobile.png) | Directory at 390px. |
| [doctor-profile-synthetic.png](doctor-profile-synthetic.png) | Public profile rendered with a synthetic QA doctor. |
| [pharmacy.png](pharmacy.png) | Pharmacy information page with illustrative local media. |
| [contact.png](contact.png) | Contact page. |

## Authentication and management

| Screenshot | Page and state |
|---|---|
| [staff-login.png](staff-login.png) | Staff sign-in page. |
| [staff-login-mobile.png](staff-login-mobile.png) | Staff sign-in at 390px. |
| [admin-dashboard.png](admin-dashboard.png) | Administrator dashboard. |
| [admin-dashboard-mobile.png](admin-dashboard-mobile.png) | Administrator dashboard at 390px. |
| [staff-accounts.png](staff-accounts.png) | Staff account list. |
| [staff-create.png](staff-create.png) | Staff creation form. |
| [staff-edit-synthetic.png](staff-edit-synthetic.png) | Staff editor with a synthetic QA account. |
| [audit-logs.png](audit-logs.png) | Audit log page. |
| [change-password.png](change-password.png) | Authenticated change-password form. |
| [patient-management.png](patient-management.png) | Patient list with no patient rows. |
| [patient-search-empty.png](patient-search-empty.png) | Empty patient search result; query is not a real patient. |
| [patient-create.png](patient-create.png) | Patient registration form; no patient was submitted. |
| [receptionist-workspace.png](receptionist-workspace.png) | Receptionist workspace. |
| [receptionist-patients.png](receptionist-patients.png) | Receptionist patient list with no patient rows. |
| [pharmacist-workspace.png](pharmacist-workspace.png) | Pharmacist workspace; no pharmacy operations are implied. |

## Doctor and schedule management

| Screenshot | Page and state |
|---|---|
| [doctor-management.png](doctor-management.png) | Doctor list; synthetic doctor fixture may be visible. |
| [doctor-create.png](doctor-create.png) | Doctor creation form. |
| [doctor-edit-synthetic.png](doctor-edit-synthetic.png) | Doctor editor with a synthetic QA profile. |
| [doctor-view-synthetic.png](doctor-view-synthetic.png) | Protected doctor details with a synthetic QA profile. |
| [doctor-schedules.png](doctor-schedules.png) | Schedule list with synthetic schedule fixture(s). |
| [doctor-schedules-filtered.png](doctor-schedules-filtered.png) | Filtered schedule list with synthetic fixture(s). |
| [doctor-schedules-mobile.png](doctor-schedules-mobile.png) | Schedule list at 390px with synthetic fixture(s). |
| [schedule-create.png](schedule-create.png) | Schedule form with synthetic doctor fixture. |
| [schedule-edit.png](schedule-edit.png) | Schedule editor with synthetic schedule fixture. |
| [schedule-create-empty-state.png](schedule-create-empty-state.png) | Genuine empty state before a doctor profile was available. |
| [schedule-exceptions.png](schedule-exceptions.png) | Leave and special-hours interface with synthetic doctor fixture. |
| [doctor-workspace.png](doctor-workspace.png) | Doctor workspace in the synthetic QA session. |
| [doctor-own-schedule.png](doctor-own-schedule.png) | Doctor’s own schedule view with synthetic schedule fixture(s). |

## Synthetic data and privacy

The browser suite used an isolated sandbox database. Temporary synthetic staff, doctor, and schedule fixtures were removed after the run. Screenshots whose filenames include `synthetic`, plus the doctor and schedule management captures listed above, may display those test fixtures. Administrator, staff, and audit screenshots were captured during the same test session and may reflect synthetic QA activity.

No patient fixtures were created. Patient screenshots show only empty search/list states or an unsubmitted registration form. No patient records are included in the project archive. `doctor-profile-empty-state.png`, an obsolete “Profile not found” capture, was excluded from this final screenshot set.
