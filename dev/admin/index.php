<?php
require_once __DIR__ . '/../includes/config.php';
if (!isAdmin()) { header('Location: /myway-xampp/admin/login.php'); exit; }
$db = getDB();

$stats = [
    'tickets_today'      => $db->query("SELECT COUNT(*) FROM tickets WHERE DATE(date_achat)=CURDATE()")->fetchColumn(),
    'revenus_today'      => $db->query("SELECT COALESCE(SUM(prix_paye),0) FROM tickets WHERE DATE(date_achat)=CURDATE()")->fetchColumn(),
    'revenus_month'      => $db->query("SELECT COALESCE(SUM(prix_paye),0) FROM tickets WHERE MONTH(date_achat)=MONTH(NOW()) AND YEAR(date_achat)=YEAR(NOW())")->fetchColumn(),
    'users'              => $db->query("SELECT COUNT(*) FROM utilisateurs WHERE role='user'")->fetchColumn(),
    'vehicules'          => $db->query("SELECT COUNT(*) FROM vehicules WHERE statut='actif'")->fetchColumn(),
    'students_wait'      => $db->query("SELECT COUNT(*) FROM utilisateurs WHERE statut_etudiant='en_attente'")->fetchColumn(),
    'tickets_valid'      => $db->query("SELECT COUNT(*) FROM tickets WHERE statut='valide'")->fetchColumn(),
    'users_today'        => $db->query("SELECT COUNT(*) FROM utilisateurs WHERE DATE(cree_le)=CURDATE() AND role='user'")->fetchColumn(),
    'abonnements_actifs' => $db->query("SELECT COUNT(*) FROM abonnements WHERE statut='actif'")->fetchColumn(),
];
$section = $_GET['section'] ?? 'stats';
?>
<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <?php if (in_array($section,['stats','users','tickets'])): ?><meta http-equiv="refresh" content="60"/><?php endif; ?>
  <title>Admin — MYWAY</title>
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&family=Nunito:wght@400;500;600&display=swap" rel="stylesheet"/>
  <link rel="stylesheet" href="<?= SITE_URL ?>/css/style.css"/>
</head>
<body>
<nav class="navbar">
  <div class="container" style="display:flex;align-items:center;justify-content:space-between;padding-top:14px;padding-bottom:14px">
    <span class="nav-brand">MY<span>WAY</span> Admin</span>
    <div style="display:flex;gap:8px;align-items:center">
      <span style="font-size:12px;color:rgba(255,255,255,0.5)">LIVE <?= date('H:i') ?></span>
      <a href="/myway-xampp/" class="btn btn-outline btn-sm">Retour au site</a>
      <a href="/myway-xampp/api/logout.php" class="btn btn-primary btn-sm">Deconnexion</a>
    </div>
  </div>
