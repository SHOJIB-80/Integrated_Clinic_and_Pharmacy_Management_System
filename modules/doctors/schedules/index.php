<?php

require_once __DIR__ . "/../../../includes/auth_check.php";
require_once __DIR__ . "/../../../config/app.php";
require_once __DIR__ . "/../../../config/database.php";
require_once __DIR__ . "/../../../includes/schedule_helpers.php";

// Allowed roles
require_role(['admin', 'receptionist', 'doctor']);

$role = $_SESSION['role'];
$isAdmin = ($role === 'admin');

// Escape output
function e($value): string {
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

// Determine which doctor profile to display
$doctorId = 0;
$showAll = false;

if ($role === 'doctor') {

    // A doctor can only view their own schedule
    $stmt = $conn->prepare(
        "SELECT doctor_id
         FROM doctors
         WHERE user_id = ?
         LIMIT 1"
    );

    if (!$stmt) {
        http_response_code(500);
        exit("Unable to retrieve doctor profile.");
    }

    $stmt->bind_param("i", $_SESSION['user_id']);
    $stmt->execute();

    $doctor = $stmt->get_result()->fetch_assoc();
    $stmt->close();

    if (!$doctor) {
        http_response_code(404);
        exit("Doctor profile not found.");
    }

    $doctorId = (int) $doctor['doctor_id'];

} else {

    // Admin and Receptionist select a doctor (or "all")
    if (($_GET['doctor_id'] ?? '') === 'all') {
        $showAll = true;
    } else {
        $doctorId = max(0, (int) ($_GET['doctor_id'] ?? 0));
    }
}

// Fetch doctor list for Admin and Receptionist
$doctors = [];

if ($role !== 'doctor') {

    $doctorResult = $conn->query(
        "SELECT doctor_id, full_name, specialization
         FROM doctors
         ORDER BY full_name ASC"
    );

    if (!$doctorResult) {
        http_response_code(500);
        exit("Unable to retrieve doctors.");
    }

    while ($row = $doctorResult->fetch_assoc()) {
        $doctors[] = $row;
    }

    // If no doctor selected, show first doctor
    if (!$showAll && $doctorId === 0 && count($doctors) > 0) {
        $doctorId = (int) $doctors[0]['doctor_id'];
    }
}

// Fetch selected doctor details
$selectedDoctor = null;

if (!$showAll && $doctorId > 0) {

    $stmt = $conn->prepare(
        "SELECT doctor_id, full_name, specialization, daily_appointment_limit
         FROM doctors
         WHERE doctor_id = ?
         LIMIT 1"
    );

    if (!$stmt) {
        http_response_code(500);
        exit("Unable to retrieve doctor information.");
    }

    $stmt->bind_param("i", $doctorId);
    $stmt->execute();

    $selectedDoctor = $stmt->get_result()->fetch_assoc();
    $stmt->close();

    if (!$selectedDoctor) {
        http_response_code(404);
        exit("Doctor not found.");
    }
}

// Filters
$filterDay = (int) ($_GET['day'] ?? 0);
$filterStatus = $_GET['status'] ?? '';

if ($filterDay < 1 || $filterDay > 7) {
    $filterDay = 0;
}

if (!in_array($filterStatus, ['active', 'inactive'], true)) {
    $filterStatus = '';
}

// Fetch weekly schedules
$schedules = [];

if ($showAll || $selectedDoctor) {

    $sql = "SELECT s.schedule_id, s.doctor_id, s.day_of_week, s.start_time,
                   s.end_time, s.daily_appointment_limit, s.is_active,
                   d.full_name, d.specialization
            FROM doctor_schedules s
            INNER JOIN doctors d ON d.doctor_id = s.doctor_id
            WHERE 1 = 1";
    $types = "";
    $params = [];

    if (!$showAll) {
        $sql .= " AND s.doctor_id = ?";
        $types .= "i";
        $params[] = $doctorId;
    }

    if ($filterDay > 0) {
        $sql .= " AND s.day_of_week = ?";
        $types .= "i";
        $params[] = $filterDay;
    }

    if ($filterStatus !== '') {
        $sql .= " AND s.is_active = ?";
        $types .= "i";
        $params[] = $filterStatus === 'active' ? 1 : 0;
    }

    $sql .= " ORDER BY d.full_name ASC, s.day_of_week ASC, s.start_time ASC";

    $stmt = $conn->prepare($sql);

    if (!$stmt) {
        http_response_code(500);
        exit("Unable to retrieve doctor schedules.");
    }

    if ($params) {
        $stmt->bind_param($types, ...$params);
    }

    $stmt->execute();
    $schedules = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
    $stmt->close();
}

// Breaks of the listed schedules (ids are integers read from the database)
$breaksBySchedule = [];

if ($schedules) {

    $ids = implode(',', array_map(fn($s) => (int) $s['schedule_id'], $schedules));

    $res = $conn->query(
        "SELECT schedule_id, break_start, break_end
         FROM doctor_schedule_breaks
         WHERE schedule_id IN ($ids)
         ORDER BY break_start ASC"
    );

    if ($res) {
        while ($b = $res->fetch_assoc()) {
            $breaksBySchedule[(int) $b['schedule_id']][] =
                sched_format_time($b['break_start']) . ' - ' . sched_format_time($b['break_end']);
        }
    }
}

// Upcoming leave / special hours summary for a single doctor
$upcoming = [];

if ($selectedDoctor) {

    $today = date('Y-m-d');

    $stmt = $conn->prepare(
        "SELECT exception_type, start_date, end_date, start_time, end_time
         FROM doctor_schedule_exceptions
         WHERE doctor_id = ? AND end_date >= ?
         ORDER BY start_date ASC
         LIMIT 5"
    );

    if ($stmt) {
        $stmt->bind_param("is", $doctorId, $today);
        $stmt->execute();
        $upcoming = $stmt->get_result()->fetch_all(MYSQLI_ASSOC);
        $stmt->close();
    }
}

$dayNames = sched_day_names();
$flash = sched_take_flash();
$csrf = sched_csrf_token();
$base = BASE_URL . "/modules/doctors/schedules";
$colCount = 8 + ($showAll ? 1 : 0) + ($isAdmin ? 1 : 0);

?>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">

    <meta name="robots" content="noindex,nofollow">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Doctor Schedules | Clinic & Pharmacy</title>

    <link rel="stylesheet"
          href="<?php echo BASE_URL; ?>/assets/css/style.css">

    <script defer src="<?php echo BASE_URL; ?>/assets/js/script.js"></script>
</head>

<body class="ui-page">
<?php require_once __DIR__ . '/../../../includes/ui_shell.php'; clinic_ui_open('Doctor Schedules'); ?>

<main class="container">

    <section class="welcome">

        <h1>Doctor Schedule Management</h1>

        <p>
            View weekly availability and working sessions
            of registered doctors.
        </p>

        <hr>

        <?php if ($flash): ?>
            <div class="ui-alert <?php echo $flash['type'] === 'error' ? '' : 'success'; ?>" role="status">
                <?php foreach ($flash['messages'] as $m): ?>
                    <p><strong><?php echo e($m); ?></strong></p>
                <?php endforeach; ?>
            </div>
        <?php endif; ?>

       
<form method="GET" action="" class="schedule-filter">

    <div class="schedule-filter-header">
        <h3>Schedule Filters</h3>
        <p>Select a doctor and refine the weekly schedule.</p>
    </div>

    <?php if ($role !== 'doctor'): ?>

        <div class="schedule-field schedule-doctor-field">

            <label for="doctor_id">Select Doctor</label>

            <select name="doctor_id" id="doctor_id">

                <option value="all"
                    <?php echo $showAll ? 'selected' : ''; ?>>
                    All Doctors
                </option>

                <?php foreach ($doctors as $doctor): ?>

                    <option
                        value="<?php echo (int) $doctor['doctor_id']; ?>"
                        <?php echo (
                            !$showAll &&
                            $doctorId === (int) $doctor['doctor_id']
                        ) ? 'selected' : ''; ?>
                    >
                        <?php
                            echo e($doctor['full_name']);
                            echo ' - ';
                            echo e($doctor['specialization']);
                        ?>
                    </option>

                <?php endforeach; ?>

            </select>

        </div>

    <?php endif; ?>

    <div class="schedule-filter-grid">

        <div class="schedule-field">

            <label for="day">Day of Week</label>

            <select name="day" id="day">

                <option value="0">Any day</option>

                <?php foreach ($dayNames as $num => $name): ?>

                    <option
                        value="<?php echo $num; ?>"
                        <?php echo $filterDay === $num ? 'selected' : ''; ?>
                    >
                        <?php echo e($name); ?>
                    </option>

                <?php endforeach; ?>

            </select>

        </div>

        <div class="schedule-field">

            <label for="status">Schedule Status</label>

            <select name="status" id="status">

                <option value="">Any status</option>

                <option value="active"
                    <?php echo $filterStatus === 'active' ? 'selected' : ''; ?>>
                    Active
                </option>

                <option value="inactive"
                    <?php echo $filterStatus === 'inactive' ? 'selected' : ''; ?>>
                    Inactive
                </option>

            </select>

        </div>

        <button type="submit" class="schedule-filter-button">

            <svg width="18" height="18" viewBox="0 0 24 24"
                 fill="none" stroke="currentColor"
                 stroke-width="2" stroke-linecap="round"
                 stroke-linejoin="round" aria-hidden="true">

                <circle cx="11" cy="11" r="8"></circle>
                <path d="m21 21-4.35-4.35"></path>

            </svg>

            View Schedule

        </button>

    </div>

</form>


        <hr>

        <?php if ($showAll || $selectedDoctor): ?>

            <?php if ($selectedDoctor): ?>

                <h2>
                    <?php echo e($selectedDoctor['full_name']); ?>
                    (DOC-<?php echo str_pad((string) $selectedDoctor['doctor_id'], 6, '0', STR_PAD_LEFT); ?>)
                </h2>

                <p>
                    <strong>Specialization:</strong>
                    <?php echo e($selectedDoctor['specialization']); ?>
                    &nbsp;|&nbsp;
                    <strong>Default daily limit:</strong>
                    <?php echo (int) $selectedDoctor['daily_appointment_limit']; ?>
                </p>

            <?php else: ?>

                <h2>All Doctors</h2>

            <?php endif; ?>

            <h3>Weekly Schedule</h3>

            <p>

                <?php if ($isAdmin): ?>
                    <a href="<?php echo $base; ?>/create.php<?php echo $selectedDoctor ? '?doctor_id=' . $doctorId : ''; ?>">
                        + Add Schedule
                    </a>
                    &nbsp;|&nbsp;
                <?php endif; ?>

                <?php if ($selectedDoctor): ?>
                    <a href="<?php echo $base; ?>/exceptions.php?doctor_id=<?php echo $doctorId; ?>">
                        <?php echo $isAdmin ? 'Manage' : 'View'; ?> Leave, Special Hours &amp; Date Limits
                    </a>
                <?php endif; ?>

            </p>

            <?php if ($selectedDoctor && count($schedules) > 0): ?>
                <div class="weekly-heading"><h3>Week at a glance</h3><p>Sessions matching the current filters. Breaks and active status are shown below; this is not a booking availability forecast.</p></div>
                <div class="weekly-grid" aria-label="Weekly schedule overview">
                    <?php foreach ($dayNames as $uiDayNumber => $uiDayName): ?>
                        <?php if ($filterDay && $filterDay !== $uiDayNumber) continue; ?>
                        <section class="weekly-day">
                            <h4><?php echo e($uiDayName); ?></h4>
                            <?php $uiHasSession = false; foreach ($schedules as $uiSession): ?>
                                <?php if ((int) $uiSession['day_of_week'] !== $uiDayNumber) continue; $uiHasSession = true; ?>
                                <div class="weekly-session <?php echo $uiSession['is_active'] ? '' : 'weekly-inactive'; ?>">
                                    <strong><?php echo e(sched_format_time($uiSession['start_time'])); ?> – <?php echo e(sched_format_time($uiSession['end_time'])); ?></strong>
                                    <small><?php echo $uiSession['is_active'] ? 'Active' : 'Inactive'; ?></small>
                                    <?php foreach ($breaksBySchedule[(int) $uiSession['schedule_id']] ?? [] as $uiBreak): ?>
                                        <span class="weekly-break">Break: <?php echo e($uiBreak); ?></span>
                                    <?php endforeach; ?>
                                </div>
                            <?php endforeach; ?>
                            <?php if (!$uiHasSession): ?><small>No matching sessions</small><?php endif; ?>
                        </section>
                    <?php endforeach; ?>
                </div>
            <?php endif; ?>

            <?php if (count($schedules) > 0): ?>

                <div style="overflow-x:auto;">

                <div class="ui-table-scroll" role="region" aria-label="Scrollable data table" tabindex="0"><table border="1" cellpadding="10" cellspacing="0">

                    <thead>

                        <tr>
                            <th>Schedule ID</th>
                            <?php if ($showAll): ?>
                                <th>Doctor</th>
                            <?php endif; ?>
                            <th>Day</th>
                            <th>Start Time</th>
                            <th>End Time</th>
                            <th>Breaks</th>
                            <th>Session Limit</th>
                            <th>Status</th>
                            <?php if ($isAdmin): ?>
                                <th>Actions</th>
                            <?php endif; ?>
                        </tr>

                    </thead>

                    <tbody>

                        <?php foreach ($schedules as $schedule): ?>

                            <?php $sid = (int) $schedule['schedule_id']; ?>

                            <tr>

                                <td>#<?php echo $sid; ?></td>

                                <?php if ($showAll): ?>
                                    <td>
                                        <?php echo e($schedule['full_name']); ?>
                                        (DOC-<?php echo str_pad((string) $schedule['doctor_id'], 6, '0', STR_PAD_LEFT); ?>)
                                    </td>
                                <?php endif; ?>

                                <td>
                                    <?php echo e($dayNames[(int) $schedule['day_of_week']]); ?>
                                </td>

                                <td>
                                    <?php echo e(sched_format_time($schedule['start_time'])); ?>
                                </td>

                                <td>
                                    <?php echo e(sched_format_time($schedule['end_time'])); ?>
                                </td>

                                <td>
                                    <?php
                                    echo isset($breaksBySchedule[$sid])
                                        ? e(implode(', ', $breaksBySchedule[$sid]))
                                        : '-';
                                    ?>
                                </td>

                                <td>
                                    <?php
                                    echo $schedule['daily_appointment_limit'] === null
                                        ? 'Doctor default'
                                        : (int) $schedule['daily_appointment_limit'];
                                    ?>
                                </td>

                                <td>
                                    <?php
                                    echo $schedule['is_active']
                                        ? 'Active'
                                        : 'Inactive';
                                    ?>
                                </td>

                                <?php if ($isAdmin): ?>
                                    <td>

                                        <a href="<?php echo $base; ?>/edit.php?id=<?php echo $sid; ?>">Edit</a>

                                        |

                                        <form method="POST"
                                              action="<?php echo $base; ?>/toggle_status.php"
                                              style="display:inline;">
                                            <input type="hidden" name="csrf_token" value="<?php echo e($csrf); ?>">
                                            <input type="hidden" name="schedule_id" value="<?php echo $sid; ?>">
                                            <button type="submit">
                                                <?php echo $schedule['is_active'] ? 'Deactivate' : 'Activate'; ?>
                                            </button>
                                        </form>

                                        |

                                        <a href="<?php echo $base; ?>/delete.php?id=<?php echo $sid; ?>">Delete</a>

                                    </td>
                                <?php endif; ?>

                            </tr>

                        <?php endforeach; ?>

                    </tbody>

                </table></div>

                </div>

            <?php else: ?>

                <p>
                    <?php echo ($filterDay || $filterStatus !== '')
                        ? 'No schedules match the selected filters.'
                        : 'No weekly schedule has been created for this selection yet.'; ?>
                </p>

            <?php endif; ?>

            <?php if ($selectedDoctor && $upcoming): ?>

                <h3>Upcoming Leave &amp; Special Hours</h3>

                <ul>
                    <?php foreach ($upcoming as $u): ?>
                        <li>
                            <?php if ($u['exception_type'] === 'leave'): ?>
                                Leave:
                                <?php echo e(sched_format_date($u['start_date'])); ?>
                                <?php if ($u['end_date'] !== $u['start_date']): ?>
                                    to <?php echo e(sched_format_date($u['end_date'])); ?>
                                <?php endif; ?>
                            <?php else: ?>
                                Special hours:
                                <?php echo e(sched_format_date($u['start_date'])); ?>,
                                <?php echo e(sched_format_time($u['start_time'])); ?> -
                                <?php echo e(sched_format_time($u['end_time'])); ?>
                            <?php endif; ?>
                        </li>
                    <?php endforeach; ?>
                </ul>

            <?php endif; ?>

        <?php else: ?>

            <p>
                No doctor profile is currently available.
            </p>

        <?php endif; ?>

        <hr>

        <a href="<?php echo BASE_URL; ?>/modules/doctors/index.php">
            Back to Doctor Management
        </a>

    </section>

</main>

<?php clinic_ui_close(); ?>
</body>

</html>
