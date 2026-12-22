<?php
require __DIR__ . '/baglan.php';
if ($_SERVER['REQUEST_METHOD'] === 'POST' && !empty($_SESSION['kullanici_id'])) {
    csrf_kontrol($_POST['csrf'] ?? null);
    $stmt = $pdo->prepare('INSERT INTO yorumlar (yazi_id, kullanici_id, yorum) VALUES (?, ?, ?)');
    $stmt->execute([(int)$_POST['yazi_id'], (int)$_SESSION['kullanici_id'], trim($_POST['yorum'])]);
}
header('Location: index.php'); exit;
