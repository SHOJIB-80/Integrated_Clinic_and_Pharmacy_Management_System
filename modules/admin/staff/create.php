<?php

require_once "../../../includes/auth_check.php";
require_once "../../../config/app.php";

// Only Admin can create staff accounts
require_role(['admin']);

// Generate CSRF token
if (empty($_SESSION['staff_csrf'])) {
    $_SESSION['staff_csrf'] = bin2hex(random_bytes(32));
}

?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="robots" content="noindex,nofollow">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Create Staff Account | Clinic & Pharmacy</title>

    <link rel="stylesheet" href="<?php echo BASE_URL; ?>/assets/css/style.css">
    <script defer src="<?php echo BASE_URL; ?>/assets/js/script.js"></script>
</head>

<body class="ui-page">
<?php require_once __DIR__ . '/../../../includes/ui_shell.php'; clinic_ui_open('Create Staff Account'); ?>

    <main class="container">

        <section class="welcome">

            <h1>Create Staff Account</h1>

            <p>
                Enter the information below to create a new staff account.
            </p>

            <hr>

            <form
                action="<?php echo BASE_URL; ?>/modules/admin/staff/store.php"
                method="POST"
             class="ui-form-grid">

                <input
                    type="hidden"
                    name="csrf_token"
                    value="<?php echo htmlspecialchars($_SESSION['staff_csrf']); ?>"
                >

                <div class="ui-field"><label for="username">Username</label>
<input
                    type="text"
                    id="username"
                    name="username"
                    maxlength="50"
                    required
                ></div>
<div class="ui-field"><label for="email">Email Address</label>
<input
                    type="email"
                    id="email"
                    name="email"
                    maxlength="100"
                    required
                ></div>
<div class="ui-field"><label for="password">Initial Password</label>
<input
                    type="password"
                    id="password"
                    name="password"
                    minlength="8"
                    required
                ></div>
<div class="ui-field"><label for="role">Staff Role</label>
<select id="role" name="role" required>

                    <option value="">Select a role</option>

                    <option value="receptionist">
                        Receptionist
                    </option>

                    <option value="doctor">
                        Doctor
                    </option>

                    <option value="pharmacist">
                        Pharmacist
                    </option>

                </select></div>
<div class="ui-form-actions"><button type="submit">
                    Create Staff Account
                </button></div>

            </form>

            <br>

            <a href="<?php echo BASE_URL; ?>/modules/admin/staff/index.php">
                Back to Staff Management
            </a>

        </section>

    </main>

<?php clinic_ui_close(); ?>
</body>

</html>