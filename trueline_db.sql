-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3307
-- Tiempo de generación: 17-12-2026 a las 16:15:07
-- Versión del servidor: 10.4.32-MariaDB
-- Versión de PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `trueline_db`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `archivos_proyecto`
--

CREATE TABLE `archivos_proyecto` (
  `id` int(11) NOT NULL,
  `solicitud_id` int(11) NOT NULL,
  `correo_cliente` varchar(100) NOT NULL,
  `nombre_archivo` varchar(255) NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `archivos_proyecto`
--

INSERT INTO `archivos_proyecto` (`id`, `solicitud_id`, `correo_cliente`, `nombre_archivo`, `fecha`) VALUES
(1, 1, 'Mateo@gmail.com', 'C4.png', '2026-10-12 19:27:52');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `solicitudes`
--

CREATE TABLE `solicitudes` (
  `id` int(11) NOT NULL,
  `correo_cliente` varchar(100) NOT NULL,
  `nombre_cliente` varchar(100) NOT NULL,
  `servicio` varchar(100) NOT NULL,
  `negocio_razon` text NOT NULL,
  `fecha` timestamp NOT NULL DEFAULT current_timestamp(),
  `estado` varchar(50) DEFAULT 'Pendiente'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `solicitudes`
--

INSERT INTO `solicitudes` (`id`, `correo_cliente`, `nombre_cliente`, `servicio`, `negocio_razon`, `fecha`, `estado`) VALUES
(1, 'Mateo@gmail.com', 'Mateo Lorenzo', 'Consultoría Marketing', 'Negocio/Proyecto: no sé, arroz con leche | Detalles: no sé, arroz con leche ', '2026-10-12 17:20:32', 'Completado'),
(2, 'Mateo@gmail.com', 'Mateo Lorenzo', 'Branding y Marca', 'Negocio/Proyecto: perro | Detalles: vinativo', '2026-12-09 21:44:29', 'Pendiente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuarios`
--

CREATE TABLE `usuarios` (
  `nombre` varchar(100) NOT NULL,
  `correo` varchar(100) NOT NULL,
  `tipo_usuario` varchar(110) NOT NULL,
  `telefono` varchar(20) NOT NULL,
  `empresa` varchar(100) NOT NULL,
  `tipo_servicio` varchar(100) NOT NULL,
  `cedula` int(11) NOT NULL,
  `fecha_nacimiento` date NOT NULL,
  `contrasena` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Volcado de datos para la tabla `usuarios`
--

INSERT INTO `usuarios` (`nombre`, `correo`, `tipo_usuario`, `telefono`, `empresa`, `tipo_servicio`, `cedula`, `fecha_nacimiento`, `contrasena`) VALUES
('Juana Lopez Gómez', 'Juana@gmail.com', 'diseñador', '310248789', 'ArtesJuana', 'consultoria', 3547894, '2003-11-17', '1d28c120568c10e19b9d8abe8b66d0983fa3d2e11ee7751aca50f83c6f4a43aa'),
('Juan Carlos Ramirez Salvador', 'Juan@gmail.com', 'admin', '3105325849', 'helados noruega', 'diseno_grafico', 10587416, '1976-06-16', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3'),
('Stiven Valencia Cardona', 'Stiven@gmail.com', 'cliente', '310254978', 'soluciones.com', 'desarrollo_software', 32874619, '2005-06-22', '5f193b350c8aba4883dedf97367ef3080821470661d0a2e1faf420a300cb5ca8');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `archivos_proyecto`
--
ALTER TABLE `archivos_proyecto`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `solicitudes`
--
ALTER TABLE `solicitudes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuarios`
--
ALTER TABLE `usuarios`
  ADD PRIMARY KEY (`cedula`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `archivos_proyecto`
--
ALTER TABLE `archivos_proyecto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT de la tabla `solicitudes`
--
ALTER TABLE `solicitudes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
