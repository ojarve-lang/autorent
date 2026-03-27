<?php
require_once('../inc/auth.php');
require_once('../inc/db.php');
include('../inc/header.php');

$cars = $conn->query('SELECT * FROM cars ORDER BY id DESC');
?>

<div class="d-flex justify-content-between align-items-center mb-4">
    <div>
        <h1 class="h2 mb-1">Admin vaade</h1>
        <p class="text-muted mb-0">Siin saad autosid lisada, muuta ja kustutada.</p>
    </div>
    <div>
        <a href="add_car.php" class="btn btn-success">Lisa auto</a>
        <a href="logout.php" class="btn btn-outline-secondary">Logi välja</a>
    </div>
</div>

<div class="card shadow-sm">
    <div class="table-responsive">
        <table class="table table-hover mb-0">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Auto</th>
                    <th>Aasta</th>
                    <th>Hind</th>
                    <th>Staatus</th>
                    <th>Tegevused</th>
                </tr>
            </thead>
            <tbody>
                <?php while ($car = $cars->fetch_assoc()): ?>
                <tr>
                    <td><?= (int)$car['id'] ?></td>
                    <td><?= htmlspecialchars($car['brand'] . ' ' . $car['model']) ?></td>
                    <td><?= (int)$car['year'] ?></td>
                    <td><?= number_format((float)$car['price_per_day'], 2) ?> €</td>
                    <td><?= htmlspecialchars($car['status']) ?></td>
                    <td>
                        <a href="edit_car.php?id=<?= (int)$car['id'] ?>" class="btn btn-sm btn-primary">Muuda</a>
                        <a href="delete_car.php?id=<?= (int)$car['id'] ?>" class="btn btn-sm btn-danger" onclick="return confirm('Kas kustutada see auto?')">Kustuta</a>
                    </td>
                </tr>
                <?php endwhile; ?>
            </tbody>
        </table>
    </div>
</div>

<?php include('../inc/footer.php'); ?>
