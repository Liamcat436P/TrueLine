-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Servidor: 127.0.0.1:3307
-- Tiempo de generación: 06-12-2026 a las 19:55:50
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
(1, 'Mateo@gmail.com', 'Mateo Lorenzo', 'Consultoría Marketing', 'Negocio/Proyecto: no sé, arroz con leche | Detalles: no sé, arroz con leche ', '2026-10-12 17:20:32', 'Completado');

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
('Mateo Lorenzo', 'Mateo@gmail.com', 'cliente', '3287846', 'Mirar', 'desarrollo_software', 12348, '2026-10-21', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3'),
('Samuel', 'Samu@gmail.com', 'admin', '3214587888', 'smu', 'desarrollo_software', 21048, '2026-04-08', '8d23cf6c86e834a7aa6eded54c26ce2bb2e74903538c61bdd5d2197997ab2f72'),
('Albeiro Andrés ', 'a@gmail.com', 'cliente', '3248743156', 'Pan', 'desarrollo_software', 203694, '2026-10-26', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3'),
('Ramirito', 'Ramiro@gmail.com', 'cliente', '310522140', 'Rmiar', 'desarrollo_software', 2222220, '2026-06-24', '4cc8f4d609b717356701c57a03e737e5ac8fe885da8c7163d3de47e01849c635'),
('Carlos Gallego', 'carlos@gmail.com', 'diseñador', '3214789166', 'SSO', 'desarrollo_software', 2569784, '2026-05-02', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3'),
('Juan Peréz', 'Perez@gmail.com', 'cliente', '31245778', 'Los Perez', 'desarrollo_software', 32114557, '2026-05-27', '21478'),
('Edmundo Marín', 'ed@gmail.com', 'cliente', '3220144788', 'ELOSS', 'desarrollo_software', 333114458, '2026-02-18', 'a665a45920422f9d417e4867efdc4fb8a04a1f3fff1fa07e998e86f7f7a27ae3'),
('Juan Carlos MejÃÂ­a RamÃÂ­rez 4', 'Juan3o@gmail.com', 'diseñador', '3001487643', 'Noruega helados3', 'diseno_grafico3', 1044214785, '1965-01-22', '8d23cf6c86e834a7aa6eded54c26ce2bb2e74903538c61bdd5d2197997ab2f72');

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
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
