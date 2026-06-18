<?php
// api/admin-student.php
require_once __DIR__ . '/../includes/config.php';
requireAdmin();
$db = getDB();
$action = $_GET['action'] ?? '';
$id = intval($_GET['id'] ?? 0);
if ($action === 'validate') {
    $db->prepare("UPDATE utilisateurs SET statut_etudiant='valide' WHERE id=?")->execute([$id]);
} elseif ($action === 'reject') {
    $db->prepare("UPDATE utilisateurs SET statut_etudiant='rejete' WHERE id=?")->execute([$id]);
}
header('Location: /myway-xampp/admin/?section=students');
exit;
