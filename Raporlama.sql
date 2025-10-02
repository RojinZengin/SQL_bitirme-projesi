-----TEMEL SORGULAR---3---
--En çok sipariþ veren 5 müþteri
 SELECT TOP 5 m.ad, m.soyad, COUNT(s.id) AS SiparisSayisi
FROM Musteri m
JOIN Siparis s ON m.id = s.musteri_id
GROUP BY m.ad, m.soyad
ORDER BY SiparisSayisi DESC;

--En çok satýlan ürünler
SELECT u.ad, SUM(sd.adet) AS ToplamAdet
FROM Urun u
JOIN Siparis_Detay sd ON u.id = sd.urun_id
GROUP BY u.ad
ORDER BY ToplamAdet DESC;
--en çok cirasu olan satýcýlar
SELECT sa.ad, SUM(sd.fiyat) AS Ciro
FROM Satici sa
JOIN Urun u ON sa.id = u.satici_id
JOIN Siparis_Detay sd ON u.id = sd.urun_id
GROUP BY sa.ad
ORDER BY Ciro DESC
----------------------------------------------
----GROUP BY--------3-----
-- Þehirlere göre müþteri sayýsý
SELECT sehir, COUNT(*) AS MusteriSayisi
FROM Musteri
GROUP BY sehir
ORDER BY MusteriSayisi DESC;
---KAtegori bazlý toplam satýþ
SELECT  k.ad AS KategoriAdi,
 SUM(sd.adet) AS ToplamSatisAdedi
FROM Siparis_Detay sd
INNER JOIN Urun u ON sd.urun_id = u.id
INNER JOIN Kategori k ON u.kategori_id = k.id
GROUP BY k.ad
ORDER BY ToplamSatisAdedi DESC;
---aylara göre sipariþ sayýsý
SELECT 
  FORMAT(tarih, 'yyyy-MM') AS Ay,
  COUNT(*) AS SiparisSayisi
FROM Siparis
GROUP BY FORMAT(tarih, 'yyyy-MM')
ORDER BY Ay;

---JOÝNNN--3---------------
--hiç satýlmamýþ ürünler
SELECT u.ad
FROM Urun u
LEFT JOIN Siparis_Detay sd ON u.id = sd.urun_id
WHERE sd.id IS NULL;

--hiç siparis vermemýs musteri
SELECT m.ad, m.soyad
FROM Musteri m
LEFT JOIN Siparis s ON m.id = s.musteri_id
WHERE s.id IS NULL;
--Sipariþlerde müþteri bilgisi + ürün bilgisi + satýcý bil
SELECT 
    s.id AS SiparisID,
    m.ad + ' ' + m.soyad AS MusteriAdi,
    u.ad AS UrunAdi,
    sa.ad AS SaticiAdi,
    sd.adet AS Adet,
    sd.fiyat AS Fiyat,
    s.tarih AS SiparisTarihi
FROM Siparis s
JOIN Musteri m ON s.musteri_id = m.id
JOIN Siparis_Detay sd ON s.id = sd.siparis_id
JOIN Urun u ON sd.urun_id = u.id
JOIN Satici sa ON u.satici_id = sa.id
ORDER BY s.id;
-----------------------------------------
---------ÝLERÝ SEVÝYE GÖREVLER------------
-----En çok kazanç saðlayan ilk 3 kategori.-----
SELECT TOP 3 k.ad, SUM(sd.fiyat) AS ToplamKazanc
FROM Kategori k
JOIN Urun u ON k.id = u.kategori_id
JOIN Siparis_Detay sd ON u.id = sd.urun_id
GROUP BY k.ad
ORDER BY ToplamKazanc DESC;
------------Ortalama sipariþ tutarýný geçen sipariþleri bul.----
SELECT id, toplam_tutar
FROM Siparis
WHERE toplam_tutar > (SELECT AVG(toplam_tutar) FROM Siparis);
--En az bir kez Elektronik ürün alan müþteriler
SELECT DISTINCT m.ad, m.soyad
FROM Musteri m
JOIN Siparis s ON m.id = s.musteri_id
JOIN Siparis_Detay sd ON s.id = sd.siparis_id
JOIN Urun u ON sd.urun_id = u.id
JOIN Kategori k ON u.kategori_id = k.id
WHERE k.ad = 'Elektronik';