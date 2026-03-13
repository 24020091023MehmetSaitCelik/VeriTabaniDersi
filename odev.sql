-- --------------------------------------------------------
-- Sunucu:                       127.0.0.1
-- Sunucu sürümü:                12.2.2-MariaDB - MariaDB Server
-- Sunucu İşletim Sistemi:       Win64
-- HeidiSQL Sürüm:               12.14.0.7165
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;


-- odev için veritabanı yapısı dökülüyor
CREATE DATABASE IF NOT EXISTS `odev` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_uca1400_ai_ci */;
USE `odev`;

-- tablo yapısı dökülüyor odev.departmanlar
CREATE TABLE IF NOT EXISTS `departmanlar` (
  `DepID` int(11) NOT NULL,
  `DepartmanAdi` varchar(50) DEFAULT NULL,
  `Lokasyon` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`DepID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- odev.departmanlar: ~3 rows (yaklaşık) tablosu için veriler indiriliyor
INSERT INTO `departmanlar` (`DepID`, `DepartmanAdi`, `Lokasyon`) VALUES
	(10, 'Yazılım', 'Kat 4'),
	(20, 'Pazarlama', 'Kat 2'),
	(30, 'İK', 'Kat 1');

-- yöntem yapısı dökülüyor odev.MaasGetir
DELIMITER //
CREATE PROCEDURE `MaasGetir`(IN p_id INT)
BEGIN
    SELECT Ad, Maas FROM Personel WHERE ID = p_id;
END//
DELIMITER ;

-- tablo yapısı dökülüyor odev.personel
CREATE TABLE IF NOT EXISTS `personel` (
  `ID` int(11) NOT NULL,
  `Ad` varchar(50) DEFAULT NULL,
  `Soyad` varchar(50) DEFAULT NULL,
  `Sehir` varchar(50) DEFAULT NULL,
  `Ulke` varchar(50) DEFAULT NULL,
  `Maas` int(11) DEFAULT NULL,
  `DepartmanID` int(11) DEFAULT NULL,
  PRIMARY KEY (`ID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- odev.personel: ~5 rows (yaklaşık) tablosu için veriler indiriliyor
INSERT INTO `personel` (`ID`, `Ad`, `Soyad`, `Sehir`, `Ulke`, `Maas`, `DepartmanID`) VALUES
	(1, 'Ahmet', 'Yılmaz', 'İstanbul', 'Türkiye', 90000, 10),
	(2, 'Ayşe', 'Kaya', 'Berlin', 'Almanya', 62000, 20),
	(3, 'Mehmet', 'Demir', 'London', 'UK', 82000, 10),
	(4, 'Fatma', 'Çelik', 'Mexico D.F.', 'Mexico', 55000, 30),
	(5, 'Ali', 'Öztürk', 'Luleå', 'Sweden', 68000, 10);

-- tablo yapısı dökülüyor odev.personelyedek
CREATE TABLE IF NOT EXISTS `personelyedek` (
  `ID` int(11) NOT NULL,
  `Ad` varchar(50) DEFAULT NULL,
  `Soyad` varchar(50) DEFAULT NULL,
  `Sehir` varchar(50) DEFAULT NULL,
  `Ulke` varchar(50) DEFAULT NULL,
  `Maas` int(11) DEFAULT NULL,
  `DepartmanID` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

-- odev.personelyedek: ~5 rows (yaklaşık) tablosu için veriler indiriliyor
INSERT INTO `personelyedek` (`ID`, `Ad`, `Soyad`, `Sehir`, `Ulke`, `Maas`, `DepartmanID`) VALUES
	(1, 'Ahmet', 'Yılmaz', 'İstanbul', 'Türkiye', 75000, 10),
	(2, 'Ayşe', 'Kaya', 'Berlin', 'Almanya', 62000, 20),
	(3, 'Mehmet', 'Demir', 'London', 'UK', 82000, 10),
	(4, 'Fatma', 'Çelik', 'Mexico D.F.', 'Mexico', 55000, 30),
	(5, 'Ali', 'Öztürk', 'Luleå', 'Sweden', 68000, 10),
	(1, 'Ahmet', 'Yılmaz', 'İstanbul', 'Türkiye', 90000, 10);

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
