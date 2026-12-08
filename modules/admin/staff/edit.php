
<?php

require_once "../../../includes/auth_check.php";
require_once "../../../config/database.php";
require_once "../../../config/app.php";

require_role(['admin']);

// Validate staff ID
$staffId = filter_input(INPUT_GET, 'id', FILTER_VALIDATE_INT);

if (!$staffId || $staffId <= 0) {
    header("Location: " . BASE_URL . "/modules/admin/staff/index.php");
    exit;
}

// Retrieve staff information
$stmt = $conn->prepare(
    "SELECT user_id, username, email, role
     FROM users
     WHERE user_id = ?
     LIMIT 1"
);

$stmt->bind_param("i", $staffId);
$stmt->execute();

$staff = $stmt->get_result()->fetch_assoc();

$stmt->close();

// Check whether staff exists
if (!$staff) {
    exit("Staff account not found.");
}

// Do not allow editing Admin accounts here
if ($staff['role'] === 'admin') {
    exit("Admin account cannot be edited from Staff Management.");
}

// Generate CSRF token
if (empty($_SESSION['edit_staff_csrf'])) {
    $_SESSION['edit_staff_csrf'] = bin2hex(random_bytes(32));
}

?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="robots" content="noindex,nofollow">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Edit Staff Account | Clinic & Pharmacy</title>

    <link rel="stylesheet" href="<?php echo BASE_URL; ?>/assets/css/style.css">
    <script defer src="<?php echo BASE_URL; ?>/assets/js/script.js"></script>
</head>

<body class="ui-page">
<?php require_once __DIR__ . '/../../../includes/ui_shell.php'; clinic_ui_open('Edit Staff Account'); ?>

    <main class="container">

        <section class="welcome">

            <h1>Edit Staff Account</h1>

            <p>Update the information of this staff member.</p>

            <hr>

            <form
                action="<?php echo BASE_URL; ?>/modules/admin/staff/update.php"
                method="POST"
             class="ui-form-grid">

                <input
                    type="hidden"
                    name="csrf_token"
                    value="<?php echo htmlspecialchars($_SESSION['edit_staff_csrf']); ?>"
                >

                <input
                    type="hidden"
                    name="user_id"
                    value="<?php echo (int)$staff['user_id']; ?>"
                >

                <div class="ui-field"><label for="username">Username</label>
<input
                    type="text"
                    id="username"
                    name="username"
                    maxlength="50"
                    value="<?php echo htmlspecialchars($staff['username']); ?>"
                    required
                ></div>
<div class="ui-field"><label for="email">Email Address</label>
<input
                    type="email"
                    id="email"
                    name="email"
                    maxlength="100"
                    value="<?php echo htmlspecialchars($staff['email']); ?>"
                    required
                ></div>
<div class="ui-field"><label for="role">Staff Role</label>
<select id="role" name="role" required>

                    <option value="receptionist"
                        <?php echo $staff['role'] === 'receptionist' ? 'selected' : ''; ?>>
                        Receptionist
                    </option>

                    <option value="doctor"
                        <?php echo $staff['role'] === 'doctor' ? 'selected' : ''; ?>>
                        Doctor
                    </option>

                    <option value="pharmacist"
                        <?php echo $staff['role'] === 'pharmacist' ? 'selected' : ''; ?>>
                        Pharmacist
                    </option>

                </select></div>
<div class="ui-form-actions"><button type="submit">
                    Save Changes
                </button></div>

            </form>

            <br>

            <a href="<?php echo BASE_URL; ?>/modules/admin/staff/index.php">
                Cancel and Go Back
            </a>

        </section>

    </main>

<?php clinic_ui_close(); ?>
</body>

</html>

<?php

$conn->close();

?>
