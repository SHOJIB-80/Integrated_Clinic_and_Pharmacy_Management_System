<?php
// Presentation-only summary queries. Caller must have passed auth_check.
function clinic_dashboard(mysqli $conn, string $role): void {
    $e=static fn($v)=>htmlspecialchars((string)$v,ENT_QUOTES,'UTF-8');
    $metrics=[]; $actions=[]; $notice='';
    $count=static function(string $sql) use ($conn) {try{return (int)$conn->query($sql)->fetch_row()[0];}catch(Throwable $ex){return null;}};
    if ($role==='admin') {
        $metrics=['Staff accounts'=>$count('SELECT COUNT(*) FROM users'),'Active staff'=>$count("SELECT COUNT(*) FROM users WHERE status='active'"),'Registered patients'=>$count('SELECT COUNT(*) FROM patients'),'Doctor profiles'=>$count('SELECT COUNT(*) FROM doctors'),'Active weekly sessions'=>$count('SELECT COUNT(*) FROM doctor_schedules WHERE is_active=1')];
        $actions[]=['Staff accounts','Manage user access and staff roles.','/modules/admin/staff/index.php'];
        $actions[]=['Audit logs','Review recorded system activity.','/modules/admin/audit_logs/index.php'];
    }
    if(in_array($role,['admin','receptionist'],true)) {
        if($role==='receptionist') $metrics=['Registered patients'=>$count('SELECT COUNT(*) FROM patients'),'Doctor profiles'=>$count('SELECT COUNT(*) FROM doctors'),'Active weekly sessions'=>$count('SELECT COUNT(*) FROM doctor_schedules WHERE is_active=1')];
        $actions[]=['Register patient','Create a patient record.','/modules/patients/create.php'];
        $actions[]=['Patient records','Search and view registered patients.','/modules/patients/index.php'];
    }
    if(in_array($role,['admin','receptionist','doctor'],true)) {
        $actions[]=['Doctors','Browse the professional directory.','/modules/doctors/index.php'];
        $actions[]=[$role==='doctor'?'My schedule':'Doctor schedules','Review working sessions and exceptions.','/modules/doctors/schedules/index.php'];
    }
    if($role==='doctor') {
        try{$id=(int)$_SESSION['user_id'];$st=$conn->prepare('SELECT COUNT(DISTINCT d.doctor_id), COUNT(s.schedule_id) FROM doctors d LEFT JOIN doctor_schedules s ON s.doctor_id=d.doctor_id AND s.is_active=1 WHERE d.user_id=?');$st->bind_param('i',$id);$st->execute();$r=$st->get_result()->fetch_row();$st->close();$metrics=['Linked professional profile'=>(int)$r[0],'My active weekly sessions'=>(int)$r[1]];}catch(Throwable $ex){$notice='Your schedule summary is temporarily unavailable.';}
    }
    if($role==='pharmacist') $metrics=['Active medicines'=>$count("SELECT COUNT(*) FROM medicines WHERE active=1"),'Pending orders'=>$count("SELECT COUNT(*) FROM medicine_orders WHERE status='pending'"),'Available batches'=>$count("SELECT COUNT(*) FROM medicine_batches WHERE available>0 AND expiry>=CURDATE()")];
    $actions[]=['Clinical & pharmacy operations','Open your role-specific V6 tools.','/modules/v6/index.php'];
    $actions[]=['Change password','Manage your account security.','/modules/auth/change_password.php'];
    ?>
    <main class="container dashboard-v3"><section class="dash-intro"><div><div class="dashboard-kicker"><?= $e(ucfirst($role)) ?> / Workspace</div><h1>Welcome, <?= $e($_SESSION['username']) ?>.</h1><p>Review your workspace and continue with the tasks available to your role.</p></div><div class="dash-date"><?= $e(date('l, j F Y')) ?><small>Bangladesh time</small></div></section>
    <?php if($metrics): ?><section class="dash-metrics" aria-label="Workspace summaries"><?php foreach($metrics as $label=>$value): ?><div><span><?= $e($label) ?></span><strong><?= $value===null?'Unavailable':$e(number_format($value)) ?></strong></div><?php endforeach; ?></section><?php endif; ?>
    <?php if($notice): ?><p class="dash-notice" role="status"><?= $e($notice) ?></p><?php endif; ?>
    <section class="dash-actions"><h2>Workspace actions</h2><?php foreach($actions as $a): ?><a href="<?= $e(BASE_URL.$a[2]) ?>"><div><strong><?= $e($a[0]) ?></strong><small><?= $e($a[1]) ?></small></div><span aria-hidden="true">→</span></a><?php endforeach; ?></section></main>
    <?php
}
