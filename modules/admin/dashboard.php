
<?php

require_once __DIR__ . "/../../includes/auth_check.php";
require_once __DIR__ . "/../../config/app.php";

require_role(['admin']);

?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="robots" content="noindex,nofollow">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="<?php echo BASE_URL; ?>/assets/css/style.css">
    <script defer src="<?php echo BASE_URL; ?>/assets/js/script.js"></script>
</head>

<body class="ui-dashboard">
<?php require_once __DIR__ . '/../../includes/ui_shell.php'; clinic_ui_open('Admin Dashboard'); ?>

<?php require_once __DIR__.'/../../includes/dashboard_content.php'; clinic_dashboard($conn, $_SESSION['role']); ?>
<?php clinic_ui_close(); ?>
</body>

</html>
