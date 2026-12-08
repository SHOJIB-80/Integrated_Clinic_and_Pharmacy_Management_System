<?php
require_once __DIR__.'/includes/auth_check.php';
require_once __DIR__.'/includes/dashboard_content.php';
if($_SESSION['role']==='admin'){header('Location: '.BASE_URL.'/modules/admin/dashboard.php');exit;}
include __DIR__.'/includes/header.php';
include __DIR__.'/includes/navbar.php';
clinic_dashboard($conn,$_SESSION['role']);
include __DIR__.'/includes/footer.php';
