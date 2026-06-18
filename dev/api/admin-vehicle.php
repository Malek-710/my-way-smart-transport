<?php
// api/admin-vehicle.php
require_once __DIR__ . '/../includes/config.php';
requireAdmin();
$db = getDB();
$action = $_GET['action'] ?? $_POST['action'] ?? 'add';

if ($action === 'delete') {
    $id = intval($_GET['id'] ?? 0);
    $db->prepare("DELETE FROM vehicules WHERE id=?")->execute([$id]);
    header('Location: /myway-xampp/admin/?section=vehicles');
    exit;
}

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $num  = trim($_POST['numero'] ?? '');
    $type = $_POST['type'] ?? 'Bus';
    $cap  = intval($_POST['capacite'] ?? 80);
    $cond = trim($_POST['conducteur'] ?? '');
    $lid  = intval($_POST['ligne_id'] ?? 0) ?: null;
    $stat = $_POST['statut'] ?? 'actif';
    $db->prepare("INSERT INTO vehicules (numero, type, capacite, conducteur, ligne_id, statut) VALUES (?,?,?,?,?,?)")->execute([$num,$type,$cap,$cond,$lid,$stat]);
    header('Location: /myway-xampp/admin/?section=vehicles');
    exit;
}
