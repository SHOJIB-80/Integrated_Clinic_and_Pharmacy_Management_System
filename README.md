# Integrated Clinic & Pharmacy Management System — V6 test build

PHP/MySQL academic project extending the uploaded V5 application without replacing the original staff accounts, patients, doctors or scheduling code. Includes public website, staff workspaces and a separate patient portal.

## Start here
Read [Upgrade guide](docs/UPGRADE_GUIDE.md) before replacing files. Existing users import only the additive migration, not the fresh-install schema. Optional fictional data and credentials are documented in [Demo credentials](docs/DEMO_CREDENTIALS.md).

## Main entry points
- Public: `index.php`
- Existing staff login: `modules/auth/login.php`
- V6 role workspace: `modules/v6/index.php`
- Patient login: `modules/v6/index.php?page=login`
- Individual authorized printable documents: `modules/v6/print.php`

## Architecture
Original PHP/MySQLi configuration and existing core modules; V6 introduces a role-aware controller, prepared-query helpers, transaction-based workflow actions, responsive module CSS, additive SQL and optional seed files. See [Database documentation](docs/DATABASE_DOCUMENTATION.md) and [User guide](docs/USER_GUIDE.md).

## Verification and scope
See [Test report](docs/TEST_REPORT.md) and [Preservation report](docs/v6/PRESERVATION.md). This is not a validated production release. No live MySQLi/MariaDB or Windows XAMPP runtime was available, so test in a backed-up local copy before relying on it. Use fictional data only; payments are local records/simulation. The supplied baseline SQL and existing staff/schedule modules are preserved. Remaining limitations are explicitly listed in the test report.
