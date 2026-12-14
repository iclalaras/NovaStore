-- NovaStore E-Ticaret Veri Yönetim Sistemi
-- Bölüm 1.1 - Veri tabanını oluşturma
CREATE DATABASE NovaStoreDB COLLATE Turkish_CI_AS;
GO

USE NovaStoreDB;
GO

-- Bölüm 1.2 - Tabloları oluşturma
-- A. Categories - Ürün kategorileri
CREATE TABLE dbo.Categories (
    CategoryID INT IDENTITY(1, 1) PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL
);

-- C. Customers - Müşteriler
CREATE TABLE dbo.Customers (
    CustomerID INT IDENTITY(1, 1) PRIMARY KEY,
    FullName VARCHAR(50) NOT NULL,
    City VARCHAR(20) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE
);

-- B. Products - Kategorilere bağlı ürünler
CREATE TABLE dbo.Products (
    ProductID INT IDENTITY(1, 1) PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL,
    Price DECIMAL(10, 2) NOT NULL,
    Stock INT NOT NULL DEFAULT (0),
    CategoryID INT NOT NULL,
    FOREIGN KEY (CategoryID) REFERENCES dbo.Categories (CategoryID)
);

-- D. Orders - Müşterilerin siparişleri
CREATE TABLE dbo.Orders (
    OrderID INT IDENTITY(1, 1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATETIME NOT NULL DEFAULT (GETDATE()),
    TotalAmount DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES dbo.Customers (CustomerID)
);

-- E. OrderDetails - Siparişlerdeki ürünler ve miktarları
CREATE TABLE dbo.OrderDetails (
    DetailID INT IDENTITY(1, 1) PRIMARY KEY,
    OrderID INT NOT NULL,
    ProductID INT NOT NULL,
    Quantity INT NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES dbo.Orders (OrderID),
    FOREIGN KEY (ProductID) REFERENCES dbo.Products (ProductID)
);
GO

-- Bölüm 2 - Örnek veri girişi
-- Aşağıdaki kimlikler tabloların ilk kez doldurulmasına göre verilmiştir.
-- Ekleme sırasında hata olursa örnek verilerin tamamı geri alınır.
SET XACT_ABORT ON;
BEGIN TRANSACTION;

-- Görev 1 - Beş kategori ekleme
INSERT INTO dbo.Categories (CategoryName)
VALUES
    (N'Elektronik'),
    (N'Giyim'),
    (N'Kitap'),
    (N'Kozmetik'),
    (N'Ev ve Yaşam');

-- Görev 2 - Beş kategoriye dağıtılmış on iki ürün ekleme
INSERT INTO dbo.Products (ProductName, Price, Stock, CategoryID)
VALUES
    (N'Kablosuz Kulaklık',      1299.90, 14, 1),
    (N'Bluetooth Hoparlör',      899.50, 20, 1),
    (N'USB-C Şarj Kablosu',       149.90, 45, 1),
    (N'Pamuklu Tişört',           349.90, 27, 2),
    (N'Kapüşonlu Sweatshirt',     749.50,  8, 2),
    (N'Veri Tabanı Tasarımı',     259.90, 12, 3),
    (N'Bilim Kurgu Öyküleri',     189.00, 33, 3),
    (N'El Kremi',                119.90, 19, 4),
    (N'Yüz Temizleme Jeli',       229.50, 35, 4),
    (N'Seramik Kupa',             159.90,  7, 5),
    (N'Masa Lambası',             549.90, 23, 5),
    (N'Pamuklu Battaniye',        459.00, DEFAULT, 5);

-- Görev 3 - Altı müşteri ekleme
INSERT INTO dbo.Customers (FullName, City, Email)
VALUES
    (N'Ahmet Yılmaz',  N'İstanbul',  'ahmet.yilmaz@example.com'),
    (N'Elif Kaya',     N'Ankara',    'elif.kaya@example.com'),
    (N'Deniz Çelik',   N'İzmir',     'deniz.celik@example.com'),
    (N'Zeynep Aydın',  N'Kayseri',   'zeynep.aydin@example.com'),
    (N'Mert Şahin',    N'Bursa',     'mert.sahin@example.com'),
    (N'Selin Koç',     N'Eskişehir', 'selin.koc@example.com');

-- Görev 4 - Farklı tarihlerde on sipariş ve sipariş detaylarını ekleme
-- Tarihler YYYYMMDD biçimindedir. Her tutar, fiyat × adet toplamıdır.
INSERT INTO dbo.Orders (CustomerID, OrderDate, TotalAmount)
VALUES
    (1, '20261101', 1599.70),
    (2, '20261104',  819.70),
    (3, '20261107',  637.90),
    (4, '20261109',  869.70),
    (5, '20261112',  979.00),
    (1, '20261115',  419.80),
    (2, '20261118', 1049.40),
    (3, '20261121',  589.20),
    (4, '20261124',  618.90),
    (5, '20261128',  778.70);

INSERT INTO dbo.OrderDetails (OrderID, ProductID, Quantity)
VALUES
    (1,  1, 1),
    (1,  3, 2),
    (2,  4, 2),
    (2,  8, 1),
    (3,  6, 1),
    (3,  7, 2),
    (4, 11, 1),
    (4, 10, 2),
    (5,  5, 1),
    (5,  9, 1),
    (6,  6, 1),
    (6, 10, 1),
    (7,  2, 1),
    (7,  3, 1),
    (8,  8, 3),
    (8,  9, 1),
    (9, 12, 1),
    (9, 10, 1),
    (10, 4, 1),
    (10, 7, 1),
    (10, 8, 2);

COMMIT TRANSACTION;
GO

-- Bölüm 3 - Sorgulama ve Analiz (DQL - Select ve Joins)

-- 1. Temel Listeleme
-- Stoğu 20'nin altındaki ürünlerin adını ve stok miktarını, stok azalan sırada gösterir.
SELECT ProductName AS [Ürün Adı],
       Stock AS [Stok Miktarı]
FROM dbo.Products
WHERE Stock < 20
ORDER BY Stock DESC, ProductName;

-- 2. Veri Birleştirme (JOIN)
-- Her sipariş için müşteri adını, şehrini, sipariş tarihini ve toplam tutarı gösterir.
SELECT c.FullName AS [Müşteri Adı],
       c.City AS [Şehir],
       o.OrderDate AS [Sipariş Tarihi],
       o.TotalAmount AS [Toplam Tutar]
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o ON c.CustomerID = o.CustomerID
ORDER BY o.OrderDate, o.OrderID;

-- 3. Çoklu Birleştirme ve Detay Raporu
-- Ahmet Yılmaz'ın siparişlerindeki ürünlerin adını, fiyatını ve kategorisini gösterir.
SELECT p.ProductName AS [Ürün Adı],
       p.Price AS [Fiyat],
       ca.CategoryName AS [Kategori]
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o ON c.CustomerID = o.CustomerID
INNER JOIN dbo.OrderDetails AS od ON o.OrderID = od.OrderID
INNER JOIN dbo.Products AS p ON od.ProductID = p.ProductID
INNER JOIN dbo.Categories AS ca ON p.CategoryID = ca.CategoryID
WHERE c.FullName = N'Ahmet Yılmaz'
ORDER BY p.ProductName;

-- 4. Gruplama ve Aggregate Fonksiyonlar
-- Her kategorideki ürün kaydını sayar. Ürünü bulunmayan kategoriler için 0 gösterir.
SELECT ca.CategoryName AS [Kategori],
       COUNT(p.ProductID) AS [Ürün Sayısı]
FROM dbo.Categories AS ca
LEFT JOIN dbo.Products AS p ON ca.CategoryID = p.CategoryID
GROUP BY ca.CategoryID, ca.CategoryName
ORDER BY ca.CategoryName;

-- 5. Ciro Analizi (Zor)
-- Müşterilerin toplam harcamasını yüksekten düşüğe sıralar. Siparişi olmayanlar için 0 gösterir.
SELECT c.FullName AS [Müşteri Adı],
       ISNULL(SUM(o.TotalAmount), 0) AS [Toplam Ciro]
FROM dbo.Customers AS c
LEFT JOIN dbo.Orders AS o ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerID, c.FullName
ORDER BY [Toplam Ciro] DESC, c.FullName;

-- 6. Zaman Analizi
-- Sipariş tarihinden bugüne kaç gün geçtiğini hesaplar.
SELECT OrderID AS [Sipariş No],
       OrderDate AS [Sipariş Tarihi],
       DATEDIFF(DAY, OrderDate, GETDATE()) AS [Geçen Gün]
FROM dbo.Orders
ORDER BY OrderDate, OrderID;
GO

-- Bölüm 4 - İleri Seviye Veri Tabanı Nesneleri

-- 1. View (Görünüm) Oluşturma
-- Her sipariş satırı için müşteri adını, sipariş tarihini, ürün adını ve adedi gösterir.
CREATE VIEW dbo.vw_SiparisOzet AS
SELECT c.FullName AS [Müşteri Adı],
       o.OrderDate AS [Sipariş Tarihi],
       p.ProductName AS [Ürün Adı],
       od.Quantity AS [Adet]
FROM dbo.Customers AS c
INNER JOIN dbo.Orders AS o ON c.CustomerID = o.CustomerID
INNER JOIN dbo.OrderDetails AS od ON o.OrderID = od.OrderID
INNER JOIN dbo.Products AS p ON od.ProductID = p.ProductID;
GO

-- 2. Yedekleme (Backup)
-- NovaStoreDB'nin tam yedeğini SQL Server'ın çalıştığı bilgisayarda C:\Yedek\ klasörüne yazar.
-- Bu klasör önceden oluşturulmalı ve SQL Server hizmetinin klasöre yazma izni olmalıdır.
BACKUP DATABASE NovaStoreDB
TO DISK = N'C:\Yedek\NovaStoreDB.bak';
GO
