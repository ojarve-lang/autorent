<?php
require_once('../inc/db.php');include('../inc/header.php');

$sql = "SELECT * FROM cars ORDER BY id DESC";
$result = $conn->query($sql);
?>

<div class="p-4 p-md-5 mb-4 bg-white rounded-3 shadow-sm">
    <div class="row align-items-center">
        <div class="col-md-7">
            <h1 class="display-6 fw-bold">Leia endale sobiv rendiauto</h1>
            <p class="lead mb-0">Avasta parimaid pakkumised</p>
        </div>
        <div class="col-md-5 text-md-end mt-3 mt-md-0">
            <a href="#autod" vlass="btn btn-primary btn-lg">Vaata autosid</a>
   </div>
    </div>
</div>

<h2 id="autod" class="mb-4">Saadalolevad autod</h2>
<div class="row g-4">
<?php while ($row = $result->fetch_assoc()): ?>
    <div class="col-md-6 col-lg-4">
        <div class="card h-100 shadow-sm">
            <img src="<?= htmlspecialchars($row['image']) ?>" class="card-img-top" alt="<?= htmlspecialchars($row['brand'] . ' ' . $row['model']) ?>" style="height:220px; object-fit:cover;">
            <div class="card-body d-flex flex-column">
                <h5 class="card-title"><?= htmlspecialchars($row['brand']) ?> <?= htmlspecialchars($row['model']) ?></h5>
                <p class="card-text mb-1"><strong>Aasta:</strong> <?= (int)$row['year'] ?></p>
                <p class="card-text mb-1"><strong>Kütus:</strong> <?= htmlspecialchars($row['fuel_type']) ?></p>
                <p class="card-text mb-1"><strong>Käigukast:</strong> <?= htmlspecialchars($row['transmission']) ?></p>
                <p class="card-text mb-3"><strong>Hind:</strong> <?= number_format((float)$row['price_per_day'], 2) ?> € / päev</p>
                <a href="auto.php?id=<?= (int)$row['id'] ?>" class="btn btn-primary mt-auto">Rendi</a>
            </div>
        </div>
    </div>
<?php endwhile; ?>
</div>

<?php include('../inc/footer.php'); ?>
