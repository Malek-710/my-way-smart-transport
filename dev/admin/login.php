<?php
require_once __DIR__ . '/../includes/config.php';
if (isAdmin()) { header('Location: /myway-xampp/admin/'); exit; }
$error = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    if (($_POST['password'] ?? '') === ADMIN_PASSWORD) {
        $_SESSION['is_admin'] = true;
        header('Location: /myway-xampp/admin/');
        exit;
    }
    $error = 'Mot de passe incorrect.';
}
?>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8"/><meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Connexion Admin — MYWAY</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&family=Nunito:wght@400;500;600&display=swap" rel="stylesheet"/>
  <link rel="stylesheet" href="<?= SITE_URL ?>/css/style.css"/>
</head>
<body>
<div class="container auth-page">
  <div class="auth-card">
    <div class="auth-logo" style="font-size:40px;text-align:center;margin-bottom:8px">🔐</div>
    <div class="auth-logo"><div class="logo-text">MY<span>WAY</span> Admin</div></div>
    <h2>Espace Administrateur</h2>
    <p class="auth-sub">Accès réservé aux contrôleurs et gestionnaires</p>
    <?php if ($error): ?>
      <div class="alert-banner alert-warning" style="margin-bottom:16px"><?= htmlspecialchars($error) ?></div>
    <?php endif; ?>
    <form method="POST">
      <div class="form-group mb-16">
        <label>Mot de passe administrateur</label>
        <input type="password" name="password" placeholder="Mot De Passe" autofocus required/>
      </div>
      <button type="submit" class="btn btn-primary btn-full">🔐 Accéder au dashboard</button>
    </form>
    <div class="sep"></div>
    <p style="font-size:12px;color:var(--muted);text-align:center">
      Mot de passe par défaut : <strong>MYWAY@Admin2025</strong><br>
      (À modifier dans includes/config.php)
    </p>
    <a href="/myway-xampp/" class="btn btn-outline-dark btn-sm" style="width:100%;margin-top:12px;justify-content:center">← Retour au site</a>
  </div>
</div>
</body>
</html>