</nav>
<div class="container admin-dash">
  <div class="admin-header">
    <h2>Dashboard Administrateur</h2>
    <div style="display:flex;gap:8px;flex-wrap:wrap">
      <?php if ($stats['students_wait'] > 0): ?>
      <a href="?section=students" class="badge badge-yellow" style="font-size:13px;padding:6px 14px">
        <?= $stats['students_wait'] ?> carte(s) en attente
      </a>
      <?php endif; ?>
      <?php if ($stats['users_today'] > 0): ?>
      <span class="badge badge-green" style="font-size:13px;padding:6px 14px">
        +<?= $stats['users_today'] ?> nouveau(x) compte(s)
      </span>
      <?php endif; ?>
    </div>
  </div>
  <div class="admin-layout">
    <div class="admin-sidebar">
      <div class="sidebar-title">Navigation</div>
      <?php
      $items = [
        'stats'       => ['Statistiques'],
        'users'       => ['Utilisateurs'],
        'tickets'     => ['Tickets'],
        'abonnements' => ['Abonnements'],
        'students'    => ['Etudiants'],
        'vehicles'    => ['Vehicules'],
        'lines'       => ['Lignes'],
        'tracking'    => ['Tracking'],
      ];
      $icons = ['stats'=>'chart','users'=>'users','tickets'=>'ticket','abonnements'=>'calendar-check','students'=>'school','vehicles'=>'bus','lines'=>'route','tracking'=>'map-pin'];
      foreach ($items as $key => [$label]):
      ?>
      <a href="?section=<?= $key ?>" class="sidebar-item <?= $section===$key?'active':'' ?>">
        <?= $label ?>
        <?php if ($key==='students' && $stats['students_wait']>0): ?>
          <span class="badge badge-yellow" style="margin-left:auto;font-size:10px"><?= $stats['students_wait'] ?></span>
        <?php endif; ?>
        <?php if ($key==='users' && $stats['users_today']>0): ?>
          <span class="badge badge-green" style="margin-left:auto;font-size:10px">+<?= $stats['users_today'] ?></span>
        <?php endif; ?>
      </a>
      <?php endforeach; ?>
    </div>
    <div class="admin-content">
    <?php switch($section):

    /* ===== STATS ===== */
    case 'stats': ?>
    <div class="card card-padded">
      <h3 class="form-section-title">Statistiques et Revenus</h3>
      <div class="rev-grid" style="grid-template-columns:repeat(4,1fr)">
        <div class="rev-card"><div class="rev-num"><?= $stats['tickets_today'] ?></div><div class="rev-label">Tickets aujourd'hui</div></div>
        <div class="rev-card"><div class="rev-num"><?= number_format($stats['revenus_today'],3) ?> DT</div><div class="rev-label">Revenus aujourd'hui</div></div>
        <div class="rev-card"><div class="rev-num"><?= number_format($stats['revenus_month'],3) ?> DT</div><div class="rev-label">Revenus ce mois</div></div>
        <div class="rev-card"><div class="rev-num"><?= $stats['users'] ?></div><div class="rev-label">Utilisateurs inscrits</div></div>
      </div>
      <div style="display:grid;grid-template-columns:repeat(4,1fr);gap:14px;margin-top:14px">
        <div class="rev-card"><div class="rev-num"><?= $stats['tickets_valid'] ?></div><div class="rev-label">Tickets valides</div></div>
        <div class="rev-card"><div class="rev-num"><?= $stats['abonnements_actifs'] ?></div><div class="rev-label">Abonnements actifs</div></div>
        <div class="rev-card"><div class="rev-num"><?= $stats['vehicules'] ?></div><div class="rev-label">Vehicules actifs</div></div>
        <div class="rev-card" style="background:var(--success-bg)"><div class="rev-num" style="color:var(--success)">+<?= $stats['users_today'] ?></div><div class="rev-label">Nouveaux comptes</div></div>
      </div>
      <?php
      $top = $db->query("SELECT l.nom, COUNT(t.id) as nb FROM tickets t JOIN lignes l ON t.ligne_id=l.id GROUP BY l.id ORDER BY nb DESC LIMIT 5")->fetchAll();
      if ($top): $max = max(array_column($top,'nb')) ?: 1; ?>
      <h4 style="font-size:14px;font-weight:700;margin:20px 0 12px;color:var(--blue)">Lignes les plus utilisees</h4>
      <div class="bar-chart">
        <?php foreach ($top as $l): $pct=round($l['nb']/$max*100); ?>
        <div class="bar-row">
          <span class="bar-label"><?= htmlspecialchars(substr($l['nom'],0,14)) ?></span>
          <div class="bar-track"><div class="bar-fill" style="width:<?= $pct ?>%"><?= $l['nb'] ?></div></div>
        </div>
        <?php endforeach; ?>
      </div>
      <?php endif; ?>
      <?php $recent=$db->query("SELECT t.code,t.type,t.prix_paye,t.date_achat,u.nom as user_nom FROM tickets t JOIN utilisateurs u ON t.utilisateur_id=u.id ORDER BY t.date_achat DESC LIMIT 5")->fetchAll(); if($recent): ?>
      <h4 style="font-size:14px;font-weight:700;margin:20px 0 12px;color:var(--blue)">Dernieres transactions</h4>
      <table class="data-table">
        <thead><tr><th>Code</th><th>Voyageur</th><th>Type</th><th>Prix</th><th>Date</th></tr></thead>
        <tbody>
          <?php foreach($recent as $r): ?>
          <tr><td><strong><?= htmlspecialchars($r['code']) ?></strong></td><td><?= htmlspecialchars($r['user_nom']) ?></td><td><?= $r['type'] ?></td><td><?= number_format($r['prix_paye'],3) ?> DT</td><td style="font-size:12px;color:var(--muted)"><?= date('d/m/Y H:i',strtotime($r['date_achat'])) ?></td></tr>
          <?php endforeach; ?>
        </tbody>
      </table>
      <?php endif; ?>
    </div>
    <?php break;

    /* ===== UTILISATEURS ===== */
    case 'users':
    $search = trim($_GET['q'] ?? '');
    $filter_actif = $_GET['fa'] ?? '';
    $sql = "SELECT u.*, COUNT(DISTINCT t.id) as nb_tickets, COUNT(DISTINCT a.id) as nb_abonnements, MAX(t.date_achat) as dernier_achat FROM utilisateurs u LEFT JOIN tickets t ON t.utilisateur_id=u.id LEFT JOIN abonnements a ON a.utilisateur_id=u.id WHERE u.role='user'";
    if ($search) { $s=$db->quote('%'.$search.'%'); $sql.=" AND (u.nom LIKE $s OR u.email LIKE $s OR u.telephone LIKE $s)"; }
    if ($filter_actif !== '') { $sql.=" AND u.actif=".(int)$filter_actif; }
    $sql.=" GROUP BY u.id ORDER BY u.cree_le DESC";
    $users_list = $db->query($sql)->fetchAll();
    ?>
    <div class="card card-padded">
      <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:16px;flex-wrap:wrap;gap:10px">
        <h3 class="form-section-title" style="margin-bottom:0">Utilisateurs <span class="badge badge-blue" style="font-size:12px"><?= count($users_list) ?></span></h3>
        <form method="GET" style="display:flex;gap:8px;flex-wrap:wrap">
          <input type="hidden" name="section" value="users"/>
          <input type="text" name="q" value="<?= htmlspecialchars($search) ?>" placeholder="Nom, email, tel..." style="background:var(--light);border:1px solid var(--border);border-radius:8px;padding:7px 12px;font-size:13px;outline:none;width:180px"/>
          <select name="fa" style="background:var(--light);border:1px solid var(--border);border-radius:8px;padding:7px 12px;font-size:13px;outline:none">
            <option value="">Tous</option>
            <option value="1" <?= $filter_actif==='1'?'selected':'' ?>>Actifs</option>
            <option value="0" <?= $filter_actif==='0'?'selected':'' ?>>Bloques</option>
          </select>
          <button type="submit" class="btn btn-outline-dark btn-sm">Filtrer</button>
          <a href="?section=users" class="btn btn-outline-dark btn-sm">Reset</a>
        </form>
      </div>
      <div class="table-wrap">
        <table class="data-table">
          <thead><tr><th>Nom</th><th>Email</th><th>Tel</th><th>Etudiant</th><th>Tickets</th><th>Abonnements</th><th>Dernier achat</th><th>Inscrit le</th><th>Compte</th><th>Action</th></tr></thead>
          <tbody>
            <?php if(empty($users_list)): ?>
            <tr><td colspan="10" style="text-align:center;color:var(--muted);padding:20px">Aucun utilisateur.</td></tr>
            <?php else: foreach($users_list as $u): ?>
            <tr <?= $u['cree_le']>=date('Y-m-d')?'style="background:rgba(39,80,10,0.04)"':'' ?>>
              <td><strong><?= htmlspecialchars($u['nom']) ?></strong><?php if($u['cree_le']>=date('Y-m-d')): ?> <span class="badge badge-green" style="font-size:10px">Nouveau</span><?php endif; ?></td>
              <td style="font-size:12px"><?= htmlspecialchars($u['email']) ?></td>
              <td style="font-size:12px"><?= htmlspecialchars($u['telephone']??'—') ?></td>
              <td><?php $badges=['aucun'=>'','en_attente'=>'<span class="badge badge-yellow">En attente</span>','valide'=>'<span class="badge badge-green">Verifie</span>','rejete'=>'<span class="badge badge-red">Rejete</span>']; echo $badges[$u['statut_etudiant']]??''; ?></td>
              <td style="text-align:center"><strong><?= $u['nb_tickets'] ?></strong></td>
              <td style="text-align:center"><strong><?= $u['nb_abonnements'] ?></strong></td>
              <td style="font-size:12px;color:var(--muted)"><?= $u['dernier_achat']?date('d/m/Y',strtotime($u['dernier_achat'])):'—' ?></td>
              <td style="font-size:12px"><?= date('d/m/Y',strtotime($u['cree_le'])) ?></td>
              <td><span class="<?= $u['actif']?'status-valid':'status-expired' ?>"><?= $u['actif']?'Actif':'Bloque' ?></span></td>
              <td><a href="/myway-xampp/api/admin-user.php?action=toggle&id=<?= $u['id'] ?>" class="btn btn-sm" onclick="return confirm('<?= $u['actif']?'Bloquer':'Debloquer' ?> ?')"><?= $u['actif']?'Lock':'Unlock' ?></a></td>
            </tr>
            <?php endforeach; endif; ?>
          </tbody>
        </table>
      </div>
    </div>
    <?php break;

    /* ===== TICKETS ===== */
    case 'tickets':
    $fs=$_GET['statut']??''; $ft=$_GET['type_t']??''; $sq=trim($_GET['q']??'');
    $w="WHERE 1=1";
    if($fs) $w.=" AND t.statut=".$db->quote($fs);
    if($ft) $w.=" AND t.type=".$db->quote($ft);
    if($sq) { $q=$db->quote('%'.$sq.'%'); $w.=" AND (t.code LIKE $q OR u.nom LIKE $q)"; }
    $all_tickets=$db->query("SELECT t.*,u.nom as user_nom,l.nom as ligne_nom FROM tickets t JOIN utilisateurs u ON t.utilisateur_id=u.id LEFT JOIN lignes l ON t.ligne_id=l.id $w ORDER BY t.date_achat DESC LIMIT 100")->fetchAll();
    $qr_result=null;
    if($_SERVER['REQUEST_METHOD']==='POST' && isset($_POST['qr_code'])){
      $st=$db->prepare("SELECT t.*,u.nom as user_nom,l.nom as ligne_nom FROM tickets t JOIN utilisateurs u ON t.utilisateur_id=u.id LEFT JOIN lignes l ON t.ligne_id=l.id WHERE t.code=?");
      $st->execute([trim($_POST['qr_code'])]);
      $qr_result=$st->fetch();
    }
    ?>
    <div class="card card-padded">
      <h3 class="form-section-title">Tickets <span class="badge badge-blue" style="font-size:12px"><?= count($all_tickets) ?></span></h3>
      <form method="POST" style="display:flex;gap:10px;margin-bottom:16px">
        <input type="text" name="qr_code" placeholder="Scanner ou saisir un code QR (ex: TK-ABC12345)..." style="flex:1;background:var(--light);border:1px solid var(--border);border-radius:var(--radius-sm);padding:10px 14px;font-size:14px;outline:none"/>
        <button type="submit" class="btn btn-primary">Verifier</button>
      </form>
      <?php if($qr_result!==null): $ok=$qr_result&&$qr_result['statut']==='valide'; ?>
      <div style="background:<?= $ok?'var(--success-bg)':'var(--danger-bg)' ?>;border-radius:var(--radius-sm);padding:16px;margin-bottom:16px;font-size:14px;color:<?= $ok?'var(--success)':'var(--danger)' ?>">
        <?php if($qr_result): ?>
          <strong><?= $ok?'TICKET VALIDE':'TICKET '.strtoupper($qr_result['statut']) ?></strong><br>
          Code: <strong><?= htmlspecialchars($qr_result['code']) ?></strong> — <?= htmlspecialchars($qr_result['user_nom']) ?><br>
          <?= $qr_result['type'] ?> — <?= htmlspecialchars($qr_result['ligne_nom']??$qr_result['reseau']) ?> — Expire <?= date('d/m/Y H:i',strtotime($qr_result['date_expiration'])) ?>
          <?php if($ok): ?><form method="POST" action="/myway-xampp/api/admin-ticket.php" style="margin-top:10px;display:inline"><input type="hidden" name="action" value="mark_used"/><input type="hidden" name="id" value="<?= $qr_result['id'] ?>"/><button type="submit" class="btn btn-sm" style="background:var(--success);color:#fff">Marquer utilise</button></form><?php endif; ?>
        <?php else: ?>Non reconnu<?php endif; ?>
      </div>
      <?php endif; ?>
      <form method="GET" style="display:flex;gap:8px;margin-bottom:14px;flex-wrap:wrap">
        <input type="hidden" name="section" value="tickets"/>
        <input type="text" name="q" value="<?= htmlspecialchars($sq) ?>" placeholder="Code ou nom..." style="background:var(--light);border:1px solid var(--border);border-radius:8px;padding:7px 12px;font-size:13px;outline:none;width:160px"/>
        <select name="statut" style="background:var(--light);border:1px solid var(--border);border-radius:8px;padding:7px 12px;font-size:13px;outline:none">
          <option value="">Tous statuts</option>
          <option value="valide" <?= $fs==='valide'?'selected':''?>>Valides</option>
          <option value="expire" <?= $fs==='expire'?'selected':''?>>Expires</option>
          <option value="utilise" <?= $fs==='utilise'?'selected':''?>>Utilises</option>
        </select>
        <select name="type_t" style="background:var(--light);border:1px solid var(--border);border-radius:8px;padding:7px 12px;font-size:13px;outline:none">
          <option value="">Tous types</option>
          <option value="unitaire" <?= $ft==='unitaire'?'selected':''?>>Unitaire</option>
          <option value="carnet10" <?= $ft==='carnet10'?'selected':''?>>Carnet x10</option>
          <option value="mensuel" <?= $ft==='mensuel'?'selected':''?>>Mensuel</option>
          <option value="trimestriel" <?= $ft==='trimestriel'?'selected':''?>>Trimestriel</option>
          <option value="annuel" <?= $ft==='annuel'?'selected':''?>>Annuel</option>
        </select>
        <button type="submit" class="btn btn-outline-dark btn-sm">Filtrer</button>
        <a href="?section=tickets" class="btn btn-outline-dark btn-sm">Reset</a>
      </form>
      <div class="table-wrap">
        <table class="data-table">
          <thead><tr><th>Code</th><th>Voyageur</th><th>Type</th><th>Ligne</th><th>Prix</th><th>Achete le</th><th>Expire le</th><th>Statut</th></tr></thead>
          <tbody>
            <?php if(empty($all_tickets)): ?>
            <tr><td colspan="8" style="text-align:center;color:var(--muted);padding:20px">Aucun ticket.</td></tr>
            <?php else: foreach($all_tickets as $t): ?>
            <tr>
              <td><strong><?= htmlspecialchars($t['code']) ?></strong></td>
              <td><?= htmlspecialchars($t['user_nom']) ?></td>
              <td><?= ucfirst($t['type']) ?><?= $t['tarif_type']==='etudiant'?' <span class="badge badge-green" style="font-size:10px">etudiant</span>':'' ?></td>
              <td style="font-size:13px"><?= $t['ligne_nom']?htmlspecialchars($t['ligne_nom']):$t['reseau'] ?></td>
              <td><?= number_format($t['prix_paye'],3) ?> DT</td>
              <td style="font-size:12px;color:var(--muted)"><?= date('d/m/Y H:i',strtotime($t['date_achat'])) ?></td>
              <td style="font-size:12px"><?= date('d/m/Y',strtotime($t['date_expiration'])) ?></td>
              <td><span class="<?= $t['statut']==='valide'?'status-valid':($t['statut']==='expire'?'status-expired':'status-pending') ?>"><?= $t['statut']==='valide'?'Valide':($t['statut']==='expire'?'Expire':'Utilise') ?></span></td>
            </tr>
            <?php endforeach; endif; ?>
          </tbody>
        </table>
      </div>
    </div>
    <?php break;

    /* ===== ABONNEMENTS ===== */
    case 'abonnements':
    $all_ab=$db->query("SELECT a.*,u.nom as user_nom,u.email as user_email FROM abonnements a JOIN utilisateurs u ON a.utilisateur_id=u.id ORDER BY a.cree_le DESC")->fetchAll();
    ?>
    <div class="card card-padded">
      <h3 class="form-section-title">Abonnements <span class="badge badge-blue" style="font-size:12px"><?= count($all_ab) ?></span></h3>
      <div class="table-wrap">
        <table class="data-table">
          <thead><tr><th>Voyageur</th><th>Email</th><th>Type</th><th>Reseau</th><th>Prix</th><th>Tarif</th><th>Debut</th><th>Fin</th><th>Statut</th></tr></thead>
          <tbody>
            <?php if(empty($all_ab)): ?>
            <tr><td colspan="9" style="text-align:center;color:var(--muted);padding:20px">Aucun abonnement.</td></tr>
            <?php else: foreach($all_ab as $a): ?>
            <tr>
              <td><strong><?= htmlspecialchars($a['user_nom']) ?></strong></td>
              <td style="font-size:12px;color:var(--muted)"><?= htmlspecialchars($a['user_email']) ?></td>
              <td><?= ucfirst($a['type']) ?></td>
              <td><?= htmlspecialchars($a['reseau']) ?></td>
              <td><?= number_format($a['prix_paye'],3) ?> DT</td>
              <td><?= $a['tarif_type']==='etudiant'?'<span class="badge badge-green">Etudiant</span>':'<span class="badge badge-blue">Normal</span>' ?></td>
              <td style="font-size:12px"><?= date('d/m/Y',strtotime($a['date_debut'])) ?></td>
              <td style="font-size:12px"><?= date('d/m/Y',strtotime($a['date_fin'])) ?></td>
              <td><span class="<?= $a['statut']==='actif'?'status-valid':'status-expired' ?>"><?= $a['statut']==='actif'?'Actif':'Expire' ?></span></td>
            </tr>
            <?php endforeach; endif; ?>
          </tbody>
        </table>
      </div>
    </div>
    <?php break;

    /* ===== ETUDIANTS ===== */
    case 'students':
    $students=$db->query("SELECT * FROM utilisateurs WHERE statut_etudiant='en_attente' ORDER BY cree_le ASC")->fetchAll();
    $histo=$db->query("SELECT * FROM utilisateurs WHERE statut_etudiant IN ('valide','rejete') ORDER BY cree_le DESC LIMIT 20")->fetchAll();
    ?>
    <div class="card card-padded">
      <h3 class="form-section-title">Validation cartes etudiantes</h3>
      <?php if(empty($students)): ?>
      <p style="text-align:center;padding:20px;color:var(--success);font-weight:600">Aucune demande en attente.</p>
      <?php else: ?>
      <div class="table-wrap" style="margin-bottom:24px">
        <table class="data-table">
          <thead><tr><th>Etudiant</th><th>Email</th><th>Universite</th><th>Demande le</th><th>Carte</th><th>Actions</th></tr></thead>
          <tbody>
            <?php foreach($students as $s): ?>
            <tr style="background:rgba(133,79,11,0.04)">
              <td><strong><?= htmlspecialchars($s['nom']) ?></strong></td>
              <td><?= htmlspecialchars($s['email']) ?></td>
              <td><?= htmlspecialchars($s['universite']??'—') ?></td>
              <td><?= date('d/m/Y H:i',strtotime($s['cree_le'])) ?></td>
              <td><?= $s['carte_etudiant']?'<a href="/myway-xampp/uploads/student-cards/'.htmlspecialchars($s['carte_etudiant']).'" target="_blank" class="btn btn-sm">Voir carte</a>':'—' ?></td>
              <td style="display:flex;gap:6px">
                <a href="/myway-xampp/api/admin-student.php?action=validate&id=<?= $s['id'] ?>" class="btn btn-success btn-sm" onclick="return confirm('Valider ?')">Valider</a>
                <a href="/myway-xampp/api/admin-student.php?action=reject&id=<?= $s['id'] ?>" class="btn btn-danger btn-sm" onclick="return confirm('Rejeter ?')">Rejeter</a>
              </td>
            </tr>
            <?php endforeach; ?>
          </tbody>
        </table>
      </div>
      <?php endif; if($histo): ?>
      <h4 style="font-size:14px;font-weight:700;margin-bottom:12px;color:var(--blue)">Historique (20 dernieres)</h4>
      <table class="data-table">
        <thead><tr><th>Etudiant</th><th>Universite</th><th>Statut</th></tr></thead>
        <tbody>
          <?php foreach($histo as $v): ?>
          <tr><td><?= htmlspecialchars($v['nom']) ?></td><td><?= htmlspecialchars($v['universite']??'—') ?></td><td><span class="<?= $v['statut_etudiant']==='valide'?'status-valid':'status-expired' ?>"><?= $v['statut_etudiant']==='valide'?'Valide':'Rejete' ?></span></td></tr>
          <?php endforeach; ?>
        </tbody>
      </table>
      <?php endif; ?>
    </div>
    <?php break;

    /* ===== VEHICULES ===== */
    case 'vehicles':
    $vehicles=$db->query("SELECT v.*,l.nom as ligne_nom FROM vehicules v LEFT JOIN lignes l ON v.ligne_id=l.id ORDER BY v.type,v.numero")->fetchAll();
    $lignes_all=$db->query("SELECT * FROM lignes WHERE actif=1 ORDER BY type,nom")->fetchAll();
    ?>
    <div class="card card-padded">
      <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:16px">
        <h3 class="form-section-title" style="margin-bottom:0">Vehicules</h3>
        <button class="btn btn-primary btn-sm" onclick="const f=document.getElementById('av');f.style.display=f.style.display==='none'?'block':'none'">+ Ajouter</button>
      </div>
      <div id="av" style="display:none;background:var(--light);border-radius:var(--radius-sm);padding:16px;margin-bottom:16px">
        <form method="POST" action="/myway-xampp/api/admin-vehicle.php">
          <div class="form-row mb-12">
            <div class="form-group"><label>Numero *</label><input type="text" name="numero" placeholder="BUS-001" required/></div>
            <div class="form-group"><label>Type *</label><select name="type"><option>Bus</option><option>Metro</option><option>TGM</option></select></div>
          </div>
          <div class="form-row mb-12">
            <div class="form-group"><label>Capacite *</label><input type="number" name="capacite" placeholder="80" required/></div>
            <div class="form-group"><label>Conducteur</label><input type="text" name="conducteur"/></div>
          </div>
          <div class="form-row mb-12">
            <div class="form-group"><label>Ligne</label><select name="ligne_id"><option value="">-- Non affecte --</option><?php foreach($lignes_all as $l): ?><option value="<?= $l['id'] ?>"><?= htmlspecialchars($l['nom']) ?></option><?php endforeach; ?></select></div>
            <div class="form-group"><label>Statut</label><select name="statut"><option value="actif">Actif</option><option value="en_panne">En panne</option><option value="maintenance">Maintenance</option></select></div>
          </div>
          <button type="submit" class="btn btn-primary btn-sm">Enregistrer</button>
        </form>
      </div>
      <div class="table-wrap">
        <table class="data-table">
          <thead><tr><th>N°</th><th>Type</th><th>Capacite</th><th>Ligne</th><th>Conducteur</th><th>Statut</th><th>Action</th></tr></thead>
          <tbody>
            <?php foreach($vehicles as $v): ?>
            <tr><td><strong><?= htmlspecialchars($v['numero']) ?></strong></td><td><?= $v['type'] ?></td><td><?= $v['capacite'] ?> places</td><td><?= $v['ligne_nom']?htmlspecialchars($v['ligne_nom']):'<span style="color:var(--muted)">—</span>' ?></td><td><?= htmlspecialchars($v['conducteur']??'—') ?></td><td><span class="<?= $v['statut']==='actif'?'status-valid':($v['statut']==='en_panne'?'status-expired':'status-pending') ?>"><?= ucfirst($v['statut']) ?></span></td><td><a href="/myway-xampp/api/admin-vehicle.php?action=delete&id=<?= $v['id'] ?>" class="btn btn-danger btn-sm" onclick="return confirm('Supprimer ?')">Suppr.</a></td></tr>
            <?php endforeach; ?>
          </tbody>
        </table>
      </div>
    </div>
    <?php break;

    /* ===== LIGNES ===== */
    case 'lines':
    $lignes=$db->query("SELECT l.*,COUNT(v.id) as nb_v FROM lignes l LEFT JOIN vehicules v ON v.ligne_id=l.id GROUP BY l.id ORDER BY l.type,l.nom")->fetchAll();
    ?>
    <div class="card card-padded">
      <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:16px">
        <h3 class="form-section-title" style="margin-bottom:0">Lignes</h3>
        <button class="btn btn-primary btn-sm" onclick="const f=document.getElementById('al');f.style.display=f.style.display==='none'?'block':'none'">+ Nouvelle ligne</button>
      </div>
      <div id="al" style="display:none;background:var(--light);border-radius:var(--radius-sm);padding:16px;margin-bottom:16px">
        <form method="POST" action="/myway-xampp/api/admin-line.php">
          <div class="form-row mb-12">
            <div class="form-group"><label>Code *</label><input type="text" name="code" placeholder="BUS11" required/></div>
            <div class="form-group"><label>Type *</label><select name="type"><option>Bus</option><option>Metro</option><option>TGM</option></select></div>
          </div>
          <div class="form-row mb-12">
            <div class="form-group"><label>Nom complet *</label><input type="text" name="nom" placeholder="Bus 11 — Tunis Ville" required/></div>
            <div class="form-group"><label>Frequence</label><input type="text" name="frequence" placeholder="15 min"/></div>
          </div>
          <button type="submit" class="btn btn-primary btn-sm">Enregistrer</button>
        </form>
      </div>
      <div class="table-wrap">
        <table class="data-table">
          <thead><tr><th>Code</th><th>Nom</th><th>Type</th><th>Frequence</th><th>Vehicules</th><th>Statut</th><th>Actions</th></tr></thead>
          <tbody>
            <?php foreach($lignes as $l): ?>
            <tr><td><strong><?= htmlspecialchars($l['code']) ?></strong></td><td style="font-size:13px"><?= htmlspecialchars($l['nom']) ?></td><td><?= $l['type'] ?></td><td><?= htmlspecialchars($l['frequence']??'—') ?></td><td><?= $l['nb_v'] ?></td><td><span class="<?= $l['actif']?'status-valid':'status-expired' ?>"><?= $l['actif']?'Active':'Desactivee' ?></span></td><td style="display:flex;gap:4px"><a href="/myway-xampp/api/admin-line.php?action=toggle&id=<?= $l['id'] ?>" class="btn btn-sm"><?= $l['actif']?'Pause':'Start' ?></a><a href="/myway-xampp/api/admin-line.php?action=delete&id=<?= $l['id'] ?>" class="btn btn-danger btn-sm" onclick="return confirm('Supprimer ?')">Suppr.</a></td></tr>
            <?php endforeach; ?>
          </tbody>
        </table>
      </div>
    </div>
    <?php break;

    /* ===== TRACKING ===== */
    case 'tracking':
    $tr=$db->query("SELECT t.*,v.numero,v.type as v_type,l.nom as ligne_nom FROM tracking t JOIN vehicules v ON t.vehicule_id=v.id LEFT JOIN lignes l ON v.ligne_id=l.id ORDER BY t.retard_min DESC")->fetchAll();
    ?>
    <div class="card card-padded">
      <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:16px">
        <h3 class="form-section-title" style="margin-bottom:0">Tracking vehicules</h3>
        <a href="?section=tracking" class="btn btn-outline-dark btn-sm">Actualiser</a>
      </div>
      <div class="table-wrap">
        <table class="data-table">
          <thead><tr><th>Vehicule</th><th>Ligne</th><th>Latitude</th><th>Longitude</th><th>Vitesse</th><th>Retard</th><th>Capacite</th><th>Prochain arret</th><th>Mis a jour</th></tr></thead>
          <tbody>
            <?php foreach($tr as $t): ?>
            <tr <?= $t['retard_min']>0?'style="background:rgba(226,75,74,0.04)"':'' ?>><td><strong><?= htmlspecialchars($t['numero']) ?></strong> <span class="badge badge-blue"><?= $t['v_type'] ?></span></td><td style="font-size:12px"><?= $t['ligne_nom']?htmlspecialchars($t['ligne_nom']):'—' ?></td><td style="font-size:12px"><?= $t['latitude'] ?></td><td style="font-size:12px"><?= $t['longitude'] ?></td><td><?= $t['vitesse'] ?> km/h</td><td><?= $t['retard_min']>0?'<span class="status-expired">+'.$t['retard_min'].' min</span>':'<span class="status-valid">A l\'heure</span>' ?></td><td><?= $t['capacite_pct'] ?>%</td><td><?= htmlspecialchars($t['prochain_arret']) ?></td><td style="font-size:12px;color:var(--muted)"><?= date('H:i',strtotime($t['mis_a_jour'])) ?></td></tr>
            <?php endforeach; ?>
          </tbody>
        </table>
      </div>
    </div>
    <?php break; endswitch; ?>
    </div>
  </div>
</div>
<script src="<?= SITE_URL ?>/js/main.js"></script>
</body>
</html>
