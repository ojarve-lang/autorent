<?php
$conn = new mysqli("localhost", "autorent_user", "Autorent123!", "autorent");

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>
