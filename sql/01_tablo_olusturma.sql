  -- 1. Veritabanının Oluşturulması
CREATE DATABASE AkilliKargoDolabiDB COLLATE Turkish_CI_AS;
GO

 -- 2. Oluşturulan Veritabanının Kullanıma Açılması
USE AkilliKargoDolabiDB;
GO
-- 1. FİRMA TABLOSU (kd_Firmalar)
CREATE TABLE kd_Firmalar (
    firma_id INT IDENTITY(1,1) NOT NULL,
    firma_adi VARCHAR(100) NOT NULL,
    telefon VARCHAR(15) NOT NULL,
    CONSTRAINT PK_kd_Firmalar PRIMARY KEY (firma_id)
);
GO
-- 2. DOLAP TABLOSU (kd_Dolaplar)
CREATE TABLE kd_Dolaplar (
    dolap_id INT IDENTITY(1,1) NOT NULL,
    dolap_adi VARCHAR(100) NOT NULL,
    ilce VARCHAR(50) NOT NULL,
    adres_detay VARCHAR(255) NOT NULL,
    CONSTRAINT PK_kd_Dolaplar PRIMARY KEY (dolap_id)
);
GO
 --  3. MÜŞTERİ TABLOSU (kd_Musteriler)
  CREATE TABLE kd_Musteriler (
    musteri_id INT IDENTITY(1,1) NOT NULL,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    telefon VARCHAR(15) NOT NULL,
    eposta VARCHAR(100) NULL,
    CONSTRAINT PK_kd_Musteriler PRIMARY KEY (musteri_id)
);
GO
 -- 4. TEMSİLCİ TABLOSU (kd_Temsilciler)
CREATE TABLE kd_Temsilciler (
    temsilci_id INT IDENTITY(1,1) NOT NULL,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    eposta VARCHAR(100) NOT NULL,
    telefon VARCHAR(15) NOT NULL,
    departman VARCHAR(50) NOT NULL,
    CONSTRAINT PK_kd_Temsilciler PRIMARY KEY (temsilci_id)
);
GO
   -- 5. KURYE TABLOSU (kd_Kuryeler)
CREATE TABLE kd_Kuryeler (
    kurye_id INT IDENTITY(1,1) NOT NULL,
    firma_id INT NOT NULL,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    telefon VARCHAR(15) NOT NULL,
    CONSTRAINT PK_kd_Kuryeler PRIMARY KEY (kurye_id),
    CONSTRAINT FK_kd_Kuryeler_Firmalar FOREIGN KEY (firma_id) 
        REFERENCES kd_Firmalar(firma_id)
);
GO
  -- 6. BÖLME TABLOSU (kd_Bolmeler)
CREATE TABLE kd_Bolmeler (
    bolme_id INT IDENTITY(1,1) NOT NULL,
    dolap_id INT NOT NULL,
    bolme_no INT NOT NULL,
    boyut VARCHAR(20) NOT NULL,
    durum VARCHAR(20) NOT NULL,
    CONSTRAINT PK_kd_Bolmeler PRIMARY KEY (bolme_id),
    CONSTRAINT FK_kd_Bolmeler_Dolaplar FOREIGN KEY (dolap_id) 
        REFERENCES kd_Dolaplar(dolap_id),
    CONSTRAINT UQ_Bolme_Dolap_No UNIQUE (dolap_id, bolme_no),
    CONSTRAINT CHK_Bolme_Boyut CHECK (boyut IN ('KÜÇÜK', 'ORTA', 'BÜYÜK')),
    CONSTRAINT CHK_Bolme_Durum CHECK (durum IN ('BOŞ', 'DOLU', 'ARIZALI'))
);
GO
 --  7. TESLİMAT TABLOSU (kd_Teslimatlar)
CREATE TABLE kd_Teslimatlar (
    teslimat_id INT IDENTITY(1,1) NOT NULL,
    takip_no VARCHAR(50) NOT NULL,
    musteri_id INT NOT NULL,
    kurye_id INT NOT NULL,
    bolme_id INT NOT NULL,
    alim_kodu VARCHAR(10) NOT NULL,
    teslimat_turu VARCHAR(20) NOT NULL,
    paket_boyutu VARCHAR(20) NOT NULL,
    birakma_tarihi DATETIME NOT NULL,
    son_teslim_tarihi DATETIME NOT NULL,
    teslim_tarihi DATETIME NULL,
    durum VARCHAR(20) NOT NULL DEFAULT 'BEKLİYOR',
    CONSTRAINT PK_kd_Teslimatlar PRIMARY KEY (teslimat_id),
    CONSTRAINT UQ_Teslimat_TakipNo UNIQUE (takip_no),
    CONSTRAINT FK_kd_Teslimatlar_Musteriler FOREIGN KEY (musteri_id) 
        REFERENCES kd_Musteriler(musteri_id),
    CONSTRAINT FK_kd_Teslimatlar_Kuryeler FOREIGN KEY (kurye_id) 
        REFERENCES kd_Kuryeler(kurye_id),
    CONSTRAINT FK_kd_Teslimatlar_Bolmeler FOREIGN KEY (bolme_id) 
        REFERENCES kd_Bolmeler(bolme_id),
    CONSTRAINT CHK_Teslimat_Turu CHECK (teslimat_turu IN ('GÖNDERİ', 'İADE')),
CONSTRAINT CHK_Teslimat_PaketBoyutu CHECK (paket_boyutu IN ('KÜÇÜK', 'ORTA', 'BÜYÜK')),
CONSTRAINT CHK_Teslimat_AlimKodu CHECK (alim_kodu LIKE '[0-9][0-9][0-9][0-9][0-9][0-9]'),
 CONSTRAINT CHK_Teslimat_Durum CHECK (durum IN ('BEKLİYOR', 'TESLİM_EDİLDİ', 'SÜRESİ_DOLDU', 'İADE_EDİLDİ'))
); 
GO
  -- 8. DESTEK TALEPLERİ TABLOSU (kd_DestekTalepleri)
CREATE TABLE kd_DestekTalepleri (
    talep_id INT IDENTITY(1,1) NOT NULL,
    musteri_id INT NOT NULL,
    teslimat_id INT NULL,
    temsilci_id INT NULL,
    konu VARCHAR(100) NOT NULL,
    aciklama VARCHAR(500) NOT NULL,
    durum VARCHAR(20) NOT NULL,
    olusturma_tarihi DATETIME NOT NULL,
    CONSTRAINT PK_kd_DestekTalepleri PRIMARY KEY (talep_id),
    CONSTRAINT FK_kd_DestekTalepleri_Musteriler FOREIGN KEY (musteri_id) 
        REFERENCES kd_Musteriler(musteri_id),
    CONSTRAINT FK_kd_DestekTalepleri_Teslimatlar FOREIGN KEY (teslimat_id) 
        REFERENCES kd_Teslimatlar(teslimat_id),
    CONSTRAINT FK_kd_DestekTalepleri_Temsilciler FOREIGN KEY (temsilci_id) 
        REFERENCES kd_Temsilciler(temsilci_id),
    CONSTRAINT CHK_Talep_Durum CHECK (durum IN ('AÇIK', 'İŞLEMDE', 'ÇÖZÜLDÜ'))
);
GO
