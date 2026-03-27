<?php
require_once('../inc/db.php');
include('../inc/header.php');

if (!isset($_GET['id']) || !is_numeric($_GET['id'])) {
    die('Vigane auto ID.');
}

$carId = (int)$_GET['id'];
$message = '';
$messageType = 'danger';

$stmt = $conn->prepare('SELECT * FROM cars WHERE id = ?');
$stmt->bind_param('i', $carId);
$stmt->execute();
$car = $stmt->get_result()->fetch_assoc();

if (!$car) {
    die('Autot ei leitud.');
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $firstName = trim($_POST['first_name'] ?? '');
    $lastName = trim($_POST['last_name'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $phone = trim($_POST['phone'] ?? '');
    $startDate = $_POST['start_date'] ?? '';
    $endDate = $_POST['end_date'] ?? '';

    if ($firstName === '' || $lastName === '' || $email === '' || $startDate === '' || $endDate === '') {
        $message = 'Palun täida kõik kohustuslikud väljad.';
    } elseif ($startDate > $endDate) {
        $message = 'Alguskuupäev ei saa olla hilisem kui lõppkuupäev.';
    } else {
        $userStmt = $conn->prepare('SELECT id FROM users WHERE email = ? LIMIT 1');
        $userStmt->bind_param('s', $email);
        $userStmt->execute();
        $userResult = $userStmt->get_result();

        if ($userResult->num_rows > 0) {
            $user = $userResult->fetch_assoc();
            $userId = (int)$user['id'];
        } else {
            $passwordHash = password_hash('test123', PASSWORD_DEFAULT);
            $insertUser = $conn->prepare("INSERT INTO users (role, first_name, last_name, email, phone, password_hash) VALUES ('user', ?, ?, ?, ?, ?)");
            $insertUser->bind_param('sssss', $firstName, $lastName, $email, $phone, $passwordHash);
            $insertUser->execute();
            $userId = $insertUser->insert_id;
        }

        $check = $conn->prepare("SELECT id FROM reservations
            WHERE car_id = ?
            AND status = 'active'
            AND (? <= end_date) AND (? >= start_date)");
        $check->bind_param('iss', $carId, $startDate, $endDate);
        $check->execute();
        $conflict = $check->get_result();

        if ($conflict->num_rows > 0) {
            $message = 'Valitud ajavahemik kattub olemasoleva broneeringuga.';
        } else {
            $days = (strtotime($endDate) - strtotime($startDate)) / 86400 + 1;
            if ($days <= 0) {
                $message = 'Päevade arv peab olema vähemalt 1.';
            } else {
                $totalPrice = $days * (float)$car['price_per_day'];
                $insertReservation = $conn->prepare("INSERT INTO reservations (user_id, car_id, start_date, end_date, total_price, status) VALUES (?, ?, ?, ?, ?, 'active')");
                $insertReservation->bind_param('iissd', $userId, $carId, $startDate, $endDate, $totalPrice);
                $insertReservation->execute();
                $message = 'Broneering salvestati edukalt. Koguhind: ' . number_format($totalPrice, 2) . ' €';
                $messageType = 'success';
            }
        }
    }
}
?>

<div class="row g-4">
    <div class="col-lg-7">
        <div class="card shadow-sm">
            <img src="<?= htmlspecialchars($car['image']) ?>" class="card-img-top" alt="<?= htmlspecialchars($car['brand'] . ' ' . $car['model']) ?>" style="height:380px; object-fit:cover;">
            <div class="card-body">
                <h1 class="h3 mb-3"><?= htmlspecialchars($car['brand']) ?> <?= htmlspecialchars($car['model']) ?></h1>
                <p class="mb-1"><strong>Aasta:</strong> <?= (int)$car['year'] ?></p>
                <p class="mb-1"><strong>Reg. number:</strong> <?= htmlspecialchars($car['registration_number']) ?></p>
                <p class="mb-1"><strong>Kütus:</strong> <?= htmlspecialchars($car['fuel_type']) ?></p>
                <p class="mb-1"><strong>Käigukast:</strong> <?= htmlspecialchars($car['transmission']) ?></p>
                <p class="mb-1"><strong>Kohad:</strong> <?= (int)$car['seats'] ?></p>
                <p class="mb-1"><strong>Staatus:</strong> <?= htmlspecialchars($car['status']) ?></p>
                <p class="mb-3"><strong>Hind:</strong> <?= number_format((float)$car['price_per_day'], 2) ?> € / päev</p>
                <p><?= nl2br(htmlspecialchars($car['description'])) ?></p>
            </div>
        </div>
    </div>

    <div class="col-lg-5">
        <div class="card shadow-sm">
            <div class="card-body">
                <h2 class="h4 mb-3">Broneeri see auto</h2>

                <?php if ($message !== ''): ?>
                    <div class="alert alert-<?= $messageType ?>"><?= htmlspecialchars($message) ?></div>
                <?php endif; ?>

                <form method="POST">
                    <div class="mb-3">
                        <label class="form-label">Eesnimi</label>
                        <input type="text" name="first_name" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Perekonnanimi</label>
                        <input type="text" name="last_name" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">E-post</label>
                        <input type="email" name="email" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Telefon</label>
                        <input type="text" name="phone" class="form-control">
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Algus</label>
                            <input type="date" name="start_date" class="form-control" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Lõpp</label>
                            <input type="date" name="end_date" class="form-control" required>
                        </div>
                    </div>
                    <button type="submit" class="btn btn-success w-100">Salvesta broneering</button>
                </form>
            </div>
        </div>
    </div>
</div>

<?php include('../inc/footer.php'); ?>
