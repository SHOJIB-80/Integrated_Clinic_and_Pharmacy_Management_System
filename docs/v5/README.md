# V5 delivery documentation

This folder documents the Contemporary HealthTech V5 redesign and its verification. The package remains a PHP/MySQL application for XAMPP; the V5 work changes presentation and local media, not the database schema.

- [Design system](design-system.md) — palette, typography, layout, components, responsive behavior, and motion.
- [Media asset report](media-asset-report.md) — selected, retained, and unused source assets, placements, and provenance limits.
- [Page coverage](page-coverage.md) — inventory of every PHP file and route, with redesign and verification status.
- [Change manifest](change-manifest.md) — created and modified files and implementation decisions.
- [Backend preservation](backend-preservation.md) — baseline checksum results and the preserved contracts.
- [Testing report](testing-report.md) — checks executed, browser evidence, limitations, and untested workflows.
- [Windows XAMPP upgrade guide](xampp-upgrade-guide.md) — safe replacement and rollback steps.
- [Screenshot index](screenshots/README.md) — genuine browser captures, including clear labels for synthetic QA data.

The browser test used an isolated sandbox database. Synthetic staff, doctor, and schedule fixtures were removed after testing. No patient records were created. The delivered `config/database.php` has the original XAMPP defaults restored.
