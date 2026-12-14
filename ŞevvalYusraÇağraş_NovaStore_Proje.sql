-- BÖLÜM 1: Veri Tabanı ve Tablo Tasarımı (DDL)

-- 1. Veri Tabanı Oluşturma
CREATE DATABASE NovaStoreDB;
GO

USE NovaStoreDB;
GO

-- A. Tablo: Categories (Kategoriler)
CREATE TABLE Categories (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL
);

-- B. Tablo: Products (Ürünler)
CREATE TABLE Products (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2),
    Stock INT DEFAULT 0,
    CategoryID INT FOREIGN KEY REFERENCES Categories(CategoryID)
);

-- C. Tablo: Customers (Müşteriler)
CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName VARCHAR(50),
    City VARCHAR(20),
    Email VARCHAR(100) UNIQUE
);

-- D. Tablo: Orders (Siparişler)
CREATE TABLE Orders (
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID),
    OrderDate DATETIME DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2)
);

-- E. Tablo: OrderDetails (Sipariş Detayları - Ara Tablo)
CREATE TABLE OrderDetails (
    DetailID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    Quantity INT
);

-- BÖLÜM 2: Veri Girişi (DML - Insert)

-- Görev 1: 5 adet Kategori ekleme (Mutfak ve Sofra)
INSERT INTO Categories (CategoryName) VALUES 
('Pişirme Gereçleri'),
('Sofra ve Sunum'),
('Küçük Ev Aletleri'),
('Saklama ve Düzenleme'),
('Kahve ve Çay Ekipmanları');

