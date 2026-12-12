# Akıllı Kargo Dolabı ve Paket Teslimat Sistemi (VTYS)

Bu proje, 7/24 hizmet veren modüler akıllı kargo dolapları üzerinden teslimat, iade, zaman aşımı (72 saat) ve müşteri destek süreçlerini yönetmek amacıyla **MS SQL Server** üzerinde tasarlanmış ilişkisel veritabanı uygulamasıdır.

## Sistem Mimarisi ve İş Kuralları

* **Dolap ve Bölme Yönetimi:** Her dolap `KÜÇÜK`, `ORTA` ve `BÜYÜK` boyutlu bölmelerden oluşur; bölmeler `BOŞ`, `DOLU` veya `ARIZALI` durumlarında izlenir.
* **Teslimat ve Zaman Aşımı:** Kurye tarafından bırakılan her kargo için 6 haneli tekil bir `alim_kodu` tanımlanır. 72 saat içinde teslim alınmayan kargolar `SÜRESİ_DOLDU` durumuna geçer.
* **Veri Bütünlüğü:** Tablolar arası ilişkiler `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE` ve `CHECK` kısıtlamalarıyla güvence altına alınmıştır.

## Kavramsal ve Mantıksal Tasarım

### Varlık-İlişki (E-R) Diyagramı
![E-R Diyagramı](diagrams/er-diagram.png)

### İlişkisel Şema
![İlişkisel Şema](diagrams/relational-schema.png)

## Veritabanı Tabloları

| Tablo Adı | Açıklama |
| :--- | :--- |
| `kd_Firmalar` | Sisteme entegre lojistik ve kargo firmaları |
| `kd_Kuryeler` | Kargo firmalarına bağlı saha dağıtım personeli |
| `kd_Dolaplar` | Fiziki akıllı kargo dolabı lokasyonları |
| `kd_Bolmeler` | Dolaplara bağlı modüler kargo gözleri |
| `kd_Musteriler` | Alıcı ve gönderici müşteri kayıtları |
| `kd_Temsilciler` | Müşteri hizmetleri ve saha destek personeli |
| `kd_Teslimatlar` | Gönderi ve iade yaşam döngüsü hareketleri |
| `kd_DestekTalepleri` | Teslimat bağımlı veya genel müşteri destek kayıtları |

## SQL Betikleri ve Kurulum

Sistemi kendi MS SQL Server ortamınızda ayağa kaldırmak için `sql/` klasöründeki dosyaları sırasıyla çalıştırın:

1. `sql/01_tablo_olusturma.sql` — Veritabanını ve kısıtlamalarıyla birlikte 8 tabloyu oluşturur.
2. `sql/02_ornek_veriler.sql` — Test senaryoları için örnek kayıtları ekler.
3. `sql/03_sorgular.sql` — Doluluk analizi, kurye performansı, süresi dolan kargo takibi ve destek raporlarını içeren 10 operasyonel sorguyu çalıştırır.
