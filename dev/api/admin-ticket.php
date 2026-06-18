<?php
// api/admin-ticket.php
require_once __DIR__ . '/../includes/config.php';
requireAdmin();
$db = getDB();
if ($_POST['action'] === 'mark_used') {
    $id = intval($_POST['id'] ?? 0);
    $db->prepare("UPDATE tickets SET statut='utilise' WHERE id=?")->execute([$id]);
}
header('Location: /myway-xampp/admin/?section=tickets');
exit;
