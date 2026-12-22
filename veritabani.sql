CREATE TABLE kullanicilar (
  id INT AUTO_INCREMENT PRIMARY KEY,
  ad_soyad VARCHAR(120) NOT NULL,
  eposta VARCHAR(150) NOT NULL UNIQUE,
  sifre_hash VARCHAR(255) NOT NULL
);
CREATE TABLE yazilar (
  id INT AUTO_INCREMENT PRIMARY KEY,
  kullanici_id INT NOT NULL,
  baslik VARCHAR(180) NOT NULL,
  icerik TEXT NOT NULL,
  tarih TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (kullanici_id) REFERENCES kullanicilar(id) ON DELETE CASCADE
);
CREATE TABLE yorumlar (
  id INT AUTO_INCREMENT PRIMARY KEY,
  yazi_id INT NOT NULL,
  kullanici_id INT NOT NULL,
  yorum TEXT NOT NULL,
  tarih TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (yazi_id) REFERENCES yazilar(id) ON DELETE CASCADE,
  FOREIGN KEY (kullanici_id) REFERENCES kullanicilar(id) ON DELETE CASCADE
);
INSERT INTO kullanicilar (ad_soyad, eposta, sifre_hash) VALUES
('Arda Kaçmaz','arda@ornek.local','$2y$10$ornekHashPlaceholder1111111111111111111111111111111111'),
('Sinan Timur','sinan@ornek.local','$2y$10$ornekHashPlaceholder2222222222222222222222222222222222');
INSERT INTO yazilar (kullanici_id, baslik, icerik) VALUES
(1,'PHP PDO ile Güvenli Sorgular','Prepared statement kullanarak SQL enjeksiyonu tamamen önlenir.'),
(1,'XSS Saldırılarına Karşı e() Fonksiyonu','Kullanıcıdan gelen her çıktı htmlspecialchars ile temizlenmelidir.'),
(2,'Oturum Tabanlı Sepet Mimarisi','Mahalle manavı projesinde sepet $_SESSION içinde tutulur.');
INSERT INTO yorumlar (yazi_id, kullanici_id, yorum) VALUES
(1,2,'Çok anlaşılır bir özet olmuş, elinize sağlık.'),
(2,1,'Form girdilerinde UTF-8 ve ENT_QUOTES mutlaka belirtilmeli.'),
(3,1,'500 TL altı teslimat kuralı sunucu tarafında da doğrulanmalı.');
