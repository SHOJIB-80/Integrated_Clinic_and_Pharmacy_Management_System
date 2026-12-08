# V6 upgrade — existing XAMPP installation

**This is a development/test build, not a certified healthcare system.** Use fictional data only. The live database and Windows XAMPP were not available during development. Do not replace your only working copy until you have made backups and checked the migration on a test copy.

1. Export `clinic_pharmacy_db` using phpMyAdmin > Export > SQL. Save it outside htdocs. Back up the entire existing project folder outside htdocs as well.
2. Stop Apache. Move the existing project folder out of htdocs. Extract this archive into `C:\xampp\htdocs\` (not into the old project folder). The entry point must be `C:\xampp\htdocs\Clinic_Pharmacy_Management_System\index.php`.
3. Start Apache and MySQL. In phpMyAdmin, choose `clinic_pharmacy_db`. Import `database/migrations/001_v6_upgrade.sql`. This only creates new tables; it does not replace existing ones. If any error appears, stop and inspect it before continuing. DDL is not fully transactional on MariaDB/MySQL. Do not reimport the fresh-install file on an existing installation.
4. If the database contains only the original admin, optionally import `database/clinic_demo_data.sql` (original V5 demo dataset). If the V5 demo records already exist, skip this step. Its safety gate skips seeding when there are other staff or clinical records.
5. Optionally import `database/demo/clinic_v6_demo_data.sql`. It links only recognized fictional V5 demo patients; new inventory and transaction samples require the V5 demo pharmacist and avoid reseeding when V6 demo markers exist. Scheduling conflicts can reduce the number of sample visits. Never import demo data into a real clinic database.
6. Visit `http://localhost/Clinic_Pharmacy_Management_System/`. Existing staff credentials still apply. Click Patient login / portal for patients. Staff can enter V6 through Clinical & pharmacy operations in their existing workspace. Sign out of one role before entering another.
7. Verify existing login, staff, patients, doctors and schedules; then follow the new workflow in USER_GUIDE.md. If there is any issue, retain the backup. To roll back fully, stop Apache, restore the old folder and restore the exported database into a clean database after separately backing up any newly created data. Do not run a destructive rollback against an active database.

## Fresh install only
Create an empty test environment. Import `database/fresh_install_v6.sql`, then optionally the original and V6 demo files in the order above. The original schema contains the initial admin account; its temporary password is documented in DATABASE_SETUP.md and must be changed. Do not use the fresh-install file to upgrade an existing database.
