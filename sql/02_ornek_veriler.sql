USE AkilliKargoDolabiDB;
GO

-- 1. FİRMA VERİLERİ (kd_Firmalar)
INSERT INTO kd_Firmalar (firma_adi, telefon) VALUES
('Aras Kargo', '08502222727'),
('Trendyol Express', '08502585800'),
('Yurtiçi Kargo', '08502220606'),
('MNG Kargo', '08502220600');
GO

-- 2. DOLAP VERİLERİ (kd_Dolaplar)
INSERT INTO kd_Dolaplar (dolap_adi, ilce, adres_detay) VALUES
('SAÜ Kampüs Çarşı Akıllı Dolap', 'Serdivan', 'Esentepe Kampüsü Öğrenci Çarşısı Yanı No:12'),
('Serdivan AVM Giriş Akıllı Dolap', 'Serdivan', 'Kemalpaşa Mah. Üniversite Cad. No:112 AVM Ana Giriş'),
('Arifiye Gar Akıllı Dolap', 'Arifiye', 'Arifiye YHT Gar Binası Yanı Açık Otopark Alanı'),
('Adapazarı Meydan Akıllı Dolap', 'Adapazarı', 'Demokrasi Meydanı Kent Park Çıkışı');
GO


 


-- 3. MÜŞTERİ VERİLERİ (kd_Musteriler)
INSERT INTO kd_Musteriler (ad, soyad, telefon, eposta) VALUES
('Emirhan', 'Tutuk', '05321112233', 'emirhan.tutuk@gmail.com'),
('Ahmet', 'Yılmaz', '05422223344', 'ahmet.yilmaz@gmail.com'),
('Ayşe', 'Kaya', '05553334455', 'ayse.kaya@hotmail.com'),
('Mehmet', 'Demir', '05054445566', 'mehmet.demir@outlook.com'),
('Zeynep', 'Şahin', '05335556677', 'zeynep.sahin@gmail.com');
GO

-- 4. TEMSİLCİ VERİLERİ (kd_Temsilciler)
INSERT INTO kd_Temsilciler (ad, soyad, eposta, telefon, departman) VALUES
('Selin', 'Aydın', 'selin.aydin@kargodolap.com', '02123330101', 'Müşteri İlişkileri'),
('Caner', 'Öztürk', 'caner.ozturk@kargodolap.com', '02123330102', 'Saha Operasyon Destek'),
('Büşra', 'Yıldız', 'busra.yildiz@kargodolap.com', '02123330103', 'Şikayet Yönetimi');
GO

 -- 5. KURYE VERİLERİ (kd_Kuryeler)
INSERT INTO kd_Kuryeler (firma_id, ad, soyad, telefon) VALUES
(1, 'Murat', 'Tekin', '05441110011'), 
(2, 'Burak', 'Şen', '05542220022'),
(3, 'Ali', 'Can', '05063330033'), 
(2, 'Deniz', 'Arslan', '05374440044'); 
GO

 -- 6. BÖLME VERİLERİ (kd_Bolmeler)
INSERT INTO kd_Bolmeler (dolap_id, bolme_no, boyut, durum) VALUES
(1, 1, 'KÜÇÜK', 'DOLU'),
(1, 2, 'ORTA', 'BOŞ'),
(1, 3, 'BÜYÜK', 'BOŞ'),
(1, 4, 'ORTA', 'ARIZALI'),
(2, 1, 'KÜÇÜK', 'BOŞ'),
(2, 2, 'ORTA', 'DOLU'),
(2, 3, 'BÜYÜK', 'BOŞ'),
(3, 1, 'ORTA', 'DOLU'),
(4, 1, 'KÜÇÜK', 'BOŞ'),
(4, 2, 'ORTA', 'BOŞ');

GO

-- 7. TESLİMAT VERİLERİ (kd_Teslimatlar)
INSERT INTO kd_Teslimatlar (takip_no, musteri_id, kurye_id, bolme_id, paket_boyutu, alim_kodu,
    teslimat_turu, birakma_tarihi, son_teslim_tarihi, teslim_tarihi, durum) VALUES
('TR100987654', 1, 2, 1, 'KÜÇÜK', '482910', 'GÖNDERİ', '2026-11-23 09:30:00', '2026-11-26 09:30:00', NULL, 'BEKLİYOR'),
('AR200876543', 2, 1, 3, 'BÜYÜK', '918234', 'GÖNDERİ', '2026-11-20 14:15:00', '2026-11-23 14:15:00', '2026-11-22 18:45:00', 'TESLİM_EDİLDİ'),
('YK300765432', 3, 3, 8, 'ORTA', '102938', 'GÖNDERİ', '2026-11-18 11:00:00', '2026-11-21 11:00:00', NULL, 'SÜRESİ_DOLDU'),
('TR100654321', 4, 4, 6, 'KÜÇÜK', '554433', 'GÖNDERİ', '2026-11-24 08:00:00', '2026-11-27 08:00:00', NULL, 'BEKLİYOR'),
('AR200543210', 1, 1, 2, 'ORTA', '778899', 'İADE', '2026-11-15 16:20:00', '2026-11-18 16:20:00', '2026-11-16 10:10:00', 'İADE_EDİLDİ');
GO

-- 8. DESTEK TALEBİ VERİLERİ (kd_DestekTalepleri)
INSERT INTO kd_DestekTalepleri (musteri_id, teslimat_id, temsilci_id, konu, aciklama, durum, olusturma_tarihi) VALUES
(1, 1, 1, 'Kapak Açılmadı', 'Alım kodunu doğru girmeme rağmen 1 nolu bölme kapağı açılmadı.', 'İŞLEMDE', '2026-11-23 10:15:00'),
(3, 3, 2, 'Süre Uzatma Talebi', 'Hastalık sebebiyle kargomu zamanında alamadım, iade edilmemesini rica ediyorum.', 'ÇÖZÜLDÜ', '2026-11-21 15:30:00'),
(5, NULL, 3, 'Yeni Dolap Talebi', 'Kampüs Spor Bilimleri Fakültesi önüne de akıllı dolap eklenebilir mi?', 'AÇIK', '2026-11-24 11:00:00');
GO
