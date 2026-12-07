SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

CREATE DATABASE IF NOT EXISTS `gokucell` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE `gokucell`;

CREATE TABLE `garantias` (
  `id` int(11) NOT NULL,
  `telefono_id` int(11) DEFAULT NULL,
  `cliente` varchar(100) NOT NULL,
  `contacto` varchar(30) DEFAULT NULL,
  `equipo` varchar(150) DEFAULT NULL,
  `tipo` varchar(50) DEFAULT 'Servicio técnico',
  `fecha_inicio` date DEFAULT NULL,
  `fecha_vencimiento` date DEFAULT NULL,
  `duracion_meses` int(11) DEFAULT NULL,
  `observaciones` text DEFAULT NULL,
  `automatica` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `garantias` (`id`, `telefono_id`, `cliente`, `contacto`, `equipo`, `tipo`, `fecha_inicio`, `fecha_vencimiento`, `duracion_meses`, `observaciones`, `automatica`) VALUES
(1, 5, 'Laura Jiménez', '8888-1205', 'Samsung Galaxy S23', 'Servicio técnico', '2026-11-30', '2026-12-30', 1, 'Garantía inicial de 1 mes. Podés modificar su período y observaciones desde el módulo Garantías.', 1),
(2, 10, 'Esteban Chaves', '8888-1210', 'Realme C55', 'Servicio técnico', '2026-11-27', '2026-12-27', 1, 'Garantía inicial de 1 mes. Podés modificar su período y observaciones desde el módulo Garantías.', 1);

CREATE TABLE `modelos` (
  `id` int(11) NOT NULL,
  `marca` varchar(50) NOT NULL,
  `modelo` varchar(100) NOT NULL,
  `imagen` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `modelos` (`id`, `marca`, `modelo`, `imagen`) VALUES
(1, 'Apple', 'iPhone 11', 'img/modelos/apple-iphone-11.jpg'),
(2, 'Apple', 'iPhone 11 Pro Max', 'img/modelos/apple-iphone-11-pro-max.jpg'),
(3, 'Apple', 'iPhone 12', 'img/modelos/apple-iphone-12.jpg'),
(4, 'Apple', 'iPhone 12 Pro', 'img/modelos/apple-iphone-12-pro.jpg'),
(5, 'Apple', 'iPhone 12 Pro Max', 'img/modelos/apple-iphone-12-pro-max.jpg'),
(6, 'Apple', 'iPhone 13', 'img/modelos/apple-iphone-13.jpg'),
(7, 'Apple', 'iPhone 13 Pro', 'img/modelos/apple-iphone-13-pro.jpg'),
(8, 'Apple', 'iPhone 13 Pro Max', 'img/modelos/apple-iphone-13-pro-max.jpg'),
(9, 'Apple', 'iPhone 14', 'img/modelos/apple-iphone-14.jpg'),
(10, 'Apple', 'iPhone 14 Plus', 'img/modelos/apple-iphone-14-plus.jpg'),
(11, 'Apple', 'iPhone 14 Pro', 'img/modelos/apple-iphone-14-pro.jpg'),
(12, 'Apple', 'iPhone 14 Pro Max', 'img/modelos/apple-iphone-14-pro-max.jpg'),
(13, 'Apple', 'iPhone 15', 'img/modelos/apple-iphone-15.jpg'),
(14, 'Apple', 'iPhone 15 Plus', 'img/modelos/apple-iphone-15-plus.jpg'),
(15, 'Apple', 'iPhone 15 Pro', 'img/modelos/apple-iphone-15-pro.jpg'),
(16, 'Apple', 'iPhone 15 Pro Max', 'img/modelos/apple-iphone-15-pro-max.jpg'),
(17, 'Apple', 'iPhone 16', 'img/modelos/apple-iphone-16.jpg'),
(18, 'Apple', 'iPhone 16 Pro', 'img/modelos/apple-iphone-16-pro.jpg'),
(19, 'Apple', 'iPhone 16 Pro Max', 'img/modelos/apple-iphone-16-pro-max.jpg'),
(20, 'Apple', 'iPhone 17', 'img/modelos/apple-iphone-17.jpg'),
(21, 'Samsung', 'Galaxy A05', 'img/modelos/samsung-galaxy-a05.jpg'),
(22, 'Samsung', 'Galaxy A05s', 'img/modelos/samsung-galaxy-a05s.jpg'),
(23, 'Samsung', 'Galaxy A06', 'img/modelos/samsung-galaxy-a06.jpg'),
(24, 'Samsung', 'Galaxy A15', 'img/modelos/samsung-galaxy-a15.jpg'),
(25, 'Samsung', 'Galaxy A16', 'img/modelos/samsung-galaxy-a16.jpg'),
(26, 'Samsung', 'Galaxy A25', 'img/modelos/samsung-galaxy-a25.jpg'),
(27, 'Samsung', 'Galaxy A26', 'img/modelos/samsung-galaxy-a26.jpg'),
(28, 'Samsung', 'Galaxy A35', 'img/modelos/samsung-galaxy-a35.jpg'),
(29, 'Samsung', 'Galaxy A36', 'img/modelos/samsung-galaxy-a36.jpg'),
(30, 'Samsung', 'Galaxy A55', 'img/modelos/samsung-galaxy-a55.jpg'),
(31, 'Samsung', 'Galaxy A56', 'img/modelos/samsung-galaxy-a56.jpg'),
(32, 'Samsung', 'Galaxy S21 FE', 'img/modelos/samsung-galaxy-s21-fe.jpg'),
(33, 'Samsung', 'Galaxy S22', 'img/modelos/samsung-galaxy-s22.jpg'),
(34, 'Samsung', 'Galaxy S23', 'img/modelos/samsung-galaxy-s23.jpg'),
(35, 'Samsung', 'Galaxy S23 FE', 'img/modelos/samsung-galaxy-s23-fe.jpg'),
(36, 'Samsung', 'Galaxy S24', 'img/modelos/samsung-galaxy-s24.jpg'),
(37, 'Samsung', 'Galaxy S24 Ultra', 'img/modelos/samsung-galaxy-s24-ultra.jpg'),
(38, 'Samsung', 'Galaxy S25', 'img/modelos/samsung-galaxy-s25.jpg'),
(39, 'Samsung', 'Galaxy S25 Ultra', 'img/modelos/samsung-galaxy-s25-ultra.jpg'),
(40, 'Samsung', 'Galaxy Z Flip6', 'img/modelos/samsung-galaxy-z-flip6.jpg'),
(41, 'Motorola', 'Moto E13', 'img/modelos/motorola-moto-e13.jpg'),
(42, 'Motorola', 'Moto E14', 'img/modelos/motorola-moto-e14.jpg'),
(43, 'Motorola', 'Moto E22', 'img/modelos/motorola-moto-e22.jpg'),
(44, 'Motorola', 'Moto E32', 'img/modelos/motorola-moto-e32.jpg'),
(45, 'Motorola', 'Moto G04', 'img/modelos/motorola-moto-g04.jpg'),
(46, 'Motorola', 'Moto G05', 'img/modelos/motorola-moto-g05.jpg'),
(47, 'Motorola', 'Moto G14', 'img/modelos/motorola-moto-g14.jpg'),
(48, 'Motorola', 'Moto G15', 'img/modelos/motorola-moto-g15.jpg'),
(49, 'Motorola', 'Moto G24', 'img/modelos/motorola-moto-g24.jpg'),
(50, 'Motorola', 'Moto G24 Power', 'img/modelos/motorola-moto-g24-power.jpg'),
(51, 'Motorola', 'Moto G34', 'img/modelos/motorola-moto-g34.jpg'),
(52, 'Motorola', 'Moto G54', 'img/modelos/motorola-moto-g54.jpg'),
(53, 'Motorola', 'Moto G55', 'img/modelos/motorola-moto-g55.jpg'),
(54, 'Motorola', 'Moto G64', 'img/modelos/motorola-moto-g64.jpg'),
(55, 'Motorola', 'Moto G84', 'img/modelos/motorola-moto-g84.jpg'),
(56, 'Motorola', 'Moto G85', 'img/modelos/motorola-moto-g85.jpg'),
(57, 'Motorola', 'Edge 40', 'img/modelos/motorola-edge-40.jpg'),
(58, 'Motorola', 'Edge 50 Fusion', 'img/modelos/motorola-edge-50-fusion.jpg'),
(59, 'Motorola', 'Edge 50 Pro', 'img/modelos/motorola-edge-50-pro.jpg'),
(60, 'Motorola', 'Razr 50', 'img/modelos/motorola-razr-50.jpg'),
(61, 'Xiaomi', 'Redmi 12', 'img/modelos/xiaomi-redmi-12.jpg'),
(62, 'Xiaomi', 'Redmi 13', 'img/modelos/xiaomi-redmi-13.jpg'),
(63, 'Xiaomi', 'Redmi 13C', 'img/modelos/xiaomi-redmi-13c.jpg'),
(64, 'Xiaomi', 'Redmi 14C', 'img/modelos/xiaomi-redmi-14c.jpg'),
(65, 'Xiaomi', 'Redmi A3', 'img/modelos/xiaomi-redmi-a3.jpg'),
(66, 'Xiaomi', 'Redmi A5', 'img/modelos/xiaomi-redmi-a5.jpg'),
(67, 'Xiaomi', 'Redmi Note 12', 'img/modelos/xiaomi-redmi-note-12.jpg'),
(68, 'Xiaomi', 'Redmi Note 12 Pro', 'img/modelos/xiaomi-redmi-note-12-pro.jpg'),
(69, 'Xiaomi', 'Redmi Note 13', 'img/modelos/xiaomi-redmi-note-13.jpg'),
(70, 'Xiaomi', 'Redmi Note 13 Pro', 'img/modelos/xiaomi-redmi-note-13-pro.jpg'),
(71, 'Xiaomi', 'Redmi Note 13 Pro+', 'img/modelos/xiaomi-redmi-note-13-pro-plus.jpg'),
(72, 'Xiaomi', 'Redmi Note 14', 'img/modelos/xiaomi-redmi-note-14.jpg'),
(73, 'Xiaomi', 'Redmi Note 14 Pro', 'img/modelos/xiaomi-redmi-note-14-pro.jpg'),
(74, 'Xiaomi', 'Redmi Note 14 Pro+', 'img/modelos/xiaomi-redmi-note-14-pro-plus.jpg'),
(75, 'Xiaomi', 'POCO X6', 'img/modelos/xiaomi-poco-x6.jpg'),
(76, 'Xiaomi', 'POCO X6 Pro', 'img/modelos/xiaomi-poco-x6-pro.jpg'),
(77, 'Xiaomi', 'POCO X7', 'img/modelos/xiaomi-poco-x7.jpg'),
(78, 'Xiaomi', 'POCO F6', 'img/modelos/xiaomi-poco-f6.jpg'),
(79, 'Xiaomi', 'POCO M6 Pro', 'img/modelos/xiaomi-poco-m6-pro.jpg'),
(80, 'Xiaomi', 'Xiaomi 14T', 'img/modelos/xiaomi-xiaomi-14t.jpg'),
(81, 'Huawei', 'Y6p', 'img/modelos/huawei-y6p.jpg'),
(82, 'Huawei', 'Y7a', 'img/modelos/huawei-y7a.jpg'),
(83, 'Huawei', 'Y8p', 'img/modelos/huawei-y8p.jpg'),
(84, 'Huawei', 'Y9 Prime 2019', 'img/modelos/huawei-y9-prime-2019.jpg'),
(85, 'Huawei', 'Y9a', 'img/modelos/huawei-y9a.jpg'),
(86, 'Huawei', 'P30', 'img/modelos/huawei-p30.jpg'),
(87, 'Huawei', 'P30 Lite', 'img/modelos/huawei-p30-lite.jpg'),
(88, 'Huawei', 'P30 Pro', 'img/modelos/huawei-p30-pro.jpg'),
(89, 'Huawei', 'P40', 'img/modelos/huawei-p40.jpg'),
(90, 'Huawei', 'P40 Lite', 'img/modelos/huawei-p40-lite.jpg'),
(91, 'Huawei', 'Mate 20 Lite', 'img/modelos/huawei-mate-20-lite.jpg'),
(92, 'Huawei', 'Nova 9', 'img/modelos/huawei-nova-9.jpg'),
(93, 'Huawei', 'Nova 10 SE', 'img/modelos/huawei-nova-10-se.jpg'),
(94, 'Huawei', 'Nova 11i', 'img/modelos/huawei-nova-11i.jpg'),
(95, 'Huawei', 'Nova 11 Pro', 'img/modelos/huawei-nova-11-pro.jpg'),
(96, 'Huawei', 'Nova 12 SE', 'img/modelos/huawei-nova-12-se.jpg'),
(97, 'Huawei', 'Nova Y61', 'img/modelos/huawei-nova-y61.jpg'),
(98, 'Huawei', 'Nova Y70', 'img/modelos/huawei-nova-y70.jpg'),
(99, 'Huawei', 'Nova Y71', 'img/modelos/huawei-nova-y71.jpg'),
(100, 'Huawei', 'Nova Y72', 'img/modelos/huawei-nova-y72.jpg'),
(101, 'Honor', 'X5', 'img/modelos/honor-x5.jpg'),
(102, 'Honor', 'X5 Plus', 'img/modelos/honor-x5-plus.jpg'),
(103, 'Honor', 'X6', 'img/modelos/honor-x6.jpg'),
(104, 'Honor', 'X6a', 'img/modelos/honor-x6a.jpg'),
(105, 'Honor', 'X6b', 'img/modelos/honor-x6b.jpg'),
(106, 'Honor', 'X7', 'img/modelos/honor-x7.jpg'),
(107, 'Honor', 'X7a', 'img/modelos/honor-x7a.jpg'),
(108, 'Honor', 'X7b', 'img/modelos/honor-x7b.jpg'),
(109, 'Honor', 'X8', 'img/modelos/honor-x8.jpg'),
(110, 'Honor', 'X8a', 'img/modelos/honor-x8a.jpg'),
(111, 'Honor', 'X8b', 'img/modelos/honor-x8b.jpg'),
(112, 'Honor', 'X9a', 'img/modelos/honor-x9a.jpg'),
(113, 'Honor', 'X9b', 'img/modelos/honor-x9b.jpg'),
(114, 'Honor', 'Magic5 Lite', 'img/modelos/honor-magic5-lite.jpg'),
(115, 'Honor', 'Magic6 Lite', 'img/modelos/honor-magic6-lite.jpg'),
(116, 'Honor', 'Magic6 Pro', 'img/modelos/honor-magic6-pro.jpg'),
(117, 'Honor', '90', 'img/modelos/honor-90.jpg'),
(118, 'Honor', '90 Lite', 'img/modelos/honor-90-lite.jpg'),
(119, 'Honor', '200', 'img/modelos/honor-200.jpg'),
(120, 'Honor', '200 Lite', 'img/modelos/honor-200-lite.jpg'),
(121, 'OPPO', 'A17', 'img/modelos/oppo-a17.jpg'),
(122, 'OPPO', 'A18', 'img/modelos/oppo-a18.jpg'),
(123, 'OPPO', 'A38', 'img/modelos/oppo-a38.jpg'),
(124, 'OPPO', 'A58', 'img/modelos/oppo-a58.jpg'),
(125, 'OPPO', 'A60', 'img/modelos/oppo-a60.jpg'),
(126, 'OPPO', 'A78', 'img/modelos/oppo-a78.jpg'),
(127, 'OPPO', 'A79', 'img/modelos/oppo-a79.jpg'),
(128, 'OPPO', 'A98', 'img/modelos/oppo-a98.jpg'),
(129, 'OPPO', 'A3', 'img/modelos/oppo-a3.jpg'),
(130, 'OPPO', 'A3x', 'img/modelos/oppo-a3x.jpg'),
(131, 'OPPO', 'A5 Pro', 'img/modelos/oppo-a5-pro.jpg'),
(132, 'OPPO', 'Reno 8', 'img/modelos/oppo-reno-8.jpg'),
(133, 'OPPO', 'Reno 8T', 'img/modelos/oppo-reno-8t.jpg'),
(134, 'OPPO', 'Reno 10', 'img/modelos/oppo-reno-10.jpg'),
(135, 'OPPO', 'Reno 11', 'img/modelos/oppo-reno-11.jpg'),
(136, 'OPPO', 'Reno 11F', 'img/modelos/oppo-reno-11f.jpg'),
(137, 'OPPO', 'Reno 12', 'img/modelos/oppo-reno-12.jpg'),
(138, 'OPPO', 'Reno 12F', 'img/modelos/oppo-reno-12f.jpg'),
(139, 'OPPO', 'Reno 13', 'img/modelos/oppo-reno-13.jpg'),
(140, 'OPPO', 'Find X8', 'img/modelos/oppo-find-x8.jpg'),
(141, 'Realme', 'C51', 'img/modelos/realme-c51.jpg'),
(142, 'Realme', 'C53', 'img/modelos/realme-c53.jpg'),
(143, 'Realme', 'C55', 'img/modelos/realme-c55.jpg'),
(144, 'Realme', 'C61', 'img/modelos/realme-c61.jpg'),
(145, 'Realme', 'C63', 'img/modelos/realme-c63.jpg'),
(146, 'Realme', 'C65', 'img/modelos/realme-c65.jpg'),
(147, 'Realme', 'C67', 'img/modelos/realme-c67.jpg'),
(148, 'Realme', 'C75', 'img/modelos/realme-c75.jpg'),
(149, 'Realme', 'Note 50', 'img/modelos/realme-note-50.jpg'),
(150, 'Realme', 'Note 60', 'img/modelos/realme-note-60.jpg'),
(151, 'Realme', '11', 'img/modelos/realme-11.jpg'),
(152, 'Realme', '11 Pro', 'img/modelos/realme-11-pro.jpg'),
(153, 'Realme', '12', 'img/modelos/realme-12.jpg'),
(154, 'Realme', '12 Pro', 'img/modelos/realme-12-pro.jpg'),
(155, 'Realme', '12 Pro+', 'img/modelos/realme-12-pro-plus.jpg'),
(156, 'Realme', '13', 'img/modelos/realme-13.jpg'),
(157, 'Realme', '13 Pro', 'img/modelos/realme-13-pro.jpg'),
(158, 'Realme', '14 Pro', 'img/modelos/realme-14-pro.jpg'),
(159, 'Realme', 'GT 6', 'img/modelos/realme-gt-6.jpg'),
(160, 'Realme', 'Narzo 70', 'img/modelos/realme-narzo-70.jpg');

CREATE TABLE `productos` (
  `id` int(11) NOT NULL,
  `codigo` varchar(50) DEFAULT NULL,
  `nombre` varchar(150) NOT NULL,
  `categoria` varchar(100) DEFAULT NULL,
  `marca` varchar(100) DEFAULT NULL,
  `precio` decimal(10,2) DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `destacado` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `productos` (`id`, `codigo`, `nombre`, `categoria`, `marca`, `precio`, `foto`, `destacado`) VALUES
(1, NULL, 'Power bank multicable', 'Power banks', '1HORA', NULL, 'img/productos/power-bank-multicable.webp', 1),
(2, NULL, 'Cable trenzado USB-C a Lightning', 'Cables', '1HORA', NULL, 'img/productos/cable-usb-c-lightning-trenzado-blanco.webp', 1),
(3, NULL, 'Bocina Bluetooth compacta', 'Bocinas', '1HORA', NULL, 'img/productos/bocina-bluetooth-compacta-roja.webp', 1),
(4, NULL, 'Power bank con cables integrados', 'Power banks', '1HORA', NULL, 'img/productos/power-bank-cables-integrados.webp', 1),
(5, NULL, 'Audífonos inalámbricos TWS blancos', 'Audífonos', '1HORA', NULL, 'img/productos/audifonos-tws-blancos.webp', 1),
(6, NULL, 'Audífonos inalámbricos tipo diadema', 'Audífonos', '1HORA', NULL, 'img/productos/audifonos-diadema-inalambricos.webp', 1),
(7, NULL, 'Audífonos alámbricos negros', 'Audífonos', '1HORA', NULL, 'img/productos/audifonos-alambricos-negros.webp', 1),
(8, NULL, 'Bocina Bluetooth con iluminación', 'Bocinas', '1HORA', NULL, 'img/productos/bocina-bluetooth-luz-rgb.webp', 1),
(9, NULL, 'Bocina Bluetooth portátil', 'Bocinas', '1HORA', NULL, 'img/productos/bocina-bluetooth-portatil.webp', 1),
(10, NULL, 'Cable trenzado USB-C a USB-C', 'Cables', '1HORA', NULL, 'img/productos/cable-usb-c-usb-c-trenzado-negro.webp', 1),
(11, NULL, 'Cargador inalámbrico magnético', 'Cargadores inalámbricos', '1HORA', NULL, 'img/productos/cargador-inalambrico-magnetico.webp', 1),
(12, NULL, 'Audífonos inalámbricos TWS negros', 'Audífonos', '1HORA', NULL, 'img/productos/audifonos-tws-negros.webp', 1),
(13, NULL, 'Power bank magnético', 'Power banks', '1HORA', NULL, 'img/productos/power-bank-magnetico.webp', 1),
(14, 'CAB248', 'Cable trenzado USB-A a Micro-USB de 1 m', 'Cables', '1HORA', NULL, 'img/productos/cable-cab248-usb-a-micro-usb.webp', 1),
(15, 'CAB252', 'Cable USB-C a USB-C de 1 m', 'Cables', '1HORA', NULL, 'img/productos/cable-cab252-usb-c-usb-c.webp', 1),
(16, 'CAB264', 'Cable trenzado USB-A a USB-C de 2 m', 'Cables', '1HORA', NULL, 'img/productos/cable-cab264-usb-a-usb-c.webp', 1),
(17, 'PR132', 'Pilas AA 1HORA', 'Pilas', '1HORA', NULL, 'img/productos/pilas-aa-1hora-pr132.webp', 1),
(18, NULL, 'Audífonos alámbricos blancos USB-C', 'Audífonos', '1HORA', NULL, 'img/productos/audifonos-alambricos-blancos-usb-c.webp', 1);

CREATE TABLE `telefonos` (
  `id` int(11) NOT NULL,
  `codigo_consulta` varchar(20) NOT NULL,
  `cliente` varchar(100) NOT NULL,
  `contacto` varchar(30) NOT NULL,
  `marca` varchar(50) NOT NULL,
  `modelo` varchar(100) NOT NULL,
  `fecha_recepcion` date NOT NULL,
  `estado` varchar(30) DEFAULT 'Recibido',
  `reparacion` varchar(100) DEFAULT NULL,
  `diagnostico` text DEFAULT NULL,
  `foto` varchar(255) DEFAULT NULL,
  `fecha_entrega` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `telefonos` (`id`, `codigo_consulta`, `cliente`, `contacto`, `marca`, `modelo`, `fecha_recepcion`, `estado`, `reparacion`, `diagnostico`, `foto`, `fecha_entrega`) VALUES
(1, 'GOK-7KX2MQ', 'Ana Rodríguez', '8888-1201', 'Samsung', 'Galaxy A15', '2026-12-01', 'Recibido', 'Cambio de pantalla', 'La pantalla no responde al tacto.', NULL, NULL),
(2, 'GOK-R4P9TD', 'Carlos Méndez', '8888-1202', 'Apple', 'iPhone 13', '2026-12-02', 'En revisión', 'Cambio de entrada de carga', 'No carga. Se revisa el puerto de carga.', NULL, NULL),
(3, 'GOK-H6W3ZN', 'María Solano', '8888-1203', 'Motorola', 'Moto G54', '2026-12-02', 'En reparación', 'Cambio de pantalla', 'Pantalla quebrada. Se cambia el módulo completo.', NULL, NULL),
(4, 'GOK-B8N5JC', 'José Araya', '8888-1204', 'Xiaomi', 'Redmi Note 13', '2026-12-03', 'Listo para entregar', 'Cambio de cámara', 'Cámara trasera borrosa. Se cambió el lente.', NULL, NULL),
(5, 'GOK-Q2V7LS', 'Laura Jiménez', '8888-1205', 'Samsung', 'Galaxy S23', '2026-11-28', 'Entregado', 'Cambio de batería', 'Batería nueva instalada.', NULL, '2026-11-30'),
(6, 'GOK-T9F4YA', 'Daniel Vargas', '8888-1206', 'Huawei', 'Y9a', '2026-12-04', 'Recibido', NULL, 'No enciende. Pendiente de revisión.', NULL, NULL),
(7, 'GOK-M3C8RE', 'Sofía Castro', '8888-1207', 'Apple', 'iPhone 11', '2026-12-05', 'En revisión', 'Cambio de botón de encendido', 'El botón de encendido no responde.', NULL, NULL),
(8, 'GOK-W5J2KP', 'Kevin Rojas', '8888-1208', 'OPPO', 'A58', '2026-12-05', 'En reparación', 'Limpieza por humedad', 'Se mojó y no da imagen. Se limpia la placa.', NULL, NULL),
(9, 'GOK-D7G6HU', 'Valeria Mora', '8888-1209', 'Honor', 'X8b', '2026-12-06', 'Listo para entregar', 'Cambio de auricular', 'No se escuchaba en llamadas.', NULL, NULL),
(10, 'GOK-N4S8VB', 'Esteban Chaves', '8888-1210', 'Realme', 'C55', '2026-11-25', 'Entregado', 'Cambio de entrada de carga', 'Puerto de carga flojo. Se cambió.', NULL, '2026-11-27');

CREATE TABLE `usuarios` (
  `id` int(11) NOT NULL,
  `usuario` varchar(50) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `contrasena` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT INTO `usuarios` (`id`, `usuario`, `nombre`, `contrasena`) VALUES
(1, 'admin', 'Administrador', '$2y$10$SV/k1LgvUoBHMagMVGZZr.mHsufmhR/ZFSWqhTo.eYD6lXjrcCXT.');

ALTER TABLE `garantias`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `telefono_id` (`telefono_id`);

ALTER TABLE `modelos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `marca_modelo` (`marca`,`modelo`);

ALTER TABLE `productos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo` (`codigo`);

ALTER TABLE `telefonos`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `codigo_consulta` (`codigo_consulta`);

ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `usuario` (`usuario`);

ALTER TABLE `garantias`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

ALTER TABLE `modelos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=161;

ALTER TABLE `productos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

ALTER TABLE `telefonos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

ALTER TABLE `usuarios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

ALTER TABLE `garantias`
  ADD CONSTRAINT `garantias_ibfk_1` FOREIGN KEY (`telefono_id`) REFERENCES `telefonos` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
