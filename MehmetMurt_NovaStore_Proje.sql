USE master;
GO

-- Eski NovaStoreDB varsa temizle
IF DB_ID(N'NovaStoreDB') IS NOT NULL
BEGIN
    ALTER DATABASE NovaStoreDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE NovaStoreDB;
END
GO

-- Bolum 1: Veri tabani olusturma
CREATE DATABASE NovaStoreDB;
GO

USE NovaStoreDB;
GO

-- Kategoriler tablosu
CREATE TABLE dbo.Categories (
    CategoryID   INT          IDENTITY(1,1) NOT NULL,
    CategoryName NVARCHAR(50)               NOT NULL,
    CONSTRAINT PK_Categories PRIMARY KEY (CategoryID),
    CONSTRAINT UQ_Categories_CategoryName UNIQUE (CategoryName)
);

-- Musteriler tablosu
CREATE TABLE dbo.Customers (
    CustomerID INT          IDENTITY(1,1) NOT NULL,
    FullName   NVARCHAR(50)               NOT NULL,
    City       NVARCHAR(20)               NOT NULL,
    Email      VARCHAR(100)               NOT NULL,
    CONSTRAINT PK_Customers PRIMARY KEY (CustomerID),
    CONSTRAINT UQ_Customers_Email UNIQUE (Email)
);

-- Urunler tablosu (Categories tablosuna bagli)
CREATE TABLE dbo.Products (
    ProductID   INT           IDENTITY(1,1) NOT NULL,
    ProductName NVARCHAR(100)               NOT NULL,
    Price       DECIMAL(10,2)               NOT NULL,
    Stock       INT                         NOT NULL CONSTRAINT DF_Products_Stock DEFAULT 0,
    CategoryID  INT                         NOT NULL,
    CONSTRAINT PK_Products PRIMARY KEY (ProductID),
    CONSTRAINT CHK_Products_Price CHECK (Price > 0),
    CONSTRAINT CHK_Products_Stock CHECK (Stock >= 0),
    CONSTRAINT FK_Products_Categories
        FOREIGN KEY (CategoryID) REFERENCES dbo.Categories(CategoryID)
);

-- Siparisler tablosu (Customers tablosuna bagli)
CREATE TABLE dbo.Orders (
    OrderID     INT           IDENTITY(1,1) NOT NULL,
    CustomerID  INT                         NOT NULL,
    OrderDate   DATETIME                    NOT NULL CONSTRAINT DF_Orders_OrderDate DEFAULT GETDATE(),
    TotalAmount DECIMAL(10,2)               NOT NULL,
    CONSTRAINT PK_Orders PRIMARY KEY (OrderID),
    CONSTRAINT CHK_Orders_TotalAmount CHECK (TotalAmount >= 0),
    CONSTRAINT FK_Orders_Customers
        FOREIGN KEY (CustomerID) REFERENCES dbo.Customers(CustomerID)
);

-- Siparis detaylari ara tablosu (Orders ve Products arasi)
CREATE TABLE dbo.OrderDetails (
    DetailID  INT IDENTITY(1,1) NOT NULL,
    OrderID   INT               NOT NULL,
    ProductID INT               NOT NULL,
    Quantity  INT               NOT NULL,
    CONSTRAINT PK_OrderDetails PRIMARY KEY (DetailID),
    CONSTRAINT CHK_OrderDetails_Quantity CHECK (Quantity > 0),
    CONSTRAINT FK_OrderDetails_Orders
        FOREIGN KEY (OrderID) REFERENCES dbo.Orders(OrderID),
    CONSTRAINT FK_OrderDetails_Products
        FOREIGN KEY (ProductID) REFERENCES dbo.Products(ProductID)
);

-- Foreign key sutunlari icin indeksler
CREATE NONCLUSTERED INDEX IX_Products_CategoryID    ON dbo.Products(CategoryID);
CREATE NONCLUSTERED INDEX IX_Orders_CustomerID      ON dbo.Orders(CustomerID);
CREATE NONCLUSTERED INDEX IX_OrderDetails_OrderID   ON dbo.OrderDetails(OrderID);
CREATE NONCLUSTERED INDEX IX_OrderDetails_ProductID ON dbo.OrderDetails(ProductID);

-- Bolum 2: Ornek veri girisi (Gorev 1 - Kategoriler)
INSERT INTO dbo.Categories (CategoryName)
VALUES
    (N'Elektronik'),
    (N'Giyim'),
    (N'Kitap'),
    (N'Kozmetik'),
    (N'Ev ve Yaşam');

-- Gorev 2 - Urunler
INSERT INTO dbo.Products (ProductName, Price, Stock, CategoryID)
VALUES
    (N'Kablosuz Kulaklık Pro',       2499.90, 14, 1),
    (N'Mekanik Oyuncu Klavyesi',     1850.00, 35, 1),
    (N'Akıllı Saat Fit S4',          3299.00,  8, 1),
    (N'Oversize Pamuklu Tişört',      399.90, 60, 2),
    (N'Su Geçirmez Kışlık Mont',     2750.00, 12, 2),
    (N'Slim Fit Kot Pantolon',        950.00, 28, 2),
    (N'SQL ve Veri Tabanı Mimarisi',  320.00, 45, 3),
    (N'Temiz Kod Sanatı',             410.00, 19, 3),
    (N'Nemlendirici Yüz Kremi 50ml',  540.00, 24, 4),
    (N'Güneş Koruyucu SPF50',         460.00,  5, 4),
    (N'Filtre Kahve Makinesi',       1950.00, 16, 5),
    (N'Bambu Kesme Tahtası Seti',     380.00, 40, 5);

