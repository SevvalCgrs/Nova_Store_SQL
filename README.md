NovaStore E-Ticaret Veri Yönetim Sistemi (SQL Server Projesi)

Bu proje, SQL Server (T-SQL) kullanılarak ilişkisel bir e-ticaret veri tabanı tasarlamak, örnek verilerle sistemi test etmek ve yönetim raporları için gerekli sorguları hazırlamak amacıyla geliştirilmiştir.

Proje İçeriği

• Veri Tabanı Tasarımı (DDL): NovaStoreDB veri tabanı altında Categories, Products, Customers, Orders ve OrderDetails tabloları Primary Key ve Foreign Key ilişkileriyle oluşturulmuştur.
• Veri Girişi (DML): Mutfak ve sofra ürünleri konseptinde kategoriler, ürünler, müşteriler ve sipariş kayıtları eklenmiştir.
• Sorgulama ve Analiz (DQL): Stok takibi, çoklu tablo birleştirmeleri (INNER JOIN, LEFT JOIN), kategori bazlı ürün sayıları (GROUP BY, COUNT), müşteri ciro analizleri (SUM) ve tarih hesaplamaları (DATEDIFF) yapılmıştır.
• İleri Seviye Nesneler: Tekrarlayan karmaşık sorguları sadeleştirmek için vw_SiparisOzet görünümü (VIEW) oluşturulmuş ve veri tabanının tam yedeği (BACKUP DATABASE) alınmıştır.

Depodaki Dosyalar

• ŞevvalYusraÇağraş_NovaStore_Proje.sql: Tüm DDL, DML, DQL, View ve Backup komutlarını içeren SQL betiği.

• ŞevvalYusraÇağraş_NovaStore_Proje.docx: Sorguların açıklamalarını ve ekran görüntülerini içeren proje raporu.

• ŞevvalYusraÇağraş_NovaStore_Proje.png: Tablolar arası ilişkileri gösteren veri tabanı diyagramı.
