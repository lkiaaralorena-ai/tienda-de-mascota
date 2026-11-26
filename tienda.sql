-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 26-11-2026 a las 17:02:17
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `tienda_mascotas`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tienda`
--

CREATE TABLE `tienda` (
  `id_tienda` int(11) NOT NULL,
  `telefono` int(30) DEFAULT NULL,
  `direccion` varchar(23) DEFAULT NULL,
  `correo` varchar(33) DEFAULT NULL,
  `id_cliente` int(11) DEFAULT NULL,
  `id_mascota` int(11) DEFAULT NULL,
  `id_producto` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tienda`
--

INSERT INTO `tienda` (`id_tienda`, `telefono`, `direccion`, `correo`, `id_cliente`, `id_mascota`, `id_producto`) VALUES
(1, 601123456, 'Calle 72 #10-45', 'contacto@loyalanimals.com', 1, 1, NULL),
(2, 601234567, 'Carrera 15 #80-22', 'info@vetpoly.com', 2, 2, NULL),
(3, 601345678, 'Av. Suba 123-45', 'ventas@amigoanimal.com', 3, 3, NULL),
(4, 601456789, 'Calle 26 #6-50', 'servicio@petshopexpress.com', 4, 4, NULL),
(5, 601567890, 'Carrera 7 #45-30', 'hola@todoagro.com', 5, 5, NULL),
(6, 601678901, 'Calle 13 #9-28', 'rinconpet@mascotas.com', 6, 6, NULL),
(7, 601789012, 'Av. 68 #29-15', 'distritopet@tienda.com', 7, 7, NULL),
(8, 601890123, 'Calle 50 #19-40', 'casaperrito@tienda.com', 8, 8, NULL),
(9, 601901234, 'Carrera 10 #55-12', 'tramaanimal@tienda.com', 9, 9, NULL),
(10, 601012345, 'Calle 85 #11-37', 'mascotasy@mas.com', 10, 10, NULL),
(11, 601112233, 'Calle 45 #7-80', 'zoolandia@tienda.com', 11, 11, NULL),
(12, 601223344, 'Carrera 19 #14-25', 'animalworld@tienda.com', 12, 12, NULL),
(13, 601334455, 'Calle 63 #28-41', 'basehuella@tienda.com', 13, 13, NULL),
(14, 601445566, 'Carrera 3 #100-78', 'amormascota@tienda.com', 14, 14, NULL),
(15, 601556677, 'Calle 127 #50-18', 'arcanoe@tienda.com', 15, 15, NULL);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `tienda`
--
ALTER TABLE `tienda`
  ADD PRIMARY KEY (`id_tienda`),
  ADD KEY `fk_tienda_cliente` (`id_cliente`),
  ADD KEY `fk_tienda_mascota` (`id_mascota`),
  ADD KEY `fk_tienda_producto` (`id_producto`);

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `tienda`
--
ALTER TABLE `tienda`
  ADD CONSTRAINT `fk_tienda_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tienda_mascota` FOREIGN KEY (`id_mascota`) REFERENCES `mascota` (`id_mascota`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_tienda_producto` FOREIGN KEY (`id_producto`) REFERENCES `producto` (`id_producto`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
