-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1
-- Tiempo de generación: 14-01-2026 a las 00:42:59
-- Versión del servidor: 10.4.28-MariaDB
-- Versión de PHP: 8.0.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `gis_proyecto`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estado_incidencia`
--

CREATE TABLE `estado_incidencia` (
  `id` int(11) NOT NULL,
  `nombre_estado` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `estado_incidencia`
--

INSERT INTO `estado_incidencia` (`id`, `nombre_estado`) VALUES
(1, 'Abierto'),
(3, 'Cerrado'),
(2, 'En Proceso');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `incidencia`
--

CREATE TABLE `incidencia` (
  `id` int(11) NOT NULL,
  `titulo` varchar(255) NOT NULL,
  `usuario_reporta_fk` int(11) NOT NULL,
  `tipo_id_fk` int(11) NOT NULL,
  `estado_id_fk` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `incidencia`
--

INSERT INTO `incidencia` (`id`, `titulo`, `usuario_reporta_fk`, `tipo_id_fk`, `estado_id_fk`) VALUES
(5, 'sequiaazul', 1, 2, 1),
(6, 'chapulines en cosecha', 1, 1, 1),
(7, 'no hay agua', 1, 2, 1),
(8, 'pared lateral caida', 1, 4, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `marcadores`
--

CREATE TABLE `marcadores` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL,
  `latitud` double NOT NULL,
  `longitud` double NOT NULL,
  `nivel_zoom` int(11) DEFAULT NULL,
  `usuario_id_fk` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `marcadores`
--

INSERT INTO `marcadores` (`id`, `nombre`, `latitud`, `longitud`, `nivel_zoom`, `usuario_id_fk`) VALUES
(1, 'Punto de Prueba API 03:25:23', 16.8655, -96.3888, 17, 1),
(2, 'Punto de Prueba API 03:27:30', 16.8655, -96.3888, 17, 1),
(3, 'Punto de Prueba API 20:57:04', 16.8655, -96.3888, 17, 1),
(4, 'Punto de Prueba API 20:57:08', 16.8655, -96.3888, 17, 1),
(5, 'Punto de Prueba API 20:57:10', 16.8655, -96.3888, 17, 1),
(6, 'Punto de Prueba API 23:47:30', 16.8655, -96.3888, 17, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `rol`
--

CREATE TABLE `rol` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `rol`
--

INSERT INTO `rol` (`id`, `nombre`) VALUES
(1, 'admin'),
(2, 'Usuario');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `terrenos`
--

CREATE TABLE `terrenos` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `descripcion` text DEFAULT NULL,
  `geometry` geometry NOT NULL,
  `usuario_id_fk` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `terrenos`
--

INSERT INTO `terrenos` (`id`, `nombre`, `descripcion`, `geometry`, `usuario_id_fk`) VALUES
(2, 'local', '{\"tipo\":\"Maguey\",\"estado\":\"Activo\"}', 0xe6100000010300000001000000050000004be48233f81858c098da520779dd3040293fa9f6e91858c0f6402b3064dd30402d7aa702ee1858c059fca6b052dd30404a6249b9fb1858c025917d9065dd30404be48233f81858c098da520779dd3040, 1),
(3, 'prueba1', '{\"tipo\":\"Caña\",\"estado\":\"Activo\"}', 0xe610000001030000000100000005000000c0cfb870201958c0f3c7b4368ddd30400ccee0ef171958c0d733846396dd3040dec83cf2071958c0e256410c74dd3040f20698f90e1958c0647616bd53dd3040c0cfb870201958c0f3c7b4368ddd3040, 1),
(4, 'misa', '{\"tipo\":\"Trigo\",\"estado\":\"Activo\"}', 0xe610000001030000000100000004000000917c2590121958c068aed3484bdd30407a371614061958c0eacda8f92add304082e15cc30c1958c07bd976da1add3040917c2590121958c068aed3484bdd3040, 1),
(5, 'juan', '{\"tipo\":\"Maíz\",\"estado\":\"Activo\"}', 0xe61000000103000000010000000500000046b58828261958c07099d36531dd304034130ce71a1958c08ffd2c9622dd3040adf9f197161958c04c89247a19dd30401d058882191958c03410cb660edd304046b58828261958c07099d36531dd3040, 1),
(6, 'manuel', '{\"tipo\":\"Otro\",\"estado\":\"Activo\"}', 0xe610000001030000000100000007000000d28bdafd2a1958c09b3dd00a0cdd3040aa436e861b1958c04badf71beddc3040b5a338471d1958c05b423ee8d9dc30403cbd5296211958c0f5143944dcdc3040be672442231958c0d1217024d0dc30405f622cd32f1958c00d8e9257e7dc3040d28bdafd2a1958c09b3dd00a0cdd3040, 1),
(7, 'luis', '{\"tipo\":\"Maguey\",\"estado\":\"Inactivo\"}', 0xe61000000103000000010000000500000090bc7328431958c0e77118cc5fdd3040855ca967411958c02e3bc43f6cdd304021e868554b1958c0a8a9656b7ddd304097e4805d4d1958c0ebe3a1ef6edd304090bc7328431958c0e77118cc5fdd3040, 1),
(8, 'gob', '{\"tipo\":\"Maguey\",\"estado\":\"Activo\"}', 0xe61000000103000000010000000a000000ff23d3a1d31858c0e90b21e7fddb3040f9669b1bd31858c0b6494563eddb3040062ffa0ad21858c0e57cb1f7e2db3040066344a2d01858c0e55fcb2bd7db30401c40bfefdf1858c02c465d6befdb30401ea8531edd1858c00168942efddb30400ed940bad81858c06440f67af7db304098c28366d71858c01137a79201dc304077a22424d21858c0decb7d7214dc3040ff23d3a1d31858c0e90b21e7fddb3040, 1),
(9, 'transito', '{\"tipo\":\"Caña\",\"estado\":\"Activo\"}', 0xe610000001030000000100000008000000d3bf2495291958c0e7df2efb75db3040c58cf0f6201958c04ed367075cdb3040c40ab77c241958c0e333d93f4fdb3040ce1c925a281958c04a7ec4af58db3040444df4f9281958c085cd001764db3040d3a57f492a1958c05245f12a6bdb3040ccb4fd2b2b1958c0d8101c9771db3040d3bf2495291958c0e7df2efb75db3040, 1),
(10, 'doñav', '{\"tipo\":\"Trigo\",\"estado\":\"Inactivo\"}', 0xe61000000103000000010000000b000000a5a0db4b1a1958c0ce16105a0fdb30402123a0c2111958c097ff907efbda304097530262121958c0645a9bc6f6da304014419c87131958c0ee5d83bef4da30402b357ba0151958c0d6e429abe9da30401d1f2dce181958c0b763eaaeecda3040b7f1272a1b1958c00dc2dceee5da3040afcc5b751d1958c045bc75feedda30402ca0504f1f1958c05036e50aefda3040228e75711b1958c06c21c84109db3040a5a0db4b1a1958c0ce16105a0fdb3040, 1),
(11, 'iglesia', '{\"tipo\":\"Maíz\",\"estado\":\"Activo\"}', 0xe610000001030000000100000007000000ec12d55b031958c04df73aa92fdb3040dfc5fb71fb1858c094861a8524db304076fc1708021958c0bbf2599e07db30406a6803b0011958c0a7b1bd16f4da3040800ef3e5051958c021037976f9da30408a3a730f091958c03999b85510db3040ec12d55b031958c04df73aa92fdb3040, 1),
(12, 'mago', '{\"tipo\":\"Trigo\",\"estado\":\"Activo\"}', 0xe61000000103000000010000000500000054573ecbf31858c02fbfd364c6db3040404d2d5beb1858c0927a4fe5b4db30403ecbf3e0ee1858c03e5b07077bdb304066136058fe1858c033fe7dc685db304054573ecbf31858c02fbfd364c6db3040, 1),
(13, 'parcela de prueba', '{\"tipo\":\"Maguey\",\"estado\":\"Inactivo\"}', 0xe61000000103000000010000000700000087c43d963e1958c03e03eacda8dd30404e2b85402e1958c0c7478b3386dd3040de1fef552b1958c084f068e388dd304044334fae291958c0b8955e9b8ddd304045679945281958c032e719fb92dd3040511553e9271958c0a1be654e97dd304087c43d963e1958c03e03eacda8dd3040, 1),
(14, 'prueba2', '{\"tipo\":\"Maguey\",\"estado\":\"Activo\"}', 0xe61000000103000000010000000500000045f0bf95ec1858c0cb694fc939dd30400d8b51d7da1858c00188bb7a15dd3040261e5036e51858c0081c0934d8dc30406d382c0dfc1858c0014eefe2fddc304045f0bf95ec1858c0cb694fc939dd3040, 1),
(15, 'tortas', '{\"tipo\":\"Maíz\",\"estado\":\"Activo\"}', 0xe61000000103000000010000000500000086cb2a6c061958c0180b43e4f4dd30406747aaeffc1858c08ecd8e54dfdd30406022de3aff1858c076374f75c8dd30408a0629780a1958c0e52b8194d8dd304086cb2a6c061958c0180b43e4f4dd3040, 1),
(16, 'magy', '{\"tipo\":\"Maguey\",\"estado\":\"Activo\"}', 0xe61000000103000000010000000500000027a5a0db4b1958c0bd1aa034d4dc3040eb5223f4331958c0f853e3a59bdc3040d84812842b1958c0d829560dc2dc30400400c79e3d1958c0a6608db3e9dc304027a5a0db4b1958c0bd1aa034d4dc3040, 1),
(17, 'manu', '{\"tipo\":\"Maíz\",\"estado\":\"Activo\"}', 0xe610000001030000000100000005000000e6e8f17b9b1958c0af5a99f04bdd3040a8e0f082881958c05018946934dd3040bcea01f3901958c0dd94f25a09dd3040db8827bb991958c07784d38217dd3040e6e8f17b9b1958c0af5a99f04bdd3040, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `terreno_incidencia`
--

CREATE TABLE `terreno_incidencia` (
  `terreno_id_fk` int(11) NOT NULL,
  `incidencia_id_fk` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `terreno_incidencia`
--

INSERT INTO `terreno_incidencia` (`terreno_id_fk`, `incidencia_id_fk`) VALUES
(2, 8),
(3, 6),
(7, 5),
(8, 7);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `tipo_incidencia`
--

CREATE TABLE `tipo_incidencia` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `tipo_incidencia`
--

INSERT INTO `tipo_incidencia` (`id`, `nombre`) VALUES
(3, 'Incendio'),
(5, 'Infraestructura Dañada'),
(4, 'Invasión'),
(1, 'Plaga'),
(2, 'Sequía');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE `usuario` (
  `id` int(11) NOT NULL,
  `username` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol_id_fk` int(11) NOT NULL,
  `token` varchar(255) DEFAULT NULL,
  `fecha_expiracion_token` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id`, `username`, `password`, `rol_id_fk`, `token`, `fecha_expiracion_token`) VALUES
(1, 'admin', '2025*qgis2025*', 1, NULL, NULL),
(5, 'misael', '12345', 2, NULL, NULL),
(6, 'monica', '123456', 2, NULL, NULL),
(7, 'ana', '123456789', 2, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_incidencia`
--

