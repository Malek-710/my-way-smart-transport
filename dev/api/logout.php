<?php
// api/logout.php
require_once __DIR__ . '/../includes/config.php';
session_destroy();
header('Location: /myway-xampp/login.php');
exit;