-- Görev 2: Her kategoriye ait toplam 12 Ürün ekleme (Bazılarının stoğu 20'den az ayarlandı)
INSERT INTO Products (ProductName, Price, Stock, CategoryID) VALUES 
('Döküm Tencere 24cm', 2450.00, 14, 1),
('Granit Tava Seti 3lü', 1680.00, 28, 1),
('Çelik Düdüklü Tencere', 3200.00, 9, 1),
('24 Parça Porselen Yemek Takımı', 4100.00, 16, 2),
('6lı Kristal Su Bardağı Seti', 540.00, 45, 2),
('Bambu Sunum Tepsisi', 320.00, 32, 2),
('El Blender Seti', 1850.00, 11, 3),
('Tost Makinesi', 2200.00, 25, 3),
('Vakumlu Cam Saklama Kabı 6lı', 690.00, 40, 4),
('Dönerli Baharatlık Takımı', 480.00, 17, 4),
('Otomatik Espresso Makinesi', 8900.00, 6, 5),
('Çift Cidarlı French Press', 450.00, 30, 5);

-- Görev 3: 6 adet Müşteri kaydı oluşturma
INSERT INTO Customers (FullName, City, Email) VALUES 
('Selin Yıldırım', 'İstanbul', 'selin.yildirim@email.com'),
('Burak Karaca', 'Ankara', 'burak.karaca@email.com'),
('Merve Aydın', 'İzmir', 'merve.aydin@email.com'),
('Emre Doğan', 'Bursa', 'emre.dogan@email.com'),
('Derya Koç', 'Eskişehir', 'derya.koc@email.com'),
('Kerem Tunç', 'Antalya', 'kerem.tunc@email.com');

-- Görev 4: Farklı tarihlerde yapılmış 9 adet Sipariş ekleme
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES 
(1, '2026-11-12 14:20:00', 2990.00),
(2, '2026-11-18 11:05:00', 8900.00),
(3, '2026-11-22 19:30:00', 2160.00),
(1, '2026-11-28 15:45:00', 4100.00),
(4, '2026-12-02 10:15:00', 2200.00),
(5, '2026-12-05 17:40:00', 1170.00),
(6, '2026-12-08 13:10:00', 3200.00),
(2, '2026-12-10 20:00:00', 900.00),
(3, '2026-12-12 16:25:00', 1850.00);

-- Sipariş Detayları (OrderDetails) ekleme
INSERT INTO OrderDetails (OrderID, ProductID, Quantity) VALUES 
(1, 1, 1),  -- Selin: Döküm Tencere 24cm
(1, 5, 1),  -- Selin: 6lı Kristal Su Bardağı Seti
(2, 11, 1), -- Burak: Otomatik Espresso Makinesi
(3, 2, 1),  -- Merve: Granit Tava Seti 3lü
(3, 10, 1), -- Merve: Dönerli Baharatlık Takımı 
(4, 4, 1),  -- Selin: 24 Parça Porselen Yemek Takımı
(5, 8, 1),  -- Emre: Tost Makinesi
(6, 9, 1),  -- Derya: Vakumlu Cam Saklama Kabı 6lı
(6, 10, 1), -- Derya: Dönerli Baharatlık Takımı
(7, 3, 1),  -- Kerem: Çelik Düdüklü Tencere
(8, 12, 2), -- Burak: Çift Cidarlı French Press (2 adet)
(9, 7, 1);  -- Merve: El Blender Seti

-- BÖLÜM 3: Sorgulama ve Analiz (DQL - Select ve Joins)

-- 1. Temel Listeleme: Stok miktarı 20'den az olan ürünler (Stok miktarına göre AZALAN)
SELECT ProductName AS [Ürün Adı], Stock AS [Stok Miktarı]
FROM Products
WHERE Stock < 20
ORDER BY Stock DESC;

-- 2. Veri Birleştirme (JOIN): Hangi müşteri, hangi tarihte sipariş vermiş?
SELECT 
    c.FullName AS [Müşteri Adı], 
    c.City AS [Şehir], 
    o.OrderDate AS [Sipariş Tarihi], 
    o.TotalAmount AS [Toplam Tutar]
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID;

-- 3. Çoklu Birleştirme ve Detay Raporu: "Selin Yıldırım" isimli müşterinin aldığı ürünler
SELECT 
    c.FullName AS [Müşteri Adı],
    p.ProductName AS [Ürün Adı], 
    p.Price AS [Fiyat], 
    cat.CategoryName AS [Kategori]
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID
INNER JOIN Categories cat ON p.CategoryID = cat.CategoryID
WHERE c.FullName = 'Selin Yıldırım';

-- 4. Gruplama ve Aggregate Fonksiyonlar: Hangi kategoride toplam kaç adet ürün var?
SELECT 
    cat.CategoryName AS [Kategori Adı], 
    COUNT(p.ProductID) AS [Ürün Sayısı]
FROM Categories cat
LEFT JOIN Products p ON cat.CategoryID = p.CategoryID
GROUP BY cat.CategoryName;

-- 5. Ciro Analizi: Her müşterinin şirkete kazandırdığı toplam ciro (En çoktan en aza)
SELECT 
    c.FullName AS [Müşteri Adı], 
    SUM(o.TotalAmount) AS [Toplam Ciro]
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.FullName
ORDER BY [Toplam Ciro] DESC;

-- 6. Zaman Analizi: Siparişlerin üzerinden bugüne göre kaç gün geçtiği
SELECT 
    OrderID AS [Sipariş No], 
    OrderDate AS [Sipariş Tarihi], 
    DATEDIFF(DAY, OrderDate, GETDATE()) AS [Geçen Gün Sayısı]
FROM Orders;


-- BÖLÜM 4: İleri Seviye Veri Tabanı Nesneleri

-- 1. View (Görünüm) Oluşturma
CREATE VIEW vw_SiparisOzet AS
SELECT 
    c.FullName AS [Müşteri Adı], 
    o.OrderDate AS [Sipariş Tarihi], 
    p.ProductName AS [Ürün Adı], 
    od.Quantity AS [Adet]
FROM Customers c
INNER JOIN Orders o ON c.CustomerID = o.CustomerID
INNER JOIN OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN Products p ON od.ProductID = p.ProductID;
GO

-- Oluşturulan View'ı test etme ve ekran görüntüsü alma sorgusu:
SELECT * FROM vw_SiparisOzet;

-- 2. Yedekleme (Backup) Komutu
BACKUP DATABASE NovaStoreDB 
TO DISK = 'C:\Yedek\NovaStoreDB.bak';
