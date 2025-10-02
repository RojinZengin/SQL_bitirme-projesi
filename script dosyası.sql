CREATE TABLE Musteri (
    id INT PRIMARY KEY IDENTITY(1,1),
    ad NVARCHAR(50),
    soyad NVARCHAR(50),
    email NVARCHAR(100),
    sehir NVARCHAR(50),
    kayit_tarihi DATE DEFAULT GETDATE()
);

CREATE TABLE Kategori (
    id INT PRIMARY KEY IDENTITY(1,1),
    ad NVARCHAR(50)
);

CREATE TABLE Satici (
    id INT PRIMARY KEY IDENTITY(1,1),
    ad NVARCHAR(100),
    adres NVARCHAR(200)
);

CREATE TABLE Urun (
    id INT PRIMARY KEY IDENTITY(1,1),
    ad NVARCHAR(100),
    fiyat DECIMAL(10,2),
    stok INT,
    kategori_id INT FOREIGN KEY REFERENCES Kategori(id),
    satici_id INT FOREIGN KEY REFERENCES Satici(id)
);

CREATE TABLE Siparis (
    id INT PRIMARY KEY IDENTITY(1,1),
    musteri_id INT FOREIGN KEY REFERENCES Musteri(id),
    tarih DATE DEFAULT GETDATE(),
    toplam_tutar DECIMAL(10,2),
    odeme_turu NVARCHAR(50)
);

CREATE TABLE Siparis_Detay (
    id INT PRIMARY KEY IDENTITY(1,1),
    siparis_id INT FOREIGN KEY REFERENCES Siparis(id),
    urun_id INT FOREIGN KEY REFERENCES Urun(id),
    adet INT,
    fiyat DECIMAL(10,2)
);
INSERT INTO Musteri(ad, soyad, email, sehir) VALUES
('Ali', 'Yýlmaz', 'ali@example.com', 'Ýstanbul'),
('Ayþe', 'Demir', 'ayse@example.com', 'Ankara'),
('Mehmet', 'Kara', 'mehmet@example.com', 'Ýzmir'),
('Zeynep', 'Çelik', 'zeynep@example.com', 'Bursa'),
('Ahmet', 'Þahin', 'ahmet@example.com', 'Antalya'),
('Çaðla', 'Þahin', 'þahinç@example.com', 'nevsehir');

--Kategoriler
INSERT INTO Kategori (ad) VALUES
('Elektronik'),
('Giyim'),
('Kitap'),
('Ev & Yaþam');

--Satýcýlar
INSERT INTO Satici (ad, adres) VALUES
('TechnoMarket', 'Ýstanbul'),
('ModaDükkaný', 'Ankara'),
('KitapYurdu', 'Ýzmir');

--Ürünler
INSERT INTO Urun (ad, fiyat, stok, kategori_id, satici_id) VALUES
('Laptop', 15000, 10, 1, 1),
('Telefon', 8000, 20, 1, 1),
('Tiþört', 200, 50, 2, 2),
('þapka', 230, 50, 2, 2),
('Kot Pantolon', 400, 30, 2, 2),
('Roman Kitap', 100, 100, 3, 3);

--Sipariþler
INSERT INTO Siparis (musteri_id, toplam_tutar, odeme_turu) VALUES
(1, 16200, 'Kredi Kartý'),
(2, 10900, 'Nakit'),
(4, 400, 'Nakit'),
(5, 15000, 'Kredi kartý'),
(3, 9300, 'Kredi Kartý');

--Sipariþ Detay
INSERT INTO Siparis_Detay (siparis_id, urun_id, adet, fiyat) VALUES
(1, 1, 1, 15000), -- Laptop
(1, 3, 4, 800),   -- Tiþört
(2, 4, 1, 400),   -- Kot Pantolon
(2, 3, 1, 200),   -- Tiþört
(3, 2, 1, 8000),
(1, 4, 1, 400),
(2, 1, 1, 100),
(3, 4, 1, 400),
(3, 1, 1, 15000),
(2, 2, 1, 8000),
(4, 4, 1, 400),
(5, 1, 1, 15000),
(3, 5, 1, 100);
--fiyat güncelleme
UPDATE Urun SET fiyat = 16000 WHERE ad = 'Laptop';
--Stoktan ürün düþürme
UPDATE Urun SET stok = stok - 1 WHERE id = 1; --Laptop satýldý

-- Bir müþteriyi sil 
DELETE FROM Musteri WHERE id = 5;

--(Tüm sipariþleri sýfýrlama örneði)
-- TRUNCATE TABLE Siparis;