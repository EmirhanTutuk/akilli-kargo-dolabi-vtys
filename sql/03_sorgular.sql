SELECT 
    kd_Teslimatlar.takip_no,
    kd_Musteriler.ad + ' ' + kd_Musteriler.soyad AS musteri_adi,
    kd_Musteriler.telefon AS musteri_telefon,
    kd_Firmalar.firma_adi,
    kd_Dolaplar.dolap_adi,
    kd_Bolmeler.bolme_no,
    kd_Teslimatlar.alim_kodu,
    kd_Teslimatlar.son_teslim_tarihi
FROM kd_Teslimatlar
INNER JOIN kd_Musteriler ON kd_Teslimatlar.musteri_id = kd_Musteriler.musteri_id
INNER JOIN kd_Kuryeler ON kd_Teslimatlar.kurye_id = kd_Kuryeler.kurye_id
INNER JOIN kd_Firmalar ON kd_Kuryeler.firma_id = kd_Firmalar.firma_id
INNER JOIN kd_Bolmeler ON kd_Teslimatlar.bolme_id = kd_Bolmeler.bolme_id
INNER JOIN kd_Dolaplar ON kd_Bolmeler.dolap_id = kd_Dolaplar.dolap_id
WHERE kd_Teslimatlar.durum = 'BEKLİYOR';

SELECT
    kd_Dolaplar.dolap_adi,
    kd_Bolmeler.durum,
    COUNT(kd_Bolmeler.bolme_id) AS bolme_sayisi
FROM kd_Dolaplar
INNER JOIN kd_Bolmeler ON kd_Dolaplar.dolap_id = kd_Bolmeler.dolap_id
GROUP BY kd_Dolaplar.dolap_id, kd_Dolaplar.dolap_adi, kd_Bolmeler.durum;

SELECT 
    kd_Musteriler.musteri_id,
    kd_Musteriler.ad,
    kd_Musteriler.soyad,
    kd_Musteriler.eposta,
    kd_Musteriler.telefon
FROM kd_Musteriler
LEFT JOIN kd_DestekTalepleri ON kd_Musteriler.musteri_id = kd_DestekTalepleri.musteri_id
WHERE kd_DestekTalepleri.talep_id IS NULL;

SELECT 
    kd_Musteriler.ad + ' ' + kd_Musteriler.soyad AS musteri_adi,
    kd_Musteriler.eposta,
    COUNT(kd_Teslimatlar.teslimat_id) AS toplam_islem_sayisi
FROM kd_Musteriler
INNER JOIN kd_Teslimatlar ON kd_Musteriler.musteri_id = kd_Teslimatlar.musteri_id
GROUP BY kd_Musteriler.musteri_id, kd_Musteriler.ad, kd_Musteriler.soyad, kd_Musteriler.eposta
HAVING COUNT(kd_Teslimatlar.teslimat_id) > 1;

SELECT
    kd_Kuryeler.ad + ' ' + kd_Kuryeler.soyad AS kurye_adi,
    kd_Firmalar.firma_adi,
    COUNT(kd_Teslimatlar.teslimat_id) AS toplam_teslimat
FROM kd_Kuryeler
INNER JOIN kd_Firmalar ON kd_Kuryeler.firma_id = kd_Firmalar.firma_id
INNER JOIN kd_Teslimatlar ON kd_Kuryeler.kurye_id = kd_Teslimatlar.kurye_id
GROUP BY kd_Kuryeler.kurye_id, kd_Kuryeler.ad, kd_Kuryeler.soyad, kd_Firmalar.firma_adi;

SELECT
    kd_Teslimatlar.takip_no,
    kd_Musteriler.ad + ' ' + kd_Musteriler.soyad AS musteri_adi,
    kd_Musteriler.telefon,
    kd_Dolaplar.dolap_adi,
    kd_Bolmeler.bolme_no,
    kd_Teslimatlar.birakma_tarihi,
    kd_Teslimatlar.son_teslim_tarihi
FROM kd_Teslimatlar
INNER JOIN kd_Musteriler ON kd_Teslimatlar.musteri_id = kd_Musteriler.musteri_id
INNER JOIN kd_Bolmeler ON kd_Teslimatlar.bolme_id = kd_Bolmeler.bolme_id
INNER JOIN kd_Dolaplar ON kd_Bolmeler.dolap_id = kd_Dolaplar.dolap_id
WHERE kd_Teslimatlar.durum = 'SÜRESİ_DOLDU';

SELECT kd_Temsilciler.ad + ' ' + kd_Temsilciler.soyad AS temsilci_adi, kd_Temsilciler.departman, 
kd_Musteriler.ad + ' ' + kd_Musteriler.soyad AS musteri_adi, 
kd_DestekTalepleri.konu, 
kd_DestekTalepleri.aciklama, 
kd_DestekTalepleri.olusturma_tarihi 
FROM kd_DestekTalepleri 
INNER JOIN kd_Temsilciler ON kd_DestekTalepleri.temsilci_id =kd_Temsilciler.temsilci_id 
INNER JOIN kd_Musteriler ON kd_DestekTalepleri.musteri_id = kd_Musteriler.musteri_id 
WHERE kd_DestekTalepleri.durum = 'ÇÖZÜLDÜ';

SELECT
    dolap_id,
    dolap_adi,
    ilce,
    adres_detay
FROM kd_Dolaplar
WHERE dolap_id IN (
    SELECT dolap_id
    FROM kd_Bolmeler
    WHERE durum = 'ARIZALI'
);

SELECT
    kd_Firmalar.firma_adi,
    kd_Teslimatlar.teslimat_turu,
    COUNT(kd_Teslimatlar.teslimat_id) AS islem_sayisi
FROM kd_Firmalar
INNER JOIN kd_Kuryeler ON kd_Firmalar.firma_id = kd_Kuryeler.firma_id
INNER JOIN kd_Teslimatlar ON kd_Kuryeler.kurye_id = kd_Teslimatlar.kurye_id
GROUP BY kd_Firmalar.firma_adi, kd_Teslimatlar.teslimat_turu;

SELECT
    bolme_id,
    dolap_id,
    bolme_no,
    boyut
FROM kd_Bolmeler
WHERE durum = 'BOŞ'
  AND boyut IN ('ORTA', 'BÜYÜK');
