
<?php

require_once __DIR__ . "/../../includes/auth_check.php";
require_once __DIR__ . "/../../config/app.php";
require_once __DIR__ . "/../../config/database.php";

require_role(['admin']);

// Fetch active doctor staff accounts
$sql = "
    SELECT
        u.user_id,
        u.username,
        u.email

    FROM users u

    LEFT JOIN doctors d
        ON u.user_id = d.user_id

    WHERE
        u.role = 'doctor'
        AND u.status = 'active'
        AND d.user_id IS NULL

    ORDER BY u.username ASC
";

$result = $conn->query($sql);

if (!$result) {
    http_response_code(500);
    exit("Unable to retrieve doctor staff accounts.");
}

// Generate CSRF token
if (empty($_SESSION['doctor_csrf'])) {
    $_SESSION['doctor_csrf'] = bin2hex(random_bytes(32));
}

function e($value): string {
    return htmlspecialchars(
        (string) $value,
        ENT_QUOTES,
        'UTF-8'
    );
}

?>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="robots" content="noindex,nofollow">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Add Doctor Profile | Clinic & Pharmacy</title>

    <link rel="stylesheet"
          href="<?php echo BASE_URL; ?>/assets/css/style.css">

    <script defer src="<?php echo BASE_URL; ?>/assets/js/script.js"></script>
</head>

<body class="ui-page">
<?php require_once __DIR__ . '/../../includes/ui_shell.php'; clinic_ui_open('Add Doctor Profile'); ?>

<main class="container">

    <section class="welcome">

        <h1>Add Doctor Profile</h1>

        <p>
            Create a professional profile for an existing doctor staff account.
        </p>

        <hr>

        <?php if ($result->num_rows > 0): ?>

            <form
                method="POST"
                action="<?php echo BASE_URL; ?>/modules/doctors/store.php"
             class="ui-form-grid">

                <input
                    type="hidden"
                    name="csrf_token"
                    value="<?php echo e($_SESSION['doctor_csrf']); ?>"
                >

                <h3>Staff Account</h3>

                <div class="ui-field"><label for="user_id">
                    Select Doctor Staff Account *
                </label>
<select
                    id="user_id"
                    name="user_id"
                    required
                >

                    <option value="">
                        -- Select Doctor Account --
                    </option>

                    <?php while ($account = $result->fetch_assoc()): ?>

                        <option value="<?php echo (int) $account['user_id']; ?>">

                            <?php
                            echo e($account['username'])
                                . " (" . e($account['email']) . ")";
                            ?>

                        </option>

                    <?php endwhile; ?>

                </select></div>
<hr>

                <h3>Professional Information</h3>

                <div class="ui-field"><label for="full_name">
                    Doctor Full Name *
                </label>
<input
                    type="text"
                    id="full_name"
                    name="full_name"
                    maxlength="150"
                    placeholder="Example: Dr. Mohammad Rahman"
                    required
                ></div>
<div class="ui-field"><label for="specialization">
                    Specialization *
                </label>
<input
                    type="text"
                    id="specialization"
                    name="specialization"
                    maxlength="150"
                    placeholder="Example: Cardiology"
                    required
                ></div>
<div class="ui-field"><label for="qualification">
                    Qualification *
                </label>
<input
                    type="text"
                    id="qualification"
                    name="qualification"
                    maxlength="255"
                    placeholder="Example: MBBS, FCPS"
                    required
                ></div>
<div class="ui-field"><label for="experience_years">
                    Experience (Years)
                </label>
<input
                    type="number"
                    id="experience_years"
                    name="experience_years"
                    min="0"
                    max="100"
                    placeholder="Example: 10"
                ></div>
<hr>

                <h3>Consultation Settings</h3>

                <div class="ui-field"><label for="consultation_fee">
                    Consultation Fee (BDT) *
                </label>
<input
                    type="number"
                    id="consultation_fee"
                    name="consultation_fee"
                    min="0"
                    max="99999999.99"
                    step="0.01"
                    value="0.00"
                    required
                ></div>
<div class="ui-field"><label for="default_consultation_minutes">
                    Default Consultation Duration (Minutes) *
                </label>
<input
                    type="number"
                    id="default_consultation_minutes"
                    name="default_consultation_minutes"
                    min="1"
                    max="1440"
                    placeholder="Example: 15"
                    required
                ></div>
<div class="ui-field"><label for="daily_appointment_limit">
                    Daily Appointment Limit *
                </label>
<input
                    type="number"
                    id="daily_appointment_limit"
                    name="daily_appointment_limit"
                    min="1"
                    max="1000"
                    placeholder="Example: 20"
                    required
                ></div>
<hr>

                <h3>Professional Biography</h3>

                <div class="ui-field"><label for="professional_bio">
                    Short Biography (Optional)
                </label>
<textarea
                    id="professional_bio"
                    name="professional_bio"
                    rows="5"
                    placeholder="Write a short professional biography..."
                ></textarea></div>
<div class="ui-form-actions"><button type="submit">
                    Create Doctor Profile
                </button></div>

            </form>

        <?php else: ?>

            <p>
                No available Doctor staff accounts found.
            </p>

            <p>
                Please create an active staff account with the Doctor role
                through Staff Management first.
            </p>

        <?php endif; ?>

        <br>

        <a href="<?php echo BASE_URL; ?>/modules/doctors/index.php">
            Back to Doctor List
        </a>

    </section>

</main>

<?php clinic_ui_close(); ?>
</body>

</html>
