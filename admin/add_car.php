<?php
require_once('../inc/auth.php');
require_once('../inc/db.php');
include('../inc/header.php');

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $stmt = $conn->prepare('INSERT INTO cars (brand, model, year, registration_number, price_per_day, fuel_type, transmission, seats, description, image, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)');
    $stmt->bind_param(
        'ssisdssisss',
        $_POST['brand'],
        $_POST['model'],
        $_POST['year'],
        $_POST['registration_number'],
        $_POST['price_per_day'],
        $_POST['fuel_type'],
        $_POST['transmission'],
        $_POST['seats'],
        $_POST['description'],
        $_POST['image'],
        $_POST['status']
    );
    $stmt->execute();
    header('Location: index.php');
    exit;
}
?>

<h1 class="h2 mb-4">Lisa uus auto</h1>
<form method="POST" class="card card-body shadow-sm">
    <div class="row">
        <div class="col-md-6 mb-3">
            <label class="form-label">Mark</label>
            <input type="text" name="brand" class="form-control" required>
        </div>
        <div class="col-md-6 mb-3">
            <label class="form-label">Mudel</label>
            <input type="text" name="model" class="form-control" required>
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Aasta</label>
            <input type="number" name="year" class="form-control" required>
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Reg. number</label>
            <input type="text" name="registration_number" class="form-control" required>
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Hind päevas</label>
            <input type="number" step="0.01" name="price_per_day" class="form-control" required>
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Kütus</label>
            <input type="text" name="fuel_type" class="form-control" required>
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Käigukast</label>
            <input type="text" name="transmission" class="form-control" required>
        </div>
        <div class="col-md-4 mb-3">
            <label class="form-label">Kohad</label>
            <input type="number" name="seats" class="form-control" required>
        </div>
        <div class="col-md-12 mb-3">
            <label class="form-label">Pildi URL</label>
            <input type="text" name="image" class="form-control" required>
        </div>
        <div class="col-md-12 mb-3">
            <label class="form-label">Kirjeldus</label>
            <textarea name="description" class="form-control" rows="4"></textarea>
        </div>
        <div class="col-md-6 mb-3">
            <label class="form-label">Staatus</label>
            <select name="status" class="form-select">
                <option value="vaba">vaba</option>
                <option value="renditud">renditud</option>
                <option value="hoolduses">hoolduses</option>
            </select>
        </div>
    </div>
    <div>
        <button type="submit" class="btn btn-success">Salvesta</button>
        <a href="index.php" class="btn btn-secondary">Tagasi</a>
    </div>
</form>

<?php include('../inc/footer.php'); ?>
