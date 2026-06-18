<?php
// api/admin-user.php
require_once __DIR__ . '/../includes/config.php';
requireAdmin();
$db = getDB();
$action = $_GET['action'] ?? '';
$id = intval($_GET['id'] ?? 0);
if ($action === 'toggle') {
    $db->prepare("UPDATE utilisateurs SET actif = NOT actif WHERE id=? AND role='user'")->execute([$id]);
}
header('Location: /myway-xampp/admin/?section=users');
exit;
