SET NAMES utf8mb4;
USE `gokucell`;

CREATE TABLE IF NOT EXISTS `modelos` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `marca` varchar(50) NOT NULL,
  `modelo` varchar(100) NOT NULL,
  `imagen` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `marca_modelo` (`marca`,`modelo`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO `modelos` (`marca`, `modelo`) VALUES
('Apple', 'iPhone 11'),
('Apple', 'iPhone 11 Pro Max'),
('Apple', 'iPhone 12'),
('Apple', 'iPhone 12 Pro'),
('Apple', 'iPhone 12 Pro Max'),
('Apple', 'iPhone 13'),
('Apple', 'iPhone 13 Pro'),
('Apple', 'iPhone 13 Pro Max'),
('Apple', 'iPhone 14'),
('Apple', 'iPhone 14 Plus'),
('Apple', 'iPhone 14 Pro'),
('Apple', 'iPhone 14 Pro Max'),
('Apple', 'iPhone 15'),
('Apple', 'iPhone 15 Plus'),
('Apple', 'iPhone 15 Pro'),
('Apple', 'iPhone 15 Pro Max'),
('Apple', 'iPhone 16'),
('Apple', 'iPhone 16 Pro'),
('Apple', 'iPhone 16 Pro Max'),
('Apple', 'iPhone 17'),
('Samsung', 'Galaxy A05'),
('Samsung', 'Galaxy A05s'),
('Samsung', 'Galaxy A06'),
('Samsung', 'Galaxy A15'),
('Samsung', 'Galaxy A16'),
('Samsung', 'Galaxy A25'),
('Samsung', 'Galaxy A26'),
('Samsung', 'Galaxy A35'),
('Samsung', 'Galaxy A36'),
('Samsung', 'Galaxy A55'),
('Samsung', 'Galaxy A56'),
('Samsung', 'Galaxy S21 FE'),
('Samsung', 'Galaxy S22'),
('Samsung', 'Galaxy S23'),
('Samsung', 'Galaxy S23 FE'),
('Samsung', 'Galaxy S24'),
('Samsung', 'Galaxy S24 Ultra'),
('Samsung', 'Galaxy S25'),
('Samsung', 'Galaxy S25 Ultra'),
('Samsung', 'Galaxy Z Flip6'),
('Motorola', 'Moto E13'),
('Motorola', 'Moto E14'),
('Motorola', 'Moto E22'),
('Motorola', 'Moto E32'),
('Motorola', 'Moto G04'),
('Motorola', 'Moto G05'),
('Motorola', 'Moto G14'),
('Motorola', 'Moto G15'),
('Motorola', 'Moto G24'),
('Motorola', 'Moto G24 Power'),
('Motorola', 'Moto G34'),
('Motorola', 'Moto G54'),
('Motorola', 'Moto G55'),
('Motorola', 'Moto G64'),
('Motorola', 'Moto G84'),
('Motorola', 'Moto G85'),
('Motorola', 'Edge 40'),
('Motorola', 'Edge 50 Fusion'),
('Motorola', 'Edge 50 Pro'),
('Motorola', 'Razr 50'),
('Xiaomi', 'Redmi 12'),
('Xiaomi', 'Redmi 13'),
('Xiaomi', 'Redmi 13C'),
('Xiaomi', 'Redmi 14C'),
('Xiaomi', 'Redmi A3'),
('Xiaomi', 'Redmi A5'),
('Xiaomi', 'Redmi Note 12'),
('Xiaomi', 'Redmi Note 12 Pro'),
('Xiaomi', 'Redmi Note 13'),
('Xiaomi', 'Redmi Note 13 Pro'),
('Xiaomi', 'Redmi Note 13 Pro+'),
('Xiaomi', 'Redmi Note 14'),
('Xiaomi', 'Redmi Note 14 Pro'),
('Xiaomi', 'Redmi Note 14 Pro+'),
('Xiaomi', 'POCO X6'),
('Xiaomi', 'POCO X6 Pro'),
('Xiaomi', 'POCO X7'),
('Xiaomi', 'POCO F6'),
('Xiaomi', 'POCO M6 Pro'),
('Xiaomi', 'Xiaomi 14T'),
('Huawei', 'Y6p'),
('Huawei', 'Y7a'),
('Huawei', 'Y8p'),
('Huawei', 'Y9 Prime 2019'),
('Huawei', 'Y9a'),
('Huawei', 'P30'),
('Huawei', 'P30 Lite'),
('Huawei', 'P30 Pro'),
('Huawei', 'P40'),
('Huawei', 'P40 Lite'),
('Huawei', 'Mate 20 Lite'),
('Huawei', 'Nova 9'),
('Huawei', 'Nova 10 SE'),
('Huawei', 'Nova 11i'),
('Huawei', 'Nova 11 Pro'),
('Huawei', 'Nova 12 SE'),
('Huawei', 'Nova Y61'),
('Huawei', 'Nova Y70'),
('Huawei', 'Nova Y71'),
('Huawei', 'Nova Y72'),
('Honor', 'X5'),
('Honor', 'X5 Plus'),
('Honor', 'X6'),
('Honor', 'X6a'),
('Honor', 'X6b'),
('Honor', 'X7'),
('Honor', 'X7a'),
('Honor', 'X7b'),
('Honor', 'X8'),
('Honor', 'X8a'),
('Honor', 'X8b'),
('Honor', 'X9a'),
('Honor', 'X9b'),
('Honor', 'Magic5 Lite'),
('Honor', 'Magic6 Lite'),
('Honor', 'Magic6 Pro'),
('Honor', '90'),
('Honor', '90 Lite'),
('Honor', '200'),
('Honor', '200 Lite'),
('OPPO', 'A17'),
('OPPO', 'A18'),
('OPPO', 'A38'),
('OPPO', 'A58'),
('OPPO', 'A60'),
('OPPO', 'A78'),
('OPPO', 'A79'),
('OPPO', 'A98'),
('OPPO', 'A3'),
('OPPO', 'A3x'),
('OPPO', 'A5 Pro'),
('OPPO', 'Reno 8'),
('OPPO', 'Reno 8T'),
('OPPO', 'Reno 10'),
('OPPO', 'Reno 11'),
('OPPO', 'Reno 11F'),
('OPPO', 'Reno 12'),
('OPPO', 'Reno 12F'),
('OPPO', 'Reno 13'),
('OPPO', 'Find X8'),
('Realme', 'C51'),
('Realme', 'C53'),
('Realme', 'C55'),
('Realme', 'C61'),
('Realme', 'C63'),
('Realme', 'C65'),
('Realme', 'C67'),
('Realme', 'C75'),
('Realme', 'Note 50'),
('Realme', 'Note 60'),
('Realme', '11'),
('Realme', '11 Pro'),
('Realme', '12'),
('Realme', '12 Pro'),
('Realme', '12 Pro+'),
('Realme', '13'),
('Realme', '13 Pro'),
('Realme', '14 Pro'),
('Realme', 'GT 6'),
('Realme', 'Narzo 70');

UPDATE `modelos` SET `imagen` = CASE CONCAT(`marca`, '|', `modelo`)
  WHEN 'Apple|iPhone 11' THEN 'img/modelos/apple-iphone-11.jpg'
  WHEN 'Apple|iPhone 11 Pro Max' THEN 'img/modelos/apple-iphone-11-pro-max.jpg'
  WHEN 'Apple|iPhone 12' THEN 'img/modelos/apple-iphone-12.jpg'
  WHEN 'Apple|iPhone 12 Pro' THEN 'img/modelos/apple-iphone-12-pro.jpg'
  WHEN 'Apple|iPhone 12 Pro Max' THEN 'img/modelos/apple-iphone-12-pro-max.jpg'
  WHEN 'Apple|iPhone 13' THEN 'img/modelos/apple-iphone-13.jpg'
  WHEN 'Apple|iPhone 13 Pro' THEN 'img/modelos/apple-iphone-13-pro.jpg'
  WHEN 'Apple|iPhone 13 Pro Max' THEN 'img/modelos/apple-iphone-13-pro-max.jpg'
  WHEN 'Apple|iPhone 14' THEN 'img/modelos/apple-iphone-14.jpg'
  WHEN 'Apple|iPhone 14 Plus' THEN 'img/modelos/apple-iphone-14-plus.jpg'
  WHEN 'Apple|iPhone 14 Pro' THEN 'img/modelos/apple-iphone-14-pro.jpg'
  WHEN 'Apple|iPhone 14 Pro Max' THEN 'img/modelos/apple-iphone-14-pro-max.jpg'
  WHEN 'Apple|iPhone 15' THEN 'img/modelos/apple-iphone-15.jpg'
  WHEN 'Apple|iPhone 15 Plus' THEN 'img/modelos/apple-iphone-15-plus.jpg'
  WHEN 'Apple|iPhone 15 Pro' THEN 'img/modelos/apple-iphone-15-pro.jpg'
  WHEN 'Apple|iPhone 15 Pro Max' THEN 'img/modelos/apple-iphone-15-pro-max.jpg'
  WHEN 'Apple|iPhone 16' THEN 'img/modelos/apple-iphone-16.jpg'
  WHEN 'Apple|iPhone 16 Pro' THEN 'img/modelos/apple-iphone-16-pro.jpg'
  WHEN 'Apple|iPhone 16 Pro Max' THEN 'img/modelos/apple-iphone-16-pro-max.jpg'
  WHEN 'Apple|iPhone 17' THEN 'img/modelos/apple-iphone-17.jpg'
  WHEN 'Samsung|Galaxy A05' THEN 'img/modelos/samsung-galaxy-a05.jpg'
  WHEN 'Samsung|Galaxy A05s' THEN 'img/modelos/samsung-galaxy-a05s.jpg'
  WHEN 'Samsung|Galaxy A06' THEN 'img/modelos/samsung-galaxy-a06.jpg'
  WHEN 'Samsung|Galaxy A15' THEN 'img/modelos/samsung-galaxy-a15.jpg'
  WHEN 'Samsung|Galaxy A16' THEN 'img/modelos/samsung-galaxy-a16.jpg'
  WHEN 'Samsung|Galaxy A25' THEN 'img/modelos/samsung-galaxy-a25.jpg'
  WHEN 'Samsung|Galaxy A26' THEN 'img/modelos/samsung-galaxy-a26.jpg'
  WHEN 'Samsung|Galaxy A35' THEN 'img/modelos/samsung-galaxy-a35.jpg'
  WHEN 'Samsung|Galaxy A36' THEN 'img/modelos/samsung-galaxy-a36.jpg'
  WHEN 'Samsung|Galaxy A55' THEN 'img/modelos/samsung-galaxy-a55.jpg'
  WHEN 'Samsung|Galaxy A56' THEN 'img/modelos/samsung-galaxy-a56.jpg'
  WHEN 'Samsung|Galaxy S21 FE' THEN 'img/modelos/samsung-galaxy-s21-fe.jpg'
  WHEN 'Samsung|Galaxy S22' THEN 'img/modelos/samsung-galaxy-s22.jpg'
  WHEN 'Samsung|Galaxy S23' THEN 'img/modelos/samsung-galaxy-s23.jpg'
  WHEN 'Samsung|Galaxy S23 FE' THEN 'img/modelos/samsung-galaxy-s23-fe.jpg'
  WHEN 'Samsung|Galaxy S24' THEN 'img/modelos/samsung-galaxy-s24.jpg'
  WHEN 'Samsung|Galaxy S24 Ultra' THEN 'img/modelos/samsung-galaxy-s24-ultra.jpg'
  WHEN 'Samsung|Galaxy S25' THEN 'img/modelos/samsung-galaxy-s25.jpg'
  WHEN 'Samsung|Galaxy S25 Ultra' THEN 'img/modelos/samsung-galaxy-s25-ultra.jpg'
  WHEN 'Samsung|Galaxy Z Flip6' THEN 'img/modelos/samsung-galaxy-z-flip6.jpg'
  WHEN 'Motorola|Moto E13' THEN 'img/modelos/motorola-moto-e13.jpg'
  WHEN 'Motorola|Moto E14' THEN 'img/modelos/motorola-moto-e14.jpg'
  WHEN 'Motorola|Moto E22' THEN 'img/modelos/motorola-moto-e22.jpg'
  WHEN 'Motorola|Moto E32' THEN 'img/modelos/motorola-moto-e32.jpg'
  WHEN 'Motorola|Moto G04' THEN 'img/modelos/motorola-moto-g04.jpg'
  WHEN 'Motorola|Moto G05' THEN 'img/modelos/motorola-moto-g05.jpg'
  WHEN 'Motorola|Moto G14' THEN 'img/modelos/motorola-moto-g14.jpg'
  WHEN 'Motorola|Moto G15' THEN 'img/modelos/motorola-moto-g15.jpg'
  WHEN 'Motorola|Moto G24' THEN 'img/modelos/motorola-moto-g24.jpg'
  WHEN 'Motorola|Moto G24 Power' THEN 'img/modelos/motorola-moto-g24-power.jpg'
  WHEN 'Motorola|Moto G34' THEN 'img/modelos/motorola-moto-g34.jpg'
  WHEN 'Motorola|Moto G54' THEN 'img/modelos/motorola-moto-g54.jpg'
  WHEN 'Motorola|Moto G55' THEN 'img/modelos/motorola-moto-g55.jpg'
  WHEN 'Motorola|Moto G64' THEN 'img/modelos/motorola-moto-g64.jpg'
  WHEN 'Motorola|Moto G84' THEN 'img/modelos/motorola-moto-g84.jpg'
  WHEN 'Motorola|Moto G85' THEN 'img/modelos/motorola-moto-g85.jpg'
  WHEN 'Motorola|Edge 40' THEN 'img/modelos/motorola-edge-40.jpg'
  WHEN 'Motorola|Edge 50 Fusion' THEN 'img/modelos/motorola-edge-50-fusion.jpg'
  WHEN 'Motorola|Edge 50 Pro' THEN 'img/modelos/motorola-edge-50-pro.jpg'
  WHEN 'Motorola|Razr 50' THEN 'img/modelos/motorola-razr-50.jpg'
  WHEN 'Xiaomi|Redmi 12' THEN 'img/modelos/xiaomi-redmi-12.jpg'
  WHEN 'Xiaomi|Redmi 13' THEN 'img/modelos/xiaomi-redmi-13.jpg'
  WHEN 'Xiaomi|Redmi 13C' THEN 'img/modelos/xiaomi-redmi-13c.jpg'
  WHEN 'Xiaomi|Redmi 14C' THEN 'img/modelos/xiaomi-redmi-14c.jpg'
  WHEN 'Xiaomi|Redmi A3' THEN 'img/modelos/xiaomi-redmi-a3.jpg'
  WHEN 'Xiaomi|Redmi A5' THEN 'img/modelos/xiaomi-redmi-a5.jpg'
  WHEN 'Xiaomi|Redmi Note 12' THEN 'img/modelos/xiaomi-redmi-note-12.jpg'
  WHEN 'Xiaomi|Redmi Note 12 Pro' THEN 'img/modelos/xiaomi-redmi-note-12-pro.jpg'
  WHEN 'Xiaomi|Redmi Note 13' THEN 'img/modelos/xiaomi-redmi-note-13.jpg'
  WHEN 'Xiaomi|Redmi Note 13 Pro' THEN 'img/modelos/xiaomi-redmi-note-13-pro.jpg'
  WHEN 'Xiaomi|Redmi Note 13 Pro+' THEN 'img/modelos/xiaomi-redmi-note-13-pro-plus.jpg'
  WHEN 'Xiaomi|Redmi Note 14' THEN 'img/modelos/xiaomi-redmi-note-14.jpg'
  WHEN 'Xiaomi|Redmi Note 14 Pro' THEN 'img/modelos/xiaomi-redmi-note-14-pro.jpg'
  WHEN 'Xiaomi|Redmi Note 14 Pro+' THEN 'img/modelos/xiaomi-redmi-note-14-pro-plus.jpg'
  WHEN 'Xiaomi|POCO X6' THEN 'img/modelos/xiaomi-poco-x6.jpg'
  WHEN 'Xiaomi|POCO X6 Pro' THEN 'img/modelos/xiaomi-poco-x6-pro.jpg'
  WHEN 'Xiaomi|POCO X7' THEN 'img/modelos/xiaomi-poco-x7.jpg'
  WHEN 'Xiaomi|POCO F6' THEN 'img/modelos/xiaomi-poco-f6.jpg'
  WHEN 'Xiaomi|POCO M6 Pro' THEN 'img/modelos/xiaomi-poco-m6-pro.jpg'
  WHEN 'Xiaomi|Xiaomi 14T' THEN 'img/modelos/xiaomi-xiaomi-14t.jpg'
  WHEN 'Huawei|Y6p' THEN 'img/modelos/huawei-y6p.jpg'
  WHEN 'Huawei|Y7a' THEN 'img/modelos/huawei-y7a.jpg'
  WHEN 'Huawei|Y8p' THEN 'img/modelos/huawei-y8p.jpg'
  WHEN 'Huawei|Y9 Prime 2019' THEN 'img/modelos/huawei-y9-prime-2019.jpg'
  WHEN 'Huawei|Y9a' THEN 'img/modelos/huawei-y9a.jpg'
  WHEN 'Huawei|P30' THEN 'img/modelos/huawei-p30.jpg'
  WHEN 'Huawei|P30 Lite' THEN 'img/modelos/huawei-p30-lite.jpg'
  WHEN 'Huawei|P30 Pro' THEN 'img/modelos/huawei-p30-pro.jpg'
  WHEN 'Huawei|P40' THEN 'img/modelos/huawei-p40.jpg'
  WHEN 'Huawei|P40 Lite' THEN 'img/modelos/huawei-p40-lite.jpg'
  WHEN 'Huawei|Mate 20 Lite' THEN 'img/modelos/huawei-mate-20-lite.jpg'
  WHEN 'Huawei|Nova 9' THEN 'img/modelos/huawei-nova-9.jpg'
  WHEN 'Huawei|Nova 10 SE' THEN 'img/modelos/huawei-nova-10-se.jpg'
  WHEN 'Huawei|Nova 11i' THEN 'img/modelos/huawei-nova-11i.jpg'
  WHEN 'Huawei|Nova 11 Pro' THEN 'img/modelos/huawei-nova-11-pro.jpg'
  WHEN 'Huawei|Nova 12 SE' THEN 'img/modelos/huawei-nova-12-se.jpg'
  WHEN 'Huawei|Nova Y61' THEN 'img/modelos/huawei-nova-y61.jpg'
  WHEN 'Huawei|Nova Y71' THEN 'img/modelos/huawei-nova-y71.jpg'
  WHEN 'Huawei|Nova Y72' THEN 'img/modelos/huawei-nova-y72.jpg'
  WHEN 'Honor|X5' THEN 'img/modelos/honor-x5.jpg'
  WHEN 'Honor|X5 Plus' THEN 'img/modelos/honor-x5-plus.jpg'
  WHEN 'Honor|X6' THEN 'img/modelos/honor-x6.jpg'
  WHEN 'Honor|X6a' THEN 'img/modelos/honor-x6a.jpg'
  WHEN 'Honor|X6b' THEN 'img/modelos/honor-x6b.jpg'
  WHEN 'Honor|X7' THEN 'img/modelos/honor-x7.jpg'
  WHEN 'Honor|X7a' THEN 'img/modelos/honor-x7a.jpg'
  WHEN 'Honor|X7b' THEN 'img/modelos/honor-x7b.jpg'
  WHEN 'Honor|X8' THEN 'img/modelos/honor-x8.jpg'
  WHEN 'Honor|X8a' THEN 'img/modelos/honor-x8a.jpg'
  WHEN 'Honor|X8b' THEN 'img/modelos/honor-x8b.jpg'
  WHEN 'Honor|X9a' THEN 'img/modelos/honor-x9a.jpg'
  WHEN 'Honor|X9b' THEN 'img/modelos/honor-x9b.jpg'
  WHEN 'Honor|Magic5 Lite' THEN 'img/modelos/honor-magic5-lite.jpg'
  WHEN 'Honor|Magic6 Lite' THEN 'img/modelos/honor-magic6-lite.jpg'
  WHEN 'Honor|Magic6 Pro' THEN 'img/modelos/honor-magic6-pro.jpg'
  WHEN 'Honor|90' THEN 'img/modelos/honor-90.jpg'
  WHEN 'Honor|90 Lite' THEN 'img/modelos/honor-90-lite.jpg'
  WHEN 'Honor|200' THEN 'img/modelos/honor-200.jpg'
  WHEN 'Honor|200 Lite' THEN 'img/modelos/honor-200-lite.jpg'
  WHEN 'OPPO|A17' THEN 'img/modelos/oppo-a17.jpg'
  WHEN 'OPPO|A18' THEN 'img/modelos/oppo-a18.jpg'
  WHEN 'OPPO|A38' THEN 'img/modelos/oppo-a38.jpg'
  WHEN 'OPPO|A58' THEN 'img/modelos/oppo-a58.jpg'
  WHEN 'OPPO|A60' THEN 'img/modelos/oppo-a60.jpg'
  WHEN 'OPPO|A78' THEN 'img/modelos/oppo-a78.jpg'
  WHEN 'OPPO|A79' THEN 'img/modelos/oppo-a79.jpg'
  WHEN 'OPPO|A98' THEN 'img/modelos/oppo-a98.jpg'
  WHEN 'OPPO|A3' THEN 'img/modelos/oppo-a3.jpg'
  WHEN 'OPPO|A3x' THEN 'img/modelos/oppo-a3x.jpg'
  WHEN 'OPPO|A5 Pro' THEN 'img/modelos/oppo-a5-pro.jpg'
  WHEN 'OPPO|Reno 8' THEN 'img/modelos/oppo-reno-8.jpg'
  WHEN 'OPPO|Reno 8T' THEN 'img/modelos/oppo-reno-8t.jpg'
  WHEN 'OPPO|Reno 10' THEN 'img/modelos/oppo-reno-10.jpg'
  WHEN 'OPPO|Reno 11' THEN 'img/modelos/oppo-reno-11.jpg'
  WHEN 'OPPO|Reno 11F' THEN 'img/modelos/oppo-reno-11f.jpg'
  WHEN 'OPPO|Reno 12' THEN 'img/modelos/oppo-reno-12.jpg'
  WHEN 'OPPO|Reno 12F' THEN 'img/modelos/oppo-reno-12f.jpg'
  WHEN 'OPPO|Reno 13' THEN 'img/modelos/oppo-reno-13.jpg'
  WHEN 'OPPO|Find X8' THEN 'img/modelos/oppo-find-x8.jpg'
  WHEN 'Realme|C51' THEN 'img/modelos/realme-c51.jpg'
  WHEN 'Realme|C53' THEN 'img/modelos/realme-c53.jpg'
  WHEN 'Realme|C55' THEN 'img/modelos/realme-c55.jpg'
  WHEN 'Realme|C61' THEN 'img/modelos/realme-c61.jpg'
  WHEN 'Realme|C63' THEN 'img/modelos/realme-c63.jpg'
  WHEN 'Realme|C65' THEN 'img/modelos/realme-c65.jpg'
  WHEN 'Realme|C67' THEN 'img/modelos/realme-c67.jpg'
  WHEN 'Realme|C75' THEN 'img/modelos/realme-c75.jpg'
  WHEN 'Realme|Note 50' THEN 'img/modelos/realme-note-50.jpg'
  WHEN 'Realme|Note 60' THEN 'img/modelos/realme-note-60.jpg'
  WHEN 'Realme|11' THEN 'img/modelos/realme-11.jpg'
  WHEN 'Realme|11 Pro' THEN 'img/modelos/realme-11-pro.jpg'
  WHEN 'Realme|12' THEN 'img/modelos/realme-12.jpg'
  WHEN 'Realme|12 Pro' THEN 'img/modelos/realme-12-pro.jpg'
  WHEN 'Realme|12 Pro+' THEN 'img/modelos/realme-12-pro-plus.jpg'
  WHEN 'Realme|13' THEN 'img/modelos/realme-13.jpg'
  WHEN 'Realme|13 Pro' THEN 'img/modelos/realme-13-pro.jpg'
  WHEN 'Realme|14 Pro' THEN 'img/modelos/realme-14-pro.jpg'
  WHEN 'Realme|GT 6' THEN 'img/modelos/realme-gt-6.jpg'
  WHEN 'Realme|Narzo 70' THEN 'img/modelos/realme-narzo-70.jpg'
  WHEN 'Huawei|Nova Y70' THEN 'img/modelos/huawei-nova-y70.jpg'
  ELSE `imagen` END
WHERE `imagen` IS NULL OR `imagen` = '';

SET @c := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'telefonos' AND COLUMN_NAME = 'reparacion');
SET @s := IF(@c = 0, 'ALTER TABLE `telefonos` ADD COLUMN `reparacion` varchar(100) DEFAULT NULL AFTER `estado`', 'DO 0');
PREPARE p FROM @s; EXECUTE p; DEALLOCATE PREPARE p;