CREATE TABLE `usuario_incidencia` (
  `usuario_id_fk` int(11) NOT NULL,
  `incidencia_id_fk` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `estado_incidencia`
--
ALTER TABLE `estado_incidencia`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre_estado` (`nombre_estado`);

--
-- Indices de la tabla `incidencia`
--
ALTER TABLE `incidencia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_reporta_fk` (`usuario_reporta_fk`),
  ADD KEY `tipo_id_fk` (`tipo_id_fk`),
  ADD KEY `estado_id_fk` (`estado_id_fk`);

--
-- Indices de la tabla `marcadores`
--
ALTER TABLE `marcadores`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id_fk` (`usuario_id_fk`);

--
-- Indices de la tabla `rol`
--
ALTER TABLE `rol`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `terrenos`
--
ALTER TABLE `terrenos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id_fk` (`usuario_id_fk`);

--
-- Indices de la tabla `terreno_incidencia`
--
ALTER TABLE `terreno_incidencia`
  ADD PRIMARY KEY (`terreno_id_fk`,`incidencia_id_fk`),
  ADD KEY `incidencia_id_fk` (`incidencia_id_fk`);

--
-- Indices de la tabla `tipo_incidencia`
--
ALTER TABLE `tipo_incidencia`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `nombre` (`nombre`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD KEY `rol_id_fk` (`rol_id_fk`);

--
-- Indices de la tabla `usuario_incidencia`
--
ALTER TABLE `usuario_incidencia`
  ADD PRIMARY KEY (`usuario_id_fk`,`incidencia_id_fk`),
  ADD KEY `incidencia_id_fk` (`incidencia_id_fk`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `estado_incidencia`
--
ALTER TABLE `estado_incidencia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT de la tabla `incidencia`
--
ALTER TABLE `incidencia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT de la tabla `marcadores`
--
ALTER TABLE `marcadores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT de la tabla `rol`
--
ALTER TABLE `rol`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT de la tabla `terrenos`
--
ALTER TABLE `terrenos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT de la tabla `tipo_incidencia`
--
ALTER TABLE `tipo_incidencia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `incidencia`
--
ALTER TABLE `incidencia`
  ADD CONSTRAINT `incidencia_ibfk_1` FOREIGN KEY (`usuario_reporta_fk`) REFERENCES `usuario` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `incidencia_ibfk_2` FOREIGN KEY (`tipo_id_fk`) REFERENCES `tipo_incidencia` (`id`) ON UPDATE CASCADE,
  ADD CONSTRAINT `incidencia_ibfk_3` FOREIGN KEY (`estado_id_fk`) REFERENCES `estado_incidencia` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `marcadores`
--
ALTER TABLE `marcadores`
  ADD CONSTRAINT `marcadores_ibfk_1` FOREIGN KEY (`usuario_id_fk`) REFERENCES `usuario` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `terrenos`
--
ALTER TABLE `terrenos`
  ADD CONSTRAINT `terrenos_ibfk_1` FOREIGN KEY (`usuario_id_fk`) REFERENCES `usuario` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `terreno_incidencia`
--
ALTER TABLE `terreno_incidencia`
  ADD CONSTRAINT `terreno_incidencia_ibfk_1` FOREIGN KEY (`terreno_id_fk`) REFERENCES `terrenos` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `terreno_incidencia_ibfk_2` FOREIGN KEY (`incidencia_id_fk`) REFERENCES `incidencia` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Filtros para la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD CONSTRAINT `usuario_ibfk_1` FOREIGN KEY (`rol_id_fk`) REFERENCES `rol` (`id`) ON UPDATE CASCADE;

--
-- Filtros para la tabla `usuario_incidencia`
--
ALTER TABLE `usuario_incidencia`
  ADD CONSTRAINT `usuario_incidencia_ibfk_1` FOREIGN KEY (`usuario_id_fk`) REFERENCES `usuario` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `usuario_incidencia_ibfk_2` FOREIGN KEY (`incidencia_id_fk`) REFERENCES `incidencia` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
