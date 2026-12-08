<?php
// Independent, read-only public connection. Capture the legacy connector's
// output on failure; no database diagnostics are sent to visitors.
function public_connection(): ?mysqli {
    if (!class_exists('mysqli')) return null;
    ob_start();
    try {
        mysqli_report(MYSQLI_REPORT_ERROR | MYSQLI_REPORT_STRICT);
        require __DIR__ . '/../config/database.php';
        return $conn;
    } catch (Throwable $ex) {
        error_log('Public database unavailable: ' . get_class($ex));
        return null;
    } finally { ob_end_clean(); }
}
function public_doctors(mysqli $db, string $search = '', int $page = 1, int $size = 9): array {
    $like = '%' . $search . '%';
    $where = " FROM doctors d JOIN users u ON u.user_id=d.user_id WHERE u.status='active' AND u.role='doctor' AND (d.full_name LIKE ? OR d.specialization LIKE ? OR d.qualification LIKE ?)";
    $stmt = $db->prepare('SELECT COUNT(*) AS total' . $where);
    $stmt->bind_param('sss',$like,$like,$like); $stmt->execute();
    $total = (int)$stmt->get_result()->fetch_assoc()['total']; $stmt->close();
    $pages = max(1,(int)ceil($total/$size)); $page = min(max(1,$page),$pages); $offset = ($page-1)*$size;
    $stmt = $db->prepare('SELECT d.doctor_id,d.full_name,d.specialization,d.qualification,d.experience_years,d.consultation_fee' . $where . ' ORDER BY d.full_name,d.doctor_id LIMIT ? OFFSET ?');
    $stmt->bind_param('sssii',$like,$like,$like,$size,$offset); $stmt->execute(); $rows = $stmt->get_result()->fetch_all(MYSQLI_ASSOC); $stmt->close();
    return ['rows'=>$rows,'total'=>$total,'page'=>$page,'pages'=>$pages];
}
function public_doctor(mysqli $db, int $id): ?array {
    $stmt=$db->prepare("SELECT d.doctor_id,d.full_name,d.specialization,d.qualification,d.experience_years,d.consultation_fee,d.professional_bio FROM doctors d JOIN users u ON u.user_id=d.user_id WHERE d.doctor_id=? AND u.status='active' AND u.role='doctor' LIMIT 1");
    $stmt->bind_param('i',$id); $stmt->execute(); $row=$stmt->get_result()->fetch_assoc(); $stmt->close(); return $row ?: null;
}
