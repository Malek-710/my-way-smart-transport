<?php
require_once __DIR__ . '/../includes/config.php';
requireLogin();
$db = getDB();
$user = getUser();
$nom = trim($_POST['nom'] ?? '');
$tel = trim($_POST['telephone'] ?? '');
$pass = $_POST['password'] ?? '';
if ($nom) {
    if ($pass && strlen($pass) >= 6) {
        $hash = password_hash($pass, PASSWORD_DEFAULT);
        $db->prepare("UPDATE utilisateurs SET nom=?, telephone=?, mot_de_passe=? WHERE id=?")->execute([$nom,$tel,$hash,$user['id']]);
    } else {
        $db->prepare("UPDATE utilisateurs SET nom=?, telephone=? WHERE id=?")->execute([$nom,$tel,$user['id']]);
    }
}
header('Location: /myway-xampp/profile.php');
exit;
