# Windows XAMPP upgrade guide

This replacement keeps the existing PHP/MySQL application and database schema. An existing database does not need to be reinstalled. Back up both the project directory and database before replacing files.

## 1. Back up the current project

1. In XAMPP Control Panel, stop Apache before replacing application files.
2. Copy `C:\xampp\htdocs\Clinic_Pharmacy_Management_System\` to a dated backup location, for example `C:\xampp\backup\Clinic_Pharmacy_Management_System-before-V5\`.
3. Include the complete folder, including local configuration and any uploaded files.

Use your actual project folder name if it differs.

## 2. Export the current database

1. Start MySQL in XAMPP if it is stopped.
2. Open `http://localhost/phpmyadmin/`.
3. Select the current application database, normally `clinic_pharmacy_db`.
4. Choose **Export**, select **Quick** and **SQL**, then click **Export**.
5. Store the exported `.sql` file beside the project backup, not inside the folder you will overwrite.

Do not import the V5 SQL over a database that contains existing data. The supplied schema file is unchanged, and a normal upgrade does not require importing it.

## 3. Extract the replacement safely

1. Download `Clinic_Pharmacy_Management_System_V5.zip`.
2. Extract it to a temporary folder first.
3. Confirm it contains one project folder named `Clinic_Pharmacy_Management_System` with `index.php` inside.
4. Keep the backup intact. Rename the current project folder to `Clinic_Pharmacy_Management_System-before-V5` or move it outside `htdocs`.
5. Copy the extracted V5 folder into `C:\xampp\htdocs\`.

The resulting path should be `C:\xampp\htdocs\Clinic_Pharmacy_Management_System\index.php`.

## 4. Preserve local database settings

The delivered `config\database.php` contains the original XAMPP defaults: host `localhost`, username `root`, empty password, and database `clinic_pharmacy_db`.

If your installation uses a different MySQL username, password, host, or database name, save the values from your old `config\database.php` before replacement and restore those values in the V5 copy. Do not copy the sandbox test credentials. Do not change the database schema to complete this upgrade.

## 5. Start XAMPP and open the application

1. Start **Apache** and **MySQL** in XAMPP Control Panel.
2. Open `http://localhost/Clinic_Pharmacy_Management_System/`.
3. Open the **Staff sign in** link to reach the authentication page.
4. Use the staff credentials already configured in your existing database.
5. Change a password only through the application’s normal authenticated workflow if needed.

The first-run credential documented in the older setup guide applies only to the supplied seed database. Do not reset existing accounts or import the seed SQL merely to upgrade.

## 6. Check core workflows

After sign-in, confirm the role-appropriate dashboard and navigation load. Check the pages used in your installation, such as staff accounts, patients, doctors, schedules, and audit logs. Verify patient search, schedule display, and sign-out. Use non-destructive reads first; do not test by editing or deleting real patient data.

If PHP or database errors appear, check `C:\xampp\apache\logs\error.log`, confirm MySQL is running, and verify the local settings in `config\database.php`.

## 7. Roll back if needed

1. Stop Apache.
2. Move the V5 project folder out of `htdocs` or rename it.
3. Restore the complete pre-upgrade folder backup to its original path.
4. Restore the exported database only if a database change was made during troubleshooting. The V5 package itself does not require a schema change.
5. Start Apache and MySQL, then open the original site URL.

Keep the project and SQL backups until the upgraded site has been checked against your normal workflows.
