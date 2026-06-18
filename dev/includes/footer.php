<?php /* includes/footer.php */ ?>
<footer>
  <div class="container">
    <div class="footer-grid">
      <div>
        <div class="footer-brand">MY<span>WAY</span></div>
        <p class="footer-desc">La plateforme de transport public de référence en Tunisie. Bus, Métro, TGM — partout, simplement.</p>
      </div>
      <div class="footer-col">
        <h4>Services</h4>
        <a href="<?= SITE_URL ?>/tickets.php">Acheter un ticket</a>
        <a href="<?= SITE_URL ?>/abonnements.php">Abonnements</a>
        <a href="<?= SITE_URL ?>/tracking.php">Suivi en direct</a>
        <a href="<?= SITE_URL ?>/abonnements.php#etudiant">Tarif étudiant</a>
      </div>
      <div class="footer-col">
        <h4>Lignes</h4>
        <a href="#">Bus — 89 lignes</a>
        <a href="#">Métro — 6 lignes</a>
        <a href="#">TGM</a>
        <a href="#">Horaires</a>
      </div>
      <div class="footer-col">
        <h4>Contact</h4>
        <a href="tel:+21671000000">📞 71 000 000</a>
        <a href="mailto:contact@myway.tn">✉️ contact@myway.tn</a>
        <a href="#">📍 Tunis, Tunisie</a>
      </div>
    </div>
    <div class="footer-bottom">
      <span>© <?= date('Y') ?> MYWAY — Tous droits réservés</span>
      <span>🇹🇳 Fait en Tunisie avec ❤️</span>
      <a href="<?= SITE_URL ?>/admin/login.php" class="footer-admin-btn">⚙️ Admin</a>
    </div>
  </div>
</footer>
