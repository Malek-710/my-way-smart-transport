<?php /* includes/navbar.php */ ?>
<nav class="navbar">
  <div class="container" style="display:flex;align-items:center;justify-content:space-between;padding-top:14px;padding-bottom:14px">
    <a href="<?= SITE_URL ?>/" class="nav-brand">MY<span>WAY</span></a>
    <div class="nav-links">
      <a href="<?= SITE_URL ?>/" class="<?= basename($_SERVER['PHP_SELF']) === 'index.php' && dirname($_SERVER['PHP_SELF']) !== '/myway-xampp/admin' ? 'active' : '' ?>">🏠 Accueil</a>
      <a href="<?= SITE_URL ?>/tickets.php" class="<?= basename($_SERVER['PHP_SELF']) === 'tickets.php' ? 'active' : '' ?>">🎟️ Tickets</a>
      <a href="<?= SITE_URL ?>/abonnements.php" class="<?= basename($_SERVER['PHP_SELF']) === 'abonnements.php' ? 'active' : '' ?>">📋 Abonnements</a>
      <a href="<?= SITE_URL ?>/tracking.php" class="<?= basename($_SERVER['PHP_SELF']) === 'tracking.php' ? 'active' : '' ?>">📍 Suivi en direct</a>
      <?php if (!empty($user)): ?>
      <a href="<?= SITE_URL ?>/profile.php" class="<?= basename($_SERVER['PHP_SELF']) === 'profile.php' ? 'active' : '' ?>">👤 Mon espace</a>
      <?php endif; ?>
    </div>
    <div class="nav-actions">
      <?php if (!empty($user)): ?>
        <span style="color:rgba(255,255,255,0.85);font-size:13px;margin-right:8px">👋 <?= htmlspecialchars($user['nom']) ?></span>
        <a href="<?= SITE_URL ?>/api/logout.php" class="btn btn-outline btn-sm">Déconnexion</a>
      <?php else: ?>
        <a href="<?= SITE_URL ?>/login.php" class="btn btn-outline btn-sm">Connexion</a>
        <a href="<?= SITE_URL ?>/register.php" class="btn btn-outline btn-sm">S'inscrire</a>
      <?php endif; ?>
      <a href="<?= SITE_URL ?>/admin/login.php" class="btn btn-primary btn-sm">⚙️ Admin</a>
    </div>
  </div>
</nav>