SET @c := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'telefonos' AND COLUMN_NAME = 'problema');
SET @s := IF(@c > 0, 'UPDATE `telefonos` SET `diagnostico` = TRIM(CONCAT_WS(''. '', NULLIF(`problema`, ''''), NULLIF(`diagnostico`, ''''))) WHERE `problema` IS NOT NULL AND `problema` <> ''''', 'DO 0');
PREPARE p FROM @s; EXECUTE p; DEALLOCATE PREPARE p;

SET @c := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'telefonos' AND COLUMN_NAME = 'problema');
SET @s := IF(@c > 0, 'ALTER TABLE `telefonos` DROP COLUMN `problema`', 'DO 0');
PREPARE p FROM @s; EXECUTE p; DEALLOCATE PREPARE p;

SET @c := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'productos' AND COLUMN_NAME = 'existencias');
SET @s := IF(@c > 0, 'ALTER TABLE `productos` DROP COLUMN `existencias`', 'DO 0');
PREPARE p FROM @s; EXECUTE p; DEALLOCATE PREPARE p;

SET @c := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'productos' AND COLUMN_NAME = 'minimo');
SET @s := IF(@c > 0, 'ALTER TABLE `productos` DROP COLUMN `minimo`', 'DO 0');
PREPARE p FROM @s; EXECUTE p; DEALLOCATE PREPARE p;

SET @c := (SELECT COUNT(*) FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'productos' AND COLUMN_NAME = 'costo');
SET @s := IF(@c > 0, 'ALTER TABLE `productos` DROP COLUMN `costo`', 'DO 0');
PREPARE p FROM @s; EXECUTE p; DEALLOCATE PREPARE p;

ALTER TABLE `productos` MODIFY `precio` decimal(10,2) DEFAULT NULL;

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Power bank multicable', 'Power banks', '1HORA', NULL, 'img/productos/power-bank-multicable.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Power bank multicable');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Cable trenzado USB-C a Lightning', 'Cables', '1HORA', NULL, 'img/productos/cable-usb-c-lightning-trenzado-blanco.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Cable trenzado USB-C a Lightning');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Bocina Bluetooth compacta', 'Bocinas', '1HORA', NULL, 'img/productos/bocina-bluetooth-compacta-roja.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Bocina Bluetooth compacta');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Power bank con cables integrados', 'Power banks', '1HORA', NULL, 'img/productos/power-bank-cables-integrados.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Power bank con cables integrados');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Audífonos inalámbricos TWS blancos', 'Audífonos', '1HORA', NULL, 'img/productos/audifonos-tws-blancos.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Audífonos inalámbricos TWS blancos');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Audífonos inalámbricos tipo diadema', 'Audífonos', '1HORA', NULL, 'img/productos/audifonos-diadema-inalambricos.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Audífonos inalámbricos tipo diadema');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Audífonos alámbricos negros', 'Audífonos', '1HORA', NULL, 'img/productos/audifonos-alambricos-negros.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Audífonos alámbricos negros');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Bocina Bluetooth con iluminación', 'Bocinas', '1HORA', NULL, 'img/productos/bocina-bluetooth-luz-rgb.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Bocina Bluetooth con iluminación');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Bocina Bluetooth portátil', 'Bocinas', '1HORA', NULL, 'img/productos/bocina-bluetooth-portatil.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Bocina Bluetooth portátil');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Cable trenzado USB-C a USB-C', 'Cables', '1HORA', NULL, 'img/productos/cable-usb-c-usb-c-trenzado-negro.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Cable trenzado USB-C a USB-C');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Cargador inalámbrico magnético', 'Cargadores inalámbricos', '1HORA', NULL, 'img/productos/cargador-inalambrico-magnetico.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Cargador inalámbrico magnético');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Audífonos inalámbricos TWS negros', 'Audífonos', '1HORA', NULL, 'img/productos/audifonos-tws-negros.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Audífonos inalámbricos TWS negros');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Power bank magnético', 'Power banks', '1HORA', NULL, 'img/productos/power-bank-magnetico.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Power bank magnético');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT 'CAB248', 'Cable trenzado USB-A a Micro-USB de 1 m', 'Cables', '1HORA', NULL, 'img/productos/cable-cab248-usb-a-micro-usb.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Cable trenzado USB-A a Micro-USB de 1 m');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT 'CAB252', 'Cable USB-C a USB-C de 1 m', 'Cables', '1HORA', NULL, 'img/productos/cable-cab252-usb-c-usb-c.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Cable USB-C a USB-C de 1 m');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT 'CAB264', 'Cable trenzado USB-A a USB-C de 2 m', 'Cables', '1HORA', NULL, 'img/productos/cable-cab264-usb-a-usb-c.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Cable trenzado USB-A a USB-C de 2 m');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT 'PR132', 'Pilas AA 1HORA', 'Pilas', '1HORA', NULL, 'img/productos/pilas-aa-1hora-pr132.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Pilas AA 1HORA');

INSERT INTO `productos` (`codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`)
SELECT NULL, 'Audífonos alámbricos blancos USB-C', 'Audífonos', '1HORA', NULL, 'img/productos/audifonos-alambricos-blancos-usb-c.webp', 1 FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `productos` WHERE `nombre` = 'Audífonos alámbricos blancos USB-C');

INSERT INTO `telefonos` (`codigo_consulta`, `cliente`, `contacto`, `marca`, `modelo`, `fecha_recepcion`, `estado`, `reparacion`, `diagnostico`, `foto`, `fecha_entrega`)
SELECT 'GOK-7KX2MQ', 'Ana Rodríguez', '8888-1201', 'Samsung', 'Galaxy A15', '2026-12-01', 'Recibido', 'Cambio de pantalla', 'La pantalla no responde al tacto.', NULL, NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `telefonos` WHERE `codigo_consulta` = 'GOK-7KX2MQ');

INSERT INTO `telefonos` (`codigo_consulta`, `cliente`, `contacto`, `marca`, `modelo`, `fecha_recepcion`, `estado`, `reparacion`, `diagnostico`, `foto`, `fecha_entrega`)
SELECT 'GOK-R4P9TD', 'Carlos Méndez', '8888-1202', 'Apple', 'iPhone 13', '2026-12-02', 'En revisión', 'Cambio de entrada de carga', 'No carga. Se revisa el puerto de carga.', NULL, NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `telefonos` WHERE `codigo_consulta` = 'GOK-R4P9TD');

INSERT INTO `telefonos` (`codigo_consulta`, `cliente`, `contacto`, `marca`, `modelo`, `fecha_recepcion`, `estado`, `reparacion`, `diagnostico`, `foto`, `fecha_entrega`)
SELECT 'GOK-H6W3ZN', 'María Solano', '8888-1203', 'Motorola', 'Moto G54', '2026-12-02', 'En reparación', 'Cambio de pantalla', 'Pantalla quebrada. Se cambia el módulo completo.', NULL, NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `telefonos` WHERE `codigo_consulta` = 'GOK-H6W3ZN');

INSERT INTO `telefonos` (`codigo_consulta`, `cliente`, `contacto`, `marca`, `modelo`, `fecha_recepcion`, `estado`, `reparacion`, `diagnostico`, `foto`, `fecha_entrega`)
SELECT 'GOK-B8N5JC', 'José Araya', '8888-1204', 'Xiaomi', 'Redmi Note 13', '2026-12-03', 'Listo para entregar', 'Cambio de cámara', 'Cámara trasera borrosa. Se cambió el lente.', NULL, NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `telefonos` WHERE `codigo_consulta` = 'GOK-B8N5JC');

INSERT INTO `telefonos` (`codigo_consulta`, `cliente`, `contacto`, `marca`, `modelo`, `fecha_recepcion`, `estado`, `reparacion`, `diagnostico`, `foto`, `fecha_entrega`)
SELECT 'GOK-Q2V7LS', 'Laura Jiménez', '8888-1205', 'Samsung', 'Galaxy S23', '2026-11-28', 'Entregado', 'Cambio de batería', 'Batería nueva instalada.', NULL, '2026-11-30' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `telefonos` WHERE `codigo_consulta` = 'GOK-Q2V7LS');

INSERT INTO `telefonos` (`codigo_consulta`, `cliente`, `contacto`, `marca`, `modelo`, `fecha_recepcion`, `estado`, `reparacion`, `diagnostico`, `foto`, `fecha_entrega`)
SELECT 'GOK-T9F4YA', 'Daniel Vargas', '8888-1206', 'Huawei', 'Y9a', '2026-12-04', 'Recibido', NULL, 'No enciende. Pendiente de revisión.', NULL, NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `telefonos` WHERE `codigo_consulta` = 'GOK-T9F4YA');

INSERT INTO `telefonos` (`codigo_consulta`, `cliente`, `contacto`, `marca`, `modelo`, `fecha_recepcion`, `estado`, `reparacion`, `diagnostico`, `foto`, `fecha_entrega`)
SELECT 'GOK-M3C8RE', 'Sofía Castro', '8888-1207', 'Apple', 'iPhone 11', '2026-12-05', 'En revisión', 'Cambio de botón de encendido', 'El botón de encendido no responde.', NULL, NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `telefonos` WHERE `codigo_consulta` = 'GOK-M3C8RE');

INSERT INTO `telefonos` (`codigo_consulta`, `cliente`, `contacto`, `marca`, `modelo`, `fecha_recepcion`, `estado`, `reparacion`, `diagnostico`, `foto`, `fecha_entrega`)
SELECT 'GOK-W5J2KP', 'Kevin Rojas', '8888-1208', 'OPPO', 'A58', '2026-12-05', 'En reparación', 'Limpieza por humedad', 'Se mojó y no da imagen. Se limpia la placa.', NULL, NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `telefonos` WHERE `codigo_consulta` = 'GOK-W5J2KP');

INSERT INTO `telefonos` (`codigo_consulta`, `cliente`, `contacto`, `marca`, `modelo`, `fecha_recepcion`, `estado`, `reparacion`, `diagnostico`, `foto`, `fecha_entrega`)
SELECT 'GOK-D7G6HU', 'Valeria Mora', '8888-1209', 'Honor', 'X8b', '2026-12-06', 'Listo para entregar', 'Cambio de auricular', 'No se escuchaba en llamadas.', NULL, NULL FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `telefonos` WHERE `codigo_consulta` = 'GOK-D7G6HU');

INSERT INTO `telefonos` (`codigo_consulta`, `cliente`, `contacto`, `marca`, `modelo`, `fecha_recepcion`, `estado`, `reparacion`, `diagnostico`, `foto`, `fecha_entrega`)
SELECT 'GOK-N4S8VB', 'Esteban Chaves', '8888-1210', 'Realme', 'C55', '2026-11-25', 'Entregado', 'Cambio de entrada de carga', 'Puerto de carga flojo. Se cambió.', NULL, '2026-11-27' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `telefonos` WHERE `codigo_consulta` = 'GOK-N4S8VB');

INSERT INTO `garantias` (`telefono_id`, `cliente`, `contacto`, `equipo`, `tipo`, `fecha_inicio`, `fecha_vencimiento`, `duracion_meses`, `observaciones`, `automatica`)
SELECT t.`id`, 'Laura Jiménez', '8888-1205', 'Samsung Galaxy S23', 'Servicio técnico', '2026-11-30', '2026-12-30', 1, 'Garantía inicial de 1 mes. Podés modificar su período y observaciones desde el módulo Garantías.', 1 FROM `telefonos` t WHERE t.`codigo_consulta` = 'GOK-Q2V7LS' AND NOT EXISTS (SELECT 1 FROM `garantias` g WHERE g.`telefono_id` = t.`id`);

INSERT INTO `garantias` (`telefono_id`, `cliente`, `contacto`, `equipo`, `tipo`, `fecha_inicio`, `fecha_vencimiento`, `duracion_meses`, `observaciones`, `automatica`)
SELECT t.`id`, 'Esteban Chaves', '8888-1210', 'Realme C55', 'Servicio técnico', '2026-11-27', '2026-12-27', 1, 'Garantía inicial de 1 mes. Podés modificar su período y observaciones desde el módulo Garantías.', 1 FROM `telefonos` t WHERE t.`codigo_consulta` = 'GOK-N4S8VB' AND NOT EXISTS (SELECT 1 FROM `garantias` g WHERE g.`telefono_id` = t.`id`);
