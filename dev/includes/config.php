<?php
/* ============================================================
   MYWAY — Configuration base de données
   Modifier les paramètres selon votre XAMPP
   ============================================================ */

define('DB_HOST', 'localhost');
define('DB_USER', 'root');       // Utilisateur MySQL XAMPP par défaut
define('DB_PASS', '');           // Mot de passe vide par défaut sur XAMPP
define('DB_NAME', 'myway');
define('SITE_URL', 'http://localhost/myway-xampp');
define('UPLOAD_DIR', __DIR__ . '/../uploads/student-cards/');
define('ADMIN_PASSWORD', 'ADMIN');

/* Connexion PDO */
function getDB() {
    static $pdo = null;
    if ($pdo === null) {
        try {
            $pdo = new PDO(
                "mysql:host=" . DB_HOST . ";dbname=" . DB_NAME . ";charset=utf8mb4",
                DB_USER,
                DB_PASS,
                [
                    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
                    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
                    PDO::ATTR_EMULATE_PREPARES   => false,
                ]
            );
        } catch (PDOException $e) {
            die(json_encode(['success' => false, 'message' => 'Erreur base de données : ' . $e->getMessage()]));
        }
    }
    return $pdo;
}

/* Session helper */
function getUser() {
    if (!isset($_SESSION['user_id'])) return null;
    $db = getDB();
    $st = $db->prepare("SELECT * FROM utilisateurs WHERE id = ?");
    $st->execute([$_SESSION['user_id']]);
    return $st->fetch();
}

function isAdmin() {
    return isset($_SESSION['is_admin']) && $_SESSION['is_admin'] === true;
}

function requireAdmin() {
    if (!isAdmin()) {
        header('Location: ' . SITE_URL . '/admin/login.php');
        exit;
    }
}

function requireLogin() {
    if (!isset($_SESSION['user_id'])) {
        header('Location: ' . SITE_URL . '/login.php');
        exit;
    }
}

/* Réponse JSON */
function jsonResponse($data, $code = 200) {
    http_response_code($code);
    header('Content-Type: application/json');
    echo json_encode($data, JSON_UNESCAPED_UNICODE);
    exit;
}

/* Générer un code ticket unique */
function generateTicketCode() {
    return 'TK-' . strtoupper(substr(md5(uniqid(rand(), true)), 0, 8));
}

/* Générer données QR */
function generateQRData($ticketId, $userId, $type, $expiration) {
    return base64_encode(json_encode([
        'id'  => $ticketId,
        'uid' => $userId,
        'typ' => $type,
        'exp' => $expiration,
        'sig' => hash_hmac('sha256', $ticketId . $userId, ADMIN_PASSWORD),
    ]));
}

session_start();
