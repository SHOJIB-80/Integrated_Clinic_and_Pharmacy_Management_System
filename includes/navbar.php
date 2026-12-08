
<?php

require_once __DIR__ . '/../config/app.php';
require_once __DIR__ . '/session.php';

// Generate CSRF token for logout
if (isset($_SESSION['user_id'])) {

    if (empty($_SESSION['logout_csrf'])) {
        $_SESSION['logout_csrf'] = bin2hex(random_bytes(32));
    }
}

?>

<?php require_once __DIR__ . '/ui_shell.php'; clinic_ui_open('Overview'); ?>
