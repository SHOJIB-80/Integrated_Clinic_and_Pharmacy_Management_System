<?php
// Presentation-only shell. Existing page guards remain responsible for authorization.
function clinic_ui_open(string $title): void {
    $escape = static function ($value) { return htmlspecialchars((string)$value, ENT_QUOTES, 'UTF-8'); };
    $base = $escape(BASE_URL);
    if (isset($_SESSION['user_id']) && empty($_SESSION['logout_csrf'])) {
        $_SESSION['logout_csrf'] = bin2hex(random_bytes(32));
    }
    $role = $_SESSION['role'] ?? '';
    $name = $_SESSION['username'] ?? '';
    $path = (string) parse_url($_SERVER['REQUEST_URI'] ?? '', PHP_URL_PATH);
    $links = $role === 'admin' ? [] : [['Overview', '/workspace.php', 'home']];
    if ($role === 'admin') {
        $links[] = ['Admin dashboard', '/modules/admin/dashboard.php', 'grid'];
        $links[] = ['Staff accounts', '/modules/admin/staff/index.php', 'users'];
    }
    if (in_array($role, ['admin','receptionist'], true)) $links[] = ['Patients', '/modules/patients/index.php', 'heart'];
    if (in_array($role, ['admin','receptionist','doctor'], true)) {
        $links[] = ['Doctors', '/modules/doctors/index.php', 'user'];
        $links[] = [$role === 'doctor' ? 'My schedule' : 'Doctor schedules', '/modules/doctors/schedules/index.php', 'calendar'];
    }
    if ($role === 'admin') $links[] = ['Audit logs', '/modules/admin/audit_logs/index.php', 'list'];
    if (in_array($role, ['admin','receptionist','doctor','pharmacist'], true)) $links[] = ['Clinical & pharmacy operations', '/modules/v6/index.php', 'grid'];
    $links[] = ['Change password', '/modules/auth/change_password.php', 'lock'];
    $icons = ['home'=>'M3 10l9-7 9 7v10H3z M9 20v-7h6v7','grid'=>'M3 3h7v7H3z M14 3h7v7h-7z M3 14h7v7H3z M14 14h7v7h-7z','users'=>'M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2 M9 11a4 4 0 1 0 0-8 4 4 0 0 0 0 8 M17 4a4 4 0 0 1 0 7 M18 15a4 4 0 0 1 4 4v2','heart'=>'M20 5a5 5 0 0 0-8 1 5 5 0 0 0-8-1c-3 3-1 7 2 10l6 6 6-6c3-3 5-7 2-10z','user'=>'M12 12a4 4 0 1 0 0-8 4 4 0 0 0 0 8 M4 21v-2a7 7 0 0 1 7-5h2a7 7 0 0 1 7 5v2','calendar'=>'M3 5h18v16H3z M3 10h18 M7 3v4 M17 3v4 M8 14h3 M14 14h3','list'=>'M5 3h14v18H5z M8 8h8 M8 12h8 M8 16h6','lock'=>'M5 10h14v11H5z M8 10V7a4 4 0 0 1 8 0v3'];
    ?>
    <a class="skip-link" href="#clinic-content">Skip to content</a>
    <aside class="clinic-sidebar" id="clinic-sidebar" aria-label="Application navigation">
      <a class="clinic-brand" href="<?= $base ?>/workspace.php"><span class="brand-mark" aria-hidden="true">+</span><span>Clinic &amp; Pharmacy<small>MANAGEMENT SYSTEM</small></span></a>
      <div class="nav-caption">WORKSPACE</div>
      <nav class="clinic-nav" aria-label="Main navigation">
      <?php foreach ($links as $link):
          $target = BASE_URL . $link[1];
          $prefix = dirname($target) . '/';
          $active = $path === $target || (substr($link[1], -10) === '/index.php' && $link[1] !== '/workspace.php' && strpos($path, $prefix) === 0);
          if ($link[2] === 'user' && strpos($path, '/schedules/') !== false) $active = false;
      ?>
        <a href="<?= $escape($target) ?>" class="<?= $active ? 'is-current' : '' ?>" <?= $active ? 'aria-current="location"' : '' ?>><svg viewBox="0 0 24 24" width="19" height="19" fill="none" stroke="currentColor" stroke-width="1.6" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="<?= $escape($icons[$link[2]]) ?>"/></svg><?= $escape($link[0]) ?></a>
      <?php endforeach; ?>
      </nav>
      <div class="public-return"><a href="<?= $base ?>/index.php">Public website ↗</a></div><div class="clinic-account"><span class="account-avatar" aria-hidden="true"><?= $escape(strtoupper(substr($name,0,1))) ?></span><div><strong><?= $escape($name) ?></strong><small><?= $escape(ucfirst($role)) ?></small></div></div>
      <?php if (!empty($_SESSION['logout_csrf'])): ?>
      <form method="POST" action="<?= $base ?>/modules/auth/logout.php" class="clinic-signout"><input type="hidden" name="csrf_token" value="<?= $escape($_SESSION['logout_csrf']) ?>"><button type="submit">Sign out <span aria-hidden="true">↗</span></button></form>
      <?php endif; ?>
    </aside>
    <div class="clinic-workspace">
      <header class="clinic-topbar"><button class="clinic-menu" type="button" aria-controls="clinic-sidebar" aria-expanded="false" hidden>☰ <span>Menu</span></button><div class="clinic-crumb"><a href="<?= $base ?>/workspace.php">Workspace</a><span aria-hidden="true">/</span><span><?= $escape($title) ?></span></div><span class="role-chip"><?= $escape(ucfirst($role)) ?></span></header>
      <div id="clinic-content" class="clinic-content" tabindex="-1">
    <?php
}
function clinic_ui_close(): void { ?>
      </div><footer class="clinic-footer">Clinic &amp; Pharmacy Management System <span>Clinical operations workspace</span></footer>
    </div>
<?php }
