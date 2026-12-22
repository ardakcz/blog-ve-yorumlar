<?php
require __DIR__ . '/baglan.php';
$yazilar = $pdo->query("SELECT y.*, k.ad_soyad FROM yazilar y JOIN kullanicilar k ON k.id = y.kullanici_id ORDER BY y.tarih DESC")->fetchAll();
$yorumStmt = $pdo->prepare("SELECT yr.*, k.ad_soyad FROM yorumlar yr JOIN kullanicilar k ON k.id = yr.kullanici_id WHERE yr.yazi_id = ? ORDER BY yr.tarih ASC");
?>
<!DOCTYPE html><html lang="tr"><head><meta charset="UTF-8"><title>Blog ve Yorumlar</title></head><body>
<h1>Blog Yazıları ve Yorumlar</h1>
<?php foreach ($yazilar as $y): $yorumStmt->execute([$y['id']]); $yorumlar = $yorumStmt->fetchAll(); ?>
  <article style="border:1px solid #ccc;padding:14px;margin-bottom:16px;border-radius:10px;">
    <h2><?= e($y['baslik']) ?></h2>
    <small>Yazar: <?= e($y['ad_soyad']) ?></small>
    <p><?= nl2br(e($y['icerik'])) ?></p>
    <h3>Yorumlar (<?= count($yorumlar) ?>)</h3>
    <ul>
      <?php foreach ($yorumlar as $yr): ?>
        <li><strong><?= e($yr['ad_soyad']) ?>:</strong> <?= e($yr['yorum']) ?></li>
      <?php endforeach; ?>
    </ul>
    <form action="yorum-ekle.php" method="POST">
      <input type="hidden" name="csrf" value="<?= e(csrf_token()) ?>">
      <input type="hidden" name="yazi_id" value="<?= (int)$y['id'] ?>">
      <input name="yorum" required placeholder="Yorum yazın...">
      <button type="submit">Yorum Ekle</button>
    </form>
  </article>
<?php endforeach; ?>
</body></html>
