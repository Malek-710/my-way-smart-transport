<?php
require_once __DIR__ . '/../includes/config.php';
requireAdmin();
$db = getDB();
$action = $_GET['action'] ?? 'add';

if ($action === 'toggle') {
    $id = intval($_GET['id'] ?? 0);
    $db->prepare("UPDATE lignes SET actif = NOT actif WHERE id=?")->execute([$id]);
} elseif ($action === 'delete') {
    $id = intval($_GET['id'] ?? 0);
    $db->prepare("DELETE FROM lignes WHERE id=?")->execute([$id]);
} elseif ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $code = trim($_POST['code'] ?? '');
    $nom  = trim($_POST['nom'] ?? '');
    $type = $_POST['type'] ?? 'Bus';
    $freq = trim($_POST['frequence'] ?? '');
    $db->prepare("INSERT INTO lignes (code, nom, type, frequence) VALUES (?,?,?,?)")->execute([$code,$nom,$type,$freq]);
}

header('Location: /myway-xampp/admin/?section=lines');
exit;