-- Gorev 3 - Musteriler
INSERT INTO dbo.Customers (FullName, City, Email)
VALUES
    (N'Ahmet Yılmaz', N'İstanbul',  'ahmet.yilmaz@novastore.com'),
    (N'Zeynep Kaya',  N'Ankara',    'zeynep.kaya@novastore.com'),
    (N'Mehmet Murt',  N'İzmir',     'mehmet.murt@novastore.com'),
    (N'Elif Demir',   N'Bursa',     'elif.demir@novastore.com'),
    (N'Can Şahin',    N'Antalya',   'can.sahin@novastore.com'),
    (N'Selin Arslan', N'Eskişehir', 'selin.arslan@novastore.com');

-- Gorev 4 - Siparisler ve siparis detaylari
INSERT INTO dbo.Orders (CustomerID, OrderDate, TotalAmount)
VALUES
    (1, DATEADD(DAY, -42, GETDATE()), 3139.90),
    (2, DATEADD(DAY, -35, GETDATE()), 3830.00),
    (3, DATEADD(DAY, -28, GETDATE()), 2260.00),
    (1, DATEADD(DAY, -21, GETDATE()), 2749.80),
    (4, DATEADD(DAY, -16, GETDATE()), 1760.00),
    (5, DATEADD(DAY, -12, GETDATE()), 5199.00),
    (3, DATEADD(DAY,  -9, GETDATE()), 4449.90),
    (2, DATEADD(DAY,  -6, GETDATE()),  730.00),
    (6, DATEADD(DAY,  -3, GETDATE()), 1739.70),
    (1, DATEADD(DAY,  -1, GETDATE()), 3299.00);

INSERT INTO dbo.OrderDetails (OrderID, ProductID, Quantity)
VALUES
    (1,  1, 1),
    (1,  7, 2),
    (2,  5, 1),
    (2,  9, 2),
    (3,  2, 1),
    (3,  8, 1),
    (4, 11, 1),
    (4,  4, 2),
    (5, 10, 3),
    (5, 12, 1),
    (6,  3, 1),
    (6,  6, 2),
    (7,  1, 1),
    (7, 11, 1),
    (8,  7, 1),
    (8,  8, 1),
    (9,  4, 3),
    (9,  9, 1),
    (10, 3, 1);

-- Bolum 3 - Sorgu 1: Stogu 20'den az olan urunleri azalan sirada listeleme
SELECT ProductName, Stock
FROM dbo.Products
WHERE Stock < 20
ORDER BY Stock DESC;

-- Bolum 3 - Sorgu 2: Musteri ve siparis bilgilerini birlestirme
SELECT c.FullName, c.City, o.OrderDate, o.TotalAmount
FROM dbo.Customers c
INNER JOIN dbo.Orders o ON c.CustomerID = o.CustomerID;

-- Bolum 3 - Sorgu 3: Ahmet Yilmaz isimli musterinin aldigi urunler ve kategorileri
SELECT p.ProductName, p.Price, c1.CategoryName
FROM dbo.Customers c
JOIN dbo.Orders o ON c.CustomerID = o.CustomerID
JOIN dbo.OrderDetails o1 ON o1.OrderID = o.OrderID
JOIN dbo.Products p ON p.ProductID = o1.ProductID
JOIN dbo.Categories c1 ON c1.CategoryID = p.CategoryID
WHERE c.FullName = N'Ahmet Yılmaz';

-- Bolum 3 - Sorgu 4: Kategori bazinda toplam urun sayisi
SELECT c.CategoryName, COUNT(p.ProductID) AS [Urun Sayisi]
FROM dbo.Categories c
LEFT JOIN dbo.Products p ON p.CategoryID = c.CategoryID
GROUP BY c.CategoryID, c.CategoryName;

-- Bolum 3 - Sorgu 5: Her musterinin toplam cirosu (en coktan en aza)
SELECT c.FullName, c.CustomerID, SUM(o.TotalAmount) AS [total_spent]
FROM dbo.Customers c
JOIN dbo.Orders o ON c.CustomerID = o.CustomerID
GROUP BY c.FullName, c.CustomerID
ORDER BY total_spent DESC;

-- Bolum 3 - Sorgu 6: Siparislerin uzerinden kac gun gectigini hesaplama
SELECT o.OrderID, o.OrderDate, DATEDIFF(DAY, o.OrderDate, GETDATE()) AS [Gecen Gun]
FROM dbo.Orders o;
GO

-- Bolum 4 - Gorev 1: Siparis ozet gorunumu (VIEW) olusturma ve test etme
CREATE VIEW vw_SiparisOzet AS
SELECT
    c.FullName  AS [Musteri Adi],
    o.OrderDate AS [Siparis Tarihi],
    p.ProductName AS [Urun Adi],
    o1.Quantity AS [Adet]
FROM dbo.Customers c
JOIN dbo.Orders o ON c.CustomerID = o.CustomerID
JOIN dbo.OrderDetails o1 ON o.OrderID = o1.OrderID
JOIN dbo.Products p ON o1.ProductID = p.ProductID;
GO

SELECT * FROM dbo.vw_SiparisOzet;
GO

-- Bolum 4 - Gorev 2: Veri tabani yedegi alma
BACKUP DATABASE NovaStoreDB
TO DISK = 'C:\Yedek\NovaStoreDB.bak';
-- Linux/Docker ortaminda test icin:
-- BACKUP DATABASE NovaStoreDB TO DISK = '/var/opt/mssql/backup/NovaStoreDB.bak';
GO
