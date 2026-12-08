
<?php

require_once "../../includes/session.php";
require_once "../../config/app.php";

// Redirect already logged-in users
if (isset($_SESSION['user_id'])) {
    header("Location: " . BASE_URL . "/workspace.php");
    exit;
}

// Generate CSRF token
if (empty($_SESSION['login_csrf'])) {
    $_SESSION['login_csrf'] = bin2hex(random_bytes(32));
}

$error = $_SESSION['login_error'] ?? '';
unset($_SESSION['login_error']);

?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <meta name="robots" content="noindex,nofollow">
    <title>Staff Login | Clinic & Pharmacy</title>

    <link rel="stylesheet" href="<?php echo BASE_URL; ?>/assets/css/style.css">
    <script defer src="<?php echo BASE_URL; ?>/assets/js/script.js"></script>
</head>

<body class="ui-auth">
    <aside class="auth-brand-panel" aria-label="Clinic and Pharmacy">
      <span class="brand-mark" aria-hidden="true">+</span>
      <div><h2>Care starts with clarity.</h2><p>One workspace for clinic and pharmacy staff to manage patient records, clinical schedules and day-to-day operations.</p></div>
      <small>Clinic &amp; Pharmacy Management System</small>
    </aside>

    <main class="container">

        <section class="welcome">

            <div class="auth-kicker">Staff workspace</div>
            <h1>Staff Login</h1>

            <p>Sign in with your assigned staff account.</p>

            <?php if ($error !== ''): ?>
                <p class="ui-alert" role="alert">
                    <?php echo htmlspecialchars($error); ?>
                </p>
            <?php endif; ?>

            <form action="<?php echo BASE_URL; ?>/modules/auth/process_login.php"
                  method="POST">

                <input
                    type="hidden"
                    name="csrf_token"
                    value="<?php echo htmlspecialchars($_SESSION['login_csrf']); ?>"
                >

                <label for="username">Username</label><br>

                <input
                    type="text"
                    name="username" id="username"
                    required
                    autocomplete="username"
                >

                <br><br>

                <label for="password">Password</label><br>

                <input
                    type="password"
                    name="password" id="password"
                    required
                    autocomplete="current-password"
                >

                <br><br>

                <button type="submit">Login</button>

            </form>
            <p><a href="<?= htmlspecialchars(BASE_URL, ENT_QUOTES, 'UTF-8') ?>/index.php">← Back to public website</a></p>
            <p class="auth-note">Need access? Contact your system administrator.</p>

        </section>

    </main>

</body>
</html>
