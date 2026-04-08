-- phpMyAdmin SQL Dump
-- version 4.4.15.10
-- https://www.phpmyadmin.net
--
-- Servidor: localhost
-- Tiempo de generación: 27-11-2024 a las 19:41:20
-- Versión del servidor: 5.5.68-MariaDB
-- Versión de PHP: 7.4.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de datos: `temposoft_lexone`
--

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `accion`
--

CREATE TABLE IF NOT EXISTS `accion` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `accion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `accion`
--

INSERT INTO `accion` (`id`, `empresa_id`, `nombre`, `accion`) VALUES
(1, 1, 'Ver', 'view'),
(2, 1, 'Editar', 'edit'),
(3, 1, 'Crear', 'create'),
(4, 1, 'Todas', 'full'),
(5, 1, 'Eliminar', 'none');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `agenda`
--

CREATE TABLE IF NOT EXISTS `agenda` (
  `id` int(11) NOT NULL,
  `cuenta_id` int(11) DEFAULT NULL,
  `gestionar_id` int(11) DEFAULT NULL,
  `agendador_id` int(11) DEFAULT NULL,
  `sucursal_id` int(11) DEFAULT NULL,
  `campania` varchar(255) CHARACTER SET utf8 COLLATE utf8_spanish_ci NOT NULL,
  `nombre_cliente` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_cliente` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono_cliente` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ciudad_cliente` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_carga` datetime DEFAULT NULL,
  `fecha_asignado` datetime DEFAULT NULL,
  `status_id` int(11) DEFAULT NULL,
  `detalle_cliente` longtext COLLATE utf8mb4_unicode_ci,
  `abogado_id` int(11) DEFAULT NULL,
  `monto` decimal(10,0) DEFAULT NULL,
  `reunion_id` int(11) DEFAULT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci,
  `rut_cliente` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono_recado_cliente` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_contrato` datetime DEFAULT NULL,
  `lead` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `form_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `agenda_contacto_id` int(11) DEFAULT NULL,
  `pago_actual` decimal(10,0) DEFAULT NULL,
  `sub_status_id` int(11) DEFAULT NULL,
  `canal_id` int(11) DEFAULT NULL,
  `empresa_id` int(11) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `agenda`
--

INSERT INTO `agenda` (`id`, `cuenta_id`, `gestionar_id`, `agendador_id`, `sucursal_id`, `campania`, `nombre_cliente`, `email_cliente`, `telefono_cliente`, `ciudad_cliente`, `fecha_carga`, `fecha_asignado`, `status_id`, `detalle_cliente`, `abogado_id`, `monto`, `reunion_id`, `observacion`, `rut_cliente`, `telefono_recado_cliente`, `fecha_contrato`, `lead`, `form_id`, `agenda_contacto_id`, `pago_actual`, `sub_status_id`, `canal_id`, `empresa_id`) VALUES
(1, 1, NULL, 3, NULL, 'Referencia', 'Juan Pedro', 'jp@jpo.cl', '+56876456546', NULL, '2024-03-08 13:58:17', NULL, 7, NULL, NULL, NULL, NULL, NULL, '17.781.869-0', NULL, '2024-03-08 14:02:43', NULL, NULL, NULL, NULL, NULL, 3, 1),
(2, 2, NULL, 3, NULL, 'Pagina Web', 'Ana Belén', 'ab@ab.cl', '+56826287362', NULL, '2024-03-08 13:59:12', NULL, 13, NULL, NULL, NULL, NULL, 'No quiere que lo llamen', '23.413.067-6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 2, 1),
(3, 3, NULL, 3, NULL, 'Whatsapp', 'Juan José', 'jj@jj.cl', '+56928262517', NULL, '2024-03-08 14:00:01', NULL, 1, NULL, NULL, NULL, NULL, NULL, '13.122.411-7', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 1, 1),
(4, 7, NULL, 3, NULL, 'Referencia', 'Ana María', 'am@am.cl', '+56726512572', NULL, '2024-03-08 14:00:37', NULL, 2, NULL, NULL, NULL, NULL, 'llamar mañana sábado', '10.346.905-8', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1),
(5, 2, NULL, 3, NULL, 'Whatsapp', 'Ana Sofía', 'af@af.cl', '+56736234262', NULL, '2024-03-08 16:47:38', NULL, 7, NULL, NULL, NULL, NULL, NULL, '11.206.517-2', NULL, '2024-03-08 17:19:19', NULL, NULL, NULL, NULL, NULL, 1, 1),
(6, 7, NULL, 3, NULL, 'Whatsapp', 'Pedro Lopez', 'pl@pl.cl', '+56736535272', NULL, '2024-03-08 17:43:37', NULL, 15, NULL, NULL, NULL, NULL, NULL, '17.282.308-4', NULL, '2024-03-08 17:50:13', NULL, NULL, NULL, NULL, NULL, 1, 1),
(7, 1, NULL, 3, NULL, 'Referencia', 'JUAN FRANCISCO PRIMERO', 'jfprimero1010@hotmail.com', '+56977887788', NULL, '2024-03-09 08:39:23', NULL, 7, NULL, NULL, NULL, NULL, NULL, '14.094.352-5', NULL, '2024-03-09 08:49:26', NULL, NULL, NULL, NULL, NULL, 3, 1),
(8, 1, NULL, 3, NULL, 'Referencia', 'Juan Pedro Leyton', 'jp@jp.cl', '+56837363738', NULL, '2024-03-12 18:43:56', NULL, 7, NULL, NULL, NULL, NULL, NULL, '14.721.976-8', NULL, '2024-03-12 18:48:12', NULL, NULL, NULL, NULL, NULL, 3, 1),
(9, 1, NULL, 3, NULL, 'Referencia', 'Jhon Praet', 't@t.cl', '+56823763253', NULL, '2024-03-12 20:54:42', NULL, 5, NULL, NULL, NULL, NULL, NULL, '8.618.218-1', NULL, '2024-03-12 21:27:14', NULL, NULL, NULL, NULL, NULL, 3, 1),
(10, 3, NULL, 11, NULL, 'Referencia', 'Ana Belén', 'h@h.cl', '+56999935563', NULL, '2024-03-15 12:53:26', NULL, 7, NULL, NULL, NULL, NULL, NULL, '15.814.455-7', NULL, '2024-04-09 22:31:23', NULL, NULL, NULL, NULL, NULL, 3, 1),
(11, 3, NULL, 3, NULL, 'Referencia', 'Tomas Perez', 'h@h.cl', '+56625266262', NULL, '2024-03-15 17:27:43', NULL, 7, NULL, NULL, NULL, NULL, NULL, '8.618.218-1', NULL, '2024-03-15 17:37:07', NULL, NULL, NULL, NULL, NULL, 3, 1),
(12, 1, NULL, 11, NULL, 'Referencia', 'Fernando Larrain', 'fl@fl.cl', '+56726346382', NULL, '2024-03-15 19:13:08', NULL, 7, NULL, NULL, NULL, NULL, NULL, '23.165.001-6', NULL, '2024-04-09 22:25:16', NULL, NULL, NULL, NULL, NULL, 3, 1),
(13, 2, NULL, 11, NULL, 'Whatsapp', 'Tomas Larrain', 'tl@tl.cl', '+56726353673', NULL, '2024-03-15 19:14:13', NULL, 7, NULL, NULL, NULL, NULL, NULL, '17.622.909-8', NULL, '2024-03-17 22:41:42', NULL, NULL, NULL, NULL, NULL, 1, 1),
(14, 4, NULL, 3, NULL, 'Referencia', 'Hans Penal', 'h@h.cl', '+56826735347', NULL, '2024-03-18 11:15:41', NULL, 7, NULL, NULL, NULL, NULL, NULL, '11.882.070-3', NULL, '2024-03-18 11:52:35', NULL, NULL, NULL, NULL, NULL, 3, 1),
(15, 4, NULL, 3, NULL, 'Referencia', 'Yarela Jessica', 'm@m.cl', '+56721625237', NULL, '2024-03-20 15:25:40', NULL, 7, NULL, NULL, NULL, NULL, NULL, '11.882.070-3', NULL, '2024-04-08 13:07:45', NULL, NULL, NULL, NULL, NULL, 3, 1),
(16, 4, NULL, 13, NULL, 'Referencia', 'Prueba', 'isaacfoo87@gmail.com', '+56961665770', NULL, '2024-03-26 13:44:02', NULL, 1, NULL, NULL, NULL, NULL, NULL, '16.574.637-6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 2),
(17, 4, NULL, 3, NULL, 'Referencia', 'Alejandro Rodriguez', 'h@h.cl', '+56999988888', NULL, '2024-04-08 13:04:20', NULL, 7, NULL, NULL, NULL, NULL, 'llamar mas tarde', '15.814.455-7', NULL, '2024-04-10 20:15:16', NULL, NULL, NULL, NULL, NULL, 3, 1),
(18, 4, NULL, 3, NULL, 'Referencia', 'Alonso Leyton', 't@t.cl', '+56999888888', NULL, '2024-04-08 17:01:32', NULL, 7, NULL, NULL, NULL, NULL, NULL, '15.814.455-7', NULL, '2024-04-08 17:03:29', NULL, NULL, NULL, NULL, NULL, 3, 1),
(19, 4, NULL, 3, NULL, 'Pagina Web', 'Julio Cesar', 'h@h.cl', '+56999654388', NULL, '2024-04-09 11:15:09', NULL, 7, NULL, NULL, NULL, NULL, NULL, '8.618.218-1', NULL, '2024-04-09 11:55:56', NULL, NULL, NULL, NULL, NULL, 2, 1),
(20, 1, NULL, 3, NULL, 'Whatsapp', 'Alonso Ignacio', 'j@j.cl', '+56999999999', NULL, '2024-04-09 22:36:46', NULL, 7, NULL, NULL, NULL, NULL, NULL, '18.859.121-3', NULL, '2024-04-09 22:45:00', NULL, NULL, NULL, NULL, NULL, 1, 1),
(21, 2, NULL, 3, NULL, 'Referencia', 'Alonso Ignacio', 'kk@cc.cl', '+56999999985', NULL, '2024-04-10 20:18:36', NULL, 7, NULL, NULL, NULL, NULL, NULL, '15.395.694-4', NULL, '2024-04-10 20:19:22', NULL, NULL, NULL, NULL, NULL, 3, 1),
(22, 1, NULL, 3, NULL, 'Referencia', 'Ana Belén', 'h@h.cl', '+56994488888', NULL, '2024-05-23 11:49:46', NULL, 1, NULL, NULL, NULL, NULL, NULL, '8.618.218-1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 3, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `agenda_contacto`
--

CREATE TABLE IF NOT EXISTS `agenda_contacto` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `agenda_contacto`
--

INSERT INTO `agenda_contacto` (`id`, `nombre`) VALUES
(1, 'web estudio'),
(2, 'facebook'),
(3, 'television'),
(4, 'referidos'),
(5, 'web biobio'),
(6, 'vía publica'),
(7, 'otra\r\n');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `agenda_observacion`
--

CREATE TABLE IF NOT EXISTS `agenda_observacion` (
  `id` int(11) NOT NULL,
  `agenda_id` int(11) NOT NULL,
  `usuario_registro_id` int(11) NOT NULL,
  `status_id` int(11) DEFAULT NULL,
  `fecha_registro` datetime NOT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `sub_status_id` int(11) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=46 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `agenda_observacion`
--

INSERT INTO `agenda_observacion` (`id`, `agenda_id`, `usuario_registro_id`, `status_id`, `fecha_registro`, `observacion`, `sub_status_id`) VALUES
(1, 1, 3, 1, '2024-03-08 13:58:17', 'Genera carga manual', NULL),
(2, 2, 3, 1, '2024-03-08 13:59:12', 'Genera carga manual', NULL),
(3, 3, 3, 1, '2024-03-08 14:00:01', 'Genera carga manual', NULL),
(4, 4, 3, 1, '2024-03-08 14:00:37', 'Genera carga manual', NULL),
(5, 1, 3, 7, '2024-03-08 14:02:43', 'Creacion de Contrato ', NULL),
(6, 4, 3, 2, '2024-03-08 14:05:21', 'llamar mañana sábado', NULL),
(7, 2, 3, 13, '2024-03-08 14:14:33', 'No quiere que lo llamen', NULL),
(8, 5, 3, 1, '2024-03-08 16:47:38', 'Genera carga manual', NULL),
(9, 5, 3, 7, '2024-03-08 17:19:19', 'Creacion de Contrato ', NULL),
(10, 6, 3, 1, '2024-03-08 17:43:38', 'Genera carga manual', NULL),
(11, 6, 3, 7, '2024-03-08 17:50:13', 'Creacion de Contrato ', NULL),
(12, 7, 3, 1, '2024-03-09 08:39:23', 'Genera carga manual', NULL),
(13, 7, 3, 7, '2024-03-09 08:49:26', 'Creacion de Contrato ', NULL),
(14, 8, 3, 1, '2024-03-12 18:43:56', 'Genera carga manual', NULL),
(15, 8, 3, 7, '2024-03-12 18:48:12', 'Creacion de Contrato ', NULL),
(16, 6, 3, 13, '2024-03-12 19:14:10', 'no son los abogados que necesito', NULL),
(17, 6, 3, 15, '2024-03-12 19:16:09', 'no quiere que lo vuelvan a llamar', NULL),
(18, 9, 3, 1, '2024-03-12 20:54:42', 'Genera carga manual', NULL),
(19, 9, 3, 7, '2024-03-12 21:27:15', 'Creacion de Contrato ', NULL),
(20, 10, 11, 1, '2024-03-15 12:53:26', 'Genera carga manual', NULL),
(21, 11, 3, 1, '2024-03-15 17:27:43', 'Genera carga manual', NULL),
(22, 11, 3, 7, '2024-03-15 17:37:07', 'Creacion de Contrato ', NULL),
(23, 12, 11, 1, '2024-03-15 19:13:08', 'Genera carga manual', NULL),
(24, 13, 11, 1, '2024-03-15 19:14:13', 'Genera carga manual', NULL),
(25, 13, 3, 7, '2024-03-17 22:41:42', 'Creacion de Contrato ', NULL),
(26, 14, 3, 1, '2024-03-18 11:15:41', 'Genera carga manual', NULL),
(27, 14, 3, 7, '2024-03-18 11:52:35', 'Creacion de Contrato ', NULL),
(28, 15, 3, 1, '2024-03-20 15:25:40', 'Genera carga manual', NULL),
(30, 16, 13, 1, '2024-03-26 13:44:02', 'Genera carga manual', NULL),
(31, 17, 3, 1, '2024-04-08 13:04:21', 'Genera carga manual', NULL),
(32, 17, 3, 2, '2024-04-08 13:05:47', 'llamar mas tarde', NULL),
(33, 15, 3, 7, '2024-04-08 13:07:45', 'Creacion de Contrato ', NULL),
(34, 18, 3, 1, '2024-04-08 17:01:32', 'Genera carga manual', NULL),
(35, 18, 3, 7, '2024-04-08 17:03:29', 'Creacion de Contrato ', NULL),
(36, 19, 3, 1, '2024-04-09 11:15:09', 'Genera carga manual', NULL),
(37, 19, 3, 7, '2024-04-09 11:55:56', 'Creacion de Contrato ', NULL),
(38, 12, 3, 7, '2024-04-09 22:25:17', 'Creacion de Contrato ', NULL),
(39, 10, 3, 7, '2024-04-09 22:31:23', 'Creacion de Contrato ', NULL),
(40, 20, 3, 1, '2024-04-09 22:36:46', 'Genera carga manual', NULL),
(41, 20, 3, 7, '2024-04-09 22:45:00', 'Creacion de Contrato ', NULL),
(42, 17, 3, 7, '2024-04-10 20:15:17', 'Creacion de Contrato ', NULL),
(43, 21, 3, 1, '2024-04-10 20:18:37', 'Genera carga manual', NULL),
(44, 21, 3, 7, '2024-04-10 20:19:22', 'Creacion de Contrato ', NULL),
(45, 22, 3, 1, '2024-04-23 11:49:46', 'Genera carga manual', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `agenda_status`
--

CREATE TABLE IF NOT EXISTS `agenda_status` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `perfil` int(11) NOT NULL,
  `orden` int(11) DEFAULT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `vermas` tinyint(1) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `agenda_status`
--

INSERT INTO `agenda_status` (`id`, `nombre`, `perfil`, `orden`, `icon`, `color`, `vermas`) VALUES
(1, 'Prospecto', 1, NULL, 'fa fa-users', 'primary', 1),
(2, 'Seguimiento', 5, 2, 'fab fa-searchengin', 'info', 1),
(3, 'Postergado', 0, 4, 'fas fa-book-reader', 'info', 1),
(4, 'No Responde (borrar)', 0, 3, 'fas fa-thumbs-down', 'warning', 1),
(5, 'Agendar', 0, 1, 'far fa-clipboard', 'warning', 1),
(6, 'No Califica AB (borrar)', 1, 2, 'fas fa-thumbs-down', 'warning', 0),
(7, 'Cliente', 6, 3, 'fas fa-handshake', 'success', 0),
(8, 'Papelera', 6, 5, 'fas fa-trash', 'danger', 1),
(9, 'No Califica', 0, 2, 'far fa-thumbs-down', 'primary', 1),
(10, 'No Contesta (borrar)', 1, 3, 'far fa-thumbs-down', 'secondary', 0),
(11, 'Reasignar (borrar)', 0, 0, 'fas fa-book-reader', 'info', 0),
(12, 'Desconoce (borrar)', 1, NULL, 'handshake-slash', 'danger', 0),
(13, 'Desiste', 1, NULL, 'fas fa-handshake-slash', 'danger', 1),
(14, 'Reconsidera (borrar)', 1, NULL, 'fas fa-retweet', 'warning', 0),
(15, 'Papelera Desiste', 1, NULL, 'fas fa-trash', 'danger', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `agenda_sub_status`
--

CREATE TABLE IF NOT EXISTS `agenda_sub_status` (
  `id` int(11) NOT NULL,
  `agenda_status_id` int(11) DEFAULT NULL,
  `nombre` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `agenda_sub_status`
--

INSERT INTO `agenda_sub_status` (`id`, `agenda_status_id`, `nombre`) VALUES
(1, 9, 'Inviable'),
(2, 9, 'No Contesta'),
(3, 9, 'Sin Interés'),
(4, 9, 'Duplicado'),
(5, 9, 'Teléfono inexistente'),
(6, 9, 'Gratuidad'),
(7, 9, 'Deuda Baja');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `canal`
--

CREATE TABLE IF NOT EXISTS `canal` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `usuario_registro_id` int(11) NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` tinyint(1) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `canal`
--

INSERT INTO `canal` (`id`, `empresa_id`, `usuario_registro_id`, `nombre`, `estado`) VALUES
(1, 1, 1, 'Whatsapp', 1),
(2, 1, 1, 'Pagina Web', 1),
(3, 1, 1, 'Referencia', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cartera`
--

CREATE TABLE IF NOT EXISTS `cartera` (
  `id` int(11) NOT NULL,
  `materia_id` int(11) NOT NULL,
  `nombre` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` tinyint(1) NOT NULL,
  `orden` int(11) NOT NULL,
  `utilizado` tinyint(1) NOT NULL,
  `asignado` tinyint(1) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cartera`
--

INSERT INTO `cartera` (`id`, `materia_id`, `nombre`, `estado`, `orden`, `utilizado`, `asignado`) VALUES
(1, 1, '1', 1, 1, 1, 1),
(3, 7, '1', 1, 1, 1, 1),
(4, 1, '2', 1, 2, 1, 1),
(6, 7, '2', 1, 2, 1, 1),
(7, 1, '3', 1, 3, 1, 1),
(9, 7, '3', 1, 3, 1, 1),
(10, 1, '4', 1, 4, 1, 1),
(12, 7, '4', 1, 4, 1, 1),
(13, 1, '5', 1, 5, 1, 1),
(15, 7, '5', 1, 5, 1, 1),
(16, 1, '6', 1, 6, 1, 1),
(18, 7, '6', 1, 6, 1, 1),
(19, 1, '7', 1, 7, 1, 1),
(21, 7, '7', 1, 7, 1, 1),
(22, 1, '8', 1, 8, 1, 1),
(24, 7, '8', 1, 8, 1, 1),
(25, 1, '9', 1, 9, 1, 1),
(27, 7, '9', 1, 9, 1, 1),
(28, 1, '10', 1, 10, 1, 1),
(30, 7, '10', 1, 10, 1, 1),
(31, 1, '11', 1, 11, 1, 1),
(33, 7, '11', 1, 11, 1, 1),
(34, 1, '12', 1, 12, 1, 1),
(36, 7, '12', 1, 12, 1, 1),
(37, 1, '13', 1, 13, 1, 1),
(39, 7, '13', 1, 13, 1, 1),
(40, 1, '14', 1, 14, 1, 1),
(42, 7, '14', 1, 14, 1, 1),
(43, 1, '15', 1, 15, 1, 1),
(45, 7, '15', 1, 15, 0, 1),
(46, 1, '16', 1, 16, 1, 1),
(48, 7, '16', 1, 16, 0, 1),
(49, 1, '17', 1, 17, 1, 1),
(51, 7, '17', 1, 17, 0, 1),
(52, 1, '18', 1, 18, 1, 1),
(54, 7, '18', 1, 18, 0, 1),
(55, 1, '19', 1, 19, 1, 1),
(57, 7, '19', 1, 19, 0, 1),
(58, 1, '20', 1, 20, 1, 1),
(60, 7, '20', 1, 20, 0, 1),
(61, 1, '21', 1, 21, 1, 1),
(63, 7, '21', 1, 21, 0, 1),
(64, 1, '22', 1, 22, 1, 1),
(66, 7, '22', 1, 22, 0, 1),
(67, 1, '23', 1, 23, 1, 1),
(69, 7, '23', 1, 23, 0, 1),
(70, 1, '24', 1, 24, 1, 1),
(72, 7, '24', 1, 24, 0, 1),
(73, 1, '25', 1, 25, 1, 1),
(75, 7, '25', 1, 25, 0, 1),
(76, 1, '26', 1, 26, 1, 1),
(78, 7, '26', 1, 26, 0, 1),
(79, 1, '27', 1, 27, 1, 1),
(81, 7, '27', 1, 27, 0, 1),
(82, 1, '28', 1, 28, 1, 1),
(84, 7, '28', 1, 28, 0, 1),
(85, 1, '29', 1, 29, 1, 1),
(87, 7, '29', 1, 29, 0, 1),
(88, 1, '30', 1, 30, 1, 1),
(90, 7, '30', 1, 30, 0, 1),
(91, 1, '31', 1, 31, 1, 1),
(93, 7, '31', 1, 31, 0, 1),
(94, 1, '32', 1, 32, 1, 1),
(96, 7, '32', 1, 32, 0, 1),
(97, 1, '33', 1, 33, 1, 1),
(99, 7, '33', 1, 33, 0, 1),
(100, 1, '34', 1, 34, 1, 1),
(102, 7, '34', 1, 34, 0, 1),
(103, 1, '35', 1, 35, 1, 1),
(105, 7, '35', 1, 35, 0, 1),
(106, 1, '36', 1, 36, 1, 1),
(108, 7, '36', 1, 36, 0, 1),
(109, 1, '37', 1, 37, 1, 1),
(111, 7, '37', 1, 37, 0, 1),
(112, 1, '38', 1, 38, 1, 1),
(114, 7, '38', 1, 38, 0, 1),
(115, 1, '39', 1, 39, 0, 1),
(117, 7, '39', 1, 39, 0, 1),
(118, 1, '40', 1, 40, 0, 1),
(120, 7, '40', 1, 40, 0, 1),
(121, 1, '41', 1, 41, 0, 1),
(123, 7, '41', 1, 41, 0, 1),
(124, 1, '42', 1, 42, 0, 1),
(126, 7, '42', 1, 42, 0, 1),
(127, 1, '43', 1, 43, 0, 1),
(129, 7, '43', 1, 43, 0, 1),
(130, 1, '44', 1, 44, 0, 1),
(132, 7, '44', 1, 44, 0, 1),
(133, 1, '45', 1, 45, 0, 1),
(135, 7, '45', 1, 45, 0, 1),
(136, 1, '46', 1, 46, 0, 1),
(138, 7, '46', 1, 46, 0, 1),
(139, 1, '47', 1, 47, 0, 1),
(141, 7, '47', 1, 47, 0, 1),
(142, 1, '48', 1, 48, 0, 1),
(144, 7, '48', 1, 48, 0, 1),
(145, 1, '49', 1, 49, 0, 1),
(147, 7, '49', 1, 49, 0, 1),
(148, 1, '50', 1, 50, 0, 1),
(150, 7, '50', 1, 50, 0, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `causa`
--

CREATE TABLE IF NOT EXISTS `causa` (
  `id` int(11) NOT NULL,
  `agenda_id` int(11) NOT NULL,
  `materia_estrategia_id` int(11) NOT NULL,
  `juzgado_cuenta_id` int(11) DEFAULT NULL,
  `id_causa` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `causa_nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` tinyint(1) DEFAULT NULL,
  `anexo_id` int(11) DEFAULT NULL,
  `fecha_ultimo_ingreso` datetime DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `causa`
--

INSERT INTO `causa` (`id`, `agenda_id`, `materia_estrategia_id`, `juzgado_cuenta_id`, `id_causa`, `causa_nombre`, `estado`, `anexo_id`, `fecha_ultimo_ingreso`) VALUES
(1, 1, 1, NULL, '', '', 1, NULL, NULL),
(2, 5, 82, NULL, '', '', 1, NULL, NULL),
(3, 5, 84, NULL, '', '', 1, NULL, '2024-03-08 06:40:25'),
(4, 5, 84, NULL, '', '', 0, NULL, NULL),
(5, 6, 44, 1200, '', '', 1, NULL, '2024-03-09 08:26:47'),
(6, 6, 49, 1200, '', '', 1, NULL, NULL),
(7, 6, 51, NULL, '', '', 0, NULL, NULL),
(8, 6, 55, 1204, 'F100-2023', 'Lopez/Perez', 1, NULL, '2024-03-08 06:07:09'),
(9, 7, 1, 20, 'C-323-2022', 'PRIMERO/BCHI', 1, NULL, '2024-03-09 09:53:12'),
(10, 7, 4, 3, 'C-1045-2023', 'PRIMERO/CENCOSUD', 1, NULL, '2024-03-09 09:54:15'),
(11, 7, 43, 15, 'C-203-2023', 'PRIMERO/CENCOSUD', 1, NULL, NULL),
(12, 3, 79, NULL, '', '', 0, NULL, NULL),
(13, 8, 2, NULL, '', '', 1, NULL, NULL),
(14, 8, 4, 1, '2023-1112', 'jp/pp', 1, NULL, '2024-03-12 09:38:25'),
(15, 8, 5, NULL, '', '', 1, 1, NULL),
(16, 9, 1, NULL, '', '', 1, NULL, NULL),
(17, 11, 81, 1411, '', '', 1, NULL, '2024-03-15 05:38:43'),
(18, 11, 86, 1386, '', 'Lopez/Pereira', 1, NULL, NULL),
(19, 11, 87, 1388, 'A2023-1515', 'Andrades/Riquelme', 1, NULL, '2024-03-15 05:38:24'),
(20, 13, 82, NULL, '', '', 1, NULL, NULL),
(21, 14, 88, NULL, '', '', 1, NULL, '2024-03-18 12:07:08'),
(22, 14, 89, NULL, '', '', 1, NULL, NULL),
(23, 14, 90, NULL, '', '', 1, NULL, NULL),
(24, 14, 91, NULL, '', '', 1, NULL, NULL),
(25, 14, 92, 1666, '', '', 1, NULL, NULL),
(26, 14, 93, NULL, '', '', 1, NULL, NULL),
(27, 14, 94, 1671, '', '', 1, NULL, NULL),
(28, 14, 95, 1685, '', '', 1, NULL, NULL),
(29, 14, 96, 1681, '', '', 1, NULL, NULL),
(30, 14, 97, 1706, '12023-202202', 'lopez/rebolledo', 1, NULL, NULL),
(31, 15, 94, 1671, '1111111111111', '1111-1111', 0, NULL, NULL),
(32, 15, 88, 1666, '', '1111-1111', 1, NULL, NULL),
(33, 18, 93, 1666, '', '', 1, NULL, '2024-04-08 05:04:38'),
(34, 19, 96, NULL, '', '', 1, NULL, NULL),
(35, 12, 2, NULL, '', '', 1, NULL, NULL),
(36, 10, 81, NULL, '', '', 1, NULL, NULL),
(37, 20, 43, NULL, '', '', 1, NULL, NULL),
(38, 17, 89, NULL, '', '', 1, NULL, NULL),
(39, 21, 82, NULL, '', '', 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `causa_observacion`
--

CREATE TABLE IF NOT EXISTS `causa_observacion` (
  `id` int(11) NOT NULL,
  `causa_id` int(11) DEFAULT NULL,
  `usuario_registro_id` int(11) NOT NULL,
  `contrato_id` int(11) NOT NULL,
  `fecha_registro` datetime NOT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `causa_observacion`
--

INSERT INTO `causa_observacion` (`id`, `causa_id`, `usuario_registro_id`, `contrato_id`, `fecha_registro`, `observacion`) VALUES
(1, 10, 3, 4, '2024-03-09 09:54:12', 'Hemos presentado la contestación de la demanda a su favor. Al realizar esta gestión obtenemos beneficios procesales en su causa. Por ahora debemos esperar el curso normal de la tramitación y cualquier novedad se la estaremos informando oportunamente.'),
(2, 14, 3, 5, '2024-03-12 18:53:13', 'no puedo avanzar no hay demanda'),
(3, 33, 3, 11, '2024-04-08 17:04:35', 'falta MP');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ciudad`
--

CREATE TABLE IF NOT EXISTS `ciudad` (
  `id` int(11) NOT NULL,
  `region_id` int(11) NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `ciudad`
--

INSERT INTO `ciudad` (`id`, `region_id`, `nombre`, `codigo`) VALUES
(1, 1, 'Iquique', '011'),
(2, 1, 'Tamarugal', '014'),
(3, 2, 'Antofagasta', '021'),
(4, 2, 'El Loa', '022'),
(5, 2, 'Tocopilla', '023'),
(6, 3, 'Copiapó', '031'),
(7, 3, 'Chañaral', '032'),
(8, 3, 'Huasco', '033'),
(9, 4, 'Elqui', '041'),
(10, 4, 'Choapa', '042'),
(11, 4, 'Limarí', '043'),
(12, 5, 'Valparaíso', '051'),
(13, 5, 'Isla De Pascua', '052'),
(14, 5, 'Los Andes', '053'),
(15, 5, 'Petorca', '054'),
(16, 5, 'Quillota', '055'),
(17, 5, 'San Antonio', '056'),
(18, 5, 'San Felipe', '057'),
(19, 5, 'Marga Marga', '058'),
(20, 6, 'Cachapoal', '061'),
(21, 6, 'Cardenal Caro', '062'),
(22, 6, 'Colchagua', '063'),
(23, 7, 'Talca', '071'),
(24, 7, 'Cauquenes', '072'),
(25, 7, 'Curicó', '073'),
(26, 7, 'Linares', '074'),
(27, 8, 'Concepción', '081'),
(28, 8, 'Arauco', '082'),
(29, 8, 'Bío-Bío', '083'),
(30, 8, 'Ñuble', '084'),
(31, 9, 'Cautín', '091'),
(32, 9, 'Malleco', '092'),
(33, 10, 'Llanquihue', '101'),
(34, 10, 'Chiloé', '102'),
(35, 10, 'Osorno', '103'),
(36, 10, 'Palena', '104'),
(37, 11, 'Coihayque', '111'),
(38, 11, 'Aisén', '112'),
(39, 11, 'Capitán Prat', '113'),
(40, 11, 'General Carrera', '114'),
(41, 12, 'Magallanes', '121'),
(42, 12, 'Antártica Chilena', '122'),
(43, 12, 'Tierra del Fuego', '123'),
(44, 12, 'Última Esperanza', '124'),
(45, 13, 'Santiago', '131'),
(46, 13, 'Cordillera', '132'),
(47, 13, 'Chacabuco', '133'),
(48, 13, 'Maipo', '134'),
(49, 13, 'Melipilla', '135'),
(50, 13, 'Talagante', '136'),
(51, 14, 'Valdivia', '141'),
(52, 14, 'Ranco', '142'),
(53, 15, 'Arica', '151'),
(54, 15, 'Parinacota', '152');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cliente_potencial`
--

CREATE TABLE IF NOT EXISTS `cliente_potencial` (
  `id` int(11) NOT NULL,
  `form_id` double DEFAULT NULL,
  `leadgen_id` double DEFAULT NULL,
  `page_id` double DEFAULT NULL,
  `created_time` double DEFAULT NULL,
  `campos` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin
) ENGINE=InnoDB AUTO_INCREMENT=235 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cliente_potencial`
--

INSERT INTO `cliente_potencial` (`id`, `form_id`, `leadgen_id`, `page_id`, `created_time`, `campos`) VALUES
(1, 318809879199809, 778262276067444, 111606660682409, 1605192666, '{"created_time":"2020-11-12T14:51:06+0000","id":"778262276067444","field_data":[{"name":"correo_electru00f3nico","values":["testu0040fb.com"]},{"name":"nombre_completo","values":["u003Ctest lead: dummy data for nombre_completo>"]}]}'),
(2, 1.280962378958591e15, 389594118910318, 103527991214141, 1605193173, '{"created_time":"2020-11-12T14:59:33+0000","id":"389594118910318","field_data":[{"name":"full_name","values":["Rolando Quinterotrujillo"]},{"name":"phone_number","values":["+56992141365"]},{"name":"email","values":["rolandoquintero427u0040gmail.com"]}]}'),
(3, 202933604192436, 2.84630035897498e15, 103527991214141, 1605193231, '{"created_time":"2020-11-12T15:00:31+0000","id":"2846300358974980","field_data":[{"name":"nombre_completo","values":["51c0515"]},{"name":"nu00famero_de_telu00e9fono","values":["993139727"]},{"name":"correo_electru00f3nico","values":["jesustorres.jt920u0040gmail.com"]}]}'),
(4, 1.280962378958591e15, 403174350841207, 103527991214141, 1605193311, '{"created_time":"2020-11-12T15:01:51+0000","id":"403174350841207","field_data":[{"name":"full_name","values":["Fabian Espinoza Espinoza"]},{"name":"phone_number","values":["+56996626220"]},{"name":"email","values":["fespixxu0040hotmail.com"]}]}'),
(5, 202933604192436, 284072249627071, 103527991214141, 1605193355, '{"created_time":"2020-11-12T15:02:35+0000","id":"284072249627071","field_data":[{"name":"nombre_completo","values":["Victor Hugo Garrido"]},{"name":"nu00famero_de_telu00e9fono","values":["+56931115843"]},{"name":"correo_electru00f3nico","values":["victorsopa19u0040gmail.com"]}]}'),
(6, 202933604192436, 374565187188389, 103527991214141, 1605193645, '{"created_time":"2020-11-12T15:07:25+0000","id":"374565187188389","field_data":[{"name":"nombre_completo","values":["Alexis Besoain"]},{"name":"nu00famero_de_telu00e9fono","values":["+56984915943"]},{"name":"correo_electru00f3nico","values":["rodrigoabesoainu0040gmail.com"]}]}'),
(7, 202933604192436, 3.256067887850036e15, 103527991214141, 1605193661, '{"created_time":"2020-11-12T15:07:41+0000","id":"3256067887850036","field_data":[{"name":"nombre_completo","values":["Kenlly Raul Gordillo Seminario"]},{"name":"nu00famero_de_telu00e9fono","values":["+56948749745"]},{"name":"correo_electru00f3nico","values":["kenllyraulgordilloseminariou0040gmail.com"]}]}'),
(8, 318809879199809, 713975982801571, 111606660682409, 1605193679, '{"created_time":"2020-11-12T15:07:59+0000","id":"713975982801571","field_data":[{"name":"correo_electru00f3nico","values":["testu0040fb.com"]},{"name":"nombre_completo","values":["u003Ctest lead: dummy data for nombre_completo>"]}]}'),
(9, 202933604192436, 398219994667934, 103527991214141, 1605193790, '{"created_time":"2020-11-12T15:09:50+0000","id":"398219994667934","field_data":[{"name":"nombre_completo","values":["Aquiles Traigo"]},{"name":"nu00famero_de_telu00e9fono","values":["+56955251161"]},{"name":"correo_electru00f3nico","values":["francofjpbu0040gmail.com"]}]}'),
(10, 155112625456496, 2.9083604660677e15, 103527991214141, 1605194059, '{"created_time":"2020-11-12T15:14:19+0000","id":"2908360466067700","field_data":[{"name":"full_name","values":["Cristian Johan Rozas Rifo"]},{"name":"phone_number","values":["+56987268055"]},{"name":"email","values":["cristianrozas1980u0040hotmail.com"]}]}'),
(11, 981783028933676, 698242107466038, 1.548643738480723e15, 1605194368, '{"created_time":"2020-11-12T15:19:28+0000","id":"698242107466038","field_data":[{"name":"full_name","values":["u003Ctest lead: dummy data for full_name>"]},{"name":"phone_number","values":["u003Ctest lead: dummy data for phone_number>"]},{"name":"email","values":["testu0040fb.com"]}]}'),
(12, 202933604192436, 800064204165013, 103527991214141, 1605194368, '{"created_time":"2020-11-12T15:19:28+0000","id":"800064204165013","field_data":[{"name":"nombre_completo","values":["Diego Riascos"]},{"name":"nu00famero_de_telu00e9fono","values":["+56998478749"]},{"name":"correo_electru00f3nico","values":["riascosdiego47u0040gmail.com"]}]}'),
(13, 1.280962378958591e15, 666763870680905, 103527991214141, 1605195671, '{"created_time":"2020-11-12T15:41:11+0000","id":"666763870680905","field_data":[{"name":"full_name","values":["Kairos Farias"]},{"name":"phone_number","values":["+56978789000"]},{"name":"email","values":["efariasu0040kairos.cl"]}]}'),
(14, 276138856943596, 661285457918190, 1.548643738480723e15, 1605195741, '{"created_time":"2020-11-12T15:42:21+0000","id":"661285457918190","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56974773971"]},{"name":"nombre_y_apellidos","values":["Marco Antonio Bustamante Orellana"]},{"name":"correo_electru00f3nico","values":["m.a.bustamanteu0040hotmail.com"]}]}'),
(15, 155112625456496, 1.426338004380881e15, 103527991214141, 1605195925, '{"created_time":"2020-11-12T15:45:25+0000","id":"1426338004380881","field_data":[{"name":"full_name","values":["Jorge Hernandez"]},{"name":"phone_number","values":["+56947435288"]},{"name":"email","values":["Jorge_h03_u0040hotmail.com"]}]}'),
(16, 276138856943596, 3.382660475188863e15, 1.548643738480723e15, 1605195946, '{"created_time":"2020-11-12T15:45:46+0000","id":"3382660475188863","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56953197310"]},{"name":"nombre_y_apellidos","values":["Hernu00e1n Pizarro"]},{"name":"correo_electru00f3nico","values":["matiaspizarrovillenau0040gmail.com"]}]}'),
(17, 1.280962378958591e15, 671869876805987, 103527991214141, 1605196052, '{"created_time":"2020-11-12T15:47:32+0000","id":"671869876805987","field_data":[{"name":"email","values":["juanzte37u0040gmail.com"]},{"name":"phone_number","values":["+56962639778"]},{"name":"full_name","values":["Angel Rodrigo Varas Cepeda"]}]}'),
(18, 318809879199809, 809563936501255, 111606660682409, 1605215350, '{"created_time":"2020-11-12T21:09:10+0000","id":"809563936501255","field_data":[{"name":"correo_electru00f3nico","values":["testu0040fb.com"]},{"name":"nombre_completo","values":["u003Ctest lead: dummy data for nombre_completo>"]}]}'),
(19, 616472892620624, 809069866551371, 1.548643738480723e15, 1605204321, '{"created_time":"2020-11-12T18:05:21+0000","id":"809069866551371","field_data":[{"name":"full_name","values":["Gilda Muu00f1oz Marin"]},{"name":"phone_number","values":["+56949774123"]},{"name":"email","values":["gildamunoz83u0040gmail.com"]}]}'),
(20, 276138856943596, 376377970343373, 1.548643738480723e15, 1605204455, '{"created_time":"2020-11-12T18:07:35+0000","id":"376377970343373","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56961380778"]},{"name":"nombre_y_apellidos","values":["Maria Carreno ibarra"]},{"name":"correo_electru00f3nico","values":["mariajanita40u0040gmail.com"]}]}'),
(21, 1.280962378958591e15, 827105728125568, 103527991214141, 1605213461, '{"created_time":"2020-11-12T20:37:41+0000","id":"827105728125568","field_data":[{"name":"full_name","values":["Elisa Loyola Meza Podologo Clu00ednico"]},{"name":"phone_number","values":["+56964977906"]},{"name":"email","values":["lichaandrea36u0040gmail.com"]}]}'),
(22, 202933604192436, 3.519938228126012e15, 103527991214141, 1605215459, '{"created_time":"2020-11-12T21:10:59+0000","id":"3519938228126012","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56957580988"]},{"name":"correo_electru00f3nico","values":["soraya.caceres.torou0040gmail.com"]},{"name":"nombre_completo","values":["Soraya Angel Caceres Toro"]}]}'),
(23, 1.280962378958591e15, 403748804144316, 103527991214141, 1605209910, '{"created_time":"2020-11-12T19:38:30+0000","id":"403748804144316","field_data":[{"name":"email","values":["miguelmolinav12u0040gmail.com"]},{"name":"phone_number","values":["+56954950012"]},{"name":"full_name","values":["Agustin Molina Jimenez"]}]}'),
(24, 1.280962378958591e15, 374783513624089, 103527991214141, 1605204457, '{"created_time":"2020-11-12T18:07:37+0000","id":"374783513624089","field_data":[{"name":"full_name","values":["Ruben Mendoza Umau00f1a"]},{"name":"phone_number","values":["+56983439881"]},{"name":"email","values":["rubenmendozaprofesor2020u0040gmail.com"]}]}'),
(25, 202933604192436, 846290209467495, 103527991214141, 1605215501, '{"created_time":"2020-11-12T21:11:41+0000","id":"846290209467495","field_data":[{"name":"nombre_completo","values":["Ana Maria Meneses"]},{"name":"nu00famero_de_telu00e9fono","values":["+56995356021"]},{"name":"correo_electru00f3nico","values":["anlo_44u0040hotmail.com"]}]}'),
(26, 202933604192436, 980721255750860, 103527991214141, 1605215662, '{"created_time":"2020-11-12T21:14:22+0000","id":"980721255750860","field_data":[{"name":"nombre_completo","values":["Yoya Domu00ednguez."]},{"name":"nu00famero_de_telu00e9fono","values":["+56984535681"]},{"name":"correo_electru00f3nico","values":["cgm.dominguezzu0040gmail.com"]}]}'),
(27, 276138856943596, 646714696020196, 1.548643738480723e15, 1605210158, '{"created_time":"2020-11-12T19:42:38+0000","id":"646714696020196","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56971817144"]},{"name":"nombre_y_apellidos","values":["luis Araneda"]},{"name":"correo_electru00f3nico","values":["lufarmou0040gmail.com"]}]}'),
(28, 155112625456496, 304844227189752, 103527991214141, 1605210181, '{"created_time":"2020-11-12T19:43:01+0000","id":"304844227189752","field_data":[{"name":"full_name","values":["Marco Ascencio"]},{"name":"phone_number","values":["+56999337993"]},{"name":"email","values":["construcciones.firm32u0040gmail.com"]}]}'),
(29, 1.280962378958591e15, 852948768868827, 103527991214141, 1605215889, '{"created_time":"2020-11-12T21:18:09+0000","id":"852948768868827","field_data":[{"name":"full_name","values":["Laura Ubillus"]},{"name":"phone_number","values":["+56967384951"]},{"name":"email","values":["sololaura51u0040hotmail.com"]}]}'),
(30, 202933604192436, 4.64332727574098e15, 103527991214141, 1605210337, '{"created_time":"2020-11-12T19:45:37+0000","id":"4643327275740980","field_data":[{"name":"nombre_completo","values":["Paula Andrea Gamboa Gamboa"]},{"name":"nu00famero_de_telu00e9fono","values":["+56957389507"]},{"name":"correo_electru00f3nico","values":["Felicidada2019u0040gmail.com"]}]}'),
(31, 202933604192436, 1.083802425405274e15, 103527991214141, 1605215908, '{"created_time":"2020-11-12T21:18:28+0000","id":"1083802425405274","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+560965298759"]},{"name":"correo_electru00f3nico","values":["claudio211988u0040hotmail.com"]},{"name":"nombre_completo","values":["Claudio ariel segovia retamales"]}]}'),
(32, 276138856943596, 2.274908225986534e15, 1.548643738480723e15, 1605214179, '{"created_time":"2020-11-12T20:49:39+0000","id":"2274908225986534","field_data":[{"name":"nombre_y_apellidos","values":["Olavu00eda Olguu00edn"]},{"name":"nu00famero_de_telu00e9fono","values":["+56965000379-"]},{"name":"correo_electru00f3nico","values":["olguin.olaviau0040gmail.com"]}]}'),
(33, 276138856943596, 3.447052928716098e15, 1.548643738480723e15, 1605214304, '{"created_time":"2020-11-12T20:51:44+0000","id":"3447052928716098","field_data":[{"name":"nombre_y_apellidos","values":["Luisenrique Velizalarcon"]},{"name":"correo_electru00f3nico","values":["luisvelizalarconu0040gmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56951294397"]}]}'),
(34, 202933604192436, 2.730273563893053e15, 103527991214141, 1605205271, '{"created_time":"2020-11-12T18:21:11+0000","id":"2730273563893053","field_data":[{"name":"nombre_completo","values":["Innocent Handel"]},{"name":"nu00famero_de_telu00e9fono","values":["+56985350142"]},{"name":"correo_electru00f3nico","values":["innocenthandel5u0040gmail.com"]}]}'),
(35, 276138856943596, 374315920483493, 1.548643738480723e15, 1605210809, '{"created_time":"2020-11-12T19:53:29+0000","id":"374315920483493","field_data":[{"name":"nombre_y_apellidos","values":["Myriam Apablaza Pizarro"]},{"name":"nu00famero_de_telu00e9fono","values":["+56987378337"]},{"name":"correo_electru00f3nico","values":["miramelanubeu0040hotmail.com"]}]}'),
(36, 1.280962378958591e15, 1.009071539612504e15, 103527991214141, 1605214429, '{"created_time":"2020-11-12T20:53:49+0000","id":"1009071539612504","field_data":[{"name":"full_name","values":["victor ortiz"]},{"name":"phone_number","values":["958209833"]},{"name":"email","values":["victor234vo16u0040gmail.com"]}]}'),
(37, 202933604192436, 373497593884052, 103527991214141, 1605216374, '{"created_time":"2020-11-12T21:26:14+0000","id":"373497593884052","field_data":[{"name":"nombre_completo","values":["Ana Toro Sarmiento"]},{"name":"nu00famero_de_telu00e9fono","values":["+56951943814"]},{"name":"correo_electru00f3nico","values":["anita.toro.s06u0040gmail.com"]}]}'),
(38, 746703462751421, 3.319568728165946e15, 1.548643738480723e15, 1605205442, '{"created_time":"2020-11-12T18:24:02+0000","id":"3319568728165946","field_data":[{"name":"full_name","values":["Alfonso Mauricio Borquez Soto"]},{"name":"phone_number","values":["+56957981705"]},{"name":"email","values":["alfonso.borquez.sotou0040gmail.com"]}]}'),
(39, 276138856943596, 509786073311551, 1.548643738480723e15, 1605214514, '{"created_time":"2020-11-12T20:55:14+0000","id":"509786073311551","field_data":[{"name":"nombre_y_apellidos","values":["Patricio Garridosalgado"]},{"name":"nu00famero_de_telu00e9fono","values":["+56966177898"]},{"name":"correo_electru00f3nico","values":["salgadoolivia790u0040gmail.com"]}]}'),
(40, 202933604192436, 1.067759140321029e15, 103527991214141, 1605210874, '{"created_time":"2020-11-12T19:54:34+0000","id":"1067759140321029","field_data":[{"name":"nombre_completo","values":["Wilmer Eliseo Lara Azabache"]},{"name":"nu00famero_de_telu00e9fono","values":["+56949502737"]},{"name":"correo_electru00f3nico","values":["wilmerlara978u0040gmail.com"]}]}'),
(41, 616472892620624, 3.75994912737231e15, 1.548643738480723e15, 1605216532, '{"created_time":"2020-11-12T21:28:52+0000","id":"3759949127372310","field_data":[{"name":"full_name","values":["Silvio Araya"]},{"name":"phone_number","values":["+56971463583"]},{"name":"email","values":["silvioaraya789u0040gmail.com"]}]}'),
(42, 202933604192436, 1.123016444818602e15, 103527991214141, 1605216557, '{"created_time":"2020-11-12T21:29:17+0000","id":"1123016444818602","field_data":[{"name":"nombre_completo","values":["Fabiu00e1n Mosqueira Rodru00edguez"]},{"name":"nu00famero_de_telu00e9fono","values":["+56946308153"]},{"name":"correo_electru00f3nico","values":["fabian.mosqueirau0040gmail.com"]}]}'),
(43, 616472892620624, 1.749903625183841e15, 1.548643738480723e15, 1605205533, '{"created_time":"2020-11-12T18:25:33+0000","id":"1749903625183841","field_data":[{"name":"full_name","values":["Javier Mendez"]},{"name":"phone_number","values":["+56965638062"]},{"name":"email","values":["javierzuar007u0040hotmail.com"]}]}'),
(44, 202933604192436, 2.815888445292688e15, 103527991214141, 1605214642, '{"created_time":"2020-11-12T20:57:22+0000","id":"2815888445292688","field_data":[{"name":"nombre_completo","values":["Andres Oyarzo Aubel"]},{"name":"nu00famero_de_telu00e9fono","values":["+56954272322"]},{"name":"correo_electru00f3nico","values":["sosker751u0040gmail.com"]}]}'),
(45, 202933604192436, 822343981911390, 103527991214141, 1605216606, '{"created_time":"2020-11-12T21:30:06+0000","id":"822343981911390","field_data":[{"name":"nombre_completo","values":["Arrau00f1o Mellado Azul"]},{"name":"nu00famero_de_telu00e9fono","values":["+56950066985"]},{"name":"correo_electru00f3nico","values":["leo-bullanguerou004024hotmail.com"]}]}'),
(46, 202933604192436, 446962469626190, 103527991214141, 1605216615, '{"created_time":"2020-11-12T21:30:15+0000","id":"446962469626190","field_data":[{"name":"nombre_completo","values":["Carlos Alberto Huerta Agulera"]},{"name":"nu00famero_de_telu00e9fono","values":["+56951936079"]},{"name":"correo_electru00f3nico","values":["dct_rastau0040hotmail.com"]}]}'),
(47, 202933604192436, 854039142030861, 103527991214141, 1605205719, '{"created_time":"2020-11-12T18:28:39+0000","id":"854039142030861","field_data":[{"name":"nombre_completo","values":["Jacqueline baron"]},{"name":"nu00famero_de_telu00e9fono","values":["+56950935524"]},{"name":"correo_electru00f3nico","values":["jacquelinebaron.mu0040gmail.com"]}]}'),
(48, 746703462751421, 491813781705939, 1.548643738480723e15, 1605216789, '{"created_time":"2020-11-12T21:33:09+0000","id":"491813781705939","field_data":[{"name":"full_name","values":["Francisco Castro"]},{"name":"phone_number","values":["+56962037554"]},{"name":"email","values":["Franciscocastrohidalgo1u0040gmeil.com"]}]}'),
(49, 276138856943596, 810713696417888, 1.548643738480723e15, 1605216804, '{"created_time":"2020-11-12T21:33:24+0000","id":"810713696417888","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56982118313"]},{"name":"nombre_y_apellidos","values":["Juan Lopez Rivillo"]},{"name":"correo_electru00f3nico","values":["rivillo.juan86u0040gmail.com"]}]}'),
(50, 276138856943596, 796413221285547, 1.548643738480723e15, 1605214845, '{"created_time":"2020-11-12T21:00:45+0000","id":"796413221285547","field_data":[{"name":"correo_electru00f3nico","values":["carlosvelasquezverchezu0040gmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56971600096"]},{"name":"nombre_y_apellidos","values":["Carlos velasquez verches"]}]}'),
(51, 202933604192436, 671960643495529, 103527991214141, 1605211263, '{"created_time":"2020-11-12T20:01:03+0000","id":"671960643495529","field_data":[{"name":"nombre_completo","values":["Maria Alejandra Alarcon Albornoz"]},{"name":"nu00famero_de_telu00e9fono","values":["+56981420965"]},{"name":"correo_electru00f3nico","values":["trilogiapositivau0040gmail.com"]}]}'),
(52, 155112625456496, 373341547451367, 103527991214141, 1605205941, '{"created_time":"2020-11-12T18:32:21+0000","id":"373341547451367","field_data":[{"name":"full_name","values":["Andru00e9s Valdebenito"]},{"name":"phone_number","values":["+56956425666"]},{"name":"email","values":["andres.valdebenito33u0040gmail.com"]}]}'),
(53, 276138856943596, 3.779445948741764e15, 1.548643738480723e15, 1605211415, '{"created_time":"2020-11-12T20:03:35+0000","id":"3779445948741764","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56941840526"]},{"name":"nombre_y_apellidos","values":["silvia.bahamondes 1914 u0040gimei.com"]},{"name":"correo_electru00f3nico","values":["claudiolaflorida1952u0040gmail.com"]}]}'),
(54, 202933604192436, 817944165440407, 103527991214141, 1605217012, '{"created_time":"2020-11-12T21:36:52+0000","id":"817944165440407","field_data":[{"name":"nombre_completo","values":["Evelyn Andru00e8a Machuca Alcaino"]},{"name":"nu00famero_de_telu00e9fono","values":["+56942520038"]},{"name":"correo_electru00f3nico","values":["emachucaalcainou0040gmail.com"]}]}'),
(55, 202933604192436, 719693162264870, 103527991214141, 1605215072, '{"created_time":"2020-11-12T21:04:32+0000","id":"719693162264870","field_data":[{"name":"correo_electru00f3nico","values":["jaelandrea16u0040gmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56979741853"]},{"name":"nombre_completo","values":["jael andrea bonilla.madariaga"]}]}'),
(56, 276138856943596, 2.790197517904417e15, 1.548643738480723e15, 1605211470, '{"created_time":"2020-11-12T20:04:30+0000","id":"2790197517904417","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56949122309"]},{"name":"nombre_y_apellidos","values":["Karl Sergueiv Koroliev Leftraru"]},{"name":"correo_electru00f3nico","values":["helio.galvez.nu0040gmail.com"]}]}'),
(57, 276138856943596, 724557228475883, 1.548643738480723e15, 1605206123, '{"created_time":"2020-11-12T18:35:23+0000","id":"724557228475883","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56985958928"]},{"name":"nombre_y_apellidos","values":["Victor Jara"]},{"name":"correo_electru00f3nico","values":["lilianatobarmauleu0040gmail.com"]}]}'),
(58, 202933604192436, 3.443673325750203e15, 103527991214141, 1605206208, '{"created_time":"2020-11-12T18:36:48+0000","id":"3443673325750203","field_data":[{"name":"nombre_completo","values":["Paulina Fernandez Ferrada"]},{"name":"correo_electru00f3nico","values":["paulinafernandezu0040hotmail.es"]},{"name":"nu00famero_de_telu00e9fono","values":["+56965653233"]}]}'),
(59, 616472892620624, 1.763508293798182e15, 1.548643738480723e15, 1605217233, '{"created_time":"2020-11-12T21:40:33+0000","id":"1763508293798182","field_data":[{"name":"phone_number","values":["+560992295309"]},{"name":"email","values":["Luisjeriagonzalezu0040clud.cl"]},{"name":"full_name","values":["Luis Alberto Jeria"]}]}'),
(60, 746703462751421, 3.478435862240691e15, 1.548643738480723e15, 1605206318, '{"created_time":"2020-11-12T18:38:38+0000","id":"3478435862240691","field_data":[{"name":"full_name","values":["Yakita Riffo"]},{"name":"phone_number","values":["+56983654514"]},{"name":"email","values":["natalia13flores2002u0040gmail.com"]}]}'),
(61, 202933604192436, 377273533333767, 103527991214141, 1605206447, '{"created_time":"2020-11-12T18:40:47+0000","id":"377273533333767","field_data":[{"name":"nombre_completo","values":["Alvaro Jesus Riffo Gonzalez"]},{"name":"nu00famero_de_telu00e9fono","values":["+56973389241"]},{"name":"correo_electru00f3nico","values":["alvarojesus1984u0040gmail.com"]}]}'),
(62, 1.280962378958591e15, 371323797313537, 103527991214141, 1605217499, '{"created_time":"2020-11-12T21:44:59+0000","id":"371323797313537","field_data":[{"name":"full_name","values":["Marycarmen"]},{"name":"phone_number","values":["+56991640758"]},{"name":"email","values":["cazzandra64u0040yahoo.com"]}]}'),
(63, 202933604192436, 378884879996563, 103527991214141, 1605217533, '{"created_time":"2020-11-12T21:45:33+0000","id":"378884879996563","field_data":[{"name":"correo_electru00f3nico","values":["angel12nacho25u0040gmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56983639608"]},{"name":"nombre_completo","values":["Angel Gonzalez Calderon"]}]}'),
(64, 202933604192436, 1.510096269380992e15, 103527991214141, 1605211988, '{"created_time":"2020-11-12T20:13:08+0000","id":"1510096269380992","field_data":[{"name":"nombre_completo","values":["Patricio Lobos goddoy"]},{"name":"nu00famero_de_telu00e9fono","values":["+56940135236"]},{"name":"correo_electru00f3nico","values":["patriciolobosgoddoy63u0040gmail.com"]}]}'),
(65, 276138856943596, 407412276948942, 1.548643738480723e15, 1605217913, '{"created_time":"2020-11-12T21:51:53+0000","id":"407412276948942","field_data":[{"name":"nombre_y_apellidos","values":["Jhon Patrick"]},{"name":"correo_electru00f3nico","values":["jhon__u0040live.cl"]},{"name":"nu00famero_de_telu00e9fono","values":["+56975249435"]}]}'),
(66, 155112625456496, 2.120477441418968e15, 103527991214141, 1605212359, '{"created_time":"2020-11-12T20:19:19+0000","id":"2120477441418968","field_data":[{"name":"full_name","values":["NORA ORMEu00d1O"]},{"name":"phone_number","values":["+56936456565"]},{"name":"email","values":["noraormeno30u0040gmail.con"]}]}'),
(67, 1.280962378958591e15, 813638715848099, 103527991214141, 1605206899, '{"created_time":"2020-11-12T18:48:19+0000","id":"813638715848099","field_data":[{"name":"email","values":["luisalabrinlagu0040gmail.com"]},{"name":"phone_number","values":["+56976855613"]},{"name":"full_name","values":["Luisa Labrin"]}]}'),
(68, 202933604192436, 798142427430843, 103527991214141, 1605217956, '{"created_time":"2020-11-12T21:52:36+0000","id":"798142427430843","field_data":[{"name":"nombre_completo","values":["Pamela aceituno oro"]},{"name":"nu00famero_de_telu00e9fono","values":["+56948511237"]},{"name":"correo_electru00f3nico","values":["aceitunopamela420u0040gmail.com"]}]}'),
(69, 276138856943596, 2.852084018366535e15, 1.548643738480723e15, 1605212419, '{"created_time":"2020-11-12T20:20:19+0000","id":"2852084018366535","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56995875798"]},{"name":"nombre_y_apellidos","values":["Rosita Nu00fau00f1ez Arancibia"]},{"name":"correo_electru00f3nico","values":["arancibiarosa1u0040hotmail.com"]}]}'),
(70, 155112625456496, 838384010297104, 103527991214141, 1605207064, '{"created_time":"2020-11-12T18:51:04+0000","id":"838384010297104","field_data":[{"name":"phone_number","values":["+56961381129"]},{"name":"full_name","values":["Erwin Oliva"]},{"name":"email","values":["erwinolivaneirau0040hotmail.com"]}]}'),
(71, 616472892620624, 1.10472388999766e15, 1.548643738480723e15, 1605207028, '{"created_time":"2020-11-12T18:50:28+0000","id":"1104723889997660","field_data":[{"name":"phone_number","values":["+56997796082"]},{"name":"full_name","values":["Nelly Madariaga"]},{"name":"email","values":["yane.madariagau0040hotmail.com"]}]}'),
(72, 276138856943596, 2.981739671925778e15, 1.548643738480723e15, 1605212477, '{"created_time":"2020-11-12T20:21:17+0000","id":"2981739671925778","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56995282605"]},{"name":"nombre_y_apellidos","values":["Gaston Alberto Esparza Briceu00f1o"]},{"name":"correo_electru00f3nico","values":["gastonesparzabricenou0040gmail.com"]}]}'),
(73, 276138856943596, 367951641136772, 1.548643738480723e15, 1605218155, '{"created_time":"2020-11-12T21:55:55+0000","id":"367951641136772","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56944571007"]},{"name":"nombre_y_apellidos","values":["claudio eduardo  castillo San Martin"]},{"name":"correo_electru00f3nico","values":["claudiocastillosanmartinu0040gmail.com"]}]}'),
(74, 1.280962378958591e15, 2.86688159353069e15, 103527991214141, 1605218247, '{"created_time":"2020-11-12T21:57:27+0000","id":"2866881593530690","field_data":[{"name":"full_name","values":["Katherine Allendes"]},{"name":"phone_number","values":["+56947431505"]},{"name":"email","values":["kallendesdelapazu0040gmail.com"]}]}'),
(75, 1.280962378958591e15, 402661854107419, 103527991214141, 1605196442, '{"created_time":"2020-11-12T15:54:02+0000","id":"402661854107419","field_data":[{"name":"email","values":["brisaliaberriou0040gmail.com"]},{"name":"phone_number","values":["+56958473479"]},{"name":"full_name","values":["Brisalia Berrios"]}]}'),
(76, 276138856943596, 720645695532218, 1.548643738480723e15, 1605212722, '{"created_time":"2020-11-12T20:25:22+0000","id":"720645695532218","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56982424614"]},{"name":"nombre_y_apellidos","values":["Bernardo Escobar"]},{"name":"correo_electru00f3nico","values":["escobarbernardo119u0040gmail.com"]}]}'),
(77, 202933604192436, 713639716008252, 103527991214141, 1605212726, '{"created_time":"2020-11-12T20:25:26+0000","id":"713639716008252","field_data":[{"name":"nombre_completo","values":["Alejandra Jofru00e9"]},{"name":"correo_electru00f3nico","values":["ajofrevidalu0040gmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56966912923"]}]}'),
(78, 155112625456496, 764484067743521, 103527991214141, 1605212741, '{"created_time":"2020-11-12T20:25:41+0000","id":"764484067743521","field_data":[{"name":"full_name","values":["yasna vasquez molina"]},{"name":"phone_number","values":["+56946242800"]},{"name":"email","values":["joyasna2010u0040hotmail.com"]}]}'),
(79, 276138856943596, 714834425834224, 1.548643738480723e15, 1605212738, '{"created_time":"2020-11-12T20:25:38+0000","id":"714834425834224","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56992717685"]},{"name":"nombre_y_apellidos","values":["Delia Camau00f1o Ramos"]},{"name":"correo_electru00f3nico","values":["deliacamnoramosu0040gmail.com"]}]}'),
(80, 616472892620624, 719304688991445, 1.548643738480723e15, 1605207382, '{"created_time":"2020-11-12T18:56:22+0000","id":"719304688991445","field_data":[{"name":"full_name","values":["Potro Cld"]},{"name":"phone_number","values":["+56956245582"]},{"name":"email","values":["potroay187deyu0040gmail.com"]}]}'),
(81, 276138856943596, 374259227123350, 1.548643738480723e15, 1605218364, '{"created_time":"2020-11-12T21:59:24+0000","id":"374259227123350","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56972355156"]},{"name":"nombre_y_apellidos","values":["Marta Vivanco"]},{"name":"correo_electru00f3nico","values":["marta.vivanco690u0040gmail.com"]}]}'),
(82, 1.280962378958591e15, 733090560637379, 103527991214141, 1605218418, '{"created_time":"2020-11-12T22:00:18+0000","id":"733090560637379","field_data":[{"name":"full_name","values":["Denisse Gonzalez"]},{"name":"phone_number","values":["+56986885246"]},{"name":"email","values":["gonzalesdenisse090u0040gmail.com"]}]}'),
(83, 276138856943596, 1.047240209082705e15, 1.548643738480723e15, 1605218603, '{"created_time":"2020-11-12T22:03:23+0000","id":"1047240209082705","field_data":[{"name":"nombre_y_apellidos","values":["daniel"]},{"name":"nu00famero_de_telu00e9fono","values":["966972498"]},{"name":"correo_electru00f3nico","values":["dgonzalezdelgadou0040gmail.com"]}]}'),
(84, 746703462751421, 361850618211931, 1.548643738480723e15, 1605213150, '{"created_time":"2020-11-12T20:32:30+0000","id":"361850618211931","field_data":[{"name":"full_name","values":["Luis Segundo Sagredo Valderrama"]},{"name":"phone_number","values":["+56951026551"]},{"name":"email","values":["sagredovalderramaluissegundou0040gmail.com"]}]}'),
(85, 1.280962378958591e15, 381338376249588, 103527991214141, 1605196983, '{"created_time":"2020-11-12T16:03:03+0000","id":"381338376249588","field_data":[{"name":"full_name","values":["Manuel Michea Gonzalez"]},{"name":"phone_number","values":["+56971993925"]},{"name":"email","values":["manuelmichea81u0040gmail.com"]}]}'),
(86, 1.280962378958591e15, 402075851157626, 103527991214141, 1605197147, '{"created_time":"2020-11-12T16:05:47+0000","id":"402075851157626","field_data":[{"name":"phone_number","values":["+56986988162"]},{"name":"full_name","values":["Arnaldo Manzano"]},{"name":"email","values":["arnaldomanzano0u0040gmail.com"]}]}'),
(87, 616472892620624, 275644037210542, 1.548643738480723e15, 1605197678, '{"created_time":"2020-11-12T16:14:38+0000","id":"275644037210542","field_data":[{"name":"full_name","values":["Lorena"]},{"name":"phone_number","values":["+56972602306"]},{"name":"email","values":["lorena.ibacache.au0040gmail.com"]}]}'),
(88, 616472892620624, 851318808975946, 1.548643738480723e15, 1605208585, '{"created_time":"2020-11-12T19:16:25+0000","id":"851318808975946","field_data":[{"name":"phone_number","values":["+56968420036"]},{"name":"full_name","values":["Adrian Olivares"]},{"name":"email","values":["olivaresadrian1963u0040gmail.com"]}]}'),
(89, 202933604192436, 2.757609507832741e15, 103527991214141, 1605219729, '{"created_time":"2020-11-12T22:22:09+0000","id":"2757609507832741","field_data":[{"name":"nombre_completo","values":["Dieura Jean"]},{"name":"nu00famero_de_telu00e9fono","values":["+56961786973"]},{"name":"correo_electru00f3nico","values":["jdieura5u0040gmail.com"]}]}'),
(90, 1.280962378958591e15, 4.112267872133096e15, 103527991214141, 1605209031, '{"created_time":"2020-11-12T19:23:51+0000","id":"4112267872133096","field_data":[{"name":"full_name","values":["Ruth Torres Astudillo"]},{"name":"phone_number","values":["+56959345666"]},{"name":"email","values":["rutsilvana1980u0040gmail.com"]}]}'),
(91, 1.280962378958591e15, 2.834808893417355e15, 103527991214141, 1605209086, '{"created_time":"2020-11-12T19:24:46+0000","id":"2834808893417355","field_data":[{"name":"full_name","values":["Sandra Bassi Gutierrez"]},{"name":"phone_number","values":["+56982396801"]},{"name":"email","values":["sandrarbassigu0040gmail.com"]}]}'),
(92, 616472892620624, 673346413321958, 1.548643738480723e15, 1605209123, '{"created_time":"2020-11-12T19:25:23+0000","id":"673346413321958","field_data":[{"name":"full_name","values":["Joya Regina Sepulveda"]},{"name":"phone_number","values":["+56989050822"]},{"name":"email","values":["joyapodou0040gmail.com"]}]}'),
(93, 202933604192436, 2.878270529071951e15, 103527991214141, 1605209345, '{"created_time":"2020-11-12T19:29:05+0000","id":"2878270529071951","field_data":[{"name":"nombre_completo","values":["Daniel Luis Cea Vidal"]},{"name":"nu00famero_de_telu00e9fono","values":["+56987876227"]},{"name":"correo_electru00f3nico","values":["danielceavu0040gmail.com"]}]}'),
(94, 1.280962378958591e15, 1.034174053715824e15, 103527991214141, 1605198626, '{"created_time":"2020-11-12T16:30:26+0000","id":"1034174053715824","field_data":[{"name":"full_name","values":["Miguel Aravena"]},{"name":"phone_number","values":["+56954648979"]},{"name":"email","values":["miguelantonio5268u0040gmail.com"]}]}'),
(95, 1.280962378958591e15, 418351432665246, 103527991214141, 1605198644, '{"created_time":"2020-11-12T16:30:44+0000","id":"418351432665246","field_data":[{"name":"phone_number","values":["+560973592058"]},{"name":"email","values":["andriu24_02u0040hotmail.com"]},{"name":"full_name","values":["Andres Alvarado Oteiza"]}]}'),
(96, 276138856943596, 819943118769944, 1.548643738480723e15, 1605198680, '{"created_time":"2020-11-12T16:31:20+0000","id":"819943118769944","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56965663168"]},{"name":"nombre_y_apellidos","values":["Humberto Gomez Acuu00f1a"]},{"name":"correo_electru00f3nico","values":["larry351955u0040gmail.com"]}]}'),
(97, 202933604192436, 410141443321738, 103527991214141, 1605198720, '{"created_time":"2020-11-12T16:32:00+0000","id":"410141443321738","field_data":[{"name":"nombre_completo","values":["Angy Estay"]},{"name":"nu00famero_de_telu00e9fono","values":["+56978725965"]},{"name":"correo_electru00f3nico","values":["angelinaestay0u0040gmail.com"]}]}'),
(98, 202933604192436, 660526301281961, 103527991214141, 1605198763, '{"created_time":"2020-11-12T16:32:43+0000","id":"660526301281961","field_data":[{"name":"nombre_completo","values":["Coraly Rivera"]},{"name":"nu00famero_de_telu00e9fono","values":["+56974591542"]},{"name":"correo_electru00f3nico","values":["corall_15u0040hotmail.com"]}]}'),
(99, 202933604192436, 679744186014412, 103527991214141, 1605198747, '{"created_time":"2020-11-12T16:32:27+0000","id":"679744186014412","field_data":[{"name":"nombre_completo","values":["Jose Antonio Palacios Donoso"]},{"name":"nu00famero_de_telu00e9fono","values":["+56966619864"]},{"name":"correo_electru00f3nico","values":["joseantoniopalaciosdonosou0040gmail.com"]}]}'),
(100, 276138856943596, 1.049671265511201e15, 1.548643738480723e15, 1605220661, '{"created_time":"2020-11-12T22:37:41+0000","id":"1049671265511201","field_data":[{"name":"nombre_y_apellidos","values":["Loreto Alvial"]},{"name":"nu00famero_de_telu00e9fono","values":["+56972931357"]},{"name":"correo_electru00f3nico","values":["lalvialo26u0040gmail.com"]}]}'),
(101, 202933604192436, 3.384753774911465e15, 103527991214141, 1605198894, '{"created_time":"2020-11-12T16:34:54+0000","id":"3384753774911465","field_data":[{"name":"nombre_completo","values":["Valeska Villar Gomez"]},{"name":"nu00famero_de_telu00e9fono","values":["+56978942035"]},{"name":"correo_electru00f3nico","values":["hdsd1u0040hotmail.com"]}]}'),
(102, 202933604192436, 968516293641384, 103527991214141, 1605198871, '{"created_time":"2020-11-12T16:34:31+0000","id":"968516293641384","field_data":[{"name":"nombre_completo","values":["cristian eduardo nadales fsundez"]},{"name":"nu00famero_de_telu00e9fono","values":["+56968284626"]},{"name":"correo_electru00f3nico","values":["c.nadalesfau0040gmail.com"]}]}'),
(103, 202933604192436, 429348901388192, 103527991214141, 1605220756, '{"created_time":"2020-11-12T22:39:16+0000","id":"429348901388192","field_data":[{"name":"nombre_completo","values":["Magda Jara"]},{"name":"nu00famero_de_telu00e9fono","values":["+56976467855"]},{"name":"correo_electru00f3nico","values":["magdalenajar18u0040gmail.com"]}]}'),
(104, 202933604192436, 362662141503137, 103527991214141, 1605198948, '{"created_time":"2020-11-12T16:35:48+0000","id":"362662141503137","field_data":[{"name":"nombre_completo","values":["Eduardo Farias"]},{"name":"nu00famero_de_telu00e9fono","values":["+56973406139"]},{"name":"correo_electru00f3nico","values":["eduardohumberto1056u0040gmail.com"]}]}'),
(105, 202933604192436, 860089924731160, 103527991214141, 1605199026, '{"created_time":"2020-11-12T16:37:06+0000","id":"860089924731160","field_data":[{"name":"nombre_completo","values":["Luis Rodrigo Mella Gonzalez"]},{"name":"nu00famero_de_telu00e9fono","values":["+56949912109"]},{"name":"correo_electru00f3nico","values":["rodrigo_5lbu0040hotmail.com"]}]}'),
(106, 202933604192436, 381934122925736, 103527991214141, 1605220880, '{"created_time":"2020-11-12T22:41:20+0000","id":"381934122925736","field_data":[{"name":"nombre_completo","values":["Gonzalo Oyarzun Colipan"]},{"name":"nu00famero_de_telu00e9fono","values":["+56936978296"]},{"name":"correo_electru00f3nico","values":["goyarzunu0040live.cl"]}]}'),
(107, 1.280962378958591e15, 2.86629864369404e15, 103527991214141, 1605199087, '{"created_time":"2020-11-12T16:38:07+0000","id":"2866298643694040","field_data":[{"name":"full_name","values":["Cristian Espinoza"]},{"name":"phone_number","values":["+56965448761"]},{"name":"email","values":["ce428216u0040gmail.com"]}]}'),
(108, 1.280962378958591e15, 778506466340906, 103527991214141, 1605220912, '{"created_time":"2020-11-12T22:41:52+0000","id":"778506466340906","field_data":[{"name":"full_name","values":["Javier Contrera"]},{"name":"phone_number","values":["+56979652578"]},{"name":"email","values":["andygogoy47u0040gmail.com"]}]}'),
(109, 202933604192436, 374630667080150, 103527991214141, 1605199066, '{"created_time":"2020-11-12T16:37:46+0000","id":"374630667080150","field_data":[{"name":"nombre_completo","values":["Jonathan Quiroz"]},{"name":"nu00famero_de_telu00e9fono","values":["+56949673188"]},{"name":"correo_electru00f3nico","values":["thujonathan.2061u0040gmail.com"]}]}'),
(110, 276138856943596, 400248587768437, 1.548643738480723e15, 1605220947, '{"created_time":"2020-11-12T22:42:27+0000","id":"400248587768437","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56946232249"]},{"name":"nombre_y_apellidos","values":["Pedro Hernan Barria Linares"]},{"name":"correo_electru00f3nico","values":["pedrobarrialinau0040gmail.com"]}]}'),
(111, 155112625456496, 688745072045735, 103527991214141, 1605199117, '{"created_time":"2020-11-12T16:38:37+0000","id":"688745072045735","field_data":[{"name":"phone_number","values":["+56953842839"]},{"name":"full_name","values":["Victor Javier Montoya Villa"]},{"name":"email","values":["montoyavictor951u0040gmail.com"]}]}'),
(112, 202933604192436, 366401891101940, 103527991214141, 1605221209, '{"created_time":"2020-11-12T22:46:49+0000","id":"366401891101940","field_data":[{"name":"nombre_completo","values":["Hector delgado"]},{"name":"nu00famero_de_telu00e9fono","values":["+56932819536"]},{"name":"correo_electru00f3nico","values":["Hdelgadofloresu0040gmail.com"]}]}'),
(113, 202933604192436, 394310821763048, 103527991214141, 1605199453, '{"created_time":"2020-11-12T16:44:13+0000","id":"394310821763048","field_data":[{"name":"nombre_completo","values":["Javier Alonso Ulloa Riquelme"]},{"name":"nu00famero_de_telu00e9fono","values":["+56994484734"]},{"name":"correo_electru00f3nico","values":["cho-k_90u0040hotmail.com"]}]}'),
(114, 276138856943596, 2.697670747213674e15, 1.548643738480723e15, 1605221322, '{"created_time":"2020-11-12T22:48:42+0000","id":"2697670747213674","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56957142442"]},{"name":"nombre_y_apellidos","values":["Mireya Valdivia"]},{"name":"correo_electru00f3nico","values":["valdiviamireya190u0040gmail.com"]}]}'),
(115, 202933604192436, 2.785363548377654e15, 103527991214141, 1605199535, '{"created_time":"2020-11-12T16:45:35+0000","id":"2785363548377654","field_data":[{"name":"nombre_completo","values":["Gabriel Pernia"]},{"name":"correo_electru00f3nico","values":["gabrilizan_22_26u0040hotmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56954567789"]}]}'),
(116, 276138856943596, 1.141193286328935e15, 1.548643738480723e15, 1605199572, '{"created_time":"2020-11-12T16:46:12+0000","id":"1141193286328935","field_data":[{"name":"nombre_y_apellidos","values":["Sara Flores"]},{"name":"nu00famero_de_telu00e9fono","values":["+56977973388"]},{"name":"correo_electru00f3nico","values":["sarafloresl2013u0040gmail.com"]}]}'),
(117, 746703462751421, 392501615282303, 1.548643738480723e15, 1605199675, '{"created_time":"2020-11-12T16:47:55+0000","id":"392501615282303","field_data":[{"name":"full_name","values":["Eduardo Molina"]},{"name":"phone_number","values":["996240217"]},{"name":"email","values":["molinamoena1969u0040gmail.com"]}]}'),
(118, 202933604192436, 418723899292751, 103527991214141, 1605199634, '{"created_time":"2020-11-12T16:47:14+0000","id":"418723899292751","field_data":[{"name":"nombre_completo","values":["Soledad Moraga Hernandez"]},{"name":"nu00famero_de_telu00e9fono","values":["+56993741119"]},{"name":"correo_electru00f3nico","values":["soledadmorada36u0040gmail.com"]}]}'),
(119, 202933604192436, 838523126911148, 103527991214141, 1605199790, '{"created_time":"2020-11-12T16:49:50+0000","id":"838523126911148","field_data":[{"name":"correo_electru00f3nico","values":["kathyluis891u0040gmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56940500290"]},{"name":"nombre_completo","values":["luis andres godoy aguero"]}]}'),
(120, 276138856943596, 366827434397346, 1.548643738480723e15, 1605199858, '{"created_time":"2020-11-12T16:50:58+0000","id":"366827434397346","field_data":[{"name":"nombre_y_apellidos","values":["Sergio"]},{"name":"nu00famero_de_telu00e9fono","values":["+56933390093"]},{"name":"correo_electru00f3nico","values":["segriv7u0040gmail.com"]}]}'),
(121, 202933604192436, 379310816665974, 103527991214141, 1605200040, '{"created_time":"2020-11-12T16:54:00+0000","id":"379310816665974","field_data":[{"name":"correo_electru00f3nico","values":["humbertolopez632u0040gmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56977969297"]},{"name":"nombre_completo","values":["Humberto Lopez"]}]}'),
(122, 276138856943596, 709446646370883, 1.548643738480723e15, 1605200048, '{"created_time":"2020-11-12T16:54:08+0000","id":"709446646370883","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56950450258"]},{"name":"nombre_y_apellidos","values":["Novi Vargas"]},{"name":"correo_electru00f3nico","values":["novivargasu0040hotmail.com"]}]}'),
(123, 202933604192436, 928934434180634, 103527991214141, 1605200137, '{"created_time":"2020-11-12T16:55:37+0000","id":"928934434180634","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56982348428"]},{"name":"correo_electru00f3nico","values":["er8becerrau0040gmail.com"]},{"name":"nombre_completo","values":["Ernesto Becerra Sanchez"]}]}'),
(124, 616472892620624, 857168528160485, 1.548643738480723e15, 1605222135, '{"created_time":"2020-11-12T23:02:15+0000","id":"857168528160485","field_data":[{"name":"full_name","values":["Carmen Mendoza"]},{"name":"phone_number","values":["+56985562400"]},{"name":"email","values":["franciscasaavedra752u0040gmailn.com"]}]}'),
(125, 202933604192436, 795761207935143, 103527991214141, 1605200264, '{"created_time":"2020-11-12T16:57:44+0000","id":"795761207935143","field_data":[{"name":"nombre_completo","values":["Luis Alberto Andia Rivas"]},{"name":"nu00famero_de_telu00e9fono","values":["920128086"]},{"name":"correo_electru00f3nico","values":["andiar.luisu0040gmail.com"]}]}'),
(126, 155112625456496, 3.520401218027559e15, 103527991214141, 1605200360, '{"created_time":"2020-11-12T16:59:20+0000","id":"3520401218027559","field_data":[{"name":"full_name","values":["Ana Aguilera"]},{"name":"phone_number","values":["+56991724337"]},{"name":"email","values":["anaaguileraquezadau0040gmail.com"]}]}'),
(127, 616472892620624, 382259686302293, 1.548643738480723e15, 1605222318, '{"created_time":"2020-11-12T23:05:18+0000","id":"382259686302293","field_data":[{"name":"full_name","values":["Sonia Venegas olivares"]},{"name":"phone_number","values":["+56992177446"]},{"name":"email","values":["sonia.abigail73u0040gmail.com"]}]}'),
(128, 202933604192436, 696805351262964, 103527991214141, 1605222389, '{"created_time":"2020-11-12T23:06:29+0000","id":"696805351262964","field_data":[{"name":"nombre_completo","values":["Patricio Quiu00f1ones Garrido"]},{"name":"nu00famero_de_telu00e9fono","values":["+56994530956"]},{"name":"correo_electru00f3nico","values":["Patricioorlando.quinonesgarridou0040gmail.com"]}]}'),
(129, 276138856943596, 366804934577418, 1.548643738480723e15, 1605222766, '{"created_time":"2020-11-12T23:12:46+0000","id":"366804934577418","field_data":[{"name":"correo_electru00f3nico","values":["viole.cerdau0040gmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56992374416"]},{"name":"nombre_y_apellidos","values":["Violeta Cerda Martinez"]}]}'),
(130, 276138856943596, 355658805737323, 1.548643738480723e15, 1605222776, '{"created_time":"2020-11-12T23:12:56+0000","id":"355658805737323","field_data":[{"name":"nombre_y_apellidos","values":["Luis Caro Donoso"]},{"name":"nu00famero_de_telu00e9fono","values":["+56963523938"]},{"name":"correo_electru00f3nico","values":["lcarorevestimientosu0040gmail.com"]}]}'),
(131, 746703462751421, 735367313745030, 1.548643738480723e15, 1605201056, '{"created_time":"2020-11-12T17:10:56+0000","id":"735367313745030","field_data":[{"name":"full_name","values":["Leonardo Du00edaz"]},{"name":"phone_number","values":["+56979607335"]},{"name":"email","values":["alejandro3377u0040hotmail.cl"]}]}'),
(132, 616472892620624, 1.351704021882845e15, 1.548643738480723e15, 1605222928, '{"created_time":"2020-11-12T23:15:28+0000","id":"1351704021882845","field_data":[{"name":"phone_number","values":["+56979118521"]},{"name":"full_name","values":["Rebeca Guerra Gutierrez"]},{"name":"email","values":["rebecaguerra52u0040gimail.com"]}]}'),
(133, 276138856943596, 360001438431417, 1.548643738480723e15, 1605222954, '{"created_time":"2020-11-12T23:15:54+0000","id":"360001438431417","field_data":[{"name":"nombre_y_apellidos","values":["Luis Eduardo Pu00e9rez Aliste"]},{"name":"nu00famero_de_telu00e9fono","values":["+56945867511"]},{"name":"correo_electru00f3nico","values":["luis.eduardo.palisteu0040gmail.com"]}]}'),
(134, 202933604192436, 354835219129981, 103527991214141, 1605201181, '{"created_time":"2020-11-12T17:13:01+0000","id":"354835219129981","field_data":[{"name":"nombre_completo","values":["Gricel jazmin calderon saavedra"]},{"name":"nu00famero_de_telu00e9fono","values":["+56997857444"]},{"name":"correo_electru00f3nico","values":["gricelzasmincalderonsaavedrau0040gmail.com"]}]}'),
(135, 276138856943596, 829067407904920, 1.548643738480723e15, 1605223072, '{"created_time":"2020-11-12T23:17:52+0000","id":"829067407904920","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56949647416"]},{"name":"nombre_y_apellidos","values":["Sergio Arturo Inzunza Acuu00f1a"]},{"name":"correo_electru00f3nico","values":["sinzunza.mantencio.domiciliariau0040gmail.com"]}]}'),
(136, 746703462751421, 391451912044217, 1.548643738480723e15, 1605223324, '{"created_time":"2020-11-12T23:22:04+0000","id":"391451912044217","field_data":[{"name":"email","values":["faundezbertau0040gmail.com"]},{"name":"phone_number","values":["+56997710926"]},{"name":"full_name","values":["Berta Faundez Faundez"]}]}'),
(137, 155112625456496, 831415164285151, 103527991214141, 1605201682, '{"created_time":"2020-11-12T17:21:22+0000","id":"831415164285151","field_data":[{"name":"full_name","values":["Jose Riffo"]},{"name":"phone_number","values":["+56975120487"]},{"name":"email","values":["joseriffo259u0040gmail.com"]}]}'),
(138, 276138856943596, 800348537453443, 1.548643738480723e15, 1605223575, '{"created_time":"2020-11-12T23:26:15+0000","id":"800348537453443","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56972455984"]},{"name":"nombre_y_apellidos","values":["Evelyn Constanza Pino Venegas"]},{"name":"correo_electru00f3nico","values":["pinoevelyn30u0040gmail.com"]}]}'),
(139, 746703462751421, 692406788054393, 1.548643738480723e15, 1605223690, '{"created_time":"2020-11-12T23:28:10+0000","id":"692406788054393","field_data":[{"name":"full_name","values":["Sergio Marquez"]},{"name":"phone_number","values":["+56986920522"]},{"name":"email","values":["sergiomarquezpalacios404u0040gmail.com"]}]}'),
(140, 616472892620624, 1.777654685734264e15, 1.548643738480723e15, 1605224365, '{"created_time":"2020-11-12T23:39:25+0000","id":"1777654685734264","field_data":[{"name":"full_name","values":["Carmen Flores"]},{"name":"phone_number","values":["+56987131979"]},{"name":"email","values":["carmengflores2020u0040gmail.com"]}]}'),
(141, 1.280962378958591e15, 2.448996428737932e15, 103527991214141, 1605224479, '{"created_time":"2020-11-12T23:41:19+0000","id":"2448996428737932","field_data":[{"name":"full_name","values":["Luis Armando Cortes Henriquez"]},{"name":"phone_number","values":["+56935537682"]},{"name":"email","values":["paolacortesvdmu0040gmail.com"]}]}'),
(142, 155112625456496, 724797084788768, 103527991214141, 1605202677, '{"created_time":"2020-11-12T17:37:57+0000","id":"724797084788768","field_data":[{"name":"full_name","values":["Enrique Mena Ortiz"]},{"name":"phone_number","values":["+56976496239"]},{"name":"email","values":["natalia.martin0610u0040hotmail.com"]}]}'),
(143, 1.280962378958591e15, 283569563008874, 103527991214141, 1605224536, '{"created_time":"2020-11-12T23:42:16+0000","id":"283569563008874","field_data":[{"name":"full_name","values":["Isabel Margarita"]},{"name":"phone_number","values":["+56992261754"]},{"name":"email","values":["isamarcorreau0040gmail.com"]}]}'),
(144, 746703462751421, 728453314427075, 1.548643738480723e15, 1605202748, '{"created_time":"2020-11-12T17:39:08+0000","id":"728453314427075","field_data":[{"name":"full_name","values":["Yasna Gutierrez"]},{"name":"phone_number","values":["+56984048269"]},{"name":"email","values":["yasna.gutierrez2001u0040gmail.com"]}]}'),
(145, 155112625456496, 1.509333659277098e15, 103527991214141, 1605224768, '{"created_time":"2020-11-12T23:46:08+0000","id":"1509333659277098","field_data":[{"name":"full_name","values":["Luis Humberto Maureira Quezada"]},{"name":"phone_number","values":["967029150"]},{"name":"email","values":["mateo_master19u0040live.com"]}]}');
INSERT INTO `cliente_potencial` (`id`, `form_id`, `leadgen_id`, `page_id`, `created_time`, `campos`) VALUES
(146, 202933604192436, 690380815219494, 103527991214141, 1605203369, '{"created_time":"2020-11-12T17:49:29+0000","id":"690380815219494","field_data":[{"name":"nombre_completo","values":["Maribel Aguirre"]},{"name":"nu00famero_de_telu00e9fono","values":["+56941750746"]},{"name":"correo_electru00f3nico","values":["soloyo.maribel28u0040gmail.com"]}]}'),
(147, 202933604192436, 706042343351951, 103527991214141, 1605203484, '{"created_time":"2020-11-12T17:51:24+0000","id":"706042343351951","field_data":[{"name":"nombre_completo","values":["Christian del real"]},{"name":"nu00famero_de_telu00e9fono","values":["+56229464270"]},{"name":"correo_electru00f3nico","values":["Ch_drgu0040icloud.com"]}]}'),
(148, 616472892620624, 701392400758459, 1.548643738480723e15, 1605225422, '{"created_time":"2020-11-12T23:57:02+0000","id":"701392400758459","field_data":[{"name":"full_name","values":["carlos Ramu00edrez mena"]},{"name":"phone_number","values":["+56961201183"]},{"name":"email","values":["carlosramirezmena253u0040gmail.com"]}]}'),
(149, 202933604192436, 871867863218326, 103527991214141, 1605203781, '{"created_time":"2020-11-12T17:56:21+0000","id":"871867863218326","field_data":[{"name":"nombre_completo","values":["Ernesto Surco Rodriguez"]},{"name":"nu00famero_de_telu00e9fono","values":["+56965025081"]},{"name":"correo_electru00f3nico","values":["ernestosuro11u0040gmail.com"]}]}'),
(150, 746703462751421, 395499981578970, 1.548643738480723e15, 1605225601, '{"created_time":"2020-11-13T00:00:01+0000","id":"395499981578970","field_data":[{"name":"full_name","values":["Sigrid Yanet Pincheira Garrido"]},{"name":"phone_number","values":["+56993787087"]},{"name":"email","values":["siri_pelirrojau0040hotmail.com"]}]}'),
(151, 202933604192436, 411776746507792, 103527991214141, 1605203802, '{"created_time":"2020-11-12T17:56:42+0000","id":"411776746507792","field_data":[{"name":"nombre_completo","values":["Jorge Patricio Valenzuela Jerez"]},{"name":"nu00famero_de_telu00e9fono","values":["+56981845338"]},{"name":"correo_electru00f3nico","values":["jorgevalenzuela1u0040gmail.com"]}]}'),
(152, 1.280962378958591e15, 849248755819554, 103527991214141, 1605203846, '{"created_time":"2020-11-12T17:57:26+0000","id":"849248755819554","field_data":[{"name":"full_name","values":["Mauricio Ortega"]},{"name":"phone_number","values":["+56979607471"]},{"name":"email","values":["supernordicou0040gmail.com"]}]}'),
(153, 276138856943596, 1.283008415386429e15, 1.548643738480723e15, 1605225945, '{"created_time":"2020-11-13T00:05:45+0000","id":"1283008415386429","field_data":[{"name":"nombre_y_apellidos","values":["SKATEu2764ufe0fLIFE24/7 ud83cudf4fud83dude0e"]},{"name":"nu00famero_de_telu00e9fono","values":["+56990113115"]},{"name":"correo_electru00f3nico","values":["vargaas.victoru0040gmail.com"]}]}'),
(154, 1.280962378958591e15, 837490503748352, 103527991214141, 1605204211, '{"created_time":"2020-11-12T18:03:31+0000","id":"837490503748352","field_data":[{"name":"full_name","values":["Andrea Ortiz Gonzalez"]},{"name":"phone_number","values":["+56996672492"]},{"name":"email","values":["andreao1160u0040gmail.com"]}]}'),
(155, 1.280962378958591e15, 372975517114821, 103527991214141, 1605226511, '{"created_time":"2020-11-13T00:15:11+0000","id":"372975517114821","field_data":[{"name":"full_name","values":["Ines Cid"]},{"name":"phone_number","values":["+56972244940"]},{"name":"email","values":["Gamboaselena280u0040gmail.com"]}]}'),
(156, 616472892620624, 3.82928728709174e15, 1.548643738480723e15, 1605226646, '{"created_time":"2020-11-13T00:17:26+0000","id":"3829287287091740","field_data":[{"name":"full_name","values":["Angu00e9lica Toreblanca"]},{"name":"phone_number","values":["+56991860688"]},{"name":"email","values":["angelicagronegociou0040hotmail.com"]}]}'),
(157, 1.280962378958591e15, 1.460728484120644e15, 103527991214141, 1605226810, '{"created_time":"2020-11-13T00:20:10+0000","id":"1460728484120644","field_data":[{"name":"phone_number","values":["+56972536431"]},{"name":"full_name","values":["u00d1au00f1a Saldau00f1a"]},{"name":"email","values":["rudenadiau0040gmail.com"]}]}'),
(158, 616472892620624, 808007399743892, 1.548643738480723e15, 1605227000, '{"created_time":"2020-11-13T00:23:20+0000","id":"808007399743892","field_data":[{"name":"full_name","values":["Oscar Tobar"]},{"name":"phone_number","values":["+56988042123"]},{"name":"email","values":["otm.bambuu0040gmail.com"]}]}'),
(159, 202933604192436, 418368645992947, 103527991214141, 1605227297, '{"created_time":"2020-11-13T00:28:17+0000","id":"418368645992947","field_data":[{"name":"nombre_completo","values":["Eliana Rosario Navarrete Boza"]},{"name":"correo_electru00f3nico","values":["e.navarretebozau0040hotmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56986069524"]}]}'),
(160, 276138856943596, 894791057595128, 1.548643738480723e15, 1605227451, '{"created_time":"2020-11-13T00:30:51+0000","id":"894791057595128","field_data":[{"name":"correo_electru00f3nico","values":["luisangulo.angulou0040gmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56998383937"]},{"name":"nombre_y_apellidos","values":["Luis Hermogenes Angulo Arancibia"]}]}'),
(161, 202933604192436, 722562155278515, 103527991214141, 1605227756, '{"created_time":"2020-11-13T00:35:56+0000","id":"722562155278515","field_data":[{"name":"nombre_completo","values":["Jorge Rojas Jordu00e1n"]},{"name":"nu00famero_de_telu00e9fono","values":["+56987112161"]},{"name":"correo_electru00f3nico","values":["jorgerojasjordanu0040gmail.com"]}]}'),
(162, 616472892620624, 390004008855398, 1.548643738480723e15, 1605227831, '{"created_time":"2020-11-13T00:37:11+0000","id":"390004008855398","field_data":[{"name":"full_name","values":["Dnny Valvede"]},{"name":"phone_number","values":["+56957428653"]},{"name":"email","values":["denybarverde123u0040gmail.com"]}]}'),
(163, 155112625456496, 416334346038121, 103527991214141, 1605227836, '{"created_time":"2020-11-13T00:37:16+0000","id":"416334346038121","field_data":[{"name":"email","values":["familiaparedes87u0040gmail.com"]},{"name":"phone_number","values":["+56945107923"]},{"name":"full_name","values":["Hector Mauricio Paredes Orellana"]}]}'),
(164, 276138856943596, 3.582966001726604e15, 1.548643738480723e15, 1605227920, '{"created_time":"2020-11-13T00:38:40+0000","id":"3582966001726604","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56976345996"]},{"name":"nombre_y_apellidos","values":["Jameantonio Muu00f1oz"]},{"name":"correo_electru00f3nico","values":["jaimeye1960u0040gmail.com"]}]}'),
(165, 276138856943596, 390163888800138, 1.548643738480723e15, 1605228448, '{"created_time":"2020-11-13T00:47:28+0000","id":"390163888800138","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56966667348"]},{"name":"nombre_y_apellidos","values":["Julio Canales cabello"]},{"name":"correo_electru00f3nico","values":["jcanalescabellou0040gmail.com"]}]}'),
(166, 276138856943596, 405085863953163, 1.548643738480723e15, 1605228469, '{"created_time":"2020-11-13T00:47:49+0000","id":"405085863953163","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56999801006"]},{"name":"nombre_y_apellidos","values":["Nu00e9stor Gajardo Navarro"]},{"name":"correo_electru00f3nico","values":["semaprevu0040gmail.com"]}]}'),
(167, 155112625456496, 731153670843211, 103527991214141, 1605228807, '{"created_time":"2020-11-13T00:53:27+0000","id":"731153670843211","field_data":[{"name":"full_name","values":["Cecilia Ureta"]},{"name":"phone_number","values":["+56940558331"]},{"name":"email","values":["ceciliaureta021u0040gmail.com"]}]}'),
(168, 276138856943596, 402664570928743, 1.548643738480723e15, 1605228876, '{"created_time":"2020-11-13T00:54:36+0000","id":"402664570928743","field_data":[{"name":"nombre_y_apellidos","values":["Americo Antonio Aravena Caceres"]},{"name":"nu00famero_de_telu00e9fono","values":["+56979531546"]},{"name":"correo_electru00f3nico","values":["Americoaravenacaceres391u0040gmil.com"]}]}'),
(169, 276138856943596, 2.546271345664753e15, 1.548643738480723e15, 1605228918, '{"created_time":"2020-11-13T00:55:18+0000","id":"2546271345664753","field_data":[{"name":"nombre_y_apellidos","values":["manuel Aburto Muu00f1oz"]},{"name":"correo_electru00f3nico","values":["manuel.aburto46u0040gmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56983254723"]}]}'),
(170, 155112625456496, 1.073321146472325e15, 103527991214141, 1605229045, '{"created_time":"2020-11-13T00:57:25+0000","id":"1073321146472325","field_data":[{"name":"full_name","values":["Patricio Rebolledo Cuevas"]},{"name":"phone_number","values":["+56963352606"]},{"name":"email","values":["patricio_rebolledo23u0040hotmail.com"]}]}'),
(171, 202933604192436, 370925660989506, 103527991214141, 1605229133, '{"created_time":"2020-11-13T00:58:53+0000","id":"370925660989506","field_data":[{"name":"nombre_completo","values":["Jaime Meneses"]},{"name":"nu00famero_de_telu00e9fono","values":["+56979611145"]},{"name":"correo_electru00f3nico","values":["jaime.meneses2605u0040gmail.com"]}]}'),
(172, 616472892620624, 827748164652023, 1.548643738480723e15, 1605229206, '{"created_time":"2020-11-13T01:00:06+0000","id":"827748164652023","field_data":[{"name":"full_name","values":["Eduardo Baez Madariaga"]},{"name":"phone_number","values":["+56963009493"]},{"name":"email","values":["comercialzafirou0040gmail.com"]}]}'),
(173, 746703462751421, 3.787351541310299e15, 1.548643738480723e15, 1605229387, '{"created_time":"2020-11-13T01:03:07+0000","id":"3787351541310299","field_data":[{"name":"email","values":["henriquezgutierrezrenatoandresu0040gmail.com"]},{"name":"full_name","values":["Renato Andres Henru00edquez Gutierrez"]},{"name":"phone_number","values":["+56946631701"]}]}'),
(174, 202933604192436, 411173676564175, 103527991214141, 1605229909, '{"created_time":"2020-11-13T01:11:49+0000","id":"411173676564175","field_data":[{"name":"correo_electru00f3nico","values":["giovannavega18u0040gmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56999402551"]},{"name":"nombre_completo","values":["Giovanna Andrea Vega Nu00fau00f1ez"]}]}'),
(175, 155112625456496, 2.913949702170902e15, 103527991214141, 1605230294, '{"created_time":"2020-11-13T01:18:14+0000","id":"2913949702170902","field_data":[{"name":"full_name","values":["Trinida Hernandez"]},{"name":"phone_number","values":["+56972352934"]},{"name":"email","values":["htrinidad640u0040gmail.com"]}]}'),
(176, 276138856943596, 308927190066377, 1.548643738480723e15, 1605230317, '{"created_time":"2020-11-13T01:18:37+0000","id":"308927190066377","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56981360297"]},{"name":"nombre_y_apellidos","values":["Paola Perez Pucce"]},{"name":"correo_electru00f3nico","values":["ppucce0603u0040gmail.com"]}]}'),
(177, 155112625456496, 690604995205322, 103527991214141, 1605230891, '{"created_time":"2020-11-13T01:28:11+0000","id":"690604995205322","field_data":[{"name":"full_name","values":["u0950"]},{"name":"phone_number","values":["+56958224209"]},{"name":"email","values":["jacquelinevanessa.olivau0040hotmail.com"]}]}'),
(178, 202933604192436, 376870756762486, 103527991214141, 1605231481, '{"created_time":"2020-11-13T01:38:01+0000","id":"376870756762486","field_data":[{"name":"nombre_completo","values":["Marco Antonio Valenzuela Valenzuela"]},{"name":"correo_electru00f3nico","values":["marco_valenzu0040hotmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56966456612"]}]}'),
(179, 746703462751421, 282416799801516, 1.548643738480723e15, 1605231641, '{"created_time":"2020-11-13T01:40:41+0000","id":"282416799801516","field_data":[{"name":"email","values":["lsanchezpereirau0040hotmail.com"]},{"name":"phone_number","values":["+56986895113"]},{"name":"full_name","values":["Lisandro Sanchez Pereira"]}]}'),
(180, 746703462751421, 369910970931249, 1.548643738480723e15, 1605231680, '{"created_time":"2020-11-13T01:41:20+0000","id":"369910970931249","field_data":[{"name":"full_name","values":["Sandra Janet Mujica Henriquez"]},{"name":"phone_number","values":["+56941776272"]},{"name":"email","values":["sandramujica18u0040gmail.com"]}]}'),
(181, 202933604192436, 686579815326960, 103527991214141, 1605231726, '{"created_time":"2020-11-13T01:42:06+0000","id":"686579815326960","field_data":[{"name":"nombre_completo","values":["Rolando alberto llanten reyes"]},{"name":"nu00famero_de_telu00e9fono","values":["+56974147104"]},{"name":"correo_electru00f3nico","values":["rolandoalbertollantenreyes81u0040gmail.com"]}]}'),
(182, 155112625456496, 372755910627931, 103527991214141, 1605231827, '{"created_time":"2020-11-13T01:43:47+0000","id":"372755910627931","field_data":[{"name":"full_name","values":["Marko Antonio"]},{"name":"phone_number","values":["931722264"]},{"name":"email","values":["markofuentesu0040gmail.com"]}]}'),
(183, 1.280962378958591e15, 1.774051559415776e15, 103527991214141, 1605232549, '{"created_time":"2020-11-13T01:55:49+0000","id":"1774051559415776","field_data":[{"name":"full_name","values":["Felipe Orellana"]},{"name":"phone_number","values":["+56963506070"]},{"name":"email","values":["f.a.orellanau0040hotmail.com"]}]}'),
(184, 276138856943596, 677427572963420, 1.548643738480723e15, 1605233246, '{"created_time":"2020-11-13T02:07:26+0000","id":"677427572963420","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56991761108"]},{"name":"nombre_y_apellidos","values":["Fernando Gonzalo Allende Quezada"]},{"name":"correo_electru00f3nico","values":["fernandoallende2004u0040gmail.com"]}]}'),
(185, 276138856943596, 723972234914887, 1.548643738480723e15, 1605233402, '{"created_time":"2020-11-13T02:10:02+0000","id":"723972234914887","field_data":[{"name":"nombre_y_apellidos","values":["Juan Luis Rojas"]},{"name":"nu00famero_de_telu00e9fono","values":["+56992432290"]},{"name":"correo_electru00f3nico","values":["diariopuentealtoaldiau0040gmail.com"]}]}'),
(186, 155112625456496, 410616276789157, 103527991214141, 1605233698, '{"created_time":"2020-11-13T02:14:58+0000","id":"410616276789157","field_data":[{"name":"full_name","values":["Camilo  Alejandro"]},{"name":"phone_number","values":["+56935140928"]},{"name":"email","values":["camiloalejandro.aravenau0040gmail.com"]}]}'),
(187, 746703462751421, 380967739986991, 1.548643738480723e15, 1605233943, '{"created_time":"2020-11-13T02:19:03+0000","id":"380967739986991","field_data":[{"name":"full_name","values":["Gary Maximiliano Oportu Villallobos"]},{"name":"phone_number","values":["+56991343073"]},{"name":"email","values":["forgovu0040yahoo.es"]}]}'),
(188, 746703462751421, 1.065790883866501e15, 1.548643738480723e15, 1605234242, '{"created_time":"2020-11-13T02:24:02+0000","id":"1065790883866501","field_data":[{"name":"full_name","values":["Aliro Acuu00f1a"]},{"name":"phone_number","values":["+56991279157"]},{"name":"email","values":["alirodelcarmen27u0040gmail.com"]}]}'),
(189, 616472892620624, 809673313207182, 1.548643738480723e15, 1605234629, '{"created_time":"2020-11-13T02:30:29+0000","id":"809673313207182","field_data":[{"name":"full_name","values":["Eliud Torres Carrillo"]},{"name":"phone_number","values":["56#945940876"]},{"name":"email","values":["Elitorca22u0040gmail.com"]}]}'),
(190, 746703462751421, 375445807232496, 1.548643738480723e15, 1605234827, '{"created_time":"2020-11-13T02:33:47+0000","id":"375445807232496","field_data":[{"name":"full_name","values":["Hernu00e1n Pu00e9rez Vallejos"]},{"name":"phone_number","values":["+56988044689"]},{"name":"email","values":["provallejosu0040gmail.com"]}]}'),
(191, 276138856943596, 719465115672783, 1.548643738480723e15, 1605235102, '{"created_time":"2020-11-13T02:38:22+0000","id":"719465115672783","field_data":[{"name":"nombre_y_apellidos","values":["Christopher Leu00f3n"]},{"name":"nu00famero_de_telu00e9fono","values":["950244371"]},{"name":"correo_electru00f3nico","values":["andronicoleon6u0040gmail.com"]}]}'),
(192, 746703462751421, 2.777689692513844e15, 1.548643738480723e15, 1605235498, '{"created_time":"2020-11-13T02:44:58+0000","id":"2777689692513844","field_data":[{"name":"email","values":["rosita.vasquez694u0040gmail.com"]},{"name":"full_name","values":["Rosita Isabel Vu00e1squez Su00e1ez"]},{"name":"phone_number","values":["+56975808003"]}]}'),
(193, 616472892620624, 1.560411110826205e15, 1.548643738480723e15, 1605235675, '{"created_time":"2020-11-13T02:47:55+0000","id":"1560411110826205","field_data":[{"name":"full_name","values":["Cesar Romero Salinas"]},{"name":"phone_number","values":["+56999225544"]},{"name":"email","values":["cesar_rommelu0040hotmail.com"]}]}'),
(194, 202933604192436, 846214002873672, 103527991214141, 1605236561, '{"created_time":"2020-11-13T03:02:41+0000","id":"846214002873672","field_data":[{"name":"nombre_completo","values":["Leonyleona Leon"]},{"name":"nu00famero_de_telu00e9fono","values":["+56990807052"]},{"name":"correo_electru00f3nico","values":["leon.yleonau0040hotmail.com"]}]}'),
(195, 202933604192436, 2.907155169609513e15, 103527991214141, 1605236600, '{"created_time":"2020-11-13T03:03:20+0000","id":"2907155169609513","field_data":[{"name":"nombre_completo","values":["Merylin Pinilla"]},{"name":"nu00famero_de_telu00e9fono","values":["+56946676654"]},{"name":"correo_electru00f3nico","values":["merilynelbitau0040maximo.com"]}]}'),
(196, 202933604192436, 300240991061484, 103527991214141, 1605236754, '{"created_time":"2020-11-13T03:05:54+0000","id":"300240991061484","field_data":[{"name":"nombre_completo","values":["Julia Luisa Godoy Gonzalez"]},{"name":"nu00famero_de_telu00e9fono","values":["+56992957387"]},{"name":"correo_electru00f3nico","values":["juan.perezgodoyu0040hotmail.com"]}]}'),
(197, 276138856943596, 1.244531349260541e15, 1.548643738480723e15, 1605236769, '{"created_time":"2020-11-13T03:06:09+0000","id":"1244531349260541","field_data":[{"name":"correo_electru00f3nico","values":["sandrapinto_78u0040hotmail.com"]},{"name":"nu00famero_de_telu00e9fono","values":["+56942142786"]},{"name":"nombre_y_apellidos","values":["Sandra Soledad Pinto Araya"]}]}'),
(198, 616472892620624, 444218479898268, 1.548643738480723e15, 1605236866, '{"created_time":"2020-11-13T03:07:46+0000","id":"444218479898268","field_data":[{"name":"full_name","values":["Rosendo Tapia Cataldo"]},{"name":"phone_number","values":["+56941965054"]},{"name":"email","values":["r.tapia.electricidadu0040gmail.com"]}]}'),
(199, 276138856943596, 376734926869071, 1.548643738480723e15, 1605236929, '{"created_time":"2020-11-13T03:08:49+0000","id":"376734926869071","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56987523998"]},{"name":"nombre_y_apellidos","values":["tamara vilches vasquez"]},{"name":"correo_electru00f3nico","values":["jjardin.futuramau0040gmail.com"]}]}'),
(200, 155112625456496, 3.511992915559726e15, 103527991214141, 1605237020, '{"created_time":"2020-11-13T03:10:20+0000","id":"3511992915559726","field_data":[{"name":"full_name","values":["Luciano Delgado Acuu00f1a"]},{"name":"phone_number","values":["+56966046141"]},{"name":"email","values":["lucianodelgado180u0040gmail.com"]}]}'),
(201, 202933604192436, 688237702108240, 103527991214141, 1605237080, '{"created_time":"2020-11-13T03:11:20+0000","id":"688237702108240","field_data":[{"name":"nombre_completo","values":["Marion Gissela Jaque Cifuentes"]},{"name":"nu00famero_de_telu00e9fono","values":["+56978982107"]},{"name":"correo_electru00f3nico","values":["gissela1989jaqueu0040gmail.com"]}]}'),
(202, 202933604192436, 2.639332869661454e15, 103527991214141, 1605237291, '{"created_time":"2020-11-13T03:14:51+0000","id":"2639332869661454","field_data":[{"name":"nombre_completo","values":["Isabel Sandoval"]},{"name":"nu00famero_de_telu00e9fono","values":["+56992764024"]},{"name":"correo_electru00f3nico","values":["isandoval240u0040hotmail.com"]}]}'),
(203, 276138856943596, 368028304431839, 1.548643738480723e15, 1605237889, '{"created_time":"2020-11-13T03:24:49+0000","id":"368028304431839","field_data":[{"name":"nombre_y_apellidos","values":["Abel Aquino"]},{"name":"nu00famero_de_telu00e9fono","values":["+56935266962"]},{"name":"correo_electru00f3nico","values":["fairuthvelasquez36u0040gmail.com"]}]}'),
(204, 616472892620624, 3.442193209203157e15, 1.548643738480723e15, 1605238173, '{"created_time":"2020-11-13T03:29:33+0000","id":"3442193209203157","field_data":[{"name":"full_name","values":["Sandra Llalila Andrade Tuarez"]},{"name":"phone_number","values":["+56967005472"]},{"name":"email","values":["sandrabelle1964u0040gmail.com"]}]}'),
(205, 276138856943596, 1.28698060497773e15, 1.548643738480723e15, 1605238377, '{"created_time":"2020-11-13T03:32:57+0000","id":"1286980604977730","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56959763170"]},{"name":"nombre_y_apellidos","values":["Maria Josu00e9 Gonzu00e1lez"]},{"name":"correo_electru00f3nico","values":["geraldinegonzalez2122u0040gmail.com"]}]}'),
(206, 202933604192436, 362899744969103, 103527991214141, 1605238575, '{"created_time":"2020-11-13T03:36:15+0000","id":"362899744969103","field_data":[{"name":"nombre_completo","values":["Raul Pollo Vargas"]},{"name":"nu00famero_de_telu00e9fono","values":["+56989589828"]},{"name":"correo_electru00f3nico","values":["raulpollovargasu0040hotmail.com"]}]}'),
(207, 276138856943596, 3.420777561338332e15, 1.548643738480723e15, 1605238594, '{"created_time":"2020-11-13T03:36:34+0000","id":"3420777561338332","field_data":[{"name":"nombre_y_apellidos","values":["Sandra Torres Lorca"]},{"name":"nu00famero_de_telu00e9fono","values":["+56932835697"]},{"name":"correo_electru00f3nico","values":["sandratorreslorcau0040gmail.com"]}]}'),
(208, 202933604192436, 410898800297153, 103527991214141, 1605238676, '{"created_time":"2020-11-13T03:37:56+0000","id":"410898800297153","field_data":[{"name":"nombre_completo","values":["Alejandro Contreras Pesce"]},{"name":"nu00famero_de_telu00e9fono","values":["+56942513248"]},{"name":"correo_electru00f3nico","values":["alejandro.contreras.pesceu0040gmail.com"]}]}'),
(209, 155112625456496, 713664316167913, 103527991214141, 1605238679, '{"created_time":"2020-11-13T03:37:59+0000","id":"713664316167913","field_data":[{"name":"full_name","values":["Claudia Olmedo-Benavente"]},{"name":"phone_number","values":["+56965070427"]},{"name":"email","values":["clau.olmedobenaventeu0040gmail.com"]}]}'),
(210, 155112625456496, 284741869503559, 103527991214141, 1605238687, '{"created_time":"2020-11-13T03:38:07+0000","id":"284741869503559","field_data":[{"name":"full_name","values":["Carina Chau0301vez Parra"]},{"name":"phone_number","values":["+56934114642"]},{"name":"email","values":["carichavezparrau0040gmail.com"]}]}'),
(211, 276138856943596, 832274274266329, 1.548643738480723e15, 1605238706, '{"created_time":"2020-11-13T03:38:26+0000","id":"832274274266329","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56993405736"]},{"name":"nombre_y_apellidos","values":["Luis Caceres"]},{"name":"correo_electru00f3nico","values":["arturocaceres1940u0040gmail.com"]}]}'),
(212, 276138856943596, 401105761030973, 1.548643738480723e15, 1605238934, '{"created_time":"2020-11-13T03:42:14+0000","id":"401105761030973","field_data":[{"name":"correo_electru00f3nico","values":["bagnermoreno533u0040gmail.com"]},{"name":"nombre_y_apellidos","values":["Bagner Moreno"]},{"name":"nu00famero_de_telu00e9fono","values":["+560985020393"]}]}'),
(213, 1.280962378958591e15, 288627859077752, 103527991214141, 1605238993, '{"created_time":"2020-11-13T03:43:13+0000","id":"288627859077752","field_data":[{"name":"email","values":["sanhuezajuangabriel65u0040gmail.com"]},{"name":"phone_number","values":["+56995957578"]},{"name":"full_name","values":["Gabriel Sanhueza Acuu00f1a"]}]}'),
(214, 276138856943596, 833436627431643, 1.548643738480723e15, 1605239091, '{"created_time":"2020-11-13T03:44:51+0000","id":"833436627431643","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56976157298"]},{"name":"nombre_y_apellidos","values":["Carolina Lazo"]},{"name":"correo_electru00f3nico","values":["carolita.chistositau0040hotmail.com"]}]}'),
(215, 276138856943596, 287848555827477, 1.548643738480723e15, 1605239272, '{"created_time":"2020-11-13T03:47:52+0000","id":"287848555827477","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56950601449"]},{"name":"nombre_y_apellidos","values":["Ana Elena Collao Velu00e1zquez"]},{"name":"correo_electru00f3nico","values":["aelena.collaovelasquezu0040gmail.com"]}]}'),
(216, 202933604192436, 650715532270285, 103527991214141, 1605239350, '{"created_time":"2020-11-13T03:49:10+0000","id":"650715532270285","field_data":[{"name":"nombre_completo","values":["Isaias Saballa Villegas"]},{"name":"nu00famero_de_telu00e9fono","values":["+56972765867"]},{"name":"correo_electru00f3nico","values":["isaballavillegasu0040gmail.com"]}]}'),
(217, 202933604192436, 2.474341502871793e15, 103527991214141, 1605239377, '{"created_time":"2020-11-13T03:49:37+0000","id":"2474341502871793","field_data":[{"name":"nombre_completo","values":["Benedicta Fredes"]},{"name":"nu00famero_de_telu00e9fono","values":["+56984071164"]},{"name":"correo_electru00f3nico","values":["benedicta.fredes.sereyu0040gmail.com"]}]}'),
(218, 155112625456496, 675527590001215, 103527991214141, 1605239583, '{"created_time":"2020-11-13T03:53:03+0000","id":"675527590001215","field_data":[{"name":"full_name","values":["Ceci Paz"]},{"name":"phone_number","values":["+56992384699"]},{"name":"email","values":["uathh03u0040gmail.com"]}]}'),
(219, 746703462751421, 684993812216600, 1.548643738480723e15, 1605239586, '{"created_time":"2020-11-13T03:53:06+0000","id":"684993812216600","field_data":[{"name":"phone_number","values":["+56964117015"]},{"name":"full_name","values":["Luis Saez"]},{"name":"email","values":["harchibaldou0040hotmail.com"]}]}'),
(220, 202933604192436, 295482951608917, 103527991214141, 1605240064, '{"created_time":"2020-11-13T04:01:04+0000","id":"295482951608917","field_data":[{"name":"nombre_completo","values":["Rene Danilo Sarmiento Ponce"]},{"name":"nu00famero_de_telu00e9fono","values":["+56983191047"]},{"name":"correo_electru00f3nico","values":["srene519u0040gmail.com"]}]}'),
(221, 202933604192436, 689131948704330, 103527991214141, 1605240132, '{"created_time":"2020-11-13T04:02:12+0000","id":"689131948704330","field_data":[{"name":"nombre_completo","values":["Silva Gutierrez Ricky"]},{"name":"nu00famero_de_telu00e9fono","values":["+56955335884"]},{"name":"correo_electru00f3nico","values":["silvagutierrez279u0040gmail.com"]}]}'),
(222, 276138856943596, 2.690311351230291e15, 1.548643738480723e15, 1605241082, '{"created_time":"2020-11-13T04:18:02+0000","id":"2690311351230291","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56978164441"]},{"name":"nombre_y_apellidos","values":["Isabel Vera Leon"]},{"name":"correo_electru00f3nico","values":["ichitaverau0040hotmail.com"]}]}'),
(223, 1.280962378958591e15, 387842619009394, 103527991214141, 1605241550, '{"created_time":"2020-11-13T04:25:50+0000","id":"387842619009394","field_data":[{"name":"full_name","values":["Esther Angu00e9lica Chcon"]},{"name":"phone_number","values":["+56965453117"]},{"name":"email","values":["chaconesther81u0040gmail.com"]}]}'),
(224, 746703462751421, 396335158217092, 1.548643738480723e15, 1605241561, '{"created_time":"2020-11-13T04:26:01+0000","id":"396335158217092","field_data":[{"name":"full_name","values":["Kathy Cu00e1ceres"]},{"name":"phone_number","values":["+56941515417"]},{"name":"email","values":["katita777_6u0040live.com"]}]}'),
(225, 1.280962378958591e15, 2.884764678419351e15, 103527991214141, 1605199248, '{"created_time":"2020-11-12T16:40:48+0000","id":"2884764678419351","field_data":[{"name":"full_name","values":["u00c1lvarez Tania"]},{"name":"phone_number","values":["+56973891507"]},{"name":"email","values":["alvarezsaavedrataniau0040gmail.com"]}]}'),
(226, 616472892620624, 1.411771165685857e15, 1.548643738480723e15, 1605242727, '{"created_time":"2020-11-13T04:45:27+0000","id":"1411771165685857","field_data":[{"name":"phone_number","values":["+56983945751"]},{"name":"full_name","values":["Nelson Vergara"]},{"name":"email","values":["nelsonvergara2017u0040hotmail.com"]}]}'),
(227, 276138856943596, 969314736925289, 1.548643738480723e15, 1605242813, '{"created_time":"2020-11-13T04:46:53+0000","id":"969314736925289","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56991845521"]},{"name":"nombre_y_apellidos","values":["Ximena Luisa  Vidal Espinoza"]},{"name":"correo_electru00f3nico","values":["ximenavidalespinozau0040gmail.com"]}]}'),
(228, 155112625456496, 1.080294535772523e15, 103527991214141, 1605199355, '{"created_time":"2020-11-12T16:42:35+0000","id":"1080294535772523","field_data":[{"name":"full_name","values":["Milyan Rojas"]},{"name":"phone_number","values":["+56991062108"]},{"name":"email","values":["milyaan-rojitasu0040hotmail.com"]}]}'),
(229, 202933604192436, 409397516895347, 103527991214141, 1605242860, '{"created_time":"2020-11-13T04:47:40+0000","id":"409397516895347","field_data":[{"name":"nombre_completo","values":["Jenifer Pardo"]},{"name":"nu00famero_de_telu00e9fono","values":["+56988349078"]},{"name":"correo_electru00f3nico","values":["Pardocarcamojeniferu0040gmail.com"]}]}'),
(230, 746703462751421, 423139305363386, 1.548643738480723e15, 1605242877, '{"created_time":"2020-11-13T04:47:57+0000","id":"423139305363386","field_data":[{"name":"phone_number","values":["+56997272400"]},{"name":"full_name","values":["Elizabeth Vu00e9jar Mora"]},{"name":"email","values":["elivejaru0040gmail.com"]}]}'),
(231, 746703462751421, 1.786766964805201e15, 1.548643738480723e15, 1605242892, '{"created_time":"2020-11-13T04:48:12+0000","id":"1786766964805201","field_data":[{"name":"full_name","values":["Virginia Elizabeth Saavedra Salas"]},{"name":"phone_number","values":["+56992480926"]},{"name":"email","values":["velizabethsalasu0040hotmail.com"]}]}'),
(232, 202933604192436, 2.937931676438036e15, 103527991214141, 1605243075, '{"created_time":"2020-11-13T04:51:15+0000","id":"2937931676438036","field_data":[{"name":"nu00famero_de_telu00e9fono","values":["+56973072037"]},{"name":"correo_electru00f3nico","values":["Veronicavalles1962u0040gmail.com"]},{"name":"nombre_completo","values":["Veronica Valle"]}]}'),
(233, 202933604192436, 419083392446169, 103527991214141, 1605243666, '{"created_time":"2020-11-13T05:01:06+0000","id":"419083392446169","field_data":[{"name":"nombre_completo","values":["Zoveida Zonali Ventura Carranza de Goicochea"]},{"name":"nu00famero_de_telu00e9fono","values":["+56978439431"]},{"name":"correo_electru00f3nico","values":["venturazoveidau0040gmail.com"]}]}'),
(234, 616472892620624, 708040230135438, 1.548643738480723e15, 1605244792, '{"created_time":"2020-11-13T05:19:52+0000","id":"708040230135438","field_data":[{"name":"phone_number","values":["+56945665547"]},{"name":"full_name","values":["Jose Luis Vasquez Cortes"]},{"name":"email","values":["josevasquezc80u0040gmail.com"]}]}');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cobranza`
--

CREATE TABLE IF NOT EXISTS `cobranza` (
  `id` int(11) NOT NULL,
  `funcion_id` int(11) DEFAULT NULL,
  `respuesta_id` int(11) DEFAULT NULL,
  `cuota_id` int(11) DEFAULT NULL,
  `fecha_hora` datetime NOT NULL,
  `fecha_compromiso` datetime DEFAULT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci,
  `is_nulo` tinyint(1) DEFAULT NULL,
  `usuario_registro_id` int(11) NOT NULL,
  `fecha` date DEFAULT NULL,
  `contrato_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cobranza_funcion`
--

CREATE TABLE IF NOT EXISTS `cobranza_funcion` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cobranza_funcion`
--

INSERT INTO `cobranza_funcion` (`id`, `empresa_id`, `nombre`) VALUES
(1, 1, 'Llamado'),
(2, 1, 'Envío EMAIL'),
(3, 1, 'Envío SMS'),
(4, 1, 'Envío WSP');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cobranza_respuesta`
--

CREATE TABLE IF NOT EXISTS `cobranza_respuesta` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_fecha_compromiso` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cobranza_respuesta`
--

INSERT INTO `cobranza_respuesta` (`id`, `empresa_id`, `nombre`, `is_fecha_compromiso`) VALUES
(1, 1, 'Seguimiento', 0),
(2, 1, 'Compromiso', 1),
(3, 1, 'Inubicable', 0),
(4, 1, 'Rebeldia', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `comuna`
--

CREATE TABLE IF NOT EXISTS `comuna` (
  `id` int(11) NOT NULL,
  `ciudad_id` int(11) NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `comuna`
--

INSERT INTO `comuna` (`id`, `ciudad_id`, `nombre`, `codigo`) VALUES
(1, 1, 'Iquique', '01101'),
(2, 1, 'Alto Hospicio', '01107'),
(3, 2, 'Pozo Almonte', '01401'),
(4, 2, 'Camiña', '01402'),
(5, 2, 'Colchane', '01403'),
(6, 2, 'Huara', '01404'),
(7, 2, 'Pica', '01405'),
(8, 3, 'Antofagasta', '02101'),
(9, 3, 'Mejillones', '02102'),
(10, 3, 'Sierra Gorda', '02103'),
(11, 3, 'Taltal', '02104'),
(12, 4, 'Calama', '02201'),
(13, 4, 'Ollague', '02202'),
(14, 4, 'San Pedro De Atacama', '02203'),
(15, 5, 'Tocopilla', '02301'),
(16, 5, 'María Elena', '02302'),
(17, 6, 'Copiapó', '03101'),
(18, 6, 'Caldera', '03102'),
(19, 6, 'Tierra Amarilla', '03103'),
(20, 7, 'Chañaral', '03201'),
(21, 7, 'Diego De Almagro', '03202'),
(22, 8, 'Vallenar', '03301'),
(23, 8, 'Alto Del Carmen', '03302'),
(24, 8, 'Freirina', '03303'),
(25, 8, 'Huasco', '03304'),
(26, 9, 'La Serena', '04101'),
(27, 9, 'Coquimbo', '04102'),
(28, 9, 'Andacollo', '04103'),
(29, 9, 'La Higuera', '04104'),
(30, 9, 'Paiguano', '04105'),
(31, 9, 'Vicuña', '04106'),
(32, 10, 'Illapel', '04201'),
(33, 10, 'Canela', '04202'),
(34, 10, 'Los Vilos', '04203'),
(35, 10, 'Salamanca', '04204'),
(36, 11, 'Ovalle', '04301'),
(37, 11, 'Combarbalá', '04302'),
(38, 11, 'Monte Patria', '04303'),
(39, 11, 'Punitaqui', '04304'),
(40, 11, 'Río Hurtado', '04305'),
(41, 12, 'Valparaíso', '05101'),
(42, 12, 'Casablanca', '05102'),
(43, 12, 'Concón', '05103'),
(44, 12, 'Juan Fernández', '05104'),
(45, 12, 'Puchuncaví', '05105'),
(46, 12, 'Quintero', '05107'),
(47, 12, 'Viña Del Mar', '05109'),
(48, 13, 'Isla De Pascua', '05201'),
(49, 14, 'Los Andes', '05301'),
(50, 14, 'Calle Larga', '05302'),
(51, 14, 'Rinconada', '05303'),
(52, 14, 'San Esteban', '05304'),
(53, 15, 'La Ligua', '05401'),
(54, 15, 'Cabildo', '05402'),
(55, 15, 'Papudo', '05403'),
(56, 15, 'Petorca', '05404'),
(57, 15, 'Zapallar', '05405'),
(58, 16, 'Quillota', '05501'),
(59, 16, 'Calera', '05502'),
(60, 16, 'Hijuelas', '05503'),
(61, 16, 'La Cruz', '05504'),
(62, 16, 'Nogales', '05506'),
(63, 17, 'San Antonio', '05601'),
(64, 17, 'Algarrobo', '05602'),
(65, 17, 'Cartagena', '05603'),
(66, 17, 'El Quisco', '05604'),
(67, 17, 'El Tabo', '05605'),
(68, 17, 'Santo Domingo', '05606'),
(69, 18, 'San Felipe', '05701'),
(70, 18, 'Catemu', '05702'),
(71, 18, 'Llaillay', '05703'),
(72, 18, 'Panquehue', '05704'),
(73, 18, 'Putaendo', '05705'),
(74, 18, 'Santa María', '05706'),
(75, 19, 'Quilpué', '05801'),
(76, 19, 'Limache', '05802'),
(77, 19, 'Olmué', '05803'),
(78, 19, 'Villa Alemana', '05804'),
(79, 20, 'Rancagua', '06101'),
(80, 20, 'Codegua', '06102'),
(81, 20, 'Coinco', '06103'),
(82, 20, 'Coltauco', '06104'),
(83, 20, 'Doñihue', '06105'),
(84, 20, 'Graneros', '06106'),
(85, 20, 'Las Cabras', '06107'),
(86, 20, 'Machali', '06108'),
(87, 20, 'Malloa', '06109'),
(88, 20, 'Mostazal', '06110'),
(89, 20, 'El Olivar', '06111'),
(90, 20, 'Peumo', '06112'),
(91, 20, 'Pichidegua', '06113'),
(92, 20, 'Quinta De Tilcoco', '06114'),
(93, 20, 'Rengo', '06115'),
(94, 20, 'Requinoa', '06116'),
(95, 20, 'San Vicente', '06117'),
(96, 21, 'Pichilemu', '06201'),
(97, 21, 'La Estrella', '06202'),
(98, 21, 'Litueche', '06203'),
(99, 21, 'Marchihue', '06204'),
(100, 21, 'Navidad', '06205'),
(101, 21, 'Paredones', '06206'),
(102, 22, 'San Fernando', '06301'),
(103, 22, 'Chépica', '06302'),
(104, 22, 'Chimbarongo', '06303'),
(105, 22, 'Lolol', '06304'),
(106, 22, 'Nancagua', '06305'),
(107, 22, 'Palmilla', '06306'),
(108, 22, 'Peralillo', '06307'),
(109, 22, 'Placilla', '06308'),
(110, 22, 'Pumanque', '06309'),
(111, 22, 'Santa Cruz', '06310'),
(112, 23, 'Talca', '07101'),
(113, 23, 'Constitución', '07102'),
(114, 23, 'Curepto', '07103'),
(115, 23, 'Empedrado', '07104'),
(116, 23, 'Maule', '07105'),
(117, 23, 'Pelarco', '07106'),
(118, 23, 'Pencahue', '07107'),
(119, 23, 'Río Claro', '07108'),
(120, 23, 'San Clemente', '07109'),
(121, 23, 'San Rafael', '07110'),
(122, 24, 'Cauquenes', '07201'),
(123, 24, 'Chanco', '07202'),
(124, 24, 'Pelluhue', '07203'),
(125, 25, 'Curicó', '07301'),
(126, 25, 'Hualañe', '07302'),
(127, 25, 'Licantén', '07303'),
(128, 25, 'Molina', '07304'),
(129, 25, 'Rauco', '07305'),
(130, 25, 'Romeral', '07306'),
(131, 25, 'Sagrada Familia', '07307'),
(132, 25, 'Teno', '07308'),
(133, 25, 'Vichuquén', '07309'),
(134, 26, 'Linares', '07401'),
(135, 26, 'Colbún', '07402'),
(136, 26, 'Longaví', '07403'),
(137, 26, 'Parral', '07404'),
(138, 26, 'Retiro', '07405'),
(139, 26, 'San Javier', '07406'),
(140, 26, 'Villa Alegre', '07407'),
(141, 26, 'Yerbas Buenas', '07408'),
(142, 27, 'Concepción', '08101'),
(143, 27, 'Coronel', '08102'),
(144, 27, 'Chiguayante', '08103'),
(145, 27, 'Florida', '08104'),
(146, 27, 'Hualqui', '08105'),
(147, 27, 'Lota', '08106'),
(148, 27, 'Penco', '08107'),
(149, 27, 'San Pedro de la Paz', '08108'),
(150, 27, 'Santa Juana', '08109'),
(151, 27, 'Talcahuano', '08110'),
(152, 27, 'Tomé', '08111'),
(153, 27, 'Hualpén', '08112'),
(154, 28, 'Lebu', '08201'),
(155, 28, 'Arauco', '08202'),
(156, 28, 'Cañete', '08203'),
(157, 28, 'Contulmo', '08204'),
(158, 28, 'Curanilahue', '08205'),
(159, 28, 'Los Alamos', '08206'),
(160, 28, 'Tirua', '08207'),
(161, 29, 'Los Angeles', '08301'),
(162, 29, 'Antuco', '08302'),
(163, 29, 'Cabrero', '08303'),
(164, 29, 'Laja', '08304'),
(165, 29, 'Mulchén', '08305'),
(166, 29, 'Nacimiento', '08306'),
(167, 29, 'Negrete', '08307'),
(168, 29, 'Quilaco', '08308'),
(169, 29, 'Quilleco', '08309'),
(170, 29, 'San Rosendo', '08310'),
(171, 29, 'Santa Bárbara', '08311'),
(172, 29, 'Tucapel', '08312'),
(173, 29, 'Yumbel', '08313'),
(174, 29, 'Alto Biobío', '08314'),
(175, 30, 'Chillán', '08401'),
(176, 30, 'Bulnes', '08402'),
(177, 30, 'Cobquecura', '08403'),
(178, 30, 'Coelemu', '08404'),
(179, 30, 'Coihueco', '08405'),
(180, 30, 'Chillán Viejo', '08406'),
(181, 30, 'El Carmen', '08407'),
(182, 30, 'Ninhue', '08408'),
(183, 30, 'Ñiquén', '08409'),
(184, 30, 'Pemuco', '08410'),
(185, 30, 'Pinto', '08411'),
(186, 30, 'Portezuelo', '08412'),
(187, 30, 'Quillón', '08413'),
(188, 30, 'Quirihue', '08414'),
(189, 30, 'Ranquil', '08415'),
(190, 30, 'San Carlos', '08416'),
(191, 30, 'San Fabián', '08417'),
(192, 30, 'San Ignacio', '08418'),
(193, 30, 'San Nicolás', '08419'),
(194, 30, 'Treguaco', '08420'),
(195, 30, 'Yungay', '08421'),
(196, 31, 'Temuco', '09101'),
(197, 31, 'Carahue', '09102'),
(198, 31, 'Cunco', '09103'),
(199, 31, 'Curarrehue', '09104'),
(200, 31, 'Freire', '09105'),
(201, 31, 'Galvarino', '09106'),
(202, 31, 'Gorbea', '09107'),
(203, 31, 'Lautaro', '09108'),
(204, 31, 'Loncoche', '09109'),
(205, 31, 'Melipeuco', '09110'),
(206, 31, 'Nueva Imperial', '09111'),
(207, 31, 'Padre Las Casas', '09112'),
(208, 31, 'Perquenco', '09113'),
(209, 31, 'Pitrufquén', '09114'),
(210, 31, 'Pucón', '09115'),
(211, 31, 'Saavedra', '09116'),
(212, 31, 'Teodoro Schmidt', '09117'),
(213, 31, 'Toltén', '09118'),
(214, 31, 'Vilcún', '09119'),
(215, 31, 'Villarrica', '09120'),
(216, 31, 'Cholchol', '09121'),
(217, 32, 'Angol', '09201'),
(218, 32, 'Collipulli', '09202'),
(219, 32, 'Curacautín', '09203'),
(220, 32, 'Ercilla', '09204'),
(221, 32, 'Lonquimay', '09205'),
(222, 32, 'Los Sauces', '09206'),
(223, 32, 'Lumaco', '09207'),
(224, 32, 'Puren', '09208'),
(225, 32, 'Renaico', '09209'),
(226, 32, 'Traiguén', '09210'),
(227, 32, 'Victoria', '09211'),
(228, 33, 'Puerto Montt', '10101'),
(229, 33, 'Calbuco', '10102'),
(230, 33, 'Cochamó', '10103'),
(231, 33, 'Fresia', '10104'),
(232, 33, 'Frutillar', '10105'),
(233, 33, 'Los Muermos', '10106'),
(234, 33, 'Llanquihue', '10107'),
(235, 33, 'Maullín', '10108'),
(236, 33, 'Puerto Varas', '10109'),
(237, 34, 'Castro', '10201'),
(238, 34, 'Ancud', '10202'),
(239, 34, 'Chonchi', '10203'),
(240, 34, 'Curaco de Velez', '10204'),
(241, 34, 'Dalcahue', '10205'),
(242, 34, 'Puqueldón', '10206'),
(243, 34, 'Queilén', '10207'),
(244, 34, 'Quellón', '10208'),
(245, 34, 'Quemchi', '10209'),
(246, 34, 'Quinchao', '10210'),
(247, 35, 'Osorno', '10301'),
(248, 35, 'Puerto Octay', '10302'),
(249, 35, 'Purranque', '10303'),
(250, 35, 'Puyehue', '10304'),
(251, 35, 'Río Negro', '10305'),
(252, 35, 'San Juan de la Costa', '10306'),
(253, 35, 'San Pablo', '10307'),
(254, 36, 'Chaitén', '10401'),
(255, 36, 'Futaleufú', '10402'),
(256, 36, 'Hualaihue', '10403'),
(257, 36, 'Palena', '10404'),
(258, 37, 'Coihayque', '11101'),
(259, 37, 'Lago Verde', '11102'),
(260, 38, 'Aisén', '11201'),
(261, 38, 'Cisnes', '11202'),
(262, 38, 'Guaitecas', '11203'),
(263, 39, 'Cochrane', '11301'),
(264, 39, 'O´Higgins', '11302'),
(265, 39, 'Tortel', '11303'),
(266, 40, 'Chile Chico', '11401'),
(267, 40, 'Río Ibáñez', '11402'),
(268, 41, 'Punta Arenas', '12101'),
(269, 41, 'Laguna Blanca', '12102'),
(270, 41, 'Río Verde', '12103'),
(271, 41, 'San Gregorio', '12104'),
(272, 42, 'Cabo de Hornos', '12201'),
(273, 42, 'Antártica', '12202'),
(274, 43, 'Porvenir', '12301'),
(275, 43, 'Primavera', '12302'),
(276, 43, 'Timaukel', '12303'),
(277, 44, 'Natales', '12401'),
(278, 44, 'Torres del Paine', '12402'),
(279, 45, 'Santiago', '13101'),
(280, 45, 'Cerrillos', '13102'),
(281, 45, 'Cerro Navia', '13103'),
(282, 45, 'Conchalí', '13104'),
(283, 45, 'El Bosque', '13105'),
(284, 45, 'Estación Central', '13106'),
(285, 45, 'Huechuraba', '13107'),
(286, 45, 'Independencia', '13108'),
(287, 45, 'La Cisterna', '13109'),
(288, 45, 'La Florida', '13110'),
(289, 45, 'La Granja', '13111'),
(290, 45, 'La Pintana', '13112'),
(291, 45, 'La Reina', '13113'),
(292, 45, 'Las Condes', '13114'),
(293, 45, 'Lo Barnechea', '13115'),
(294, 45, 'Lo Espejo', '13116'),
(295, 45, 'Lo Prado', '13117'),
(296, 45, 'Macul', '13118'),
(297, 45, 'Maipú', '13119'),
(298, 45, 'Ñuñoa', '13120'),
(299, 45, 'Pedro Aguirre Cerda', '13121'),
(300, 45, 'Peñalolén', '13122'),
(301, 45, 'Providencia', '13123'),
(302, 45, 'Pudahuel', '13124'),
(303, 45, 'Quilicura', '13125'),
(304, 45, 'Quinta Normal', '13126'),
(305, 45, 'Recoleta', '13127'),
(306, 45, 'Renca', '13128'),
(307, 45, 'San Joaquín', '13129'),
(308, 45, 'San Miguel', '13130'),
(309, 45, 'San Ramón', '13131'),
(310, 45, 'Vitacura', '13132'),
(311, 46, 'Puente Alto', '13201'),
(312, 46, 'Pirque', '13202'),
(313, 46, 'San José De Maipo', '13203'),
(314, 47, 'Colina', '13301'),
(315, 47, 'Lampa', '13302'),
(316, 47, 'Tiltil', '13303'),
(317, 48, 'San Bernardo', '13401'),
(318, 48, 'Buin', '13402'),
(319, 48, 'Calera De Tango', '13403'),
(320, 48, 'Paine', '13404'),
(321, 49, 'Melipilla', '13501'),
(322, 49, 'Alhué', '13502'),
(323, 49, 'Curacaví', '13503'),
(324, 49, 'María Pinto', '13504'),
(325, 49, 'San Pedro', '13505'),
(326, 50, 'Talagante', '13601'),
(327, 50, 'El Monte', '13602'),
(328, 50, 'Isla De Maipo', '13603'),
(329, 50, 'Padre Hurtado', '13604'),
(330, 50, 'Peñaflor', '13605'),
(331, 51, 'Valdivia', '14101'),
(332, 51, 'Corral', '14102'),
(333, 51, 'Lanco', '14103'),
(334, 51, 'Los Lagos', '14104'),
(335, 51, 'Máfil', '14105'),
(336, 51, 'Mariquina', '14106'),
(337, 51, 'Paillaco', '14107'),
(338, 51, 'Panguipulli', '14108'),
(339, 52, 'La Unión', '14201'),
(340, 52, 'Futrono', '14202'),
(341, 52, 'Lago Ranco', '14203'),
(342, 52, 'Río Bueno', '14204'),
(343, 53, 'Arica', '15101'),
(344, 53, 'Camarones', '15102'),
(345, 54, 'Putre', '15201'),
(346, 54, 'General Lagos', '15202');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `configuracion`
--

CREATE TABLE IF NOT EXISTS `configuracion` (
  `id` int(11) NOT NULL,
  `dia_fondo_fijo` int(11) NOT NULL,
  `host` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verify_token` longtext COLLATE utf8mb4_unicode_ci,
  `access_token` longtext COLLATE utf8mb4_unicode_ci,
  `lotes` int(11) DEFAULT NULL,
  `valor_multa` int(11) DEFAULT NULL,
  `toku_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `toku_secret` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `max_dias_comision` int(11) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `configuracion`
--

INSERT INTO `configuracion` (`id`, `dia_fondo_fijo`, `host`, `verify_token`, `access_token`, `lotes`, `valor_multa`, `toku_id`, `toku_secret`, `max_dias_comision`) VALUES
(1, 0, NULL, 'o)Q[l?Uam!^P', 'EAAFFSXQNj54BAKH1ytRdAWpC5YZAQypXEwzJzMPIZABLlJ5ijhXYEZBIOIvf38lZC32AZBn43VNNZCzIxZBD94gc1kHpou3gKvnyZA2NcIPZAHw3i1avNF9T5thCC1lQX10jwj12dQimuZBziCZADcPnDnZAwz4poiVyG9tOvMxZCoR6pCbZALN7KTmiungUyfmk7POXIZD', 12, 0, 'Wyb1WAGsomZ6alcoaG7m83er9Ejv86hOFzdyIRFxsZM', NULL, 11);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contrato`
--

CREATE TABLE IF NOT EXISTS `contrato` (
  `id` int(11) NOT NULL,
  `estado_civil_id` int(11) DEFAULT NULL,
  `situacion_laboral_id` int(11) DEFAULT NULL,
  `estrategia_juridica_id` int(11) DEFAULT NULL,
  `escritura_id` int(11) DEFAULT NULL,
  `agenda_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ciudad` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rut` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `comuna` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `titulo_contrato` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `monto_nivel_deuda` decimal(10,0) DEFAULT NULL,
  `monto_contrato` decimal(10,0) DEFAULT NULL,
  `cuotas` int(11) DEFAULT NULL,
  `valor_cuota` decimal(10,0) DEFAULT NULL,
  `interes` decimal(5,2) DEFAULT NULL,
  `dia_pago` int(11) DEFAULT NULL,
  `fecha_creacion` datetime DEFAULT NULL,
  `sucursal_id` int(11) DEFAULT NULL,
  `tramitador_id` int(11) DEFAULT NULL,
  `cliente_id` int(11) DEFAULT NULL,
  `clave_unica` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono_recado` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_primer_pago` datetime DEFAULT NULL,
  `pais_id` int(11) DEFAULT NULL,
  `vehiculo_id` int(11) DEFAULT NULL,
  `vivienda_id` int(11) DEFAULT NULL,
  `reunion_id` int(11) DEFAULT NULL,
  `pdf` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_abono` tinyint(1) DEFAULT NULL,
  `primera_cuota` double DEFAULT NULL,
  `fecha_primera_cuota` date DEFAULT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci,
  `fecha_ultimo_pago` date DEFAULT NULL,
  `is_finalizado` tinyint(1) DEFAULT NULL,
  `lote` int(11) DEFAULT NULL,
  `pdf_termino` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_termino` datetime DEFAULT NULL,
  `vigencia` int(11) DEFAULT NULL,
  `fecha_desiste` datetime DEFAULT NULL,
  `fecha_pdf_anexo` datetime DEFAULT NULL,
  `fecha_compromiso` date DEFAULT NULL,
  `ultima_funcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `q_mov` int(11) DEFAULT NULL,
  `folio` int(11) DEFAULT NULL,
  `id_lote_id` int(11) DEFAULT NULL,
  `ccomuna_id` int(11) DEFAULT NULL,
  `cciudad_id` int(11) DEFAULT NULL,
  `cregion_id` int(11) DEFAULT NULL,
  `sexo` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_anexo` tinyint(1) DEFAULT NULL,
  `proximo_vencimiento` date DEFAULT NULL,
  `fecha_ultima_gestion` date DEFAULT NULL,
  `pago_actual` decimal(10,0) DEFAULT NULL,
  `is_total` tinyint(1) DEFAULT NULL,
  `cartera_orden` int(11) NOT NULL,
  `cartera_id` int(11) DEFAULT NULL,
  `is_incorporacion` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=18 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `contrato`
--

INSERT INTO `contrato` (`id`, `estado_civil_id`, `situacion_laboral_id`, `estrategia_juridica_id`, `escritura_id`, `agenda_id`, `nombre`, `email`, `telefono`, `ciudad`, `rut`, `direccion`, `comuna`, `titulo_contrato`, `monto_nivel_deuda`, `monto_contrato`, `cuotas`, `valor_cuota`, `interes`, `dia_pago`, `fecha_creacion`, `sucursal_id`, `tramitador_id`, `cliente_id`, `clave_unica`, `telefono_recado`, `fecha_primer_pago`, `pais_id`, `vehiculo_id`, `vivienda_id`, `reunion_id`, `pdf`, `is_abono`, `primera_cuota`, `fecha_primera_cuota`, `observacion`, `fecha_ultimo_pago`, `is_finalizado`, `lote`, `pdf_termino`, `fecha_termino`, `vigencia`, `fecha_desiste`, `fecha_pdf_anexo`, `fecha_compromiso`, `ultima_funcion`, `q_mov`, `folio`, `id_lote_id`, `ccomuna_id`, `cciudad_id`, `cregion_id`, `sexo`, `is_anexo`, `proximo_vencimiento`, `fecha_ultima_gestion`, `pago_actual`, `is_total`, `cartera_orden`, `cartera_id`, `is_incorporacion`) VALUES
(1, 1, NULL, NULL, NULL, 1, 'Juan Pedro', 'jp@jpo.cl', '+56876456546', ' ', '17.781.869-0', 'Santo Domingo 23', NULL, NULL, NULL, '1000000', 8, '125000', NULL, 15, '2024-03-08 14:02:52', 1, 3, 6, '123456', NULL, '2024-03-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-1-7401.pdf', 0, 0, '2024-03-08', 'Debe enviar ci', NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 1, 3, 68, 17, 5, 'Masculino', NULL, '2024-03-15', NULL, NULL, 0, 0, NULL, NULL),
(2, 1, NULL, NULL, NULL, 5, 'Ana Sofía', 'af@af.cl', '+56736234262', ' ', '11.206.517-2', 'los alpes', NULL, NULL, NULL, '1000000', 0, '0', NULL, NULL, '2024-03-08 17:28:47', NULL, 3, 7, '123456', NULL, '2024-03-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-2-6403.pdf', 0, 1000000, '2024-03-08', 'obs', NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 2, 4, 1, 1, 1, 'Masculino', NULL, NULL, NULL, NULL, 1, 0, NULL, NULL),
(3, 2, NULL, NULL, NULL, 6, 'Pedro Lopez', 'pl@pl.cl', '+56736535272', ' ', '17.282.308-4', 'el cerro', NULL, NULL, NULL, '1500000', 10, '150000', NULL, 25, '2024-03-08 17:50:51', NULL, 3, 8, '123456', NULL, '2024-03-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-3-7928.pdf', 0, 0, '2024-03-08', 'familiares', NULL, 1, NULL, NULL, '2024-03-12 07:16:00', 12, '2024-03-12 19:14:10', '2024-03-12 23:00:00', NULL, NULL, NULL, 3, 5, 42, 12, 5, 'Masculino', NULL, '2024-03-25', NULL, NULL, 0, 0, NULL, NULL),
(4, 2, NULL, NULL, NULL, 7, 'JUAN FRANCISCO PRIMERO', 'jfprimero1010@hotmail.com', '+56977887788', ' ', '23.754.620-2', 'los olmos 234', NULL, NULL, NULL, '1400000', 10, '140000', NULL, 20, '2024-03-09 08:49:52', 1, 3, 9, '223344', NULL, '2024-03-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-4-5816.pdf', 0, 0, '2024-03-09', 'pendiente de entrega documentos solicitados a JUAN FRANCISCO PRIMERO', NULL, 0, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 4, 6, 28, 9, 4, 'Masculino', NULL, '2024-04-20', NULL, NULL, 0, 0, NULL, NULL),
(5, 1, NULL, NULL, NULL, 8, 'Juan Pedro Leyton', 'jp@jp.cl', '+56837363738', ' ', '14.721.976-8', 'El Cerro', NULL, NULL, NULL, '1000000', 2, '100000', NULL, 15, '2024-03-12 18:48:22', 1, 3, 10, NULL, NULL, '2024-03-12 00:00:00', 1, NULL, NULL, NULL, 'Contrato-5-8107.pdf', 1, 200000, '2024-03-12', 'Debe traer CI', NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 5, 7, 1, 1, 1, 'Masculino', NULL, '2024-03-25', NULL, NULL, 0, 0, NULL, NULL),
(7, 1, NULL, NULL, NULL, 11, 'Tomas Perez', 'h@h.cl', '+56625266262', ' ', '8.618.218-1', 'El Monte', NULL, NULL, NULL, '1000000', 4, '250000', NULL, 20, '2024-03-15 17:37:17', NULL, 3, 12, NULL, NULL, '2024-03-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-7-4613.pdf', 0, 0, '2024-03-15', 'Debe traer ci', NULL, NULL, NULL, NULL, NULL, 12, NULL, NULL, NULL, NULL, NULL, 7, 9, 33, 10, 4, 'Masculino', NULL, '2024-03-20', NULL, NULL, 0, 0, NULL, NULL),
(8, 2, NULL, NULL, NULL, 13, 'Tomas Larrain', 'tl@tl.cl', '+56726353673', ' ', '52.892.288-0', 'sdadf', NULL, NULL, NULL, '3000000', 6, '416667', NULL, 15, '2024-03-17 22:43:46', NULL, 3, 14, NULL, NULL, '2024-03-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-8-2943.pdf', 0, 500000, '2024-03-17', 'sdafasdf', NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 8, 10, 97, 21, 6, 'Masculino', NULL, '2024-04-15', NULL, NULL, 0, 0, NULL, 1),
(9, 1, NULL, NULL, NULL, 14, 'Hans Penal', 'h@h.cl', '+56826735347', ' ', '11.882.070-3', 'El Cerro', NULL, NULL, NULL, '1000000', 4, '150000', NULL, 25, '2024-03-18 11:52:42', NULL, 3, 12, NULL, NULL, '2024-04-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-9-1342.pdf', 0, 400000, '2024-04-03', 'penal', NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 9, 11, 1, 1, 1, 'Masculino', NULL, '2024-04-03', NULL, NULL, 0, 0, NULL, 1),
(10, 1, NULL, NULL, NULL, 15, 'Yarela Jessica', 'm@m.cl', '+56721625237', ' ', '11.882.070-3', 'uno', NULL, NULL, NULL, '1300000', 0, '0', NULL, NULL, '2024-04-08 13:07:52', NULL, 3, 15, NULL, NULL, '2024-04-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-10-879.pdf', 0, 1300000, '2024-04-08', 'Penal', NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 10, 12, 1, 1, 1, 'Femenino', NULL, NULL, NULL, NULL, 1, 0, NULL, 0),
(11, 1, NULL, NULL, NULL, 18, 'Alonso Leyton', 't@t.cl', '+56999888888', ' ', '15.814.455-7', 'uno', NULL, NULL, NULL, '1500000', 2, '250000', NULL, 30, '2024-04-08 17:03:34', NULL, 3, 16, '123456', NULL, '2024-04-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-11-2514.pdf', 0, 1000000, '2024-04-08', 'Penal', NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 11, 1, 1, 1, 1, 'Masculino', NULL, '2024-04-08', NULL, NULL, 0, 0, NULL, 1),
(12, 1, NULL, NULL, NULL, 19, 'Julio Cesar', 'h@h.cl', '+56999654388', ' ', '8.618.218-1', 'Ecuador 1212', NULL, NULL, NULL, '1500000', 4, '250000', NULL, 30, '2024-04-09 11:56:33', NULL, 3, 12, '123456', NULL, '2024-04-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-12-5481.pdf', 0, 500000, '2024-04-09', 'CI', NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 12, 2, 130, 25, 7, 'Masculino', NULL, '2024-04-09', NULL, NULL, 0, 0, NULL, 1),
(13, 4, NULL, NULL, NULL, 12, 'Fernando Larrain', 'fl@fl.cl', '+56726346382', ' ', '23.165.001-6', 'calle 12', NULL, NULL, NULL, '6000000', 20, '250000', NULL, 15, '2024-04-09 22:25:26', 1, 3, 17, NULL, NULL, '2024-04-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-13-6000.pdf', 1, 1000000, '2024-04-09', 'test', NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 13, 3, 26, 9, 4, 'Masculino', NULL, '2024-04-15', NULL, NULL, 0, 0, NULL, 0),
(14, 1, NULL, NULL, NULL, 10, 'Ana Belén', 'h@h.cl', '+56999935563', ' ', '15.814.455-7', '3434', NULL, NULL, NULL, '2000000', 10, '150000', NULL, 15, '2024-04-09 22:31:27', NULL, 3, 12, NULL, NULL, '2024-04-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-14-2713.pdf', 1, 500000, '2024-04-09', 'test', NULL, NULL, NULL, NULL, NULL, 12, NULL, NULL, NULL, NULL, NULL, 14, 4, 332, 51, 14, 'Masculino', NULL, '2024-04-15', NULL, NULL, 0, 0, NULL, 0),
(15, 1, NULL, NULL, NULL, 20, 'Alonso Ignacio', 'j@j.cl', '+56999999999', ' ', '18.859.121-3', 'calle 12', NULL, NULL, NULL, '20000000', 20, '900000', NULL, 20, '2024-04-09 22:45:06', 1, 3, 18, NULL, NULL, '2024-04-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-15-8933.pdf', 0, 2000000, '2024-04-09', 'test', NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 15, 5, 247, 35, 10, 'Masculino', NULL, '2024-04-09', NULL, NULL, 0, 0, NULL, 1),
(16, 2, NULL, NULL, NULL, 17, 'Alejandro Rodriguez', 'h@h.cl', '+56999988888', ' ', '15.395.694-4', 'test', NULL, NULL, NULL, '3000000', 10, '300000', NULL, 20, '2024-04-10 20:15:22', NULL, 3, 12, NULL, NULL, '2024-04-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-16-6294.pdf', 0, 0, '2024-04-10', 'test', NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 16, 6, 1, 1, 1, 'Masculino', NULL, '2024-04-20', NULL, NULL, 0, 0, NULL, 0),
(17, 1, NULL, NULL, NULL, 21, 'Alonso Ignacio', 'kk@cc.cl', '+56999999985', ' ', '15.395.694-4', 'test', NULL, NULL, NULL, '3000000', 10, '300000', NULL, 20, '2024-04-10 20:19:27', NULL, 3, 19, NULL, NULL, '2024-04-01 00:00:00', 1, NULL, NULL, NULL, 'Contrato-17-7576.pdf', 0, 0, '2024-04-10', 'test', NULL, NULL, NULL, NULL, NULL, 24, NULL, NULL, NULL, NULL, NULL, 17, 7, 9, 3, 2, 'Masculino', NULL, '2024-04-20', NULL, NULL, 0, 0, NULL, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contrato_anexo`
--

CREATE TABLE IF NOT EXISTS `contrato_anexo` (
  `id` int(11) NOT NULL,
  `contrato_id` int(11) NOT NULL,
  `fecha_creacion` datetime NOT NULL,
  `pdf` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_desiste` tinyint(1) NOT NULL,
  `folio` int(11) DEFAULT NULL,
  `monto_contrato` double DEFAULT NULL,
  `is_abono` tinyint(1) DEFAULT NULL,
  `abono` double DEFAULT NULL,
  `is_total` tinyint(1) DEFAULT NULL,
  `n_cuotas` int(11) DEFAULT NULL,
  `valor_cuota` double DEFAULT NULL,
  `dias_pago` int(11) DEFAULT NULL,
  `fecha_primer_pago` date DEFAULT NULL,
  `vigencia` int(11) DEFAULT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci,
  `tipo_anexo` smallint(6) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `contrato_anexo`
--

INSERT INTO `contrato_anexo` (`id`, `contrato_id`, `fecha_creacion`, `pdf`, `is_desiste`, `folio`, `monto_contrato`, `is_abono`, `abono`, `is_total`, `n_cuotas`, `valor_cuota`, `dias_pago`, `fecha_primer_pago`, `vigencia`, `observacion`, `tipo_anexo`, `estado`) VALUES
(1, 5, '2024-03-12 00:00:00', 'Anexo-1-7948.pdf', 0, 1, 1200000, 0, 0, 0, 2, 600000, 15, '2024-03-12', 24, 'Agrega causa', 1, NULL),
(2, 3, '2024-03-12 23:00:00', 'desestimiento-3-7867.pdf', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contrato_archivos`
--

CREATE TABLE IF NOT EXISTS `contrato_archivos` (
  `id` int(11) NOT NULL,
  `usuario_registro_id` int(11) NOT NULL,
  `contrato_id` int(11) NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_subida` datetime NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `contrato_archivos`
--

INSERT INTO `contrato_archivos` (`id`, `usuario_registro_id`, `contrato_id`, `url`, `fecha_subida`) VALUES
(1, 3, 5, 'document-65f0cfbbb3c0d.pdf', '2024-03-12 06:57:15'),
(2, 3, 11, 'cartola-66145e58c6f0e.pdf', '2024-04-08 05:15:04'),
(3, 3, 11, 'Pasaje recorrido 49b11896 (1)-661487aa1d65c.pdf', '2024-04-08 08:11:22'),
(4, 3, 12, 'SeguroBaleno2024-66156779ea6e4.pdf', '2024-04-09 12:06:17');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contrato_audios`
--

CREATE TABLE IF NOT EXISTS `contrato_audios` (
  `id` int(11) NOT NULL,
  `contrato_id` int(11) NOT NULL,
  `usuario_registro_id` int(11) NOT NULL,
  `url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contrato_rol`
--

CREATE TABLE IF NOT EXISTS `contrato_rol` (
  `id` int(11) NOT NULL,
  `juzgado_id` int(11) DEFAULT NULL,
  `contrato_id` int(11) DEFAULT NULL,
  `nombre_rol` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `institucion_acreedora` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abogado_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contrato_vehiculo`
--

CREATE TABLE IF NOT EXISTS `contrato_vehiculo` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `contrato_vehiculo`
--

INSERT INTO `contrato_vehiculo` (`id`, `empresa_id`, `nombre`) VALUES
(1, NULL, 'Propio Pagado'),
(2, NULL, 'Propio en Prenda'),
(3, NULL, 'Otro');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `contrato_vivienda`
--

CREATE TABLE IF NOT EXISTS `contrato_vivienda` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `contrato_vivienda`
--

INSERT INTO `contrato_vivienda` (`id`, `empresa_id`, `nombre`) VALUES
(1, NULL, 'Propia (serviu)'),
(2, NULL, 'Propia (embargo)'),
(3, NULL, 'Propia'),
(4, NULL, 'Arrendada'),
(5, NULL, 'Allegado'),
(6, NULL, 'Derechos hereditarios'),
(7, NULL, 'Otro'),
(8, NULL, 'Leasing');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuenta`
--

CREATE TABLE IF NOT EXISTS `cuenta` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_creacion` datetime NOT NULL,
  `fecha_ultimamodificacion` datetime DEFAULT NULL,
  `page_id` double DEFAULT NULL,
  `vigencia_contratos` int(11) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cuenta`
--

INSERT INTO `cuenta` (`id`, `empresa_id`, `nombre`, `fecha_creacion`, `fecha_ultimamodificacion`, `page_id`, `vigencia_contratos`) VALUES
(1, 1, 'Civil', '2020-10-31 04:56:38', '2020-10-31 04:56:38', 1.548643738480723e15, 24),
(2, 1, 'Laboral', '2023-11-07 11:04:44', NULL, NULL, 24),
(3, 1, 'Policia Local', '2023-11-17 02:28:30', NULL, NULL, 12),
(4, 1, 'Penal', '2024-01-22 04:52:25', NULL, NULL, 24),
(7, 1, 'Familia', '2023-10-24 01:48:14', '2023-10-24 01:48:14', NULL, 12),
(30, 2, 'Predeterminada', '2024-02-06 01:41:24', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuenta_corriente`
--

CREATE TABLE IF NOT EXISTS `cuenta_corriente` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cuenta_corriente`
--

INSERT INTO `cuenta_corriente` (`id`, `nombre`) VALUES
(1, 'ITAU'),
(2, 'B.E. Estudio'),
(3, 'B.E. Jessica'),
(4, 'B. Chile'),
(5, 'Otros');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuenta_materia`
--

CREATE TABLE IF NOT EXISTS `cuenta_materia` (
  `id` int(11) NOT NULL,
  `cuenta_id` int(11) NOT NULL,
  `materia_id` int(11) NOT NULL,
  `estado` tinyint(4) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cuenta_materia`
--

INSERT INTO `cuenta_materia` (`id`, `cuenta_id`, `materia_id`, `estado`) VALUES
(1, 1, 1, 1),
(16, 7, 7, 1),
(17, 2, 2, 1),
(18, 3, 3, 1),
(19, 4, 4, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `cuota`
--

CREATE TABLE IF NOT EXISTS `cuota` (
  `id` int(11) NOT NULL,
  `usuario_anulacion_id` int(11) DEFAULT NULL,
  `numero` int(11) NOT NULL,
  `fecha_pago` date NOT NULL,
  `monto` int(11) NOT NULL,
  `pagado` int(11) DEFAULT NULL,
  `anular` tinyint(1) DEFAULT NULL,
  `fecha_anulacion` datetime DEFAULT NULL,
  `contrato_id` int(11) NOT NULL,
  `is_multa` tinyint(1) DEFAULT NULL,
  `anexo_id` int(11) DEFAULT NULL,
  `invoice_id` longtext COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB AUTO_INCREMENT=160 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `cuota`
--

INSERT INTO `cuota` (`id`, `usuario_anulacion_id`, `numero`, `fecha_pago`, `monto`, `pagado`, `anular`, `fecha_anulacion`, `contrato_id`, `is_multa`, `anexo_id`, `invoice_id`) VALUES
(7, NULL, 1, '2024-03-15', 125000, NULL, NULL, NULL, 1, NULL, NULL, NULL),
(8, NULL, 2, '2024-04-15', 125000, NULL, NULL, NULL, 1, NULL, NULL, NULL),
(9, NULL, 3, '2024-05-15', 125000, NULL, NULL, NULL, 1, NULL, NULL, NULL),
(10, NULL, 4, '2024-06-15', 125000, NULL, NULL, NULL, 1, NULL, NULL, NULL),
(11, NULL, 5, '2024-07-15', 125000, NULL, NULL, NULL, 1, NULL, NULL, NULL),
(12, NULL, 6, '2024-08-15', 125000, NULL, NULL, NULL, 1, NULL, NULL, NULL),
(13, NULL, 7, '2024-09-15', 125000, NULL, NULL, NULL, 1, NULL, NULL, NULL),
(14, NULL, 8, '2024-10-15', 125000, NULL, NULL, NULL, 1, NULL, NULL, NULL),
(15, NULL, 1, '2024-03-08', 1000000, NULL, NULL, NULL, 2, NULL, NULL, NULL),
(16, NULL, 1, '2024-03-25', 150000, NULL, 1, '2024-03-12 00:00:00', 3, NULL, NULL, NULL),
(17, NULL, 2, '2024-04-25', 150000, NULL, 1, '2024-03-12 00:00:00', 3, NULL, NULL, NULL),
(18, NULL, 3, '2024-05-25', 150000, NULL, 1, '2024-03-12 00:00:00', 3, NULL, NULL, NULL),
(19, NULL, 4, '2024-06-25', 150000, NULL, 1, '2024-03-12 00:00:00', 3, NULL, NULL, NULL),
(20, NULL, 5, '2024-07-25', 150000, NULL, 1, '2024-03-12 00:00:00', 3, NULL, NULL, NULL),
(21, NULL, 6, '2024-08-25', 150000, NULL, 1, '2024-03-12 00:00:00', 3, NULL, NULL, NULL),
(22, NULL, 7, '2024-09-25', 150000, NULL, 1, '2024-03-12 00:00:00', 3, NULL, NULL, NULL),
(23, NULL, 8, '2024-10-25', 150000, NULL, 1, '2024-03-12 00:00:00', 3, NULL, NULL, NULL),
(24, NULL, 9, '2024-11-25', 150000, NULL, 1, '2024-03-12 00:00:00', 3, NULL, NULL, NULL),
(25, NULL, 10, '2024-12-25', 150000, NULL, 1, '2024-03-12 00:00:00', 3, NULL, NULL, NULL),
(26, NULL, 1, '2024-03-20', 140000, 140000, NULL, NULL, 4, NULL, NULL, NULL),
(27, NULL, 2, '2024-04-20', 140000, NULL, NULL, NULL, 4, NULL, NULL, NULL),
(28, NULL, 3, '2024-05-20', 140000, NULL, NULL, NULL, 4, NULL, NULL, NULL),
(29, NULL, 4, '2024-06-20', 140000, NULL, NULL, NULL, 4, NULL, NULL, NULL),
(30, NULL, 5, '2024-07-20', 140000, NULL, NULL, NULL, 4, NULL, NULL, NULL),
(31, NULL, 6, '2024-08-20', 140000, NULL, NULL, NULL, 4, NULL, NULL, NULL),
(32, NULL, 7, '2024-09-20', 140000, NULL, NULL, NULL, 4, NULL, NULL, NULL),
(33, NULL, 8, '2024-10-20', 140000, NULL, NULL, NULL, 4, NULL, NULL, NULL),
(34, NULL, 9, '2024-11-20', 140000, NULL, NULL, NULL, 4, NULL, NULL, NULL),
(35, NULL, 10, '2024-12-20', 140000, NULL, NULL, NULL, 4, NULL, NULL, NULL),
(36, NULL, 1, '2024-03-12', 200000, NULL, 1, NULL, 5, NULL, NULL, NULL),
(37, NULL, 2, '2024-03-25', 100000, NULL, 1, NULL, 5, NULL, NULL, NULL),
(38, NULL, 3, '2024-04-25', 100000, NULL, 1, NULL, 5, NULL, NULL, NULL),
(39, NULL, 4, '2024-05-25', 100000, NULL, 1, NULL, 5, NULL, NULL, NULL),
(40, NULL, 5, '2024-06-25', 100000, NULL, 1, NULL, 5, NULL, NULL, NULL),
(41, NULL, 6, '2024-07-25', 100000, NULL, 1, NULL, 5, NULL, NULL, NULL),
(42, NULL, 7, '2024-08-25', 100000, NULL, 1, NULL, 5, NULL, NULL, NULL),
(43, NULL, 8, '2024-09-25', 100000, NULL, 1, NULL, 5, NULL, NULL, NULL),
(44, NULL, 9, '2024-10-25', 100000, NULL, 1, NULL, 5, NULL, NULL, NULL),
(45, NULL, 1, '2024-03-15', 600000, NULL, NULL, NULL, 5, NULL, 1, NULL),
(46, NULL, 2, '2024-04-15', 600000, NULL, NULL, NULL, 5, NULL, 1, NULL),
(47, NULL, 1, '2024-03-20', 250000, NULL, NULL, NULL, 7, NULL, NULL, NULL),
(48, NULL, 2, '2024-04-20', 250000, NULL, NULL, NULL, 7, NULL, NULL, NULL),
(49, NULL, 3, '2024-05-20', 250000, NULL, NULL, NULL, 7, NULL, NULL, NULL),
(50, NULL, 4, '2024-06-20', 250000, NULL, NULL, NULL, 7, NULL, NULL, NULL),
(51, NULL, 1, '2024-03-17', 500000, NULL, NULL, NULL, 8, NULL, NULL, NULL),
(52, NULL, 2, '2024-04-15', 416667, NULL, NULL, NULL, 8, NULL, NULL, NULL),
(53, NULL, 3, '2024-05-15', 416667, NULL, NULL, NULL, 8, NULL, NULL, NULL),
(54, NULL, 4, '2024-06-15', 416667, NULL, NULL, NULL, 8, NULL, NULL, NULL),
(55, NULL, 5, '2024-07-15', 416667, NULL, NULL, NULL, 8, NULL, NULL, NULL),
(56, NULL, 6, '2024-08-15', 416667, NULL, NULL, NULL, 8, NULL, NULL, NULL),
(57, NULL, 7, '2024-09-15', 416667, NULL, NULL, NULL, 8, NULL, NULL, NULL),
(73, NULL, 1, '2024-04-03', 400000, NULL, NULL, NULL, 9, NULL, NULL, NULL),
(74, NULL, 2, '2024-05-25', 150000, NULL, NULL, NULL, 9, NULL, NULL, NULL),
(75, NULL, 3, '2024-06-25', 150000, NULL, NULL, NULL, 9, NULL, NULL, NULL),
(76, NULL, 4, '2024-07-25', 150000, NULL, NULL, NULL, 9, NULL, NULL, NULL),
(77, NULL, 5, '2024-08-25', 150000, NULL, NULL, NULL, 9, NULL, NULL, NULL),
(78, NULL, 1, '2024-04-08', 1300000, NULL, NULL, NULL, 10, NULL, NULL, NULL),
(79, NULL, 1, '2024-04-08', 1000000, NULL, NULL, NULL, 11, NULL, NULL, NULL),
(80, NULL, 2, '2024-05-30', 250000, NULL, NULL, NULL, 11, NULL, NULL, NULL),
(81, NULL, 3, '2024-06-30', 250000, NULL, NULL, NULL, 11, NULL, NULL, NULL),
(82, NULL, 1, '2024-04-09', 500000, NULL, NULL, NULL, 12, NULL, NULL, NULL),
(83, NULL, 2, '2024-05-30', 250000, NULL, NULL, NULL, 12, NULL, NULL, NULL),
(84, NULL, 3, '2024-06-30', 250000, NULL, NULL, NULL, 12, NULL, NULL, NULL),
(85, NULL, 4, '2024-07-30', 250000, NULL, NULL, NULL, 12, NULL, NULL, NULL),
(86, NULL, 5, '2024-08-30', 250000, NULL, NULL, NULL, 12, NULL, NULL, NULL),
(87, NULL, 1, '2024-04-09', 1000000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(88, NULL, 2, '2024-04-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(89, NULL, 3, '2024-05-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(90, NULL, 4, '2024-06-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(91, NULL, 5, '2024-07-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(92, NULL, 6, '2024-08-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(93, NULL, 7, '2024-09-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(94, NULL, 8, '2024-10-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(95, NULL, 9, '2024-11-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(96, NULL, 10, '2024-12-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(97, NULL, 11, '2025-01-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(98, NULL, 12, '2025-02-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(99, NULL, 13, '2025-03-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(100, NULL, 14, '2025-04-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(101, NULL, 15, '2025-05-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(102, NULL, 16, '2025-06-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(103, NULL, 17, '2025-07-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(104, NULL, 18, '2025-08-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(105, NULL, 19, '2025-09-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(106, NULL, 20, '2025-10-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(107, NULL, 21, '2025-11-15', 250000, NULL, NULL, NULL, 13, NULL, NULL, NULL),
(108, NULL, 1, '2024-04-09', 500000, NULL, NULL, NULL, 14, NULL, NULL, NULL),
(109, NULL, 2, '2024-04-15', 150000, NULL, NULL, NULL, 14, NULL, NULL, NULL),
(110, NULL, 3, '2024-05-15', 150000, NULL, NULL, NULL, 14, NULL, NULL, NULL),
(111, NULL, 4, '2024-06-15', 150000, NULL, NULL, NULL, 14, NULL, NULL, NULL),
(112, NULL, 5, '2024-07-15', 150000, NULL, NULL, NULL, 14, NULL, NULL, NULL),
(113, NULL, 6, '2024-08-15', 150000, NULL, NULL, NULL, 14, NULL, NULL, NULL),
(114, NULL, 7, '2024-09-15', 150000, NULL, NULL, NULL, 14, NULL, NULL, NULL),
(115, NULL, 8, '2024-10-15', 150000, NULL, NULL, NULL, 14, NULL, NULL, NULL),
(116, NULL, 9, '2024-11-15', 150000, NULL, NULL, NULL, 14, NULL, NULL, NULL),
(117, NULL, 10, '2024-12-15', 150000, NULL, NULL, NULL, 14, NULL, NULL, NULL),
(118, NULL, 11, '2025-01-15', 150000, NULL, NULL, NULL, 14, NULL, NULL, NULL),
(119, NULL, 1, '2024-04-09', 2000000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(120, NULL, 2, '2024-05-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(121, NULL, 3, '2024-06-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(122, NULL, 4, '2024-07-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(123, NULL, 5, '2024-08-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(124, NULL, 6, '2024-09-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(125, NULL, 7, '2024-10-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(126, NULL, 8, '2024-11-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(127, NULL, 9, '2024-12-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(128, NULL, 10, '2025-01-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(129, NULL, 11, '2025-02-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(130, NULL, 12, '2025-03-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(131, NULL, 13, '2025-04-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(132, NULL, 14, '2025-05-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(133, NULL, 15, '2025-06-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(134, NULL, 16, '2025-07-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(135, NULL, 17, '2025-08-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(136, NULL, 18, '2025-09-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(137, NULL, 19, '2025-10-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(138, NULL, 20, '2025-11-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(139, NULL, 21, '2025-12-20', 900000, NULL, NULL, NULL, 15, NULL, NULL, NULL),
(140, NULL, 1, '2024-04-20', 300000, NULL, NULL, NULL, 16, NULL, NULL, NULL),
(141, NULL, 2, '2024-05-20', 300000, NULL, NULL, NULL, 16, NULL, NULL, NULL),
(142, NULL, 3, '2024-06-20', 300000, NULL, NULL, NULL, 16, NULL, NULL, NULL),
(143, NULL, 4, '2024-07-20', 300000, NULL, NULL, NULL, 16, NULL, NULL, NULL),
(144, NULL, 5, '2024-08-20', 300000, NULL, NULL, NULL, 16, NULL, NULL, NULL),
(145, NULL, 6, '2024-09-20', 300000, NULL, NULL, NULL, 16, NULL, NULL, NULL),
(146, NULL, 7, '2024-10-20', 300000, NULL, NULL, NULL, 16, NULL, NULL, NULL),
(147, NULL, 8, '2024-11-20', 300000, NULL, NULL, NULL, 16, NULL, NULL, NULL),
(148, NULL, 9, '2024-12-20', 300000, NULL, NULL, NULL, 16, NULL, NULL, NULL),
(149, NULL, 10, '2025-01-20', 300000, NULL, NULL, NULL, 16, NULL, NULL, NULL),
(150, NULL, 1, '2024-04-20', 300000, NULL, NULL, NULL, 17, NULL, NULL, NULL),
(151, NULL, 2, '2024-05-20', 300000, NULL, NULL, NULL, 17, NULL, NULL, NULL),
(152, NULL, 3, '2024-06-20', 300000, NULL, NULL, NULL, 17, NULL, NULL, NULL),
(153, NULL, 4, '2024-07-20', 300000, NULL, NULL, NULL, 17, NULL, NULL, NULL),
(154, NULL, 5, '2024-08-20', 300000, NULL, NULL, NULL, 17, NULL, NULL, NULL),
(155, NULL, 6, '2024-09-20', 300000, NULL, NULL, NULL, 17, NULL, NULL, NULL),
(156, NULL, 7, '2024-10-20', 300000, NULL, NULL, NULL, 17, NULL, NULL, NULL),
(157, NULL, 8, '2024-11-20', 300000, NULL, NULL, NULL, 17, NULL, NULL, NULL),
(158, NULL, 9, '2024-12-20', 300000, NULL, NULL, NULL, 17, NULL, NULL, NULL),
(159, NULL, 10, '2025-01-20', 300000, NULL, NULL, NULL, 17, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `dias_pago`
--

CREATE TABLE IF NOT EXISTS `dias_pago` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dias` int(11) NOT NULL,
  `orden` int(11) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `dias_pago`
--

INSERT INTO `dias_pago` (`id`, `nombre`, `dias`, `orden`) VALUES
(1, 'Dias 5', 5, 0),
(2, 'Dias 10', 10, 1),
(3, 'Dias 15', 15, 2),
(4, 'Dias 20', 20, 3),
(5, 'Dias 25', 25, 4),
(6, 'Dias 30', 30, 5);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `empresa`
--

CREATE TABLE IF NOT EXISTS `empresa` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rol` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rut` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `logo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_ingreso` datetime NOT NULL,
  `fecha_ultimamodificacion` datetime DEFAULT NULL,
  `fecha_vigencia` datetime NOT NULL,
  `logo_alt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `empresa`
--

INSERT INTO `empresa` (`id`, `nombre`, `rol`, `rut`, `logo`, `fecha_ingreso`, `fecha_ultimamodificacion`, `fecha_vigencia`, `logo_alt`) VALUES
(1, 'LexOne', 'Desarrollo Software', '77.824.965-0', 'logo lexone-66142089db4b6.jpg', '2020-10-10 00:00:00', NULL, '2020-11-02 00:00:00', 'logo lexone-66141dbcd500d.jpg'),
(2, 'Cerón Abogados', 'Estudio', '116058812', 'CeronAbogados-66142314927ea.png', '2024-02-06 13:41:24', NULL, '2024-02-15 00:00:00', 'ceron-65f4fd5347f6f.png');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `escritura`
--

CREATE TABLE IF NOT EXISTS `escritura` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `escritura`
--

INSERT INTO `escritura` (`id`, `empresa_id`, `nombre`) VALUES
(1, NULL, 'Compraventa de bien inmueble'),
(2, NULL, 'Compraventa de bienes muebles'),
(3, NULL, 'Separación de bienes con adjudicación de inmuebles'),
(4, NULL, 'Separación de bienes con adjudicación de muebles'),
(5, NULL, 'Demanda de prescripción'),
(6, NULL, 'Liquidación voluntaria persona deudora'),
(7, NULL, 'Liquidación voluntaria empresa deudora'),
(8, NULL, 'Exhibición de documentos'),
(9, NULL, 'Otros'),
(10, NULL, 'Demanda de terceria'),
(11, NULL, 'Informe superintendencia'),
(12, NULL, 'Certificado TGR'),
(13, 1, 'Mandato'),
(14, 1, 'Contrato de Arriendo'),
(15, 1, 'Cese de Convivencia'),
(16, 1, 'Allegados'),
(17, 1, 'Liquidación sociedad conyugal'),
(19, 1, 'Demanda contra abuelos'),
(20, 1, 'Demanda contra padre'),
(21, 1, 'Demanda contra madre'),
(22, 1, 'Demanda contra conyugue'),
(23, 1, 'Defensa contra abuelos'),
(24, 1, 'Defensa contra padre'),
(25, 1, 'Defensa contra madre'),
(26, 1, 'Defensa contra conyugue'),
(27, 1, 'Solicitar cumplimiento'),
(28, 1, 'Defensa cumplimiento'),
(29, 1, 'Demanda'),
(30, 1, 'Defensa'),
(31, 1, 'Compensación ecomómica'),
(32, 1, 'Sin escritos'),
(33, 1, 'Cese convivencia'),
(34, 1, 'Demanda de prescripción');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estado_civil`
--

CREATE TABLE IF NOT EXISTS `estado_civil` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `estado_civil`
--

INSERT INTO `estado_civil` (`id`, `empresa_id`, `nombre`) VALUES
(1, NULL, 'Soltero(a)'),
(2, NULL, 'Casado(a) en sociedad conyugal'),
(3, NULL, 'Casado(a) con separación de bienes'),
(4, NULL, 'Divorciado(a)'),
(5, NULL, 'Anulado(a)'),
(6, NULL, 'Viudo(a)'),
(7, NULL, 'Conviviente'),
(8, NULL, 'Conviviente Civil'),
(9, NULL, 'Participación en los gananciales');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `estrategia_juridica`
--

CREATE TABLE IF NOT EXISTS `estrategia_juridica` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `linea_tiempo_id` int(11) DEFAULT NULL,
  `precio` double DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=69 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `estrategia_juridica`
--

INSERT INTO `estrategia_juridica` (`id`, `empresa_id`, `nombre`, `linea_tiempo_id`, `precio`) VALUES
(1, 1, 'Excepción de prescripción', 7, 400000),
(2, 1, 'Quiebra persona', 10, 1000000),
(3, 1, 'Quiebra empresa', 10, 1000000),
(4, 1, 'Juicio ejecutivo', 11, 500000),
(6, 1, 'Prescripción Permiso circulación', 19, 0),
(7, 1, 'Prescripción Tag', 20, 0),
(8, 1, 'Prescripción Multas', 21, 0),
(9, 1, 'Deudas castigadas', 15, 300000),
(10, 1, 'Prescripción tesorería general de la república', 17, 1000000),
(11, 1, 'Otros', 18, 200000),
(12, 1, 'Demanda de prescripción', 6, 400000),
(13, 1, 'Exhibición de documentos', 9, 400000),
(14, 1, 'Divorcio unilateral (solo)', 1, 300000),
(15, 1, 'Divorcio de mutuo acuerdo (solo)', 5, 200000),
(16, 1, 'Divorcio culposo', 1, 550000),
(17, 1, 'Defensa divorcio unilateral (solo)', 1, 300000),
(18, 1, 'Demanda alimentos', 1, 300000),
(19, 1, 'Defensa alimentos', 1, 300000),
(20, 1, 'Aumento alimentos', 1, 300000),
(21, 1, 'Disminución alimentos', 1, 300000),
(22, 1, 'Cese alimentos', 1, 300000),
(23, 1, 'Cumplimiento incidental sentencia familia (alimentos)', 2, 400000),
(24, 1, 'Cumplimiento incidental sentencia familia (CP+RDR)', 3, 400000),
(25, 1, 'Demanda RDR', 1, 300000),
(26, 1, 'Modificación RDR', 1, 300000),
(27, 1, 'Cese RDR', 1, 300000),
(28, 1, 'Defensa cuidado personal', 1, 500000),
(29, 1, 'Notificación de cese de convivencia', 4, 100000),
(30, 1, 'Cambio de nombre', 14, 500000),
(31, 1, 'Abandono del procedimiento', 8, 400000),
(32, 1, 'Juicio hipotecario', 12, 500000),
(33, 1, 'Pagos por consignación', 16, 500000),
(34, 1, 'Tercería de posesión', 13, 450000),
(36, 1, 'Cuidado personal', 1, 500000),
(37, 1, 'Vulneración de derechos', 1, 600000),
(38, 1, 'Susceptibilidad de adopción', 1, 500000),
(39, 1, 'Defensa vulneración de derechos', 1, 600000),
(40, 1, 'Defensa susceptibilidad de adopción', 1, 500000),
(41, 1, 'Autorización salida país', 1, 300000),
(42, 1, 'Acción de filiación', 1, 800000),
(43, 1, 'Defensa divorcio unilateral (c/liquidación)', 1, 400000),
(44, 1, 'Defensa divorcio unilateral (c/compensación)', 1, 400000),
(45, 1, 'Divorcio unilateral (c/liquidación)', 1, 400000),
(46, 1, 'Divorcio unilateral (c/compensación)', 1, 400000),
(47, 1, 'Divorcio de mutuo acuerdo c/compensación', 5, 300000),
(48, 1, 'Divorcio de mutuo acuerdo liq. soc. conyugal', NULL, NULL),
(49, 1, 'Defensa RDR', 1, 300000),
(50, 1, 'Violencia intrafamiliar', 1, 500000),
(51, 1, 'Defensa violencia intrafamiliar', 1, 500000),
(52, 1, 'Defensa acción de filiación', 1, 800000),
(53, 1, 'Procedimiento Ordinario', 22, 0),
(54, 1, 'Procedimiento Monitorio', 23, 0),
(55, 1, 'Procedimiento de Tutela Laboral', 24, 0),
(56, 1, 'Procedimiento Cobranza Laboral', 25, 0),
(57, 1, 'Ley del consumidor', 26, 0),
(58, 1, 'Ley del tránsito', 27, 0),
(59, 1, 'Delitos seguridad exterior y soberanía del Estado', 28, 0),
(60, 1, 'Delitos seguridad interior del Estado', 29, 0),
(61, 1, 'Delitos derechos garantizados por la Constitución', 30, 0),
(62, 1, 'Delitos fe pública, falsificaciones, falso testimonio y perjurio', 31, 0),
(63, 1, 'Delitos empleados públicos.', 32, 0),
(64, 1, 'Delitos orden y seguridad pública', 33, 0),
(65, 1, 'Delitos orden de las familias, moralidad pública e integridad sexual', 34, 0),
(66, 1, 'Delitos contra las personas', 35, 0),
(67, 1, 'Delitos contra la propiedad', 36, 0),
(68, 1, 'Título X: De los cuasidelitos.', 37, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `gestionar`
--

CREATE TABLE IF NOT EXISTS `gestionar` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `html_tempaltes`
--

CREATE TABLE IF NOT EXISTS `html_tempaltes` (
  `id` int(11) NOT NULL,
  `tipo` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `html_template` text COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `html_tempaltes`
--

INSERT INTO `html_tempaltes` (`id`, `tipo`, `html_template`) VALUES
(1, 'Aviso de Cobranza', '<div><p style="text-align:center"><span style="font-size:11pt"><span ><strong><span style="font-size:18.0pt"><span style="color:#0070c0">Acuse de Recibo de pago</span></span></strong></span></span></p><p style="text-align:center">&nbsp;</p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">Estimado <span style="color:red">@nombre</span></span></span></span></p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">Informo a usted que hemos recibido un </span></span></span></p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">pago con fecha de ingreso <span style="color:red">@fechaingreso</span></span></span></span></p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt"><span style="color:red">por $ @monto</span></span></span></span></p>    <p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">Cordialmente</span></span></span></p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">Estudio Juridico Alfaro y Madariaga Ltda</span></span></span></p><p style="text-align:center">&nbsp;</p><p style="text-align:center">&nbsp;</p><p style="text-align:center"><img src="cid:img" alt="LOGO" width="188" height="172"></p></div>'),
(2, 'Estado de Cuenta', '<div><p style="text-align:center"><span style="font-size:11pt"><span ><strong><span style="font-size:18.0pt"><span style="color:#0070c0">ESTADO DE CUENTA</span></span></strong></span></span></p><p style="text-align:center">&nbsp;</p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">Estimado <span style="color:red">@nombre</span></span></span></span></p><p style="text-align:center"><span ><span style="font-size:18.6667px">Adjunto encontrara estado de cuenta en formato pdf.</span></span></p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">Cordialmente</span></span></span></p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">Estudio Juridico Alfaro y Madariaga Ltda</span></span></span></p><p style="text-align:center">&nbsp;</p><p style="text-align:center">&nbsp;</p><p style="text-align:center">&nbsp;</p><p style="text-align:center"><img alt="LOGO" src="cid:img" tyle="height:172px; width:188px" /></p></div>'),
(3, 'Aviso de Proximo Vencimiento', '<div><p style="text-align:center"><span style="font-size:11pt"><span ><strong><span style="font-size:18.0pt"><span style="color:#0070c0">Aviso de Vencimiento de Cuota</span></span></strong></span></span></p><p style="text-align:center">&nbsp;</p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">Estimado <span style="color:red">@nombre</span></span></span></span></p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">Informo a usted que </span></span></span><span style="font-size:11pt"><span ><span style="font-size:14.0pt">con fecha&nbsp;&nbsp;<span style="color:red">@fechaingreso</span></span></span></span></p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">vence su cuota&nbsp;<span style="color:red">por $ @monto</span></span></span></span></p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">Cordialmente</span></span></span></p><p style="text-align:center"><span style="font-size:11pt"><span ><span style="font-size:14.0pt">Estudio Juridico Alfaro y Madariaga Ltda</span></span></span></p><p style="text-lign:center">&nbsp;</p><p style="text-align:center">&nbsp;</p><p style="text-align:center"><img alt="LOGO" src="cid:img" tyle="height:172px; width:188px" /></p></div>');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `importacion`
--

CREATE TABLE IF NOT EXISTS `importacion` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_carga` datetime NOT NULL,
  `url` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `cuenta_id` int(11) DEFAULT NULL,
  `usuario_carga_id` int(11) DEFAULT NULL,
  `estado` int(11) DEFAULT NULL,
  `tipo_importacion` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `inf_comision_cobradores`
--

CREATE TABLE IF NOT EXISTS `inf_comision_cobradores` (
  `id` int(11) NOT NULL,
  `contrato_id` int(11) NOT NULL,
  `cobranza_id` int(11) NOT NULL,
  `pago_id` int(11) NOT NULL,
  `cuota_id` int(11) NOT NULL,
  `sesion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tiempo_gestion` double NOT NULL,
  `dias_mora` int(11) NOT NULL,
  `monto` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `juzgado`
--

CREATE TABLE IF NOT EXISTS `juzgado` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=828 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `juzgado`
--

INSERT INTO `juzgado` (`id`, `empresa_id`, `nombre`) VALUES
(1, NULL, '1 Juzgado Civil de Santiago'),
(2, NULL, '2 Juzgado Civil de Santiago'),
(3, NULL, '3 Juzgado Civil de Santiago'),
(4, NULL, '4 Juzgado Civil de Santiago'),
(5, NULL, '5 Juzgado Civil de Santiago'),
(6, NULL, '6 Juzgado Civil de Santiago'),
(7, NULL, '7 Juzgado Civil de Santiago'),
(8, NULL, '8 Juzgado Civil de Santiago'),
(9, NULL, '9 Juzgado Civil de Santiago'),
(10, NULL, '10 Juzgado Civil de Santiago'),
(11, NULL, '11 Juzgado Civil de Santiago'),
(12, NULL, '12 Juzgado Civil de Santiago'),
(13, NULL, '13 Juzgado Civil de Santiago'),
(14, NULL, '14 Juzgado Civil de Santiago'),
(15, NULL, '15 Juzgado Civil de Santiago'),
(16, NULL, '16 Juzgado Civil de Santiago'),
(17, NULL, '17 Juzgado Civil de Santiago'),
(18, NULL, '18 Juzgado Civil de Santiago'),
(19, NULL, '19 Juzgado Civil de Santiago'),
(20, NULL, '20 Juzgado Civil de Santiago'),
(21, NULL, '21 Juzgado Civil de Santiago'),
(22, NULL, '22 Juzgado Civil de Santiago'),
(23, NULL, '23 Juzgado Civil de Santiago'),
(24, NULL, '24 Juzgado Civil de Santiago'),
(25, NULL, '25 Juzgado Civil de Santiago'),
(26, NULL, '26 Juzgado Civil de Santiago'),
(27, NULL, '27 Juzgado Civil de Santiago'),
(28, NULL, '28 Juzgado Civil de Santiago'),
(29, NULL, '29 Juzgado Civil de Santiago'),
(30, NULL, '30 Juzgado Civil de Santiago'),
(31, NULL, 'Juzgado de Letras de Colina'),
(32, NULL, '1 Juzgado Civil de San Miguel'),
(33, NULL, '2 Juzgado Civil de San Miguel'),
(34, NULL, '3 Juzgado Civil de San Miguel'),
(35, NULL, '4 Juzgado Civil de San Miguel'),
(36, NULL, '1 Juzgado Civil de Puente alto'),
(37, NULL, '1 Juzgado de Letras de Talagante'),
(38, NULL, '2 Juzgado de Letras de Talagante'),
(39, NULL, '1 Juzgado de Letras de Melipilla'),
(40, NULL, '1 Juzgado de Letras de Buin'),
(41, NULL, '2 Juzgado de Letras de Buin'),
(42, NULL, 'Juzgado de Letras de Peñaflor'),
(43, NULL, '1 Juzgado de Letras de San Bernardo'),
(44, NULL, '1 Juzgado de Letras de San Bernardo Ex 3'),
(45, NULL, '2 Juzgado de Letras de San Bernardo'),
(46, NULL, '2 Juzgado de Letras de San Bernardo Ex 3'),
(47, NULL, '1 Juzgado Civil de Valparaíso'),
(48, NULL, '2 Juzgado Civil de Valparaíso'),
(49, NULL, '3 Juzgado Civil de Valparaíso'),
(50, NULL, '4 Juzgado Civil de Valparaíso'),
(51, NULL, '5 Juzgado Civil de Valparaíso'),
(52, NULL, '1 Juzgado Civil de Viña del Mar'),
(53, NULL, '2 Juzgado Civil de Viña del Mar'),
(54, NULL, '3 Juzgado Civil de Viña del Mar'),
(55, NULL, '1 Juzgado de Letras de Quilpué'),
(56, NULL, 'Juzgado de Letras de Casablanca'),
(57, NULL, 'Juzgado de Letras de La Ligua'),
(58, NULL, 'Juzgado de Letras y Gar. de Petorca '),
(59, NULL, '1 Juzgado de Letras de Los Andes'),
(60, NULL, '2 Juzgado de Letras de Los Andes'),
(61, NULL, '1 Juzgado de Letras de San Felipe Ex 2'),
(62, NULL, '1 Juzgado de Letras de San Felipe '),
(63, NULL, 'Juzgado de Letras y Gar. de Putaendo'),
(64, NULL, '1 Juzgado de Letras de Quillota'),
(65, NULL, '2 Juzgado de Letras de Quillota'),
(66, NULL, 'Juzgado de Letras de la Calera'),
(67, NULL, 'Juzgado de Letras de Limache'),
(68, NULL, '1 Juzgado de Letras de San Antonio'),
(69, NULL, '2 Juzgado de Letras de San Antonio'),
(70, NULL, 'Juzgado de Letras y Gar. de Isla de Pascua'),
(71, NULL, 'Juzgado de Letras y Gar. de Quintero'),
(72, NULL, '1 Juzgado Civil de Rancagua'),
(73, NULL, '2 Juzgado Civil de Rancagua'),
(74, NULL, '1 Juzgado de Letras de Rengo'),
(75, NULL, 'Juzgado de Letras de san Vicente de Tagua Tagua'),
(76, NULL, '1 Juzgado de Letras y Gar. de Peumo'),
(77, NULL, '1 Juzgado de Letras de San Fernando'),
(78, NULL, '2 Juzgado de Letras de San Fernando'),
(79, NULL, '1 Juzgado Civil de Concepción'),
(80, NULL, '2 Juzgado Civil de Talcahuano'),
(81, NULL, 'Juzgado de Letras de Tome'),
(82, NULL, 'Juzgado de Letras y Gar. de Florida'),
(83, NULL, 'Juzgado de Letras y Gar. de Santa Juana '),
(84, NULL, 'Juzgado de Letras y Gar. de Lota '),
(85, NULL, '1 Juzgado de Letras de Coronel'),
(86, NULL, '2 Juzgado de Letras de Coronel'),
(87, NULL, 'Juzgado de Letras y Gar.de Lebu'),
(88, NULL, 'Juzgado de Letras de Arauco'),
(89, NULL, 'Juzgado de Letras y Gar.de Curanilahue'),
(90, NULL, 'Juzgado de Letras de Cañete'),
(91, NULL, 'Juzgado de Letras y Gar.Santa Barbara'),
(92, NULL, 'Juzgado de Letras y Gar. de Cabrero'),
(93, NULL, '1 Juzgado Civil de Temuco'),
(94, NULL, '2 Juzgado Civil de Temuco'),
(95, NULL, '3 Juzgado Civil de Temuco'),
(96, NULL, 'Juzgado de Letras de Angol'),
(97, NULL, 'Juzgado de Letras y Gar. de Collipulli'),
(98, NULL, 'Juzgado de Letras y Gar. de Traiguén\r\n'),
(99, NULL, 'Juzgado de Letras de Victoria'),
(100, NULL, 'Juzgado de Letras y Gar. de Curacautín\r\n'),
(101, NULL, 'Juzgado de Letras de Loncoche'),
(102, NULL, 'Juzgado de Letras de Pitrufquén\r\n'),
(103, NULL, 'Juzgado de Letras de Villarrica'),
(104, NULL, 'Juzgado de Letras de Nueva Imperial'),
(105, NULL, 'Juzgado de Letras y Gar. de Pucón'),
(106, NULL, 'Juzgado de Letras y Gar. de Carahue'),
(107, NULL, '2 Juzgado Civil de Concepción'),
(108, NULL, '3 Juzgado Civil de Concepción'),
(109, NULL, '2 Juzgado de Letras de Quilpué'),
(110, NULL, 'Juzgado de Letras de Villa Alemana'),
(111, NULL, '1 Juzgado Civil de Talcahuano'),
(112, NULL, 'Juzgado de Letras de Lautaro'),
(113, NULL, 'Juzgado de Letras de Constitución'),
(114, NULL, 'Juzgado de letras y Garantia de Mejillones'),
(115, NULL, 'Juzgado de letrras y Garantia de Cabo de Hornos'),
(116, NULL, 'Juzgado de letras de Ancud'),
(117, NULL, 'juzgado de letras de castro'),
(118, NULL, 'juzgado de letras de cauquenes'),
(119, NULL, 'Juzgado de letras de Diego de Almagro'),
(120, NULL, 'Juzgado de letras de Illapel'),
(121, NULL, 'Juzgado de letras de Mariquina'),
(122, NULL, 'Juzgado de letras de Molina'),
(123, NULL, 'Juzgado de letras de Parral'),
(124, NULL, 'Juzgado de letras de Puerto Varas'),
(125, NULL, 'Juzgado de letras de Rio Negro'),
(126, NULL, 'Juzgado de letras de San Javier'),
(127, NULL, 'Juzgado de letras de vicuña'),
(128, NULL, 'Juzgado de letras de Yungay'),
(129, NULL, 'Juzgado de letras de Los Lagos'),
(130, NULL, 'Juzgado de letras de Tocopilla'),
(131, NULL, 'Juzgado de letras y Garantia de Bulnes'),
(132, NULL, 'Juzgado de letras y Garantia de Chaiten'),
(133, NULL, 'Juzgado de letras y Garantia de Chanco'),
(134, NULL, 'Juzgado de letras y Garantia de Chañaral'),
(135, NULL, 'Juzgado de letras y Garantia de Curepto'),
(136, NULL, 'Juzgado de letras y Garantia de Hualaihue'),
(137, NULL, 'Juzgado de letras y Garantia de Licantén'),
(138, NULL, 'Juzgado de letras y Garantia de los Muermos'),
(139, NULL, 'Juzgado de letras y Garantia de los Vilos'),
(140, NULL, 'Juzgado de letras y Garantia de Mulchen'),
(141, NULL, 'Juzgado de letras y Garantia de Panguipulli'),
(142, NULL, 'Juzgado de letras y Garantia de Puerto Natales'),
(143, NULL, 'Juzgado de letras y Garantia de Quellón'),
(144, NULL, 'Juzgado de letras y Garantia de Taltal'),
(145, NULL, 'Juzgado de letras y Garantia de Pozo Almonte'),
(146, NULL, 'Juzgado de letras y Garantia de Achao'),
(147, NULL, 'Juzgado de letras y Garantia de Andacollo'),
(148, NULL, 'Juzgado de letras y Garantia de Calbuco'),
(149, NULL, 'Juzgado de letras y Garantia de Caldera'),
(150, NULL, 'Juzgado de letras y Garantia de Freirina'),
(151, NULL, 'Juzgado de letras y Garantia de Chilechico'),
(152, NULL, 'Juzgado de letras y Garantia de Cochrane'),
(153, NULL, 'Juzgado de letras y Garantia de Coelemu'),
(154, NULL, 'Juzgado de letras y Garantia de Comborbalá'),
(155, NULL, 'Juzgado de letras y Garantia de la Union'),
(156, NULL, 'Juzgado de letras y Garantia de Laja'),
(157, NULL, 'Juzgado de letras y Garantia de Litueche'),
(158, NULL, 'Juzgado de letras y Garantia de Maria Elena'),
(159, NULL, 'Juzgado de letras y Garantia de Nacimiento'),
(160, NULL, 'Juzgado de letras y Garantia de Paillaco'),
(161, NULL, 'Juzgado de letras y Garantia de Paralillo'),
(162, NULL, 'Juzgado de letras y Garantia de Pichilemu'),
(163, NULL, 'Juzgado de letras y Garantia de Porvenir '),
(164, NULL, 'Juzgado de letras y Garantia de Aysen'),
(165, NULL, 'Juzgado de letras y Garantia de Cisnes'),
(166, NULL, 'Juzgado de letras y Garantia de Puren'),
(167, NULL, 'Juzgado de letras y Garantia de Quirihue'),
(168, NULL, 'Juzgado de letras y Garantia de Rio Bueno'),
(169, NULL, 'Juzgado de letras y Garantia de Tolten'),
(170, NULL, 'Juzgado de letras y Garantia de Yumbel'),
(171, NULL, '1° Juzgado Civil de Chillán'),
(172, NULL, '1° Juzgado Civil de Puerto Montt'),
(173, NULL, '1° Juzgado Civil de Valdivia'),
(174, NULL, '1° Juzgado de Letras Civil de Antofagasta '),
(175, NULL, '1° Juzgado de Letras de Arica'),
(176, NULL, '1° Juzgado de Letras de Arica ex 4°'),
(177, NULL, '1° Juzgado de Letras de Calama'),
(178, NULL, '1° Juzgado de Letras de Copiapó'),
(179, NULL, '1° Juzgado de Letras de Coquimbo'),
(180, NULL, '1° Juzgado de Letras de Coyhaique'),
(181, NULL, '1° Juzgado de Letras de Coyhaique ex 2°'),
(182, NULL, '1° Juzgado de Letras de Curicó'),
(183, NULL, '1° Juzgado de Letras de Iquique'),
(184, NULL, '1° Juzgado de Letras de La Serena'),
(185, NULL, '1° Juzgado de Letras de Linares'),
(186, NULL, '1° Juzgado de Letras de Los Angeles'),
(187, NULL, '1° Juzgado de Letras Osorno'),
(188, NULL, '1° Juzgado de Letras de Ovalle'),
(189, NULL, '1° Juzgado de Letras de Punta Arenas'),
(190, NULL, '1° Juzgado de Letras de San Carlos'),
(191, NULL, '1° Juzgado de Letras de Santa Cruz'),
(192, NULL, '1° Juzgado de Letras de Santa Cruz ex 2°'),
(193, NULL, '1° Juzgado de Letras de Talca'),
(194, NULL, '1° Juzgado de Letras de Vallenar'),
(195, NULL, '2° Juzgado Civil de Chillán'),
(196, NULL, '2° Juzgado Civil de Puerto Montt'),
(197, NULL, '2° Juzgado Civil de Valdivia'),
(198, NULL, '2° Juzgado de Letras Civil de Antofagasta'),
(199, NULL, '2° Juzgado Civil de Arica'),
(200, NULL, '2° Juzgado Civil de Arica ex 4°'),
(201, NULL, '2° Juzgado Civil de Calama'),
(202, NULL, '2° Juzgado Civil de Copiapó'),
(203, NULL, '2° Juzgado Civil de Coquimbo'),
(204, NULL, '2° Juzgado Civil de Curicó'),
(205, NULL, '2° Juzgado Civil de Curicó ex 3°'),
(206, NULL, '2° Juzgado Civil de Iquique '),
(207, NULL, '2° Juzgado Civil de La Serena'),
(208, NULL, '2° Juzgado Civil de Linares'),
(209, NULL, '2° Juzgado Civil de Los Angeles'),
(210, NULL, '2° Juzgado Civil de Los Angeles ex 3°'),
(211, NULL, '2° Juzgado Civil de Osorno'),
(212, NULL, '2° Juzgado Civil de Ovalle'),
(213, NULL, '2° Juzgado Civil de Punta Arenas'),
(214, NULL, '2° Juzgado Civil de Talca'),
(215, NULL, '2° Juzgado Civil de Vallenar'),
(216, NULL, '3° Juzgado de Letras Civil de Antofagasta '),
(217, NULL, '3° Juzgado Civil de Arica'),
(218, NULL, '3° Juzgado Civil de Arica ex 4°'),
(219, NULL, '3° Juzgado de Letras de Calama'),
(220, NULL, '3° Juzgado de Letras de Copiapó'),
(221, NULL, '3° Juzgado de Letras de Coquimbo'),
(222, NULL, '3° Juzgado de Letras de Iquique'),
(223, NULL, '3° Juzgado de Letras de La Serena'),
(224, NULL, '3° Juzgado de Letras de Ovalle'),
(225, NULL, '3° Juzgado de Letras de Punta Arenas'),
(226, NULL, '3° Juzgado de Letras de Talca'),
(227, NULL, '4° Juzgado de Letras Civil de Antofagasta '),
(228, NULL, '4° Juzgado de Letras de Copiapó'),
(229, NULL, '4° Juzgado de Letras de Talca'),
(230, NULL, '1 Juzgado de Familia San Miguel '),
(231, NULL, '1 Juzgado de Familia Santiago '),
(232, NULL, '2 Juzgado de Familia San Miguel '),
(233, NULL, '2 Juzgado de Familia Santiago '),
(234, NULL, '3 Juzgado de Familia Santiago '),
(235, NULL, '4 Juzgado de Familia Santiago '),
(236, NULL, 'Juzgado de Familia Ancud '),
(237, NULL, 'Juzgado de Familia Angol'),
(238, NULL, 'Juzgado de Familia Antofagasta '),
(239, NULL, 'Juzgado de Familia Arica '),
(240, NULL, 'Juzgado de Familia Buin '),
(241, NULL, 'Juzgado de Familia Calama '),
(242, NULL, 'Juzgado de Familia Casablanca '),
(243, NULL, 'Juzgado de Familia Castro '),
(244, NULL, 'Juzgado de Familia Chillan '),
(245, NULL, 'Juzgado de Familia Colina '),
(246, NULL, 'Juzgado de Familia Concepción '),
(247, NULL, 'Juzgado de Familia Constitución '),
(248, NULL, 'Juzgado de Familia Copiapó '),
(249, NULL, 'Juzgado de Familia La Ligua '),
(250, NULL, 'Juzgado de Familia Limache '),
(251, NULL, 'Juzgado de Familia Linares '),
(252, NULL, 'Juzgado de Familia Los Andes '),
(253, NULL, 'Juzgado de Familia Los Ángeles'),
(254, NULL, 'Juzgado de Familia Melipilla '),
(255, NULL, 'Juzgado de Familia Puerto Montt '),
(256, NULL, 'Juzgado de Familia Puerto Varas '),
(257, NULL, 'Juzgado de Familia Punta Arenas '),
(258, NULL, 'Juzgado de Familia Quillota '),
(259, NULL, 'Juzgado de Familia Quilpue '),
(260, NULL, 'Juzgado de Familia Rancagua '),
(261, NULL, 'Juzgado de Familia Osorno '),
(262, NULL, 'Juzgado de Familia Ovalle '),
(263, NULL, 'Juzgado de Familia Parral '),
(264, NULL, 'Juzgado de Familia Peñaflor '),
(265, NULL, 'Juzgado de Familia Pudahuel '),
(266, NULL, 'Juzgado de Familia Puente Alto '),
(267, NULL, 'Juzgado de Familia Rengo '),
(268, NULL, 'Juzgado de Familia San Antonio '),
(269, NULL, 'Juzgado de Familia San Bernardo '),
(270, NULL, 'Juzgado de Familia San Felipe '),
(271, NULL, 'Juzgado de Familia San Fernando '),
(272, NULL, 'Juzgado de Familia Santa Cruz '),
(273, NULL, 'Juzgado de Familia Talagante '),
(274, NULL, 'Juzgado de Familia Talca '),
(275, NULL, 'Juzgado de Familia Talcahuano '),
(276, NULL, 'Juzgado de Familia Temuco '),
(277, NULL, 'Juzgado de Familia Tomé '),
(278, NULL, 'Juzgado de Familia Valdivia '),
(279, NULL, 'Juzgado de Familia Vallenar '),
(280, NULL, 'Juzgado de Familia Valparaíso '),
(281, NULL, 'Juzgado de Familia Villa Alemana '),
(282, NULL, 'Juzgado de Familia Viña del Mar '),
(283, NULL, 'Juzgado de Familia Yumbel '),
(284, NULL, 'Otro'),
(285, NULL, '1 juzgado de letras de melipilla'),
(286, NULL, 'distribucion Buin'),
(287, NULL, 'distribucion Talagante'),
(288, NULL, 'Juzgado de letras de Peñaflor'),
(289, NULL, 'Juzgado de letras del trabajo de Puente Alto'),
(290, NULL, 'Juzgado de letras del trabajo de San Bernardo'),
(291, NULL, 'Juzgado de letras del trabajo de San Miguel'),
(292, NULL, '1 Tribunal del trabajo'),
(293, NULL, '2 Tribunal del trabajo'),
(294, NULL, 'Juzgado de letra de Colina'),
(295, NULL, 'Juzgado de letras de cabo de Hornos'),
(296, NULL, 'Juzgado de Letras del Trabajo de Punta Arenas'),
(297, NULL, 'Juzgado de Letras y Garantia de Porvenir'),
(298, NULL, 'Juzgado de Letras y Garantia de Puerto Natales'),
(299, NULL, 'Juzgado de letras del Trabajo de Coyhaique'),
(300, NULL, 'Juzgado de letras y Garantia de Aysén'),
(301, NULL, 'Juzgado de Letras y Garantia Chile Chico'),
(302, NULL, 'Juzgado de letras y Garantia de Cochrane'),
(303, NULL, 'Juzgado de letras y Garantia Puerto Cisnes'),
(304, NULL, 'Juzgado de Letras de Puerto Varas'),
(305, NULL, 'Juzgado de letras de Ancud'),
(306, NULL, 'Juzgado de letras del trabajo de Castro'),
(307, NULL, 'Juzgado de letras del trabajo de Puerto Montt'),
(308, NULL, 'Juzgado de letras y garantia de Calbuco'),
(309, NULL, 'Juzgado de letras y garantia de Chaiten '),
(310, NULL, 'Juzgado de letras y garantia de Hualaihue'),
(311, NULL, 'Juzgado de letras y garantia de Los Muermos'),
(312, NULL, 'Juzgado de letras y garantia de Maullin'),
(313, NULL, 'Juzgado de letras de Los Lagos'),
(314, NULL, 'Juzgado de letras de Mariquina'),
(315, NULL, 'Juzgado de letras del Trabajo de Osorno'),
(316, NULL, 'Juzgado de letras del Trabajo de Valdivia'),
(317, NULL, 'Juzgado de letras y Garantia de la Union'),
(318, NULL, 'Juzgado de letras y Garantia de Paillaco'),
(319, NULL, 'Juzgado de letras y Garantia de Panguipulli'),
(320, NULL, 'Juzgado de letras y Garantia de Rio Bueno'),
(321, NULL, '1 juzgado de letras de Angol'),
(322, NULL, 'Juzgado de letras de Lautaro'),
(323, NULL, 'Juzgado de letras de Loncoche'),
(324, NULL, 'Juzgado de letras de Nueva Imperial '),
(325, NULL, 'Juzgado de letras de Petrufquen '),
(326, NULL, 'Juzgado de letras de Victoria'),
(327, NULL, 'Juzgado de letras de Villarrica'),
(328, NULL, 'Juzgado de letras del Trabajo de Temuco'),
(329, NULL, 'Juzgado de letras y garantia de Carahue '),
(330, NULL, 'Juzgado de letras y garantia de Collipulli'),
(331, NULL, 'Juzgado de letras y garantia de Curaucautin '),
(332, NULL, 'Juzgado de letras y garantia de Pucon '),
(333, NULL, 'Juzgado de letras y garantia de Toltén'),
(334, NULL, 'Juzgado de letras y garantia de Traiguén '),
(335, NULL, 'Distribucion Coronel'),
(336, NULL, 'Juzgado de letras Arauco'),
(337, NULL, 'Juzgado de letras de Cañete'),
(338, NULL, 'Juzgado de letras de Tomé'),
(339, NULL, 'Juzgado de letras del trabajo de Concepcion '),
(340, NULL, 'Juzgado de letras del trabajo de Los Angeles'),
(341, NULL, 'Juzgado de letras y Garantia de Cabrero'),
(342, NULL, 'Juzgado de letras y Garantia de Curanilahue '),
(343, NULL, 'Juzgado de letras y Garantia de Florida'),
(344, NULL, 'Juzgado de letras y garantia de Laja '),
(345, NULL, 'Juzgado de letras y garantia de Lebu'),
(346, NULL, 'Juzgado de letras y garantia de Lota'),
(347, NULL, 'Juzgado de letras y garantia de Mulchen '),
(348, NULL, 'Juzgado de letras y garantia de Nacimiento'),
(349, NULL, 'Juzgado de letras y garantia de Santa Barbara'),
(350, NULL, 'Juzgado de letras y garantia de Santa Juana'),
(351, NULL, 'Juzgado de letras y garantia de Yumbel'),
(352, NULL, '1 Juzgado de letras de San Carlos'),
(353, NULL, 'Juzgado de letras de Yungay'),
(354, NULL, 'Juzgado de letras del trabajo de Chillán'),
(355, NULL, 'Juzgado de letras y garantia de Bulnes'),
(356, NULL, 'Juzgado de letras y garantia de Coelemu'),
(357, NULL, 'Juzgado de letras y garantia de Quirihue'),
(358, NULL, 'Distribucion Linares'),
(359, NULL, 'Juzgado de letras de Cauquenes'),
(360, NULL, 'Juzgado de letras de Constitucion '),
(361, NULL, 'Juzgado de letras de Molina '),
(362, NULL, 'Juzgado de letras de Parral'),
(363, NULL, 'Juzgado de letras de San Javier'),
(364, NULL, 'Juzgado de letras de trabajo de San Javier'),
(365, NULL, 'Juzgado de letras del trabajo de Curicó'),
(366, NULL, 'Juzgado de letras del trabajo de Talca'),
(367, NULL, 'Juzgado de letras y Garantia de Chanco'),
(368, NULL, 'Juzgado de letras y garantia de Curepto'),
(369, NULL, 'Juzgado de letras y garantia de Licantén'),
(370, NULL, '1 juzgado de letras de Rengo'),
(371, NULL, '1 juzgado de letras de Santa Cruz'),
(372, NULL, '1 juzgado de letras y garantia de Peumo'),
(373, NULL, 'Distribucion San Fernando'),
(374, NULL, 'Juzgado de letras de San Vicente '),
(375, NULL, 'Juzgado de letras del trabajo de Rancagua'),
(376, NULL, 'Juzgado de letras y garantia de litueche '),
(377, NULL, 'Juzgado de letras y garantia de Perailillo'),
(378, NULL, 'Juzgado de letras y garantia de Pichilemu'),
(379, NULL, 'Distribucion Los Andes'),
(380, NULL, 'Distribucion Quillota'),
(381, NULL, 'Distribucion Quilpué'),
(382, NULL, 'Distribucion San Antonio'),
(383, NULL, 'Juzgado de letras de Casablanca'),
(384, NULL, 'Juzgado de letras de la Calera'),
(385, NULL, 'Juzgado de letras de la Ligua '),
(386, NULL, 'Juzgado de letras de Limache'),
(387, NULL, 'Juzgado de letras de VillaAlemana'),
(388, NULL, 'Juzgado de letras del trabajo de San Felipe'),
(389, NULL, 'Juzgado de letras de trabajo de Valparaiso'),
(390, NULL, 'Juzgado de letras y garantia de Isla de Pascua'),
(391, NULL, 'Juzgado de letras y garantia de Petorca'),
(392, NULL, 'Juzgado de letras y garantia de quintero'),
(393, NULL, 'Juzgado de letras y garantia de Putaendo'),
(394, NULL, 'Distribucion Ovalle'),
(395, NULL, 'Juzgado de letras de Illapel'),
(396, NULL, 'Juzgado de letras de Vicuña'),
(397, NULL, 'Juzgado de letras del trabajo de La Serena'),
(398, NULL, 'Juzgado de letras y garantia de Andacollo'),
(399, NULL, 'Juzgado de letras y garantia de Combarbalá'),
(400, NULL, 'Juzgado de letras y garantia de Los Vilos'),
(401, NULL, 'Distribucion de Vallenar'),
(402, NULL, 'Juzgado de letras de Diego de Almagro'),
(403, NULL, 'Juzgado de letras del trabajo de Copiapó'),
(404, NULL, 'Juzgado de letras y garantia de Chañaral '),
(405, NULL, 'Juzgado de letras y garantia de Caldera'),
(406, NULL, 'Juzgado de letras y garantia de Freirina'),
(407, NULL, 'Juzgado de letras de Mejillones'),
(408, NULL, 'Juzgado de letras de Tocopilla'),
(409, NULL, 'Juzgado de letras del trabajo de Antofagasta'),
(410, NULL, 'Juzgado de letras del trabajo de Calama '),
(411, NULL, 'Juzgado de letras y garantia de Taltal'),
(412, NULL, 'Juzgado del trabajo de iquique'),
(413, NULL, 'juzgado de letra y garantia de Alto Hospicio'),
(414, NULL, 'Juzgado de letra y garantia de Pozo Almonte'),
(415, NULL, 'Juzgado de letras del trabajo de Arica'),
(416, NULL, 'Primer Juzgado de Policía Local de Arica'),
(417, NULL, 'Segundo Juzgado de Policía Local de Arica'),
(418, NULL, 'Tercer Juzgado de Policía Local de Arica'),
(419, NULL, 'Primer Juzgado de Policía Local Iquique'),
(420, NULL, 'Segundo Juzgado de Policía Local Iquique'),
(421, NULL, 'Tercer Juzgado de Policía Local Iquique'),
(422, NULL, 'Juzgado de Policía Local Alto Hospicio'),
(423, NULL, 'Juzgado de Policía local Pozo Almonte'),
(424, NULL, 'Juzgado de Policía Local Huara'),
(425, NULL, 'Juzgado de Policía Local Pica'),
(426, NULL, 'Juzgado de Policía Local Colchane'),
(427, NULL, 'Juzgado de Policía Local Camiña'),
(428, NULL, 'Primer Juzgado de Policía Local Antofagasta'),
(429, NULL, 'Segundo Juzgado de Policía Local Antofagasta'),
(430, NULL, 'Juzgado de Policía Local Tocopilla'),
(431, NULL, 'Juzgado de Policía Local Taltal'),
(432, NULL, 'Juzgado de Policía Local María Elena'),
(433, NULL, 'Juzgado de Policía Local Mejillones'),
(434, NULL, 'Juzgado de Policía Local Baquedano'),
(435, NULL, 'Juzgado de Policía Local Chañaral'),
(436, NULL, 'Juzgado de Policía Local Diego de Almagro'),
(437, NULL, '1° Juzgado de Policía Local Copiapó'),
(438, NULL, '2° Juzgado de Policía Local Copiapó'),
(439, NULL, 'Juzgado de Policía Local Caldera'),
(440, NULL, 'Juzgado de Policía Local Vallenar'),
(441, NULL, 'Juzgado de Policía Local La Serena'),
(442, NULL, 'Juzgado de Policía Local Coquimbo'),
(443, NULL, 'Juzgado de Policía Local Andacollo'),
(444, NULL, 'Juzgado de Policía Local Ovalle'),
(445, NULL, 'Juzgado de Policía Local Monte Patria'),
(446, NULL, 'Juzgado de Policía Local Combarbalá'),
(447, NULL, 'Juzgado de Policía Local Illapel'),
(448, NULL, 'Juzgado de Policía Local Salamanca'),
(449, NULL, 'Juzgado de Policía Local Los Vilos'),
(450, NULL, 'Juzgado de Policía Local Vicuña'),
(451, NULL, 'Juzgado de Policía Local Paihuano'),
(452, NULL, 'Juzgado de Policía Local Punitaqui'),
(453, NULL, 'Primer Juzgado de Policía Local de Viña del Mar'),
(454, NULL, 'Segundo Juzgado de Policía Local de Viña del Mar'),
(455, NULL, 'Tercer Juzgado de Policía Local de Viña del Mar'),
(456, NULL, 'Juzgado de Policía Local Quilpué'),
(457, NULL, 'Juzgado de Policía Local Limache'),
(458, NULL, 'Juzgado de Policía Local Olmué'),
(459, NULL, 'Juzgado de Policía Local Quillota'),
(460, NULL, 'Juzgado de Policía Local La Cruz'),
(461, NULL, 'Juzgado de Policía Local Quintero'),
(462, NULL, 'Juzgado de Policía Local Puchuncaví'),
(463, NULL, 'Juzgado de Policía Local Villa Alemana'),
(464, NULL, 'Juzgado de Policía Local La Calera'),
(465, NULL, 'Juzgado de Policía Local Nogales'),
(466, NULL, 'Juzgado de Policía Local Hijuelas'),
(467, NULL, 'Juzgado de Policía Local La Ligua'),
(468, NULL, 'Juzgado de Policía Local Cabildo'),
(469, NULL, 'Juzgado de Policía Local Papudo'),
(470, NULL, 'Juzgado de Policía Local Zapallar'),
(471, NULL, 'Juzgado de Policía Local San Felipe'),
(472, NULL, 'Juzgado de Policía Local Santa María'),
(473, NULL, 'Juzgado de Policía Local Catemu'),
(474, NULL, 'Juzgado de Policía Local Panquehue'),
(475, NULL, 'Juzgado de Policía Local Putaendo'),
(476, NULL, 'Juzgado de Policía Local Los Andes'),
(477, NULL, 'Juzgado de Policía Local Calle Larga'),
(478, NULL, 'Juzgado de Policía Local Rinconada'),
(479, NULL, 'Juzgado de Policía Local San Esteban'),
(480, NULL, 'Juzgado de Policía Local Llay Llay'),
(481, NULL, 'Juzgado de Policía Local de Rancagua'),
(482, NULL, 'Juzgado de Policía Local de Doñihue'),
(483, NULL, 'Juzgado de Policía Local de Graneros'),
(484, NULL, 'Juzgado de Policía Local de San Francisco de Mostazal'),
(485, NULL, 'Juzgado de Policía Local de Codegua'),
(486, NULL, 'Juzgado de Policía Local de Machalí'),
(487, NULL, 'Juzgado de Policía Local de Rengo'),
(488, NULL, 'Juzgado de Policía Local de Requínoa'),
(489, NULL, 'Juzgado de Policía Local de Coinco'),
(490, NULL, 'Juzgado de Policía Local de Quinta de Tilcoco'),
(491, NULL, 'Juzgado de Policía Local de Malloa'),
(492, NULL, 'Juzgado de Policía Local de Olivar'),
(493, NULL, 'Juzgado de Policía Local de Peumo'),
(494, NULL, 'Juzgado de Policía Local de Las Cabras'),
(495, NULL, 'Juzgado de Policía Local de Coltauco'),
(496, NULL, 'Juzgado de Policía Local de San Vicente'),
(497, NULL, 'Juzgado de Policía Local de Pichidegua'),
(498, NULL, 'Juzgado de Policía Local San Fernando'),
(499, NULL, 'Juzgado de Policía Local Chimbarongo'),
(500, NULL, 'Juzgado de Policía Local Nancagua'),
(501, NULL, 'Juzgado de Policía Local Placilla'),
(502, NULL, 'Juzgado de Policía Local Santa Cruz'),
(503, NULL, 'Juzgado de Policía Local Chépica'),
(504, NULL, 'Juzgado de Policía Local Peralillo'),
(505, NULL, 'Juzgado de Policía Local Pumanque'),
(506, NULL, 'Juzgado de Policía Local Palmilla'),
(507, NULL, 'Juzgado de Policía Local Lolol'),
(508, NULL, 'Juzgado de Policía Local Pichilemu'),
(509, NULL, 'Juzgado de Policía Local Marchigue'),
(510, NULL, 'Juzgado de Policía Local La Estrella'),
(511, NULL, 'Juzgado de Policía Local Litueche'),
(512, NULL, 'Juzgado de Policía Local Navidad'),
(513, NULL, 'Juzgado de Policía Local Paredones'),
(514, NULL, '1er Juzgado de Policía Local de Curicó'),
(515, NULL, '2do Juzgado de Policía Local de Curicó'),
(516, NULL, 'Juzgado de Policía Local de Licantén'),
(517, NULL, 'Juzgado de Policía Local de Teno'),
(518, NULL, 'Juzgado de Policía Local de Romeral'),
(519, NULL, 'Juzgado de Policía Local de Molina'),
(520, NULL, 'Juzgado de Policía Local Sagrada Familia'),
(521, NULL, 'Juzgado de Policía Local Linares'),
(522, NULL, 'Juzgado de Policía Local Yerbas Buenas'),
(523, NULL, 'Juzgado de Policía Local Colbún'),
(524, NULL, 'Juzgado de Policía Local Longaví'),
(525, NULL, 'Juzgado de Policía Local Chanco'),
(526, NULL, 'Juzgado de Policía Local Parral'),
(527, NULL, 'Juzgado de Policía Local Cauquenes'),
(528, NULL, 'Juzgado de Policía Local San Javier'),
(529, NULL, 'Juzgado de Policía Local Villa Alegre'),
(530, NULL, 'Juzgado de Policía Local San Clemente'),
(531, NULL, 'Juzgado de Policía Local Constitución'),
(532, NULL, 'Juzgado de Policía Local Empedrado'),
(533, NULL, 'Juzgado de Policía Local Talca'),
(534, NULL, 'Juzgado de Policía Local Maule'),
(535, NULL, 'Juzgado de Policía Local Pelarco'),
(536, NULL, 'Juzgado de Policía Local Pencahue'),
(537, NULL, 'Juzgado de Policía Local San Carlos'),
(538, NULL, 'Juzgado de Policía Local San Fabián de Alico'),
(539, NULL, 'Juzgado de Policía Local San Gregorio'),
(540, NULL, 'Juzgado de Policía Local San Nicolás'),
(541, NULL, 'Juzgado de Policía Local Bulnes'),
(542, NULL, 'Juzgado de Policía Local Quillón'),
(543, NULL, 'Juzgado de Policía Local San Ignacio'),
(544, NULL, 'Juzgado de Policía Local Yungay'),
(545, NULL, 'Juzgado de Policía Local El Carmen'),
(546, NULL, 'Juzgado de Policía Local Pemuco'),
(547, NULL, 'Juzgado de Policía Local Quirihue'),
(548, NULL, 'Juzgado de Policía Local Coelemu'),
(549, NULL, 'Juzgado de Policía Local Ranquil'),
(550, NULL, 'Juzgado de Policía Local Trehuaco'),
(551, NULL, 'Juzgado de Policía Local Ninhue'),
(552, NULL, 'Juzgado de Policía Local Portezuelo'),
(553, NULL, 'Juzgado de Policía Local Cobquecura'),
(554, NULL, 'Juzgado de Policía Local Chillán Viejo'),
(555, NULL, 'Juzgado de Policía Local Pinto'),
(556, NULL, 'Juzgado de Policía Local Coihueco'),
(557, NULL, 'Primer Juzgado de Policía Local Talcahuano'),
(558, NULL, 'Segundo Juzgado de Policía Local Talcahuano'),
(559, NULL, 'Juzgado de Policía Local Tomé'),
(560, NULL, 'Juzgado de Policía Local Penco'),
(561, NULL, 'Juzgado de Policía Local Florida'),
(562, NULL, 'Primer Juzgado de Policía Local Los Ángeles'),
(563, NULL, 'Segundo Juzgado de Policía Local Los Ángeles'),
(564, NULL, 'Juzgado de Policía Local Mulchén'),
(565, NULL, 'Juzgado de Policía Local Quilaco'),
(566, NULL, 'Juzgado de Policía Local Nacimiento'),
(567, NULL, 'Juzgado de Policía Local Negrete'),
(568, NULL, 'Juzgado de Policía Local Santa Bárbara'),
(569, NULL, 'Juzgado de Policía Local Antuco'),
(570, NULL, 'Juzgado de Policía Local Huepil'),
(571, NULL, 'Juzgado de Policía Local Quilleco'),
(572, NULL, 'Juzgado de Policía Local Yumbel'),
(573, NULL, 'Juzgado de Policía Local Laja'),
(574, NULL, 'Juzgado de Policía Local Cabrero'),
(575, NULL, 'Juzgado de Policía Local San Rosendo'),
(576, NULL, 'Juzgado de Policía Local Arauco'),
(577, NULL, 'Juzgado de Policía Local Lebu'),
(578, NULL, 'Juzgado de Policía Local Los Álamos'),
(579, NULL, 'Juzgado de Policía Local Cañete'),
(580, NULL, 'Juzgado de Policía Local Contulmo'),
(581, NULL, 'Juzgado de Policía Local Tirúa'),
(582, NULL, 'Juzgado de Policía Local Curanilahue'),
(583, NULL, 'Juzgado de Policía Local Galvarino'),
(584, NULL, 'Juzgado de Policía Local Lautaro'),
(585, NULL, 'Primer Juzgado de Policía Local Temuco'),
(586, NULL, 'Segundo Juzgado de Policía Local Temuco'),
(587, NULL, 'Tercer Juzgado de Policía Local Temuco'),
(588, NULL, 'Juzgado de Policía Local Cunco'),
(589, NULL, 'Juzgado de Policía Local Vilcún'),
(590, NULL, 'Juzgado de Policía Local Milipeuco'),
(591, NULL, 'Juzgado de Policía Local Nueva Imperial'),
(592, NULL, 'Juzgado de Policía Local de Carahue'),
(593, NULL, 'Juzgado de Policía Local de Teodoro Schmidt'),
(594, NULL, 'Juzgado de Policía Local de Pitrufquén'),
(595, NULL, 'Juzgado de Policía Local de Freire'),
(596, NULL, 'Juzgado de Policía Local de Toltén'),
(597, NULL, 'Juzgado de Policía Local de Gorbea'),
(598, NULL, 'Juzgado de Policía Local de Loncoche'),
(599, NULL, 'Juzgado de Policía Local de Villarrica'),
(600, NULL, 'Juzgado de Policía Local de Pucón'),
(601, NULL, 'Juzgado de Policía Local de Angol'),
(602, NULL, 'Juzgado de Policía Local de Los Sauces'),
(603, NULL, 'Juzgado de Policía Local de Purén'),
(604, NULL, 'Juzgado de Policía Local de Collipulli'),
(605, NULL, 'Juzgado de Policía Local de Renaico'),
(606, NULL, 'Juzgado de Policía Local de Traiguén'),
(607, NULL, 'Juzgado de Policía Local de Lumaco'),
(608, NULL, 'Juzgado de Policía Local de Victoria'),
(609, NULL, 'Juzgado de Policía Local de Curacautín'),
(610, NULL, 'Juzgado de Policía Local de Lonquimay'),
(611, NULL, 'Juzgado de Policía Local de Padre las Casas'),
(612, NULL, 'Primer Juzgado de Policía Local de Valdivia'),
(613, NULL, 'Segundo Juzgado de Policía Local de Valdivia'),
(614, NULL, 'Primer Juzgado de Policía Local Osorno'),
(615, NULL, 'Segundo Juzgado de Policía Local Osorno'),
(616, NULL, 'Juzgado de Policía Local Río Negro'),
(617, NULL, 'Juzgado de Policía Local Purranque'),
(618, NULL, 'Juzgado de Policía Local Puerto Octay'),
(619, NULL, 'Juzgado de Policía Local San Pablo'),
(620, NULL, 'Juzgado de Policía Local Puyehue'),
(621, NULL, 'Juzgado de Policía Local San Juan de la Costa'),
(622, NULL, 'Juzgado de Policía Local Puerto Varas'),
(623, NULL, 'Juzgado de Policía Local Llanquihue'),
(624, NULL, 'Juzgado de Policía Local Frutillar'),
(625, NULL, 'Juzgado de Policía Local de Fresia'),
(626, NULL, 'Primer Juzgado de Policía Local de Puerto Montt'),
(627, NULL, 'Segundo Juzgado de Policía Local de Puerto Montt'),
(628, NULL, 'Tercer Juzgado de Policía Local de Puerto Montt'),
(629, NULL, 'Juzgado de Policía Local de Maullín'),
(630, NULL, 'Juzgado de Policía Local de Los Muermos'),
(631, NULL, 'Juzgado de Policía Local de Calbuco'),
(632, NULL, 'Juzgado de Policía Local de Hualaihue'),
(633, NULL, 'Juzgado de Policía Local de Chaitén, Futaleufú y Palena'),
(634, NULL, 'Juzgado de Policía Local Coyhaique'),
(635, NULL, 'Juzgado de Policía Local Puerto Aysén'),
(636, NULL, 'Juzgado de Policía Local Puerto Cisnes'),
(637, NULL, 'Juzgado de Policía Local Melinka'),
(638, NULL, 'Juzgado de Policía Local Lago Verde'),
(639, NULL, 'Juzgado de Policía Local Chile Chico'),
(640, NULL, 'Juzgado de Policía Local Puerto Ingeniero Ibáñez'),
(641, NULL, 'Primer Juzgado de Policía Local de Punta Arenas'),
(642, NULL, 'Segundo Juzgado de Policía Local de Punta Arenas'),
(643, NULL, 'Juzgado de Policía Local Navarino'),
(644, NULL, 'Juzgado de Policía Local de Puerto Natales'),
(645, NULL, 'Juzgado de Policía Local Porvenir'),
(646, NULL, 'Juzgado de Policía Local Buin'),
(647, NULL, 'Juzgado de Policía Local Colina'),
(648, NULL, 'Juzgado de Policía Local Conchalí'),
(649, NULL, 'Juzgado de Policía Local Curacaví'),
(650, NULL, 'Primer Juzgado de Policía Local de Maipú'),
(651, NULL, 'Segundo Juzgado de Policía Local de Maipú'),
(652, NULL, 'Juzgado de Policía Local El Bosque'),
(653, NULL, 'Juzgado de Policía Local Estación Central'),
(654, NULL, 'Juzgado de Policía Local Huechuraba'),
(655, NULL, 'Juzgado de Policía Local Independencia'),
(656, NULL, 'Juzgado de Policía Local La Cisterna'),
(657, NULL, 'Juzgado de Policía Local La Granja'),
(658, NULL, 'Juzgado de Policía Local La Pintana'),
(659, NULL, 'Juzgado de Policía Local La Reina'),
(660, NULL, 'Juzgado de Policía Local Lo Barnechea'),
(661, NULL, 'Juzgado de Policía Local Lo Espejo'),
(662, NULL, 'Juzgado de Policía Local Lo Prado'),
(663, NULL, 'Juzgado de Policía Local Macul'),
(664, NULL, 'Juzgado de Policía Local Paine'),
(665, NULL, 'Juzgado de Policía Local Pedro Aguirre Cerda'),
(666, NULL, 'Juzgado de Policía Local Peñalolén'),
(667, NULL, 'Juzgado de Policía Local Pirque'),
(668, NULL, 'Juzgado de policía Local Pudahuel'),
(669, NULL, 'Juzgado de Policía Local Puente Alto'),
(670, NULL, 'Juzgado de Policía Local Quilicura'),
(671, NULL, 'Juzgado de Policía Local Quinta Normal'),
(672, NULL, 'Juzgado de Policía Local Recoleta'),
(673, NULL, 'Juzgado de Policía Local Renca'),
(674, NULL, 'Primer Juzgado de Policía Local San Bernardo'),
(675, NULL, 'Segundo Juzgado de Policía Local San Bernardo'),
(676, NULL, 'Juzgado de Policía Local San Joaquín'),
(677, NULL, 'Juzgado de Policía Local San José de Maipo'),
(678, NULL, 'Juzgado de Policía Local San Miguel'),
(679, NULL, 'Juzgado de Policía Local San Ramón'),
(680, NULL, 'Juzgado de Policía Local Santiago'),
(681, NULL, 'Primer Juzgado de Policía Local Vitacura'),
(682, NULL, 'Segundo Juzgado de Policía Local Vitacura'),
(683, NULL, 'Primer Juzgado de Policía Local La Florida'),
(684, NULL, 'Primer Juzgado de Policía Local Las Condes'),
(685, NULL, 'Primer Juzgado de Policía Local Ñuñoa'),
(686, NULL, 'Primer Juzgado de Policía Local Providencia'),
(687, NULL, 'Segundo Juzgado de Policía Local La Florida'),
(688, NULL, 'Segundo Juzgado de Policía Local Las Condes'),
(689, NULL, 'Segundo Juzgado de Policía Local Ñuñoa'),
(690, NULL, 'Segundo Juzgado de Policía Local Providencia'),
(691, NULL, 'Primer Juzgado de Policía Local Santiago'),
(692, NULL, 'Segundo Juzgado de Policía Local Santiago'),
(693, NULL, 'Tercer Juzgado de Policía Local Santiago'),
(694, NULL, 'Cuarto Juzgado de Policía Local Santiago'),
(695, NULL, 'Quinto Juzgado de Policía Local Santiago'),
(696, NULL, 'Juzgado de garantía de Arica'),
(697, NULL, 'Juzgado de garantía de Iquique'),
(698, NULL, 'Juzgado de garantía de Tocopilla'),
(699, NULL, 'Juzgado de garantía de Calama'),
(700, NULL, 'Juzgado de garantía de Antofagasta'),
(701, NULL, 'Juzgado de garantía de Diego de Almagro'),
(702, NULL, 'Juzgado de garantía de Copiapó'),
(703, NULL, 'Juzgado de garantía de Vallenar'),
(704, NULL, 'Juzgado de garantía de La Serena'),
(705, NULL, 'Juzgado de garantía de Vicuña'),
(706, NULL, 'Juzgado de garantía de Coquimbo'),
(707, NULL, 'Juzgado de garantía de Ovalle'),
(708, NULL, 'Juzgado de garantía de Illapel'),
(709, NULL, 'Juzgado de garantía de La Ligua'),
(710, NULL, 'Juzgado de garantía de Calera'),
(711, NULL, 'Juzgado de garantía de Quillota'),
(712, NULL, 'Juzgado de garantía de San Felipe'),
(713, NULL, 'Juzgado de garantía de Los Andes'),
(714, NULL, 'Juzgado de garantía de Limache'),
(715, NULL, 'Juzgado de garantía de Viña del Mar'),
(716, NULL, 'Juzgado de garantía de Valparaíso'),
(717, NULL, 'Juzgado de garantía de Quilpué'),
(718, NULL, 'Juzgado de garantía de Villa Alemana'),
(719, NULL, 'Juzgado de garantía de Casablanca'),
(720, NULL, 'Juzgado de garantía de San Antonio'),
(721, NULL, 'Juzgado de garantía de Colina'),
(722, NULL, 'Juzgado de garantía de Santiago 15º Santiago'),
(723, NULL, 'Juzgado de garantía de Santiago 14º Santiago'),
(724, NULL, 'Juzgado de garantía de Santiago 13º Santiago'),
(725, NULL, 'Juzgado de garantía de Santiago 12º Santiago'),
(726, NULL, 'Juzgado de garantía de Santiago 11º Santiago'),
(727, NULL, 'Juzgado de garantía de Santiago 10º Santiago'),
(728, NULL, 'Juzgado de garantía de Santiago 9º Santiago'),
(729, NULL, 'Juzgado de garantía de Santiago 8º Santiago'),
(730, NULL, 'Juzgado de garantía de Santiago 7º Santiago'),
(731, NULL, 'Juzgado de garantía de Santiago 6º Santiago'),
(732, NULL, 'Juzgado de garantía de Santiago 5º Santiago'),
(733, NULL, 'Juzgado de garantía de Santiago 4º Santiago'),
(734, NULL, 'Juzgado de garantía de Santiago 3º Santiago'),
(735, NULL, 'Juzgado de garantía de Santiago 2º Santiago'),
(736, NULL, 'Juzgado de garantía de Santiago 1º Santiago'),
(737, NULL, 'Juzgado de garantía de Puente Alto'),
(738, NULL, 'Juzgado de garantía de San Bernardo'),
(739, NULL, 'Juzgado de garantía de Melipilla'),
(740, NULL, 'Juzgado de garantía de Talagante'),
(741, NULL, 'Juzgado de garantía de Curacaví'),
(742, NULL, 'Juzgado de garantía de Graneros'),
(743, NULL, 'Juzgado de garantía de Rancagua'),
(744, NULL, 'Juzgado de garantía de San Vicente'),
(745, NULL, 'Juzgado de garantía de Rengo'),
(746, NULL, 'Juzgado de garantía de San Fernando'),
(747, NULL, 'Juzgado de garantía de Santa Cruz'),
(748, NULL, 'Juzgado de garantía de Curicó'),
(749, NULL, 'Juzgado de garantía de Molina'),
(750, NULL, 'Juzgado de garantía de Constitución'),
(751, NULL, 'Juzgado de garantía de Talca'),
(752, NULL, 'Juzgado de garantía de San Javier'),
(753, NULL, 'Juzgado de garantía de Cauquenes'),
(754, NULL, 'Juzgado de garantía de Linares'),
(755, NULL, 'Juzgado de garantía de Parral'),
(756, NULL, 'Juzgado de garantía de San Carlos'),
(757, NULL, 'Juzgado de garantía de Chillán'),
(758, NULL, 'Juzgado de garantía de Yungay'),
(759, NULL, 'Juzgado de garantía de Tomé'),
(760, NULL, 'Juzgado de garantía de Talcahuano'),
(761, NULL, 'Juzgado de garantía de Concepción'),
(762, NULL, 'Juzgado de garantía de San Pedro de la Paz'),
(763, NULL, 'Juzgado de garantía de Chiguayante'),
(764, NULL, 'Juzgado de garantía de Coronel'),
(765, NULL, 'Juzgado de garantía de Los Ángeles'),
(766, NULL, 'Juzgado de garantía de Arauco'),
(767, NULL, 'Juzgado de garantía de Cañete'),
(768, NULL, 'Juzgado de garantía de Angol'),
(769, NULL, 'Juzgado de garantía de Victoria'),
(770, NULL, 'Juzgado de garantía de Nueva Imperial'),
(771, NULL, 'Juzgado de garantía de Temuco'),
(772, NULL, 'Juzgado de garantía de Lautaro'),
(773, NULL, 'Juzgado de garantía de Pitrufquén'),
(774, NULL, 'Juzgado de garantía de Villarrica'),
(775, NULL, 'Juzgado de garantía de San José de la Mariquina'),
(776, NULL, 'Juzgado de garantía de Valdivia'),
(777, NULL, 'Juzgado de garantía de Los Lagos'),
(778, NULL, 'Juzgado de garantía de Osorno'),
(779, NULL, 'Juzgado de garantía de Río Negro'),
(780, NULL, 'Juzgado de garantía de Puerto Varas'),
(781, NULL, 'Juzgado de garantía de Puerto Montt'),
(782, NULL, 'Juzgado de garantía de Ancud'),
(783, NULL, 'Juzgado de garantía de Castro'),
(784, NULL, 'Juzgado de garantía de Coyhaique'),
(785, NULL, 'Juzgado de garantía de Punta Arenas'),
(786, NULL, 'Tribunal de juicio oral en lo penal de IQUIQUE'),
(787, NULL, 'Tribunal de juicio oral en lo penal de CALAMA'),
(788, NULL, 'Tribunal de juicio oral en lo penal de ANTOFAGASTA'),
(789, NULL, 'Tribunal de juicio oral en lo penal de COPIAPO'),
(790, NULL, 'Tribunal de juicio oral en lo penal de LA SERENA'),
(791, NULL, 'Tribunal de juicio oral en lo penal de OVALLE'),
(792, NULL, 'Tribunal de juicio oral en lo penal de SAN FELIPE'),
(793, NULL, 'Tribunal de juicio oral en lo penal de LOS ANDES'),
(794, NULL, 'Tribunal de juicio oral en lo penal de Viña del Mar'),
(795, NULL, 'Tribunal de juicio oral en lo penal de QUILLOTA'),
(796, NULL, 'Tribunal de juicio oral en lo penal de VALPARAISO'),
(797, NULL, 'Tribunal de juicio oral en lo penal de SAN ANTONIO'),
(798, NULL, 'Tribunal de juicio oral en lo penal de RANCAGUA'),
(799, NULL, 'Tribunal de juicio oral en lo penal de SAN FERNANDO'),
(800, NULL, 'Tribunal de juicio oral en lo penal de SANTA CRUZ'),
(801, NULL, 'Tribunal de juicio oral en lo penal de CURICO'),
(802, NULL, 'Tribunal de juicio oral en lo penal de TALCA'),
(803, NULL, 'Tribunal de juicio oral en lo penal de CAUQUENES'),
(804, NULL, 'Tribunal de juicio oral en lo penal de CONCEPCION'),
(805, NULL, 'Tribunal de juicio oral en lo penal de LOS ANGELES'),
(806, NULL, 'Tribunal de juicio oral en lo penal de ANGOL'),
(807, NULL, 'Tribunal de juicio oral en lo penal de TEMUCO'),
(808, NULL, 'Tribunal de juicio oral en lo penal de VILLARRRICA'),
(809, NULL, 'Tribunal de juicio oral en lo penal de OSORNO'),
(810, NULL, 'Tribunal de juicio oral en lo penal de CASTRO'),
(811, NULL, 'Tribunal de juicio oral en lo penal de COIHAIQUE'),
(812, NULL, 'Tribunal de juicio oral en lo penal de PUNTA ARENAS'),
(813, NULL, 'Tribunal de juicio oral en lo penal de VALDIVIA'),
(814, NULL, 'Tribunal de juicio oral en lo penal de ARICA'),
(815, NULL, 'Tribunal de juicio oral en lo penal de COLINA'),
(816, NULL, 'Tribunal de juicio oral en lo penal de PUENTE ALTO'),
(817, NULL, 'Tribunal de juicio oral en lo penal de SAN BERNARDO'),
(818, NULL, 'Tribunal de juicio oral en lo penal de MELIPILLA'),
(819, NULL, 'Tribunal de juicio oral en lo penal de TALAGANTE'),
(820, NULL, 'Tribunal de juicio oral en lo penal de Primer Tribunal de Juicio Oral en lo Penal de Santiago'),
(821, NULL, 'Tribunal de juicio oral en lo penal de Segundo Tribunal de Juicio Oral en lo Penal de Santiago'),
(822, NULL, 'Tribunal de juicio oral en lo penal de Tercer Tribunal de Juicio Oral en lo Penal de Santiago'),
(823, NULL, 'Tribunal de juicio oral en lo penal de Cuarto Tribunal de Juicio Oral en lo Penal de Santiago'),
(824, NULL, 'Tribunal de juicio oral en lo penal de Quinto Tribunal de Juicio Oral en lo Penal de Santiago'),
(825, NULL, 'Tribunal de juicio oral en lo penal de Sexto Tribunal de Juicio Oral en lo Penal de Santiago'),
(826, NULL, 'Tribunal de juicio oral en lo penal de Septimo Tribunal de Juicio Oral en lo Penal de Santiago'),
(827, NULL, 'Tribunal de juicio oral en lo penal de Chilan');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `juzgado_cuenta`
--

CREATE TABLE IF NOT EXISTS `juzgado_cuenta` (
  `id` int(11) NOT NULL,
  `cuenta_id` int(11) NOT NULL,
  `juzgado_id` int(11) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=1798 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `juzgado_cuenta`
--

INSERT INTO `juzgado_cuenta` (`id`, `cuenta_id`, `juzgado_id`) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(4, 1, 4),
(5, 1, 5),
(6, 1, 6),
(7, 1, 7),
(8, 1, 8),
(9, 1, 9),
(10, 1, 10),
(11, 1, 11),
(12, 1, 12),
(13, 1, 13),
(14, 1, 14),
(15, 1, 15),
(16, 1, 16),
(17, 1, 17),
(18, 1, 18),
(19, 1, 19),
(20, 1, 20),
(21, 1, 21),
(22, 1, 22),
(23, 1, 23),
(24, 1, 24),
(25, 1, 25),
(26, 1, 26),
(27, 1, 27),
(28, 1, 28),
(29, 1, 29),
(30, 1, 30),
(31, 1, 31),
(32, 1, 32),
(33, 1, 33),
(34, 1, 34),
(35, 1, 35),
(36, 1, 36),
(37, 1, 37),
(38, 1, 38),
(39, 1, 39),
(40, 1, 40),
(41, 1, 41),
(42, 1, 42),
(43, 1, 43),
(44, 1, 44),
(45, 1, 45),
(46, 1, 46),
(47, 1, 47),
(48, 1, 48),
(49, 1, 49),
(50, 1, 50),
(51, 1, 51),
(52, 1, 52),
(53, 1, 53),
(54, 1, 54),
(55, 1, 55),
(56, 1, 56),
(57, 1, 57),
(58, 1, 58),
(59, 1, 59),
(60, 1, 60),
(61, 1, 61),
(62, 1, 62),
(63, 1, 63),
(64, 1, 64),
(65, 1, 65),
(66, 1, 66),
(67, 1, 67),
(68, 1, 68),
(69, 1, 69),
(70, 1, 70),
(71, 1, 71),
(72, 1, 72),
(73, 1, 73),
(74, 1, 74),
(75, 1, 75),
(76, 1, 76),
(77, 1, 77),
(78, 1, 78),
(79, 1, 79),
(80, 1, 80),
(81, 1, 81),
(82, 1, 82),
(83, 1, 83),
(84, 1, 84),
(85, 1, 85),
(86, 1, 86),
(87, 1, 87),
(88, 1, 88),
(89, 1, 89),
(90, 1, 90),
(91, 1, 91),
(92, 1, 92),
(93, 1, 93),
(94, 1, 94),
(95, 1, 95),
(96, 1, 96),
(97, 1, 97),
(98, 1, 98),
(99, 1, 99),
(100, 1, 100),
(101, 1, 101),
(102, 1, 102),
(103, 1, 103),
(104, 1, 104),
(105, 1, 105),
(106, 1, 106),
(107, 1, 107),
(108, 1, 108),
(109, 1, 109),
(110, 1, 110),
(111, 1, 111),
(112, 1, 112),
(113, 1, 113),
(114, 1, 114),
(115, 1, 115),
(116, 1, 116),
(117, 1, 117),
(118, 1, 118),
(119, 1, 119),
(120, 1, 120),
(121, 1, 121),
(122, 1, 122),
(123, 1, 123),
(124, 1, 124),
(125, 1, 125),
(126, 1, 126),
(127, 1, 127),
(128, 1, 128),
(129, 1, 129),
(130, 1, 130),
(131, 1, 131),
(132, 1, 132),
(133, 1, 133),
(134, 1, 134),
(135, 1, 135),
(136, 1, 136),
(137, 1, 137),
(138, 1, 138),
(139, 1, 139),
(140, 1, 140),
(141, 1, 141),
(142, 1, 142),
(143, 1, 143),
(144, 1, 144),
(145, 1, 145),
(146, 1, 146),
(147, 1, 147),
(148, 1, 148),
(149, 1, 149),
(150, 1, 150),
(151, 1, 151),
(152, 1, 152),
(153, 1, 153),
(154, 1, 154),
(155, 1, 155),
(156, 1, 156),
(157, 1, 157),
(158, 1, 158),
(159, 1, 159),
(160, 1, 160),
(161, 1, 161),
(162, 1, 162),
(163, 1, 163),
(164, 1, 164),
(165, 1, 165),
(166, 1, 166),
(167, 1, 167),
(168, 1, 168),
(169, 1, 169),
(170, 1, 170),
(171, 1, 171),
(172, 1, 172),
(173, 1, 173),
(174, 1, 174),
(175, 1, 175),
(176, 1, 176),
(177, 1, 177),
(178, 1, 178),
(179, 1, 179),
(180, 1, 180),
(181, 1, 181),
(182, 1, 182),
(183, 1, 183),
(184, 1, 184),
(185, 1, 185),
(186, 1, 186),
(187, 1, 187),
(188, 1, 188),
(189, 1, 189),
(190, 1, 190),
(191, 1, 191),
(192, 1, 192),
(193, 1, 193),
(194, 1, 194),
(195, 1, 195),
(196, 1, 196),
(197, 1, 197),
(198, 1, 198),
(199, 1, 199),
(200, 1, 200),
(201, 1, 201),
(202, 1, 202),
(203, 1, 203),
(204, 1, 204),
(205, 1, 205),
(206, 1, 206),
(207, 1, 207),
(208, 1, 208),
(209, 1, 209),
(210, 1, 210),
(211, 1, 211),
(212, 1, 212),
(213, 1, 213),
(214, 1, 214),
(215, 1, 215),
(216, 1, 216),
(217, 1, 217),
(218, 1, 218),
(219, 1, 219),
(220, 1, 220),
(221, 1, 221),
(222, 1, 222),
(223, 1, 223),
(224, 1, 224),
(225, 1, 225),
(226, 1, 226),
(227, 1, 227),
(228, 1, 228),
(229, 1, 229),
(1200, 7, 230),
(1201, 7, 231),
(1202, 7, 232),
(1203, 7, 233),
(1204, 7, 234),
(1205, 7, 235),
(1206, 7, 236),
(1207, 7, 237),
(1208, 7, 238),
(1209, 7, 239),
(1210, 7, 240),
(1211, 7, 241),
(1212, 7, 242),
(1213, 7, 243),
(1214, 7, 244),
(1215, 7, 245),
(1216, 7, 246),
(1217, 7, 247),
(1218, 7, 248),
(1219, 7, 249),
(1220, 7, 250),
(1221, 7, 251),
(1222, 7, 252),
(1223, 7, 253),
(1224, 7, 254),
(1225, 7, 255),
(1226, 7, 256),
(1227, 7, 257),
(1228, 7, 258),
(1229, 7, 259),
(1230, 7, 260),
(1231, 7, 261),
(1232, 7, 262),
(1233, 7, 263),
(1234, 7, 264),
(1235, 7, 265),
(1236, 7, 266),
(1237, 7, 267),
(1238, 7, 268),
(1239, 7, 269),
(1240, 7, 270),
(1241, 7, 271),
(1242, 7, 272),
(1243, 7, 273),
(1244, 7, 274),
(1245, 7, 275),
(1246, 7, 276),
(1247, 7, 277),
(1248, 7, 278),
(1249, 7, 279),
(1250, 7, 280),
(1251, 7, 281),
(1252, 7, 282),
(1253, 7, 283),
(1255, 2, 285),
(1256, 2, 286),
(1257, 2, 287),
(1258, 2, 288),
(1259, 2, 289),
(1260, 2, 290),
(1261, 2, 291),
(1262, 2, 292),
(1263, 2, 293),
(1264, 2, 294),
(1265, 2, 295),
(1266, 2, 296),
(1267, 2, 297),
(1268, 2, 298),
(1269, 2, 299),
(1270, 2, 300),
(1271, 2, 301),
(1272, 2, 302),
(1273, 2, 303),
(1274, 2, 304),
(1275, 2, 305),
(1276, 2, 306),
(1277, 2, 307),
(1278, 2, 308),
(1279, 2, 309),
(1280, 2, 310),
(1281, 2, 311),
(1282, 2, 312),
(1283, 2, 313),
(1284, 2, 314),
(1285, 2, 315),
(1286, 2, 316),
(1287, 2, 317),
(1288, 2, 318),
(1289, 2, 319),
(1290, 2, 320),
(1291, 2, 321),
(1292, 2, 322),
(1293, 2, 323),
(1294, 2, 324),
(1295, 2, 325),
(1296, 2, 326),
(1297, 2, 327),
(1298, 2, 328),
(1299, 2, 329),
(1300, 2, 330),
(1301, 2, 331),
(1302, 2, 332),
(1303, 2, 333),
(1304, 2, 334),
(1305, 2, 335),
(1306, 2, 336),
(1307, 2, 337),
(1308, 2, 338),
(1309, 2, 339),
(1310, 2, 340),
(1311, 2, 341),
(1312, 2, 342),
(1313, 2, 343),
(1314, 2, 344),
(1315, 2, 345),
(1316, 2, 346),
(1317, 2, 347),
(1318, 2, 348),
(1319, 2, 349),
(1320, 2, 350),
(1321, 2, 351),
(1322, 2, 352),
(1323, 2, 353),
(1324, 2, 354),
(1325, 2, 355),
(1326, 2, 356),
(1327, 2, 357),
(1328, 2, 358),
(1329, 2, 359),
(1330, 2, 360),
(1331, 2, 361),
(1332, 2, 362),
(1333, 2, 363),
(1334, 2, 364),
(1335, 2, 365),
(1336, 2, 366),
(1337, 2, 367),
(1338, 2, 368),
(1339, 2, 369),
(1340, 2, 370),
(1341, 2, 371),
(1342, 2, 372),
(1343, 2, 373),
(1344, 2, 374),
(1345, 2, 375),
(1346, 2, 376),
(1347, 2, 377),
(1348, 2, 378),
(1349, 2, 379),
(1350, 2, 380),
(1351, 2, 381),
(1352, 2, 382),
(1353, 2, 383),
(1354, 2, 384),
(1355, 2, 385),
(1356, 2, 386),
(1357, 2, 387),
(1358, 2, 388),
(1359, 2, 389),
(1360, 2, 390),
(1361, 2, 391),
(1362, 2, 392),
(1363, 2, 393),
(1364, 2, 394),
(1365, 2, 395),
(1366, 2, 396),
(1367, 2, 397),
(1368, 2, 398),
(1369, 2, 399),
(1370, 2, 400),
(1371, 2, 401),
(1372, 2, 402),
(1373, 2, 403),
(1374, 2, 404),
(1375, 2, 405),
(1376, 2, 406),
(1377, 2, 407),
(1378, 2, 408),
(1379, 2, 409),
(1380, 2, 410),
(1381, 2, 411),
(1382, 2, 412),
(1383, 2, 413),
(1384, 2, 414),
(1385, 2, 415),
(1386, 3, 416),
(1387, 3, 417),
(1388, 3, 418),
(1389, 3, 419),
(1390, 3, 420),
(1391, 3, 421),
(1392, 3, 422),
(1393, 3, 423),
(1394, 3, 424),
(1395, 3, 425),
(1396, 3, 426),
(1397, 3, 427),
(1398, 3, 428),
(1399, 3, 429),
(1400, 3, 430),
(1401, 3, 431),
(1402, 3, 432),
(1403, 3, 433),
(1404, 3, 434),
(1405, 3, 435),
(1406, 3, 436),
(1407, 3, 437),
(1408, 3, 438),
(1409, 3, 439),
(1410, 3, 440),
(1411, 3, 441),
(1412, 3, 442),
(1413, 3, 443),
(1414, 3, 444),
(1415, 3, 445),
(1416, 3, 446),
(1417, 3, 447),
(1418, 3, 448),
(1419, 3, 449),
(1420, 3, 450),
(1421, 3, 451),
(1422, 3, 452),
(1423, 3, 453),
(1424, 3, 454),
(1425, 3, 455),
(1426, 3, 456),
(1427, 3, 457),
(1428, 3, 458),
(1429, 3, 459),
(1430, 3, 460),
(1431, 3, 461),
(1432, 3, 462),
(1433, 3, 463),
(1434, 3, 464),
(1435, 3, 465),
(1436, 3, 466),
(1437, 3, 467),
(1438, 3, 468),
(1439, 3, 469),
(1440, 3, 470),
(1441, 3, 471),
(1442, 3, 472),
(1443, 3, 473),
(1444, 3, 474),
(1445, 3, 475),
(1446, 3, 476),
(1447, 3, 477),
(1448, 3, 478),
(1449, 3, 479),
(1450, 3, 480),
(1451, 3, 481),
(1452, 3, 482),
(1453, 3, 483),
(1454, 3, 484),
(1455, 3, 485),
(1456, 3, 486),
(1457, 3, 487),
(1458, 3, 488),
(1459, 3, 489),
(1460, 3, 490),
(1461, 3, 491),
(1462, 3, 492),
(1463, 3, 493),
(1464, 3, 494),
(1465, 3, 495),
(1466, 3, 496),
(1467, 3, 497),
(1468, 3, 498),
(1469, 3, 499),
(1470, 3, 500),
(1471, 3, 501),
(1472, 3, 502),
(1473, 3, 503),
(1474, 3, 504),
(1475, 3, 505),
(1476, 3, 506),
(1477, 3, 507),
(1478, 3, 508),
(1479, 3, 509),
(1480, 3, 510),
(1481, 3, 511),
(1482, 3, 512),
(1483, 3, 513),
(1484, 3, 514),
(1485, 3, 515),
(1486, 3, 516),
(1487, 3, 517),
(1488, 3, 518),
(1489, 3, 519),
(1490, 3, 520),
(1491, 3, 521),
(1492, 3, 522),
(1493, 3, 523),
(1494, 3, 524),
(1495, 3, 525),
(1496, 3, 526),
(1497, 3, 527),
(1498, 3, 528),
(1499, 3, 529),
(1500, 3, 530),
(1501, 3, 531),
(1502, 3, 532),
(1503, 3, 533),
(1504, 3, 534),
(1505, 3, 535),
(1506, 3, 536),
(1507, 3, 537),
(1508, 3, 538),
(1509, 3, 539),
(1510, 3, 540),
(1511, 3, 541),
(1512, 3, 542),
(1513, 3, 543),
(1514, 3, 544),
(1515, 3, 545),
(1516, 3, 546),
(1517, 3, 547),
(1518, 3, 548),
(1519, 3, 549),
(1520, 3, 550),
(1521, 3, 551),
(1522, 3, 552),
(1523, 3, 553),
(1524, 3, 554),
(1525, 3, 555),
(1526, 3, 556),
(1527, 3, 557),
(1528, 3, 558),
(1529, 3, 559),
(1530, 3, 560),
(1531, 3, 561),
(1532, 3, 562),
(1533, 3, 563),
(1534, 3, 564),
(1535, 3, 565),
(1536, 3, 566),
(1537, 3, 567),
(1538, 3, 568),
(1539, 3, 569),
(1540, 3, 570),
(1541, 3, 571),
(1542, 3, 572),
(1543, 3, 573),
(1544, 3, 574),
(1545, 3, 575),
(1546, 3, 576),
(1547, 3, 577),
(1548, 3, 578),
(1549, 3, 579),
(1550, 3, 580),
(1551, 3, 581),
(1552, 3, 582),
(1553, 3, 583),
(1554, 3, 584),
(1555, 3, 585),
(1556, 3, 586),
(1557, 3, 587),
(1558, 3, 588),
(1559, 3, 589),
(1560, 3, 590),
(1561, 3, 591),
(1562, 3, 592),
(1563, 3, 593),
(1564, 3, 594),
(1565, 3, 595),
(1566, 3, 596),
(1567, 3, 597),
(1568, 3, 598),
(1569, 3, 599),
(1570, 3, 600),
(1571, 3, 601),
(1572, 3, 602),
(1573, 3, 603),
(1574, 3, 604),
(1575, 3, 605),
(1576, 3, 606),
(1577, 3, 607),
(1578, 3, 608),
(1579, 3, 609),
(1580, 3, 610),
(1581, 3, 611),
(1582, 3, 612),
(1583, 3, 613),
(1584, 3, 614),
(1585, 3, 615),
(1586, 3, 616),
(1587, 3, 617),
(1588, 3, 618),
(1589, 3, 619),
(1590, 3, 620),
(1591, 3, 621),
(1592, 3, 622),
(1593, 3, 623),
(1594, 3, 624),
(1595, 3, 625),
(1596, 3, 626),
(1597, 3, 627),
(1598, 3, 628),
(1599, 3, 629),
(1600, 3, 630),
(1601, 3, 631),
(1602, 3, 632),
(1603, 3, 633),
(1604, 3, 634),
(1605, 3, 635),
(1606, 3, 636),
(1607, 3, 637),
(1608, 3, 638),
(1609, 3, 639),
(1610, 3, 640),
(1611, 3, 641),
(1612, 3, 642),
(1613, 3, 643),
(1614, 3, 644),
(1615, 3, 645),
(1616, 3, 646),
(1617, 3, 647),
(1618, 3, 648),
(1619, 3, 649),
(1620, 3, 650),
(1621, 3, 651),
(1622, 3, 652),
(1623, 3, 653),
(1624, 3, 654),
(1625, 3, 655),
(1626, 3, 656),
(1627, 3, 657),
(1628, 3, 658),
(1629, 3, 659),
(1630, 3, 660),
(1631, 3, 661),
(1632, 3, 662),
(1633, 3, 663),
(1634, 3, 664),
(1635, 3, 665),
(1636, 3, 666),
(1637, 3, 667),
(1638, 3, 668),
(1639, 3, 669),
(1640, 3, 670),
(1641, 3, 671),
(1642, 3, 672),
(1643, 3, 673),
(1644, 3, 674),
(1645, 3, 675),
(1646, 3, 676),
(1647, 3, 677),
(1648, 3, 678),
(1649, 3, 679),
(1650, 3, 680),
(1651, 3, 681),
(1652, 3, 682),
(1653, 3, 683),
(1654, 3, 684),
(1655, 3, 685),
(1656, 3, 686),
(1657, 3, 687),
(1658, 3, 688),
(1659, 3, 689),
(1660, 3, 690),
(1661, 3, 691),
(1662, 3, 692),
(1663, 3, 693),
(1664, 3, 694),
(1665, 3, 695),
(1666, 4, 696),
(1667, 4, 697),
(1668, 4, 698),
(1669, 4, 699),
(1670, 4, 700),
(1671, 4, 701),
(1672, 4, 702),
(1673, 4, 703),
(1674, 4, 704),
(1675, 4, 705),
(1676, 4, 706),
(1677, 4, 707),
(1678, 4, 708),
(1679, 4, 709),
(1680, 4, 710),
(1681, 4, 711),
(1682, 4, 712),
(1683, 4, 713),
(1684, 4, 714),
(1685, 4, 715),
(1686, 4, 716),
(1687, 4, 717),
(1688, 4, 718),
(1689, 4, 719),
(1690, 4, 720),
(1691, 4, 721),
(1692, 4, 722),
(1693, 4, 723),
(1694, 4, 724),
(1695, 4, 725),
(1696, 4, 726),
(1697, 4, 727),
(1698, 4, 728),
(1699, 4, 729),
(1700, 4, 730),
(1701, 4, 731),
(1702, 4, 732),
(1703, 4, 733),
(1704, 4, 734),
(1705, 4, 735),
(1706, 4, 736),
(1707, 4, 737),
(1708, 4, 738),
(1709, 4, 739),
(1710, 4, 740),
(1711, 4, 741),
(1712, 4, 742),
(1713, 4, 743),
(1714, 4, 744),
(1715, 4, 745),
(1716, 4, 746),
(1717, 4, 747),
(1718, 4, 748),
(1719, 4, 749),
(1720, 4, 750),
(1721, 4, 751),
(1722, 4, 752),
(1723, 4, 753),
(1724, 4, 754),
(1725, 4, 755),
(1726, 4, 756),
(1727, 4, 757),
(1728, 4, 758),
(1729, 4, 759),
(1730, 4, 760),
(1731, 4, 761),
(1732, 4, 762),
(1733, 4, 763),
(1734, 4, 764),
(1735, 4, 765),
(1736, 4, 766),
(1737, 4, 767),
(1738, 4, 768),
(1739, 4, 769),
(1740, 4, 770),
(1741, 4, 771),
(1742, 4, 772),
(1743, 4, 773),
(1744, 4, 774),
(1745, 4, 775),
(1746, 4, 776),
(1747, 4, 777),
(1748, 4, 778),
(1749, 4, 779),
(1750, 4, 780),
(1751, 4, 781),
(1752, 4, 782),
(1753, 4, 783),
(1754, 4, 784),
(1755, 4, 785),
(1756, 4, 786),
(1757, 4, 787),
(1758, 4, 788),
(1759, 4, 789),
(1760, 4, 790),
(1761, 4, 791),
(1762, 4, 792),
(1763, 4, 793),
(1764, 4, 794),
(1765, 4, 795),
(1766, 4, 796),
(1767, 4, 797),
(1768, 4, 798),
(1769, 4, 799),
(1770, 4, 800),
(1771, 4, 801),
(1772, 4, 802),
(1773, 4, 803),
(1774, 4, 804),
(1775, 4, 805),
(1776, 4, 806),
(1777, 4, 807),
(1778, 4, 808),
(1779, 4, 809),
(1780, 4, 810),
(1781, 4, 811),
(1782, 4, 812),
(1783, 4, 813),
(1784, 4, 814),
(1785, 4, 815),
(1786, 4, 816),
(1787, 4, 817),
(1788, 4, 818),
(1789, 4, 819),
(1790, 4, 820),
(1791, 4, 821),
(1792, 4, 822),
(1793, 4, 823),
(1794, 4, 824),
(1795, 4, 825),
(1796, 4, 826),
(1797, 4, 827);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `linea_tiempo`
--

CREATE TABLE IF NOT EXISTS `linea_tiempo` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `orden` int(11) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=38 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `linea_tiempo`
--

INSERT INTO `linea_tiempo` (`id`, `nombre`, `codigo`, `orden`) VALUES
(1, 'JUICIO ORDINARIO FAMILIA', 'LTF1', NULL),
(2, 'CUMPLIMIENTO INCIDENTAL SENTENCIA FAMILIA (ALIMENTOS)', 'LTF2', NULL),
(3, 'CUMPLIMIENTO INCIDENTAL SENTENCIA FAMILIA (CP-RDR)', 'LTF3', NULL),
(4, 'NOTIFICACION CESE CONVIVENCIA', 'LTF4', NULL),
(5, 'DIVORCIO MUTUO ACUERDO', 'LTF5', NULL),
(6, 'PRESCRIPCION', 'LTC1', NULL),
(7, 'EXCEPCION DE PRESCRIPCION', 'LTC2', NULL),
(8, 'ABANDONO DEL PROCEDIMIENTO', 'LTC3', NULL),
(9, 'EXHIBICION DE DOCUMENTOS', 'LTC4', NULL),
(10, 'QUIEBRA PERSONA DEUDORA', 'LTC5', NULL),
(11, 'DEFENSA JUICIO EJECUTIVO', 'LTC6', NULL),
(12, 'JUICIO HIPOTECARIO', 'LTC7', NULL),
(13, 'TERCERIA DE POSESION', 'LTC8', NULL),
(14, 'CAMBIO DE NOMBRE', 'LTC9', NULL),
(15, 'ELIMINACION DE ANTECEDENTES COMERCIALES CMF', 'LTC10', NULL),
(16, 'PAGO POR CONSIGNACION', 'LTC11', NULL),
(17, 'PRESCRIPCION TESORERIA', 'LTC12', NULL),
(18, 'SERVICIOS OTRAS MATERIAS CIVILES', 'LTCNN', NULL),
(19, 'PRESCRIPCION PERMISO CIRCULACION', 'LTPL1', NULL),
(20, 'PRESCRIPCION TAG', 'LTPL2', NULL),
(21, 'PRESCRIPCION MULTAS', 'LTPL3', NULL),
(22, 'PROCEDIMIENTO ORDINARIO', 'LTL1', NULL),
(23, 'PROCEDIMIENTO MONITORIO', 'LTL2', NULL),
(24, 'PROCEDIMIENTO DE TUTELA LABORAL', 'LTL3', NULL),
(25, 'PROCEDIMIENTO COBRANZA LABORAL', 'LTL4', NULL),
(26, 'LEY DEL CONSUMIDOR', 'LTP4', NULL),
(27, 'LEY DEL TRÁNSITO', 'LPT5', NULL),
(28, 'DELITOS SEGURIDAD EXTERIOR Y SOBERANÍA DEL ESTADO', 'LTP1', NULL),
(29, 'DELITOS SEGURIDAD INTERIOR DEL ESTADO', 'LTP2', NULL),
(30, 'DELITOS DERECHOS GARANTIZADOS POR LA CONSTITUCIÓN', 'LTP3', NULL),
(31, 'DELITOS FE PÚBLICA, FALSIFICACIONES, FALSO TESTIMONIO Y PERJURIO', 'LTP4', NULL),
(32, 'DELITOS EMPLEADOS PÚBLICOS', 'LTP5', NULL),
(33, 'DELITOS ORDEN Y SEGURIDAD PÚBLICA', 'LTP6', NULL),
(34, 'DELITOS ORDEN DE LAS FAMILIAS, MORALIDAD PÚBLICA E INTEGRIDAD SEXUAL', 'LTP7', NULL),
(35, 'DELITOS CONTRA LAS PERSONAS', 'LTP8', NULL),
(36, 'DELITOS CONTRA LA PROPIEDAD', 'LTP9', NULL),
(37, 'CUASIDELITOS', 'LTP10', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `linea_tiempo_etapas`
--

CREATE TABLE IF NOT EXISTS `linea_tiempo_etapas` (
  `id` int(11) NOT NULL,
  `linea_tiempo_id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=332 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `linea_tiempo_etapas`
--

INSERT INTO `linea_tiempo_etapas` (`id`, `linea_tiempo_id`, `nombre`) VALUES
(1, 1, 'Recopilación de antecedentes y documentos'),
(2, 1, 'Redacción y presentación'),
(3, 1, 'Autorización de poder'),
(4, 1, 'Audiencia preparatoria (fechas)'),
(5, 1, 'Notificación demanda'),
(6, 1, 'Contestación demanda'),
(7, 1, 'Audiencia preparatoria'),
(8, 1, 'Audiencia de Juicio'),
(9, 1, 'Sentencia'),
(10, 1, 'Certificado de Ejecutoria'),
(11, 1, 'Inscripción '),
(12, 2, 'Recopilaciones antecedentes '),
(13, 2, 'Solicitud de liquidación de la deuda'),
(14, 2, 'Notificación '),
(15, 2, 'Objeción'),
(16, 2, 'Liquidación ejecutoriada'),
(17, 2, 'En caso de haber deuda: Solicitud de apremios '),
(18, 3, 'Recopilación de antecedentes '),
(19, 3, 'Redacción de escrito / Apremios'),
(20, 3, 'Traslado a contraparte '),
(21, 3, 'Resolución '),
(22, 4, 'Recopilación de antecedentes '),
(23, 4, 'Redacción y presentación'),
(24, 4, 'Notificación '),
(25, 5, 'Recopilación de antecedentes '),
(26, 5, 'Redacción de demanda /ACS'),
(27, 5, 'Presentación demanda'),
(28, 5, 'Audiencia concentrada'),
(29, 5, 'Sentencia '),
(30, 5, 'Inscripción S'),
(31, 6, 'Recopila Antecedentes'),
(32, 6, 'Demanda'),
(33, 6, 'Notificación'),
(34, 6, 'Contestación'),
(35, 6, 'Replica'),
(36, 6, 'Duplica'),
(37, 6, 'Conciliación'),
(38, 6, 'Auto de Prueba /Hechos'),
(39, 6, 'Notificación Resolución'),
(40, 6, 'Termino Probatorio'),
(41, 6, 'Observaciones a la prueba'),
(42, 6, 'Autos para fallo/ Medidas para mejor resolver'),
(43, 6, 'Sentencia Res.Positivo: Notificación a las partes'),
(44, 6, 'Sentencia Res.Negativo: Apelación (nuevo servicio)'),
(45, 6, 'Certificado ejecutoria'),
(46, 7, 'Recopila antecedentes '),
(47, 7, 'Redacción y presentación'),
(48, 7, 'Desarchivo'),
(49, 7, 'Traslado'),
(50, 7, 'Se recibe la causa a prueba '),
(51, 7, 'Notificación de auto de prueba '),
(52, 7, 'Término probatorio'),
(53, 7, 'Autos para fallo'),
(54, 7, 'Sentencia'),
(55, 7, 'Notificación sentencia'),
(56, 7, 'Certificado de ejecutoria'),
(57, 8, 'Recopila Antecedentes '),
(58, 8, 'Redacción escrito '),
(59, 8, 'Desarchivo '),
(60, 8, 'Traslado '),
(61, 8, 'Autos para fallo'),
(62, 8, 'Sentencia'),
(63, 8, 'Notificación sentencia'),
(64, 8, 'Certificado de ejecutoria'),
(65, 9, 'Recopila antecedentes'),
(66, 9, 'Redacción y presentación'),
(67, 9, 'Notificación '),
(68, 9, 'Audiencias '),
(69, 9, 'Apercibimiento'),
(70, 9, 'Copia documento'),
(71, 9, 'Presentación prescripción.'),
(72, 10, 'Recopila antecedentes'),
(73, 10, 'Redacción y Presentación'),
(74, 10, 'Solicitud LIQUIDADOR'),
(75, 10, 'Designación LIQUIDADOR '),
(76, 10, 'Resolución LIQUIDADOR'),
(77, 10, 'Verificación de créditos '),
(78, 10, 'Audiencia de verificación del pasivo'),
(79, 10, 'Incautación'),
(80, 10, 'Enajenación'),
(81, 10, 'Reparto'),
(82, 10, 'Certificación de no objecion'),
(83, 10, 'Solicitud de resolución de término del proceso'),
(84, 10, 'Solicitar certificación de ejecutoria'),
(85, 10, 'Obtención certificado de término'),
(86, 11, 'Recopila antecedentes'),
(87, 11, 'Notificada la demanda y requerimiento de pago. '),
(88, 11, 'Excepciones. '),
(89, 11, 'Notificación auto de prueba'),
(90, 11, 'Término probatorio 10 días. '),
(91, 11, 'Observación a la prueba.'),
(92, 11, 'Sentencia. '),
(93, 11, 'Certificado de ejecutoria.'),
(94, 12, 'Recopila antecedentes '),
(95, 12, 'Demanda '),
(96, 12, 'Notificación'),
(97, 12, 'Defensa nulidad '),
(98, 12, 'Solicitud de remate '),
(99, 12, 'Oposición al remate '),
(100, 12, 'Traslado.'),
(101, 12, 'Término probatorio '),
(102, 12, 'Resolución y/o sentencia. '),
(103, 13, 'Recopila antecedentes '),
(104, 13, 'Redacción y presentación '),
(105, 13, 'Autorización de poder. '),
(106, 13, 'Resolucion'),
(107, 13, 'Traslado '),
(108, 13, 'Término probatorio'),
(109, 13, 'Audiencia testimonial '),
(110, 13, 'Sentencia. '),
(111, 14, 'Recopila antecedentes '),
(112, 14, 'Redacción '),
(113, 14, 'Información sumaria '),
(114, 14, 'Solicitar sentencia. '),
(115, 14, 'Redactar extracto.'),
(116, 14, 'Autorizar '),
(117, 14, 'Publica '),
(118, 14, 'Acompaña publicacion '),
(119, 14, 'Autos para fallo. '),
(120, 14, 'Sentencia.'),
(121, 15, 'Recopila antecedentes'),
(122, 15, 'Redacción '),
(123, 15, 'Respuesta acreedor/Solicitud CMF'),
(124, 15, 'Respuesta acreedor/Elimina antecedentes'),
(125, 15, 'Si no se eliminaron en paso anterior envía solicitud a CMF'),
(126, 15, 'CMF elimina antecedentes comerciales.'),
(127, 16, 'Cupón de pago'),
(128, 16, 'Entrega de cupón '),
(129, 16, 'Pago Cupón '),
(130, 16, 'Redacción escrito'),
(131, 16, 'Presentación '),
(132, 18, 'Recopila antecedentes'),
(133, 18, 'Tramitación inicial'),
(134, 18, 'Seguimiento'),
(135, 18, 'Protección'),
(136, 18, 'Asignación'),
(137, 17, 'Solicitud Copia de Expediente'),
(138, 17, 'Abandono del procedimiento'),
(139, 17, 'Apelacion'),
(140, 17, 'Recurso de Hecho'),
(141, 17, 'Alegato'),
(142, 17, 'Fallo'),
(143, 17, 'Autos en Relacion'),
(144, 17, 'Causa en Tabla'),
(145, 17, 'Sentencia'),
(146, 17, 'Cumplase'),
(147, 17, 'Sentencia Abandono'),
(148, 17, 'Demanda'),
(149, 17, 'Notificacion'),
(150, 17, 'Contestación'),
(151, 17, 'Replica'),
(152, 17, 'Duplica'),
(153, 17, 'Conciliación'),
(154, 17, 'Auto de prueba'),
(155, 17, 'Notificacion'),
(156, 17, 'Termino Probatorio'),
(157, 17, 'Observaciones a la prueba'),
(158, 17, 'Sentencia '),
(159, 17, 'Consulta o Apelacion'),
(163, 22, 'Recopila Antecedentes'),
(164, 22, 'comparendo conciliación DT'),
(165, 22, 'Demanda'),
(166, 22, 'notificación'),
(167, 22, 'contestación'),
(168, 22, 'Audiencia Preparatoria'),
(169, 22, 'Audiencia de Juicio'),
(170, 22, 'Sentencia'),
(171, 22, 'Recurso Nulidad'),
(172, 23, 'Recopila Antecedentes'),
(173, 23, 'Comparendo conciliación DT'),
(174, 23, 'Demanda'),
(175, 23, 'notificación'),
(176, 23, 'contestación'),
(177, 23, 'Audiencia'),
(178, 23, 'Sentencia'),
(179, 23, 'Notificación sentencia'),
(180, 23, 'Recurso Nulidad'),
(181, 24, 'Recopila Antecedentes'),
(182, 24, 'Comparendo conciliación DT'),
(183, 24, 'Demanda'),
(184, 24, 'notificación'),
(185, 24, 'contestación'),
(186, 24, 'Audiencia Preparatoria'),
(187, 24, 'Audiencia de Juicio'),
(188, 24, 'Sentencia'),
(189, 24, 'Recurso Nulidad'),
(190, 25, 'Recopila Antecedentes'),
(191, 25, 'Demanda'),
(192, 25, 'Notificación y requerimiento de pago'),
(193, 25, 'Excepciones'),
(194, 25, 'Notificacion auto de prueba'),
(195, 25, 'Sentencia'),
(196, 25, 'Certificado de ejecutoria'),
(197, 19, 'Recopilación de Antecedentes'),
(198, 19, 'Demanda'),
(199, 19, 'Notificación '),
(200, 19, 'Contestación'),
(201, 19, 'Etapa Probatoria'),
(202, 19, 'Sentencia'),
(203, 19, 'Apelación'),
(204, 20, 'Recopilación de Antecedentes'),
(205, 20, 'Demanda'),
(206, 20, 'Notificación '),
(207, 20, 'Contestación'),
(208, 20, 'Etapa Probatoria'),
(209, 20, 'Sentencia'),
(210, 20, 'Apelación'),
(211, 21, 'Recopilación de Antecedentes'),
(212, 21, 'Demanda'),
(213, 21, 'Notificación '),
(214, 21, 'Contestación'),
(215, 21, 'Etapa Probatoria'),
(216, 21, 'Sentencia'),
(217, 21, 'Apelación'),
(218, 26, 'Recopilación de Antecedentes'),
(219, 26, 'Declaración Indagatoria'),
(220, 26, 'Redacccion de defensa (puede ser querellla infraccional y demanda, o contestacion)'),
(221, 26, 'Comparendo de Contestación, Conciliación y Prueba'),
(222, 26, 'Etapa Probatoria Pendiente'),
(223, 26, 'Sentencia'),
(224, 26, 'Apelación (optativo)'),
(225, 27, 'Recopilación de Antecedentes'),
(226, 27, 'Declaración Indagatoria'),
(227, 27, 'Redacccion de defensa (puede ser querellla infraccional y demanda, o contestacion)'),
(228, 27, 'Comparendo de Contestación, Conciliación y Prueba'),
(229, 27, 'Etapa Probatoria Pendiente'),
(230, 27, 'Sentencia'),
(231, 27, 'Apelación (optativo)'),
(232, 28, 'Recopilación de Antecedentes'),
(233, 28, 'Ministerio Público'),
(234, 28, 'Audiencia de Formalización'),
(235, 28, 'Suspension Condiconal'),
(236, 28, 'Etapa de Investigación'),
(237, 28, 'Acusación, sobreseimiento o desistimiento'),
(238, 28, 'Juicio Abreviado'),
(239, 28, 'Juicio Oral'),
(240, 28, 'Sentencia'),
(241, 28, 'Recursos'),
(242, 29, 'Recopilación de Antecedentes'),
(243, 29, 'Ministerio Público'),
(244, 29, 'Audiencia de Formalización'),
(245, 29, 'Suspension Condiconal'),
(246, 29, 'Etapa de Investigación'),
(247, 29, 'Acusación, sobreseimiento o desistimiento'),
(248, 29, 'Juicio Abreviado'),
(249, 29, 'Juicio Oral'),
(250, 29, 'Sentencia'),
(251, 29, 'Recursos'),
(252, 30, 'Recopilación de Antecedentes'),
(253, 30, 'Ministerio Público'),
(254, 30, 'Audiencia de Formalización'),
(255, 30, 'Suspension Condiconal'),
(256, 30, 'Etapa de Investigación'),
(257, 30, 'Acusación, sobreseimiento o desistimiento'),
(258, 30, 'Juicio Abreviado'),
(259, 30, 'Juicio Oral'),
(260, 30, 'Sentencia'),
(261, 30, 'Recursos'),
(262, 31, 'Recopilación de Antecedentes'),
(263, 31, 'Ministerio Público'),
(264, 31, 'Audiencia de Formalización'),
(265, 31, 'Suspension Condiconal'),
(266, 31, 'Etapa de Investigación'),
(267, 31, 'Acusación, sobreseimiento o desistimiento'),
(268, 31, 'Juicio Abreviado'),
(269, 31, 'Juicio Oral'),
(270, 31, 'Sentencia'),
(271, 31, 'Recursos'),
(272, 32, 'Recopilación de Antecedentes'),
(273, 32, 'Ministerio Público'),
(274, 32, 'Audiencia de Formalización'),
(275, 32, 'Suspension Condiconal'),
(276, 32, 'Etapa de Investigación'),
(277, 32, 'Acusación, sobreseimiento o desistimiento'),
(278, 32, 'Juicio Abreviado'),
(279, 32, 'Juicio Oral'),
(280, 32, 'Sentencia'),
(281, 32, 'Recursos'),
(282, 33, 'Recopilación de Antecedentes'),
(283, 33, 'Ministerio Público'),
(284, 33, 'Audiencia de Formalización'),
(285, 33, 'Suspension Condiconal'),
(286, 33, 'Etapa de Investigación'),
(287, 33, 'Acusación, sobreseimiento o desistimiento'),
(288, 33, 'Juicio Abreviado'),
(289, 33, 'Juicio Oral'),
(290, 33, 'Sentencia'),
(291, 33, 'Recursos'),
(292, 34, 'Recopilación de Antecedentes'),
(293, 34, 'Ministerio Público'),
(294, 34, 'Audiencia de Formalización'),
(295, 34, 'Suspension Condiconal'),
(296, 34, 'Etapa de Investigación'),
(297, 34, 'Acusación, sobreseimiento o desistimiento'),
(298, 34, 'Juicio Abreviado'),
(299, 34, 'Juicio Oral'),
(300, 34, 'Sentencia'),
(301, 34, 'Recursos'),
(302, 35, 'Recopilación de Antecedentes'),
(303, 35, 'Ministerio Público'),
(304, 35, 'Audiencia de Formalización'),
(305, 35, 'Suspension Condiconal'),
(306, 35, 'Etapa de Investigación'),
(307, 35, 'Acusación, sobreseimiento o desistimiento'),
(308, 35, 'Juicio Abreviado'),
(309, 35, 'Juicio Oral'),
(310, 35, 'Sentencia'),
(311, 35, 'Recursos'),
(312, 36, 'Recopilación de Antecedentes'),
(313, 36, 'Ministerio Público'),
(314, 36, 'Audiencia de Formalización'),
(315, 36, 'Suspension Condiconal'),
(316, 36, 'Etapa de Investigación'),
(317, 36, 'Acusación, sobreseimiento o desistimiento'),
(318, 36, 'Juicio Abreviado'),
(319, 36, 'Juicio Oral'),
(320, 36, 'Sentencia'),
(321, 36, 'Recursos'),
(322, 37, 'Recopilación de Antecedentes'),
(323, 37, 'Ministerio Público'),
(324, 37, 'Audiencia de Formalización'),
(325, 37, 'Suspension Condiconal'),
(326, 37, 'Etapa de Investigación'),
(327, 37, 'Acusación, sobreseimiento o desistimiento'),
(328, 37, 'Juicio Abreviado'),
(329, 37, 'Juicio Oral'),
(330, 37, 'Sentencia'),
(331, 37, 'Recursos');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `linea_tiempo_terminada`
--

CREATE TABLE IF NOT EXISTS `linea_tiempo_terminada` (
  `id` int(11) NOT NULL,
  `causa_id` int(11) NOT NULL,
  `linea_tiempo_etapas_id` int(11) NOT NULL,
  `estado` tinyint(1) NOT NULL,
  `usuario_registro_id` int(11) NOT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha` datetime NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `linea_tiempo_terminada`
--

INSERT INTO `linea_tiempo_terminada` (`id`, `causa_id`, `linea_tiempo_etapas_id`, `estado`, `usuario_registro_id`, `observacion`, `fecha`) VALUES
(1, 10, 86, 1, 3, ' ', '2024-03-09 08:56:32'),
(2, 10, 87, 1, 3, ' ', '2024-03-09 08:56:37'),
(3, 14, 86, 1, 3, ' ', '2024-03-12 18:52:43'),
(4, 33, 282, 1, 3, ' ', '2024-04-08 17:04:18');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `lotes`
--

CREATE TABLE IF NOT EXISTS `lotes` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` tinyint(1) NOT NULL,
  `orden` int(11) NOT NULL,
  `is_utilizado` tinyint(1) NOT NULL,
  `is_asignado` tinyint(1) NOT NULL DEFAULT '0'
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `lotes`
--

INSERT INTO `lotes` (`id`, `empresa_id`, `nombre`, `estado`, `orden`, `is_utilizado`, `is_asignado`) VALUES
(1, 1, '1', 1, 1, 1, 0),
(2, 1, '2', 1, 2, 1, 1),
(3, 1, '3', 1, 3, 1, 1),
(4, 1, '4', 1, 4, 1, 1),
(5, 1, '5', 1, 5, 1, 0),
(6, 1, '6', 1, 6, 1, 0),
(7, 1, '7', 1, 7, 1, 0),
(9, 1, '9', 1, 9, 0, 0),
(10, 1, '10', 1, 10, 0, 0),
(11, 1, '11', 1, 11, 0, 0),
(12, 1, '12', 1, 12, 0, 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `mails_enviados`
--

CREATE TABLE IF NOT EXISTS `mails_enviados` (
  `id` int(11) NOT NULL,
  `tipo_envio_id` int(11) DEFAULT NULL,
  `fecha_enviado` datetime DEFAULT NULL,
  `contrato_id` int(11) DEFAULT NULL,
  `pago_cuota_id` int(11) DEFAULT NULL,
  `pago_id` int(11) DEFAULT NULL,
  `cuota_id` int(11) DEFAULT NULL,
  `estado` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materia`
--

CREATE TABLE IF NOT EXISTS `materia` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `materia`
--

INSERT INTO `materia` (`id`, `empresa_id`, `nombre`) VALUES
(1, 1, 'Civil'),
(2, 1, 'Laboral'),
(3, 1, 'Policía Local'),
(4, 1, 'Penal'),
(7, 1, 'Familia');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `materia_estrategia`
--

CREATE TABLE IF NOT EXISTS `materia_estrategia` (
  `id` int(11) NOT NULL,
  `materia_id` int(11) NOT NULL,
  `estrategia_juridica_id` int(11) NOT NULL,
  `estado` tinyint(1) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=98 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `materia_estrategia`
--

INSERT INTO `materia_estrategia` (`id`, `materia_id`, `estrategia_juridica_id`, `estado`) VALUES
(1, 1, 1, 1),
(2, 1, 2, 1),
(3, 1, 3, 1),
(4, 1, 4, 1),
(5, 1, 9, 1),
(6, 1, 10, 1),
(7, 1, 12, 1),
(8, 1, 13, 1),
(9, 1, 11, 1),
(34, 1, 30, 1),
(40, 1, 31, 1),
(41, 1, 32, 1),
(42, 1, 33, 1),
(43, 1, 34, 1),
(44, 7, 14, 1),
(45, 7, 15, 1),
(46, 7, 16, 1),
(47, 7, 17, 1),
(48, 7, 18, 1),
(49, 7, 19, 1),
(50, 7, 20, 1),
(51, 7, 21, 1),
(52, 7, 22, 1),
(53, 7, 23, 1),
(54, 7, 24, 1),
(55, 7, 25, 1),
(56, 7, 26, 1),
(57, 7, 27, 1),
(58, 7, 28, 1),
(59, 7, 29, 1),
(60, 7, 30, 1),
(61, 7, 11, 1),
(62, 7, 36, 1),
(63, 7, 37, 1),
(64, 7, 38, 1),
(65, 7, 39, 1),
(66, 7, 40, 1),
(67, 7, 41, 1),
(68, 7, 42, 1),
(69, 7, 43, 1),
(70, 7, 44, 1),
(71, 7, 45, 1),
(72, 7, 46, 1),
(73, 7, 47, 1),
(74, 7, 48, 1),
(75, 7, 49, 1),
(76, 7, 50, 1),
(77, 7, 51, 1),
(78, 7, 52, 1),
(79, 3, 6, 1),
(80, 3, 7, 1),
(81, 3, 8, 1),
(82, 2, 53, 1),
(83, 2, 54, 1),
(84, 2, 55, 1),
(85, 2, 56, 1),
(86, 3, 57, 1),
(87, 3, 58, 1),
(88, 4, 59, 1),
(89, 4, 60, 1),
(90, 4, 61, 1),
(91, 4, 62, 1),
(92, 4, 63, 1),
(93, 4, 64, 1),
(94, 4, 65, 1),
(95, 4, 66, 1),
(96, 4, 67, 1),
(97, 4, 68, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `menu`
--

CREATE TABLE IF NOT EXISTS `menu` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `depende_de_id` int(11) DEFAULT NULL,
  `icono` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `menu_cabezera_id` int(11) DEFAULT NULL,
  `modulo_id` int(11) DEFAULT NULL,
  `orden` int(11) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=1234 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `menu`
--

INSERT INTO `menu` (`id`, `empresa_id`, `nombre`, `depende_de_id`, `icono`, `menu_cabezera_id`, `modulo_id`, `orden`) VALUES
(1, 1, 'Cuentas', 52, 'far fa-dot-circle', 1, 1, 1),
(2, 1, 'Compañia', 52, 'far fa-dot-circle', 1, 4, 2),
(5, 1, 'Usuarios', 8, 'far fa-dot-circle', 1, 7, 3),
(6, 1, 'Menu', 52, 'far fa-dot-circle', 1, 12, 3),
(8, 1, 'Panel Mantención', NULL, 'fas fa-wrench', 1, NULL, 4),
(9, 1, 'Perfiles', 8, 'far fa-dot-circle', 1, 11, 4),
(10, 1, 'Modulos', 8, 'far fa-dot-circle', 1, 5, 5),
(55, 1, 'Clientes', 54, 'far fa-dot-circle', 1, 17, 5),
(59, 1, 'Abogados', 54, 'far fa-dot-circle', 1, 16, 4),
(60, 1, 'Jefe de Abogados', 54, 'far fa-dot-circle', 1, 14, 2),
(61, 1, 'Agendadores', 54, 'far fa-dot-circle', 1, 15, 3),
(62, 1, 'Mis Datos', NULL, 'fas fa-user', 6, 20, 10),
(63, 1, 'Panel', NULL, 'fas fa-tachometer-alt', 6, 76, 1),
(66, 1, 'Abogados', 64, 'far fa-dot-circle', 6, 16, 3),
(67, 1, 'Agendadores', 64, 'far fa-dot-circle', 6, 15, 2),
(72, 1, 'Agenda Agendadores', 71, 'far fa-dot-circle', 6, 21, 1),
(73, 1, 'Agenda Abogados', 71, 'far fa-dot-circle', 6, 23, 2),
(76, 1, 'Carga Manual', 71, 'far fa-dot-circle', 6, 18, 3),
(77, 1, 'No Califica', 71, 'far fa-dot-circle', 6, 25, 4),
(79, 1, 'Importación Agenda', NULL, 'fas fa-file-import', 6, 26, 8),
(83, 1, 'Salir', NULL, 'fas fa-sign-out-alt', 6, 19, 11),
(84, 1, 'Exit', NULL, 'fas fa-sign-out-alt', 1, 19, 5),
(87, 1, 'Jefe de Procesos', 64, 'far fa-dot-circle', 6, 13, 1),
(89, 1, 'Agenda', NULL, 'fas  fa-list-alt', 7, 21, 2),
(90, 1, 'Agenda Agendadores', 116, 'far fa-dot-circle', 9, 21, 1),
(91, 1, 'Mis Datos', NULL, 'fas fa-user', 10, 20, 1),
(92, 1, 'Salir', NULL, 'fas fa-sign-out-alt', 10, 19, 6),
(93, 1, 'Agenda Abogados', 118, 'far fa-dot-circle', 10, 23, 1),
(94, 1, 'Mis Datos', NULL, 'fas fa-user', 7, 20, 11),
(95, 1, 'Salir', NULL, 'fas fa-sign-out-alt', 7, 19, 12),
(96, 1, 'Mis Datos', NULL, 'fas fa-user', 8, 20, 1),
(97, 1, 'Salir', NULL, 'fas fa-sign-out-alt', 8, 19, 10),
(98, 1, 'Mis Datos', NULL, 'fas fa-user', 11, 20, 1),
(99, 1, 'Salir', NULL, 'fas fa-sign-out-alt', 11, 19, 6),
(100, 1, 'Mis Datos', NULL, 'fas fa-user', 9, 20, 1),
(101, 1, 'Salir', NULL, 'fas fa-sign-out-alt', 9, 19, 4),
(102, 1, 'Agenda Abogados', 111, 'far fa-dot-circle', 8, 23, 1),
(110, 1, 'Importación Agenda', NULL, 'fas fa-file-import', 7, 26, 8),
(111, 1, 'Panel Agendas', NULL, 'fas  fa-list-alt', 8, NULL, 3),
(112, 1, 'Panel Usuarios', NULL, 'fas fa-users', 8, NULL, 2),
(113, 1, 'Usuario Abogado', 112, 'far fa-dot-circle', 8, 16, 2),
(114, 1, 'Usuario Tramitador', 112, 'far fa-dot-circle', 8, 30, 2),
(116, 1, 'Panel Agendas', NULL, 'fas  fa-list-alt', 9, NULL, 2),
(117, 1, 'Carga Manual', 116, 'far fa-dot-circle', 9, 18, 2),
(118, 1, 'Panel Agendas', NULL, 'fas  fa-list-alt', 10, NULL, 2),
(120, 1, 'Clientes', NULL, 'fas fa-user-friends', 7, 24, 3),
(121, 1, 'Contrato', NULL, 'fas fa-file-contract', 10, 24, 3),
(122, 1, 'Contrato', NULL, 'fas fa-file-contract', 8, 24, 4),
(123, 1, 'Mis Datos', NULL, 'fas fa-user', 12, 20, 1),
(124, 1, 'Salir', NULL, 'fas fa-sign-out-alt', 12, 19, 3),
(126, 1, 'Panel', NULL, 'fas fa-tachometer-alt', 1, 22, 1),
(129, 1, 'Jefe de Procesos', 54, 'far fa-dot-circle', 1, 13, 1),
(132, 1, 'Agenda Agendador', 131, 'far fa-dot-circle', 1, 21, 1),
(133, 1, 'Agenda Abogado', 131, 'far fa-dot-circle', 1, 23, 2),
(134, 1, 'Campañas', 131, 'far fa-dot-circle', 1, NULL, 3),
(135, 1, 'Carga Manual', 131, 'far fa-dot-circle', 1, NULL, 4),
(136, 1, 'Reasignar', 131, 'far fa-dot-circle', 1, 25, 5),
(138, 1, 'Usuario Tramitador', 64, 'far fa-dot-circle', 6, 30, 4),
(139, 1, 'No Contrata', 71, 'far fa-dot-circle', 6, 31, 5),
(145, 1, 'Mis Datos', NULL, 'fas fa-user', 1, 20, 2),
(146, 1, 'Contrato', NULL, 'fas fa-file-contract', 11, 24, 2),
(149, 1, 'Administrador Sistema', 8, 'far fa-dot-circle', 1, 33, 1),
(150, 1, 'Administrador Cuentas', 8, 'far fa-dot-circle', 1, 34, 2),
(152, 1, 'Usuario Cobranza', 64, 'far fa-dot-circle', 6, 39, 5),
(153, 1, 'Pendiente', 216, 'far fa-dot-circle', 6, 50, 1),
(154, 1, 'Finalizado', 216, 'far fa-dot-circle', 6, 49, 2),
(156, 1, 'Reportes', NULL, 'fas fa-marker', 6, NULL, 6),
(158, 1, 'Mis Datos', NULL, 'fas fa-user', 13, 20, 1),
(159, 1, 'Panel Recaudación', NULL, 'fas fa-dollar-sign', 13, NULL, 4),
(160, 1, 'Pagos Pendientes', 159, 'far fa-dot-circle', 13, 35, 1),
(161, 1, 'Pagos Resumen', 159, 'far fa-dot-circle', 13, 38, 2),
(162, 1, 'Pagos Finalizados', 159, 'far fa-dot-circle', 13, 37, 3),
(163, 1, 'Salir', NULL, 'fas fa-sign-out-alt', 13, 19, 7),
(164, 1, 'Mis Datos', NULL, 'fas fa-user', 14, 20, 1),
(165, 1, 'Panel Cobranza', NULL, 'fas fa-piggy-bank', 14, NULL, 4),
(166, 1, 'Cobranzas Pendientes', 165, 'far fa-dot-circle', 14, 40, 1),
(167, 1, 'Pendiente', 223, 'far fa-dot-circle', 14, 50, 1),
(168, 1, 'Salir', NULL, 'fas fa-sign-out-alt', 14, 19, 7),
(169, 1, 'Recaudación', NULL, 'fas fa-dollar-sign', 6, NULL, 5),
(170, 1, 'Morosos', 169, 'far fa-dot-circle', 6, 40, 1),
(171, 1, 'Pagos', 169, 'far fa-dot-circle', 6, 35, 2),
(172, 1, 'Resumen', 169, 'far fa-dot-circle', 6, 38, 3),
(174, 1, 'Cobranzas Pendientes', 173, 'far fa-dot-circle', 6, 40, 1),
(175, 1, 'Cobranzas Resumen', 173, 'far fa-dot-circle', 6, 52, 2),
(179, 1, 'Pendiente', 218, 'far fa-dot-circle', 7, 50, 1),
(180, 1, 'Desistidos', 218, 'far fa-dot-circle', 7, 49, 2),
(181, 1, 'Recaudación', NULL, 'fas fa-dollar-sign', 7, NULL, 5),
(187, 1, 'Comision Agendadores', 185, 'far fa-dot-circle', 6, 45, 1),
(191, 1, 'Morosos', 181, 'far fa-dot-circle', 7, 40, 1),
(192, 1, 'Contrato', NULL, 'fas fa-file-contract', 14, 24, 2),
(194, 1, 'Cobranzas Resumen', 165, 'far fa-dot-circle', 14, 52, 2),
(195, 1, 'Pendiente', 220, 'far fa-dot-circle', 8, 50, 1),
(199, 1, 'Mis Datos', NULL, 'fas fa-user', 15, 20, 1),
(200, 1, 'Panel Agendas', NULL, 'fas  fa-list-alt', 15, NULL, 2),
(201, 1, 'Carga Manual', 200, 'far fa-dot-circle', 15, 18, 2),
(202, 1, 'Salir', NULL, 'fas fa-sign-out-alt', 15, 19, 8),
(203, 1, 'Contrato', NULL, 'fas fa-file-contract', 15, 24, 3),
(208, 1, 'Reportes', NULL, 'fas fa-marker', 7, NULL, 6),
(211, 1, 'Reporte Contratos', 156, 'far fa-dot-circle', 6, 56, 4),
(212, 1, 'Pendiente', 212, 'far fa-dot-circle', 13, 50, 1),
(213, 1, 'Finalizado', 221, 'far fa-dot-circle', 13, 49, 3),
(214, 1, 'Panel Reportes', NULL, 'fas fa-marker', 8, NULL, 8),
(215, 1, 'Reporte Abogados', 214, 'far fa-dot-circle', 8, 42, 1),
(220, 1, 'Panel Desiste', NULL, 'fas fa-handshake-slash', 8, NULL, 5),
(221, 1, 'Panel Desiste', NULL, 'fas fa-handshake-slash', 13, NULL, 2),
(223, 1, 'Panel Desiste', NULL, 'fas fa-handshake-slash', 14, NULL, 3),
(225, 1, 'Pendiente', 225, 'far fa-dot-circle', 11, 50, 1),
(226, 1, 'Panel Desiste', NULL, 'fas fa-handshake-slash', 11, NULL, 3),
(227, 1, 'Pendiente', 226, 'far fa-dot-circle', 11, 50, 1),
(229, 1, 'Finalizado', 226, 'far fa-dot-circle', 11, 49, 2),
(230, 1, 'Materia', 8, 'far fa-dot-circle', 1, 57, 6),
(231, 1, 'Panel Recaudación', NULL, 'fas fa-dollar-sign', 11, NULL, 4),
(232, 1, 'Pagos Pendientes', 231, 'far fa-dot-circle', 11, 35, 1),
(233, 1, 'Panel Recaudación', NULL, 'fas fa-dollar-sign', 10, NULL, 4),
(234, 1, 'Pagos Pendientes', 233, 'far fa-dot-circle', 10, 35, 1),
(235, 1, 'Panel Recaudación', NULL, 'fas fa-dollar-sign', 15, NULL, 5),
(236, 1, 'Pagos Pendientes', 235, 'far fa-dot-circle', 15, 35, 1),
(237, 1, 'Pagos Finalizados', 235, 'far fa-dot-circle', 15, 37, 3),
(239, 1, 'Panel Recaudación', NULL, 'fas fa-dollar-sign', 8, NULL, 6),
(240, 1, 'Pagos Pendientes', 239, 'far fa-dot-circle', 8, 35, 1),
(241, 1, 'Pagos Finalizados', 239, 'far fa-dot-circle', 8, 37, 2),
(242, 1, 'Panel Cobranza', NULL, 'fas fa-piggy-bank', 8, NULL, 7),
(243, 1, 'Clientes Morosos', 242, 'far fa-dot-circle', 8, 40, 1),
(244, 1, 'Mantención', NULL, 'fas fa-wrench', 6, NULL, 9),
(245, 1, 'Semáforo Cobranza', 244, 'far fa-dot-circle', 6, 63, 1),
(246, 1, 'Panel Cobranza', NULL, 'fas fa-piggy-bank', 15, NULL, 6),
(247, 1, 'Clientes Morosos', 246, 'fas fa-piggy-bank', 15, 40, 1),
(249, 1, 'Reporte Marketing', 248, 'far fa-dot-circle', 15, 55, 1),
(252, 1, 'Aviso email morosos', 251, 'far fa-dot-circle', 6, 64, 2),
(254, 1, 'Panel Desiste', NULL, 'fas fa-handshake-slash', 15, NULL, 4),
(255, 1, 'Pendiente', 254, 'far fa-dot-circle', 15, 50, 1),
(256, 1, 'Finalizado', 254, 'far fa-dot-circle', 15, 49, 2),
(257, 1, 'Comision Cobradores', 185, 'far fa-dot-circle', 6, 65, 3),
(258, 1, 'Configuracion', 244, 'far fa-dot-circle', 6, 66, 2),
(259, 1, 'max dias comision', 244, 'far fa-dot-circle', 6, 67, 5),
(260, 1, 'Panel Comisiones', NULL, 'fas fa-file-invoice-dollar', 14, NULL, 5),
(261, 1, 'Comision Cobradores', 260, 'far fa-dot-circle', 14, 65, 1),
(264, 1, 'Nuevo Ticket', 263, 'far fa-dot-circle', 6, 69, 1),
(265, 1, 'Ticket SAC', 263, 'far fa-dot-circle', 6, 68, 2),
(266, 1, 'Panel Sac', NULL, 'fas fa-headset', 14, NULL, 6),
(267, 1, 'Nuevo Ticket', 266, 'far fa-dot-circle', 14, 69, 1),
(268, 1, 'Ticket SAC', 266, 'far fa-dot-circle', 14, 68, 2),
(269, 1, 'Panel Sac', NULL, 'fas fa-headset', 13, NULL, 6),
(270, 1, 'Nuevo Ticket', 269, 'far fa-dot-circle', 13, 69, 1),
(271, 1, 'Ticket SAC', 269, 'far fa-dot-circle', 13, 68, 2),
(272, 1, 'Panel Sac', NULL, 'fas fa-headset', 15, NULL, 7),
(273, 1, 'Nuevo Ticket', 272, 'far fa-dot-circle', 15, 69, 1),
(274, 1, 'Ticket SAC', 272, 'far fa-dot-circle', 15, 68, 2),
(275, 1, 'Panel Sac', NULL, 'fas fa-headset', 11, NULL, 5),
(276, 1, 'Nuevo Ticket', 275, 'far fa-dot-circle', 11, 69, 1),
(277, 1, 'Ticket SAC', 275, 'far fa-dot-circle', 11, 68, 2),
(278, 1, 'Panel Sac', NULL, 'fas fa-headset', 8, NULL, 9),
(279, 1, 'Nuevo Ticket', 278, 'far fa-dot-circle', 8, 69, 1),
(280, 1, 'Ticket SAC', 278, 'far fa-dot-circle', 8, 68, 2),
(281, 1, 'Panel Sac', NULL, 'fas fa-headset', 10, NULL, 5),
(282, 1, 'Nuevo Ticket', 281, 'far fa-dot-circle', 10, 69, 1),
(283, 1, 'Ticket SAC', 281, 'far fa-dot-circle', 10, 68, 2),
(284, 1, 'Ticket SAC', NULL, 'fas fa-headset', 7, 68, 7),
(287, 1, 'Panel Sac', NULL, 'fas fa-headset', 9, NULL, 3),
(288, 1, 'Nuevo Ticket', 287, 'far fa-dot-circle', 9, 69, 1),
(289, 1, 'Ticket SAC', 287, 'far fa-dot-circle', 9, 68, 2),
(290, 1, 'Contrato', NULL, 'fas fa-file-contract', 13, 24, 5),
(292, 1, 'comisión Cerradores', 185, 'far fa-dot-circle', 6, 70, 4),
(293, 1, 'Gerencia', 251, 'far fa-dot-circle', 6, 71, 1),
(297, 1, 'Aviso email cuotas', 251, 'far fa-dot-circle', 6, 74, 3),
(298, 1, 'Aviso sms cuotas', 251, 'far fa-dot-circle', 6, 75, 4),
(300, 1, 'Aviso email cuotas', 299, 'far fa-dot-circle', 15, 74, 1),
(301, 1, 'Aviso sms cuotas', 299, 'far fa-dot-circle', 15, 75, 2),
(306, 1, 'Pagos Resumen', 235, 'far fa-dot-circle', 15, 38, 2),
(309, 1, 'Reporte Contratos', 208, 'far fa-dot-circle', 7, 56, 1),
(315, 1, 'Panel', NULL, 'fas fa-tachometer-alt', 7, 76, 1),
(318, 1, 'Agenda Agendador', 200, 'far fa-dot-circle', 15, 21, 1),
(319, 1, 'Panel Administrador', NULL, 'fas fa-building', 1, NULL, 3),
(320, 1, 'Cuentas', 319, 'fas fa-dot', 1, 1, 1),
(321, 1, 'Materia', 319, 'fas fa-dot', 1, 4, 2),
(322, 1, 'Menu', 319, 'fas fa-dot', 1, 12, 3),
(551, 1, 'Mantención', NULL, 'fas fa-wrench', 7, NULL, 9),
(552, 1, 'Semáforo Cobranza', 551, 'far fa-dot-circle', 7, 63, 1),
(553, 1, 'Configuracion', 551, 'far fa-dot-circle', 7, 66, 2),
(771, 1, 'Canal', 551, 'far fa-dot-circle', 7, 79, 3),
(1042, 1, 'Pagos', 181, 'far fa-dot-circle', 7, 35, 2),
(1043, 1, 'Resumen', 181, 'far fa-dot-circle', 7, 38, 3),
(1226, 1, 'Pendiente', NULL, 'fas fa-handshake-slash', 7, 50, 4),
(1227, 1, 'Agenda', NULL, 'fas  fa-list-alt', 6, 21, 2),
(1228, 1, 'Clientes', NULL, 'fas fa-user-friends', 6, 24, 3),
(1229, 1, 'Desiste', NULL, 'fas fa-handshake-slash', 6, 50, 4),
(1230, 1, 'Ticket SAC', NULL, 'fas fa-tasks', 6, 68, 7),
(1231, 1, 'Canal', 244, 'far fa-dot-circle', 6, 79, 3),
(1233, 1, 'Usuario', 244, 'far fa-dot-circle', 6, 13, 4);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `menu_cabezera`
--

CREATE TABLE IF NOT EXISTS `menu_cabezera` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `menu_cabezera`
--

INSERT INTO `menu_cabezera` (`id`, `empresa_id`, `nombre`) VALUES
(1, 1, 'MainMenu'),
(6, NULL, 'MenuAdministradorCuenta'),
(7, NULL, 'MenuJefeProcesos'),
(8, NULL, 'MenuJefeAbogados'),
(9, NULL, 'MenuAgendador'),
(10, NULL, 'MenuAbogado'),
(11, NULL, 'MenuTramitador'),
(12, NULL, 'MenuCliente'),
(13, NULL, 'MenuPagos'),
(14, NULL, 'MenuCobranza'),
(15, NULL, 'MenuSecretaria');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `migration_versions`
--

CREATE TABLE IF NOT EXISTS `migration_versions` (
  `version` varchar(14) COLLATE utf8mb4_unicode_ci NOT NULL,
  `executed_at` datetime NOT NULL COMMENT '(DC2Type:datetime_immutable)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `migration_versions`
--

INSERT INTO `migration_versions` (`version`, `executed_at`) VALUES
('20201031144943', '2020-10-31 14:49:59'),
('20201031203734', '2020-10-31 20:37:51'),
('20201031204225', '2020-10-31 20:42:35'),
('20201031233237', '2020-10-31 23:34:14'),
('20201101022832', '2020-11-01 02:28:42'),
('20201101032340', '2020-11-01 03:23:54'),
('20201101142506', '2020-11-01 14:25:20'),
('20201101190316', '2020-11-01 19:03:28'),
('20201102195659', '2020-11-02 19:57:19'),
('20201102200938', '2020-11-02 20:10:02'),
('20201102201719', '2020-11-02 20:17:26'),
('20201102202710', '2020-11-02 20:27:19'),
('20201102224550', '2020-11-02 22:46:03'),
('20201103115842', '2020-11-03 11:58:54'),
('20201103121110', '2020-11-03 12:11:19'),
('20201104023944', '2020-11-04 02:39:56'),
('20201104030540', '2020-11-04 03:05:54'),
('20201104040111', '2020-11-04 04:01:34'),
('20201106031047', '2020-11-06 03:11:02'),
('20201107050904', '2020-11-07 05:09:45'),
('20201107055554', '2020-11-07 05:56:02'),
('20201108043519', '2020-11-08 04:35:35'),
('20201109052136', '2020-11-09 05:21:55');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modulo`
--

CREATE TABLE IF NOT EXISTS `modulo` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `ruta` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_alt` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `modulo`
--

INSERT INTO `modulo` (`id`, `nombre`, `ruta`, `nombre_alt`, `descripcion`) VALUES
(1, 'empresa', 'empresa_index', 'Cuentas', ' '),
(4, 'cuenta', 'cuenta_index', 'Empresas', ' '),
(5, 'modulo', 'modulo_index', 'Modulos', ' '),
(6, 'privilegio', 'privilegio_index', 'Privilegios', ' '),
(7, 'usuario', 'usuario_index', 'Usuarios', ' '),
(8, 'menu', 'menu_index', 'Menu Items', ' Items'),
(9, 'usuario_cuenta', 'usuario_cuenta_index', 'Asignar cuentas', ' '),
(10, 'privilegio_tipousuario', 'privilegio_tipousuario_index', 'Privilegios Por Perfil', 'Asignacion de privilegios agrupados por Tipo de Usuario'),
(11, 'usuario_tipo', 'usuario_tipo_index', 'Perfil Usuario', 'Perfil del Usuario'),
(12, 'menu_cabezera', 'menu_cabezera_index', 'Menu', 'Agrega Menú'),
(13, 'jefe_procesos', 'jefe_procesos_index', 'Jefe de Procesos', 'Jefe de procesos'),
(14, 'jefe_abogados', 'jefe_abogados_index', 'Jefe de Abogados', 'jefe de abogados'),
(15, 'agendadores', 'agendadores_index', 'Agendadores', 'agendadores'),
(16, 'abogados', 'abogados_index', 'Abogados', 'Abogados'),
(17, 'clientes', 'clientes_index', 'Clientes', 'Clientes'),
(18, 'agenda', 'agenda_new', 'Carga Manual', 'ingreso de leads y posibles clientes\r\n'),
(19, 'Logout', 'app_logout', 'Salir', 'SALir'),
(20, 'mis_datos', 'mis_datos_index', 'Mis Datos', 'Modifica tus datos personales'),
(21, 'panel_agendador', 'panel_agendador_index', 'Panel Agendador', 'agenda asignado al agendador'),
(22, 'dashboard', 'dashboard', 'Panel', 'Inicio de sistema'),
(23, 'panel_abogado', 'panel_abogado_index', 'Agenda Abogado', 'gestion del abogado'),
(24, 'contrato', 'contrato_index', 'Contrato', 'COntratos creados por los abogados'),
(25, 'reasignar', 'reasignar_index', 'Reasignar', 'Reasigna las agendas a otros agendadores'),
(26, 'importacion', 'importacion_index', 'Importaciones', 'Para realizar las importaciones de Leads'),
(30, 'tramitadores', 'tramitadores_index', 'Usuario Tramitadores', 'Modulo solo para usuarios en contrato'),
(31, 'nocontrata', 'nocontrata_index', 'No Contrata', 'Modulo para los no contratados\r\n'),
(32, 'nocontesta', 'nocontesta_index', 'No Contesta', 'No Contesta7'),
(33, 'administradores', 'administradores_index', 'Usuario Administrador', 'Modifica los usuarios administradores, utilizar con cautela.'),
(34, 'administrador_cuentas', 'administrador_cuentas_index', 'Usuario Administrador Cuentas', 'Usuario con privilegios Elevados, será responsable de la cuentas asignadas, con esto puede crear usuarios y gestionar los Leads'),
(35, 'pago', 'pago_index', 'Pagos', 'pago'),
(36, 'administrativo', 'administrativo_index', 'Usuario Administrativo', 'Usuario para Pagos y Cobranzza'),
(37, 'pago_finalizado', 'pago_finalizado', 'Pago Finalizado', 'Es una extension de pagos filtrando solos los contratos finalizados'),
(38, 'pago_resumen', 'pago_resumen', 'Resumen de Pagos', 'Modulo anclado al modulo Pago, los privilegios serán los de pagos'),
(39, 'cobradores', 'cobradores_index', 'Cobradores', 'Usuario de Cobranza'),
(40, 'cobranza', 'cobranza_index', 'Cobranza', 'Cobranza'),
(41, 'reporte_agendador', 'reporte_agendador', 'Reporte Agendadores', 'Reporte de Agendadores'),
(42, 'reporte_abogado', 'reporte_abogado', 'Reporte Abogados', 'Reporte de Abogados'),
(43, 'reporte', 'reporte_index', 'Reportes', 'Reportes y Efectividad'),
(44, 'comision', 'comision_index', 'Comisiones', 'Resumen y detalle de comisiones'),
(45, 'comision_agendador', 'comision_agendador', 'Comision Agendadores', 'Comision Agendadores'),
(46, 'comision_abogado', 'comision_abogado', 'Comision Abogados', 'Comisiones Abogados'),
(47, 'estadistico', 'estadistico_index', 'Estadísticos', 'Gráficos Estadísticos'),
(48, 'estadistico_marketing', 'estadistico_marketing', 'Estadísticos Marketing', 'Gráficos Estadísticos Marketing'),
(49, 'terminos', 'terminos_index', 'Términos de contrato', 'COntratos terminados '),
(50, 'desconoce', 'desconoce_index', 'Quiere desistir o desconoce', 'Quiere desistir o desconoce'),
(51, 'multas', 'multas_index', 'Multas', 'Multas'),
(52, 'cobranza_resumen', 'cobranza_resumen', 'Cobranzas Resumen', 'Resumen de cobranzas'),
(53, 'cobranza_finalizado', 'cobranza_finalizado', 'Cobranzas Finalizadas', 'Finaliadas'),
(54, 'secretaria', 'secretaria_index', 'Usuario Secretaria', 'Secretarias y Recepcionistas'),
(55, 'reporte_campania', 'reporte_campania', 'Reporte Canal', 'Reporte Canal'),
(56, 'reporte_contratos', 'reporte_contratos', 'Reporte Contratos', 'Reporte Contratos'),
(57, 'materia_index', 'materia_index', 'Materia', 'Materia'),
(58, 'estrategia_juridica_index', 'estrategia_juridica_index', 'Sub Materia', 'Sub Materias'),
(59, 'escritura', 'escritura_index', 'Escrituras', 'Escrituras'),
(60, 'reporte_desiste', 'reporte_desiste', 'Reporte Desiste', 'Reporte Desiste'),
(61, 'cobranza_excel', 'cobranza_excel', 'Cobranza Excel', 'cobranza'),
(62, 'pagos_excel', 'pagos_excel', 'Pagos excel', 'exportar Pagos excel'),
(63, 'vencimiento', 'vencimiento_index', 'Vencimiento', 'Vencimientos de cuotas\r\n'),
(64, 'aviso_morosos', 'aviso_morosos_index', 'aviso Morosos', 'excel para los morosos'),
(65, 'comision_generar_cobrador', 'comision_generar_cobrador', 'Comision Cobradores', 'Comision Cobradores'),
(66, 'configuracion', 'configuracion_index', 'Configuracion', 'COnfiguraciones'),
(67, 'max_dias_comision', 'max_dias_comision_index', 'max dias comision', 'max dias comision'),
(68, 'ticket', 'app_ticket_index', 'ticket', 'Ticket Sac'),
(69, 'ticket_new', 'app_ticket_search', 'Crear Ticket', 'crear ticket sac'),
(70, 'comision_cerradores', 'comision_cierre', 'Comisión Cerradores', 'Comision cerradores'),
(71, 'export_gerencia', 'export_gerencia_index', 'Gerencia', 'Gerencia'),
(72, 'reporte_contacto', 'reporte_contacto', 'Reporte Contactos', 'Reporte Contactos'),
(73, 'linea_tiempo', 'contrato_linea_tiempo', 'Linea de Tiempo', 'Linea de tiempo'),
(74, 'aviso_email_cuota', 'aviso_email_cuota_index', 'Aviso Email Cuotas', 'excel para los morosos'),
(75, 'aviso_sms_cuota', 'aviso_sms_cuota_index', 'Aviso sms Cuotas', 'excel para los morosos'),
(76, 'panel', 'panel_index', 'panel ', 'panel'),
(77, 'anexo', 'anexo_index', 'Anexos Contratos', 'Anexos contratos\r\n'),
(78, 'reporte_gestiones', 'reporte_gestiones', 'Reporte Gestiones', 'Reporte Gestiones'),
(79, 'Canal', 'canal_index', 'Canal', 'Canal'),
(80, 'contrato_archivos', 'contrato_archivos_index', 'Archivos de contrato', 'Archivos de contrato');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `modulo_per`
--

CREATE TABLE IF NOT EXISTS `modulo_per` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `modulo_id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=1090 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `modulo_per`
--

INSERT INTO `modulo_per` (`id`, `empresa_id`, `modulo_id`, `nombre`, `descripcion`) VALUES
(1, 1, 1, 'Cuentas', 'Configura las empresas'),
(2, 1, 4, 'Materia', 'Crea y modifica las materias'),
(3, 1, 5, 'Modulos', 'Modifica el nombre de los modulos de sistema'),
(4, 1, 6, 'Permisos', 'Asigna privilegios a los usuarios'),
(5, 1, 7, 'usuario_eliminar', ' '),
(6, 1, 8, 'Menu Items', 'Detalles del Menu'),
(7, 1, 9, 'Usuario Cuentas', 'Asignar a usuarios a cada cuenta de la empresa'),
(8, 1, 10, 'Privilegio por Perfil', 'Asignacion de privilegios agrupados por Tipo de Usuario'),
(9, 1, 11, 'Perfil', 'Perfil del Usuario'),
(10, 1, 12, 'Menu', 'Agrega Menú'),
(67, 1, 13, 'Usuario', 'Usuarios Jefes de procesos'),
(68, 1, 14, 'Jefe de Abogados', 'Usuarios jefes de abogados'),
(69, 1, 15, 'Usuario Agendador', 'Usuarios Agendadores Cuenta'),
(70, 1, 16, 'Usuario Cerrador', 'Usuarios Abogados Cuenta'),
(71, 1, 17, 'Usuario Cliente', 'Usuarios Clientes Cuenta'),
(72, 1, 18, 'Carga Manual', 'ingreso de leads y posibles clientes'),
(73, 1, 19, 'Salir', 'SAlir'),
(74, 1, 20, 'Mis Datos', 'Modifica tus datos personales'),
(75, 1, 21, 'Agenda', 'agenda asignado al agendador'),
(76, 1, 22, 'Dashboard', 'Inicio de sistema'),
(77, 1, 23, 'Agenda Abogado', 'gestion del abogado'),
(78, 1, 24, 'Clientes', 'Contratos creados por los abogados'),
(79, 1, 25, 'No Califica', 'Reasigna las agendas a otros agendadores'),
(80, 1, 26, 'Importación Agenda', 'Para realizar las importaciones de Leads'),
(84, 1, 30, 'Usuario Tramitador', 'Modulo solo para usuarios en contrato'),
(85, 1, 31, 'Papelera', 'Modulo para los no contratados'),
(86, 1, 32, 'No Contesta', 'No Contesta7'),
(87, 1, 33, 'Administrador Sistema', 'Modifica los usuarios administradores, utilizar con cautela.'),
(88, 1, 34, 'Administrador Cuentas', 'Usuario con privilegios Elevados, será responsable de la cuentas asignadas, con esto puede crear usuarios y gestionar los Leads'),
(89, 1, 35, 'Pagos', 'pago'),
(90, 1, 36, 'Usuario Administrativo', 'Usuario para Pagos y Cobranzza'),
(91, 1, 37, 'Pagos Finalizados', 'Es una extension de pagos filtrando solos los contratos finalizados'),
(92, 1, 38, 'Resumen', 'Modulo anclado al modulo Pago, los privilegios serán los de pagos'),
(93, 1, 39, 'Usuario Cobranza', 'Usuario de Cobranza'),
(94, 1, 40, 'Morosos', 'Cobranza'),
(95, 1, 41, 'Reporte Agendadores', 'Reporte de Agendadores'),
(96, 1, 42, 'Reporte Abogados', 'Reporte de Abogados'),
(97, 1, 43, 'Reportes', 'Reportes y Efectividad'),
(98, 1, 44, 'Comisiones', 'Resumen y detalle de comisiones'),
(99, 1, 45, 'Comision Agendadores', 'Comision Agendadores'),
(100, 1, 46, 'Comision Abogados', 'Comisiones Abogados'),
(101, 1, 47, 'Estadísticos', 'Gráficos Estadísticos'),
(102, 1, 48, 'Estadísticos Marketing', 'Gráficos Estadísticos Marketing'),
(103, 1, 49, 'Desistidos', 'Contratos terminados (Anexos Desiste)'),
(104, 1, 50, 'Desiste', 'Desiste o Desconoce'),
(105, 1, 51, 'Multas', 'Multas'),
(106, 1, 52, 'Cobranzas Resumen', 'Resumen de cobranzas'),
(107, 1, 53, 'Cobranzas Finalizadas', 'Finaliadas'),
(108, 1, 54, 'Usuario Secretaria', 'Secretarias y Recepcionistas'),
(109, 1, 55, 'Reporte Marketing', 'Reporte Marketing'),
(110, 1, 56, 'Reporte Contratos', 'Reporte Contratos'),
(111, 1, 57, 'Materia', 'Materia'),
(112, 1, 58, 'Sub Materia', 'Sub Materias'),
(113, 1, 59, 'Escrituras', 'Escrituras'),
(114, 1, 60, 'Reporte Desiste', 'Reporte Desiste'),
(115, 1, 61, 'Cobranza Excel', 'cobranza'),
(116, 1, 62, 'Pagos excel', 'exportar Pagos excel'),
(117, 1, 63, 'Semáforo Cobranza', 'Vencimientos de cuotas'),
(118, 1, 64, 'Aviso email morosos', 'excel para envío email morosos'),
(119, 1, 65, 'Comision Cobradores', 'Comision Cobradores'),
(120, 1, 66, 'Configuración', 'Configuraciones'),
(121, 1, 67, 'max dias comision', 'max dias comision'),
(122, 1, 68, 'Ticket SAC', 'Ticket Sac'),
(123, 1, 69, 'Nuevo Ticket', 'crear ticket sac'),
(124, 1, 70, 'Comisión Cerradores', 'Comision cerradores'),
(125, 1, 71, 'Gerencia', 'Gerencia'),
(126, 1, 72, 'Reporte Contacto', 'Reporte Contactos'),
(127, 1, 73, 'Detalle Causas', 'Linea de tiempo'),
(128, 1, 74, 'Aviso email cuotas', 'excel para los morosos'),
(129, 1, 75, 'Aviso sms cuotas', 'excel para los morosos'),
(130, 1, 76, 'Panel', 'panel'),
(131, 1, 77, 'Anexos Contratos', 'Anexos contratos\r\n'),
(132, 1, 78, 'Reporte Gestiones', 'Reporte Gestiones'),
(717, 1, 79, 'Canal', 'Canal'),
(1089, 1, 80, 'Archivos de contrato', 'Archivos de contrato');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `nacionalidad`
--

CREATE TABLE IF NOT EXISTS `nacionalidad` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `orden` int(11) NOT NULL,
  `estado` tinyint(1) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `nacionalidad`
--

INSERT INTO `nacionalidad` (`id`, `empresa_id`, `nombre`, `orden`, `estado`) VALUES
(1, 1, 'Chileno', 0, 1),
(2, 1, 'Venezolana', 0, 1),
(3, 1, 'Colombiana', 0, 1),
(4, 1, 'Haitiana', 0, 1),
(5, 1, 'Peruana', 0, 1),
(6, 1, 'Otros', 0, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago`
--

CREATE TABLE IF NOT EXISTS `pago` (
  `id` int(11) NOT NULL,
  `pago_tipo_id` int(11) DEFAULT NULL,
  `pago_canal_id` int(11) DEFAULT NULL,
  `usuario_registro_id` int(11) NOT NULL,
  `monto` int(11) NOT NULL,
  `boleta` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci,
  `fecha_pago` datetime DEFAULT NULL,
  `hora_pago` time DEFAULT NULL,
  `fecha_registro` datetime NOT NULL,
  `cuenta_corriente_id` int(11) DEFAULT NULL,
  `fecha_ingreso` date DEFAULT NULL,
  `ncomprobante` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `comprobante` longtext COLLATE utf8mb4_unicode_ci,
  `usuario_anulacion_id` int(11) DEFAULT NULL,
  `anulado` tinyint(1) DEFAULT NULL,
  `fecha_anulacion` datetime DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pago`
--

INSERT INTO `pago` (`id`, `pago_tipo_id`, `pago_canal_id`, `usuario_registro_id`, `monto`, `boleta`, `observacion`, `fecha_pago`, `hora_pago`, `fecha_registro`, `cuenta_corriente_id`, `fecha_ingreso`, `ncomprobante`, `comprobante`, `usuario_anulacion_id`, `anulado`, `fecha_anulacion`) VALUES
(1, 1, NULL, 3, 100000, NULL, 'plata por caja', '2024-03-12 19:03:00', '19:03:00', '2024-03-12 19:04:30', NULL, NULL, NULL, 'nodisponible.png', NULL, NULL, NULL),
(2, 4, 2, 3, 40000, '12345', 'recepcionado ok', '2024-03-09 19:06:00', '19:06:00', '2024-03-12 19:09:00', 4, NULL, '235965', '1710281328456_Captura de pantalla 2024-03-08 a la(s) 16.55.56.png', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago_canal`
--

CREATE TABLE IF NOT EXISTS `pago_canal` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` tinyint(1) DEFAULT NULL,
  `orden` int(11) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pago_canal`
--

INSERT INTO `pago_canal` (`id`, `empresa_id`, `nombre`, `estado`, `orden`) VALUES
(1, NULL, 'Email', 1, NULL),
(2, NULL, 'Whatsapp', 1, NULL),
(3, NULL, 'Presencial', 1, NULL),
(4, 1, 'Toku', 0, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago_cuotas`
--

CREATE TABLE IF NOT EXISTS `pago_cuotas` (
  `id` int(11) NOT NULL,
  `pago_id` int(11) NOT NULL,
  `cuota_id` int(11) NOT NULL,
  `monto` int(11) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pago_cuotas`
--

INSERT INTO `pago_cuotas` (`id`, `pago_id`, `cuota_id`, `monto`) VALUES
(1, 1, 26, 100000),
(2, 2, 26, 40000);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pago_tipo`
--

CREATE TABLE IF NOT EXISTS `pago_tipo` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `orden` int(11) DEFAULT NULL,
  `estado` tinyint(1) DEFAULT NULL,
  `is_boucher` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pago_tipo`
--

INSERT INTO `pago_tipo` (`id`, `empresa_id`, `nombre`, `orden`, `estado`, `is_boucher`) VALUES
(1, NULL, 'Efectivo', NULL, 1, 0),
(2, NULL, 'Tarjeta de Credito', NULL, 1, 1),
(3, NULL, 'Tarjeta de Debito', NULL, 1, 1),
(4, NULL, 'Transferencia', NULL, 0, 1),
(5, NULL, 'Caja Vecina', NULL, 0, 1),
(6, NULL, 'Deposito Sucursal', NULL, 1, 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pais`
--

CREATE TABLE IF NOT EXISTS `pais` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `orden` int(11) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `pais`
--

INSERT INTO `pais` (`id`, `empresa_id`, `nombre`, `orden`) VALUES
(1, 1, 'Chilena', NULL),
(2, 1, 'Venezolana', NULL),
(3, 1, 'Colombiana', NULL),
(4, 1, 'Haitiana', NULL),
(5, 1, 'Peruana', NULL),
(6, 1, 'Otra', NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `privilegio`
--

CREATE TABLE IF NOT EXISTS `privilegio` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `accion_id` int(11) NOT NULL,
  `modulo_per_id` int(11) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=9062 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `privilegio`
--

INSERT INTO `privilegio` (`id`, `usuario_id`, `accion_id`, `modulo_per_id`) VALUES
(2523, 1, 4, 1),
(2524, 1, 4, 2),
(2525, 1, 4, 3),
(2526, 1, 4, 4),
(2527, 1, 4, 5),
(2528, 1, 4, 6),
(2529, 1, 4, 7),
(2530, 1, 4, 8),
(2531, 1, 4, 9),
(2532, 1, 4, 10),
(2533, 1, 4, 67),
(2534, 1, 4, 68),
(2535, 1, 4, 69),
(2536, 1, 4, 70),
(2537, 1, 4, 71),
(2538, 1, 4, 72),
(2539, 1, 4, 73),
(2540, 1, 4, 74),
(2541, 1, 4, 75),
(2542, 1, 4, 76),
(2543, 1, 4, 77),
(2544, 1, 4, 78),
(2545, 1, 4, 79),
(2546, 1, 4, 80),
(2547, 1, 4, 84),
(2548, 1, 4, 85),
(2549, 1, 4, 86),
(2550, 1, 4, 87),
(2551, 1, 4, 88),
(2552, 1, 4, 89),
(2553, 1, 4, 90),
(2554, 1, 4, 91),
(2555, 1, 4, 92),
(2556, 1, 4, 93),
(2557, 1, 4, 94),
(2558, 1, 4, 95),
(2559, 1, 4, 96),
(2560, 1, 4, 97),
(2561, 1, 4, 98),
(2562, 1, 4, 99),
(2563, 1, 4, 100),
(2564, 1, 4, 101),
(2565, 1, 4, 102),
(2566, 1, 4, 103),
(2567, 1, 4, 104),
(2568, 1, 4, 105),
(2569, 1, 4, 106),
(2570, 1, 4, 107),
(2571, 1, 4, 108),
(2572, 1, 4, 109),
(2573, 1, 4, 110),
(2574, 1, 4, 111),
(2575, 1, 4, 112),
(2576, 1, 4, 113),
(2577, 1, 4, 114),
(2578, 1, 4, 115),
(2579, 1, 4, 116),
(2580, 1, 4, 117),
(2581, 1, 4, 118),
(2582, 1, 4, 119),
(2583, 1, 4, 120),
(2584, 1, 4, 121),
(2585, 1, 4, 122),
(2586, 1, 4, 123),
(2587, 1, 4, 124),
(2588, 1, 4, 125),
(2589, 1, 4, 126),
(2590, 1, 4, 127),
(2591, 1, 4, 128),
(2592, 1, 4, 129),
(2593, 1, 4, 130),
(2594, 1, 4, 131),
(2595, 1, 4, 132),
(8782, 2, 5, 68),
(8783, 2, 4, 70),
(8784, 2, 4, 93),
(8785, 2, 4, 67),
(8786, 2, 4, 69),
(8787, 2, 4, 4),
(8788, 2, 4, 8),
(8789, 2, 4, 9),
(8790, 2, 4, 7),
(8791, 2, 4, 72),
(8792, 2, 4, 2),
(8793, 2, 4, 74),
(8794, 2, 4, 75),
(8795, 2, 4, 77),
(8796, 2, 4, 78),
(8797, 2, 4, 79),
(8798, 2, 4, 80),
(8799, 2, 4, 85),
(8800, 2, 4, 86),
(8801, 2, 4, 105),
(8802, 2, 4, 104),
(8803, 2, 4, 103),
(8804, 2, 4, 89),
(8805, 2, 4, 92),
(8806, 2, 4, 91),
(8807, 2, 4, 94),
(8808, 2, 4, 106),
(8809, 2, 4, 107),
(8810, 2, 4, 95),
(8811, 2, 4, 96),
(8812, 2, 4, 109),
(8813, 2, 4, 110),
(8814, 2, 4, 114),
(8815, 2, 4, 99),
(8816, 2, 4, 115),
(8817, 2, 4, 116),
(8818, 2, 4, 117),
(8819, 2, 4, 118),
(8820, 2, 4, 120),
(8821, 2, 4, 119),
(8822, 2, 4, 124),
(8823, 2, 4, 122),
(8824, 2, 4, 125),
(8825, 2, 4, 126),
(8826, 2, 4, 130),
(8827, 2, 4, 131),
(8828, 2, 4, 132),
(8829, 2, 4, 84),
(8830, 2, 4, 127),
(8831, 2, 4, 1089),
(8832, 4, 5, 68),
(8833, 4, 4, 70),
(8834, 4, 4, 93),
(8835, 4, 4, 67),
(8836, 4, 4, 69),
(8837, 4, 4, 4),
(8838, 4, 4, 8),
(8839, 4, 4, 9),
(8840, 4, 4, 7),
(8841, 4, 4, 72),
(8842, 4, 4, 2),
(8843, 4, 4, 74),
(8844, 4, 4, 75),
(8845, 4, 4, 77),
(8846, 4, 4, 78),
(8847, 4, 4, 79),
(8848, 4, 4, 80),
(8849, 4, 4, 85),
(8850, 4, 4, 86),
(8851, 4, 4, 105),
(8852, 4, 4, 104),
(8853, 4, 4, 103),
(8854, 4, 4, 89),
(8855, 4, 4, 92),
(8856, 4, 4, 91),
(8857, 4, 4, 94),
(8858, 4, 4, 106),
(8859, 4, 4, 107),
(8860, 4, 4, 95),
(8861, 4, 4, 96),
(8862, 4, 4, 109),
(8863, 4, 4, 110),
(8864, 4, 4, 114),
(8865, 4, 4, 99),
(8866, 4, 4, 115),
(8867, 4, 4, 116),
(8868, 4, 4, 117),
(8869, 4, 4, 118),
(8870, 4, 4, 120),
(8871, 4, 4, 119),
(8872, 4, 4, 124),
(8873, 4, 4, 122),
(8874, 4, 4, 125),
(8875, 4, 4, 126),
(8876, 4, 4, 130),
(8877, 4, 4, 131),
(8878, 4, 4, 132),
(8879, 4, 4, 84),
(8880, 4, 4, 127),
(8881, 4, 4, 1089),
(8882, 5, 4, 69),
(8883, 5, 4, 67),
(8884, 5, 4, 75),
(8885, 5, 4, 74),
(8886, 5, 4, 71),
(8887, 5, 4, 78),
(8888, 5, 4, 79),
(8889, 5, 4, 80),
(8890, 5, 4, 72),
(8891, 5, 4, 85),
(8892, 5, 4, 4),
(8893, 5, 4, 70),
(8894, 5, 4, 86),
(8895, 5, 4, 77),
(8896, 5, 4, 90),
(8897, 5, 4, 93),
(8898, 5, 4, 104),
(8899, 5, 4, 103),
(8900, 5, 4, 89),
(8901, 5, 4, 92),
(8902, 5, 4, 91),
(8903, 5, 4, 105),
(8904, 5, 4, 94),
(8905, 5, 1, 95),
(8906, 5, 1, 109),
(8907, 5, 4, 99),
(8908, 5, 4, 115),
(8909, 5, 1, 116),
(8910, 5, 4, 119),
(8911, 5, 4, 123),
(8912, 5, 4, 122),
(8913, 5, 1, 110),
(8914, 5, 1, 126),
(8915, 5, 4, 127),
(8916, 5, 4, 84),
(8917, 5, 1, 124),
(8918, 5, 1, 96),
(8919, 5, 1, 114),
(8920, 5, 4, 108),
(8921, 5, 4, 131),
(8922, 5, 4, 130),
(8923, 5, 4, 132),
(8924, 5, 4, 717),
(8925, 5, 4, 1089),
(8926, 3, 4, 69),
(8927, 3, 4, 67),
(8928, 3, 4, 75),
(8929, 3, 4, 74),
(8930, 3, 4, 71),
(8931, 3, 4, 78),
(8932, 3, 4, 79),
(8933, 3, 4, 80),
(8934, 3, 4, 72),
(8935, 3, 4, 85),
(8936, 3, 4, 4),
(8937, 3, 4, 70),
(8938, 3, 4, 86),
(8939, 3, 4, 77),
(8940, 3, 4, 90),
(8941, 3, 4, 93),
(8942, 3, 4, 104),
(8943, 3, 4, 103),
(8944, 3, 4, 89),
(8945, 3, 4, 92),
(8946, 3, 4, 91),
(8947, 3, 4, 105),
(8948, 3, 4, 94),
(8949, 3, 1, 95),
(8950, 3, 1, 109),
(8951, 3, 4, 99),
(8952, 3, 4, 115),
(8953, 3, 1, 116),
(8954, 3, 4, 119),
(8955, 3, 4, 123),
(8956, 3, 4, 122),
(8957, 3, 1, 110),
(8958, 3, 1, 126),
(8959, 3, 4, 127),
(8960, 3, 4, 84),
(8961, 3, 1, 124),
(8962, 3, 1, 96),
(8963, 3, 1, 114),
(8964, 3, 4, 108),
(8965, 3, 4, 131),
(8966, 3, 4, 130),
(8967, 3, 4, 132),
(8968, 3, 4, 717),
(8969, 3, 4, 1089),
(8970, 3, 4, 120),
(8971, 5, 4, 120),
(8972, 11, 4, 69),
(8973, 11, 4, 67),
(8974, 11, 4, 75),
(8975, 11, 4, 74),
(8976, 11, 4, 71),
(8977, 11, 4, 78),
(8978, 11, 4, 79),
(8979, 11, 4, 80),
(8980, 11, 4, 72),
(8981, 11, 4, 85),
(8982, 11, 4, 4),
(8983, 11, 4, 70),
(8984, 11, 4, 86),
(8985, 11, 4, 77),
(8986, 11, 4, 90),
(8987, 11, 4, 93),
(8988, 11, 4, 104),
(8989, 11, 4, 103),
(8990, 11, 4, 89),
(8991, 11, 4, 92),
(8992, 11, 4, 91),
(8993, 11, 4, 105),
(8994, 11, 4, 94),
(8995, 11, 1, 95),
(8996, 11, 1, 109),
(8997, 11, 4, 99),
(8998, 11, 4, 115),
(8999, 11, 1, 116),
(9000, 11, 4, 119),
(9001, 11, 4, 123),
(9002, 11, 4, 122),
(9003, 11, 1, 110),
(9004, 11, 1, 126),
(9005, 11, 4, 127),
(9006, 11, 4, 84),
(9007, 11, 1, 124),
(9008, 11, 1, 96),
(9009, 11, 1, 114),
(9010, 11, 4, 108),
(9011, 11, 4, 131),
(9012, 11, 4, 130),
(9013, 11, 4, 132),
(9014, 11, 4, 717),
(9015, 11, 4, 1089),
(9016, 11, 4, 120),
(9017, 13, 4, 69),
(9018, 13, 4, 67),
(9019, 13, 4, 75),
(9020, 13, 4, 74),
(9021, 13, 4, 71),
(9022, 13, 4, 78),
(9023, 13, 4, 79),
(9024, 13, 4, 80),
(9025, 13, 4, 72),
(9026, 13, 4, 85),
(9027, 13, 4, 4),
(9028, 13, 4, 70),
(9029, 13, 4, 86),
(9030, 13, 4, 77),
(9031, 13, 4, 90),
(9032, 13, 4, 93),
(9033, 13, 4, 104),
(9034, 13, 4, 103),
(9035, 13, 4, 89),
(9036, 13, 4, 92),
(9037, 13, 4, 91),
(9038, 13, 4, 105),
(9039, 13, 4, 94),
(9040, 13, 1, 95),
(9041, 13, 1, 109),
(9042, 13, 4, 99),
(9043, 13, 4, 115),
(9044, 13, 1, 116),
(9045, 13, 4, 119),
(9046, 13, 4, 123),
(9047, 13, 4, 122),
(9048, 13, 1, 110),
(9049, 13, 1, 126),
(9050, 13, 4, 127),
(9051, 13, 4, 84),
(9052, 13, 1, 124),
(9053, 13, 1, 96),
(9054, 13, 1, 114),
(9055, 13, 4, 108),
(9056, 13, 4, 131),
(9057, 13, 4, 130),
(9058, 13, 4, 132),
(9059, 13, 4, 717),
(9060, 13, 4, 1089),
(9061, 13, 4, 120);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `privilegio_tipousuario`
--

CREATE TABLE IF NOT EXISTS `privilegio_tipousuario` (
  `id` int(11) NOT NULL,
  `accion_id` int(11) NOT NULL,
  `tipousuario_id` int(11) NOT NULL,
  `modulo_per_id` int(11) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=2481 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `privilegio_tipousuario`
--

INSERT INTO `privilegio_tipousuario` (`id`, `accion_id`, `tipousuario_id`, `modulo_per_id`) VALUES
(44, 4, 3, 69),
(45, 4, 3, 67),
(46, 4, 3, 75),
(48, 4, 3, 74),
(50, 4, 3, 69),
(51, 4, 3, 71),
(52, 4, 4, 74),
(53, 4, 4, 70),
(54, 4, 4, 71),
(55, 4, 4, 77),
(56, 4, 5, 74),
(57, 4, 5, 75),
(58, 4, 6, 74),
(59, 4, 6, 77),
(61, 4, 3, 78),
(62, 4, 4, 78),
(63, 3, 6, 78),
(64, 4, 3, 79),
(66, 4, 3, 80),
(71, 4, 7, 74),
(72, 4, 7, 73),
(73, 4, 9, 74),
(74, 4, 9, 73),
(75, 1, 5, 78),
(80, 4, 3, 72),
(82, 4, 5, 72),
(83, 4, 4, 84),
(87, 4, 3, 85),
(88, 4, 3, 4),
(89, 4, 4, 4),
(90, 4, 3, 70),
(92, 4, 3, 86),
(93, 4, 3, 77),
(94, 3, 7, 78),
(112, 4, 3, 90),
(113, 4, 3, 93),
(114, 4, 3, 104),
(115, 4, 3, 103),
(116, 4, 3, 89),
(117, 4, 3, 92),
(118, 4, 3, 91),
(119, 4, 11, 74),
(120, 4, 11, 89),
(121, 4, 11, 92),
(122, 4, 11, 91),
(123, 3, 11, 105),
(124, 4, 11, 73),
(125, 4, 3, 105),
(126, 4, 12, 74),
(127, 4, 12, 94),
(128, 4, 12, 104),
(129, 4, 12, 73),
(130, 3, 7, 103),
(131, 4, 4, 103),
(132, 4, 6, 73),
(133, 3, 6, 103),
(134, 4, 12, 103),
(135, 4, 3, 94),
(138, 3, 12, 78),
(139, 1, 4, 104),
(142, 4, 13, 74),
(143, 4, 13, 72),
(144, 1, 13, 78),
(145, 1, 13, 73),
(148, 4, 13, 75),
(149, 1, 3, 95),
(150, 1, 3, 109),
(152, 5, 11, 104),
(153, 5, 11, 103),
(154, 4, 4, 96),
(157, 1, 7, 104),
(158, 1, 6, 89),
(159, 1, 7, 89),
(160, 1, 13, 89),
(161, 1, 13, 91),
(162, 4, 3, 99),
(165, 4, 4, 115),
(166, 4, 3, 115),
(167, 1, 4, 89),
(168, 1, 4, 91),
(169, 1, 4, 94),
(170, 4, 4, 115),
(171, 5, 6, 116),
(173, 1, 4, 116),
(175, 3, 13, 94),
(176, 1, 13, 109),
(177, 1, 3, 116),
(179, 4, 13, 104),
(180, 4, 13, 103),
(183, 4, 3, 119),
(184, 4, 12, 119),
(186, 4, 12, 123),
(187, 4, 12, 122),
(188, 4, 11, 123),
(189, 4, 11, 122),
(190, 4, 13, 123),
(191, 4, 13, 122),
(192, 4, 7, 123),
(193, 4, 7, 122),
(194, 4, 4, 123),
(195, 4, 4, 122),
(196, 4, 6, 123),
(197, 4, 6, 122),
(198, 4, 3, 123),
(199, 4, 3, 122),
(200, 4, 5, 123),
(201, 4, 5, 122),
(202, 1, 11, 78),
(206, 1, 3, 110),
(207, 1, 3, 126),
(209, 4, 7, 127),
(212, 1, 13, 128),
(213, 1, 13, 129),
(215, 4, 3, 127),
(216, 4, 3, 84),
(217, 4, 13, 92),
(218, 1, 3, 124),
(219, 1, 3, 96),
(220, 1, 3, 110),
(221, 1, 3, 114),
(222, 4, 3, 108),
(223, 4, 13, 105),
(225, 4, 3, 131),
(226, 4, 6, 131),
(227, 4, 3, 130),
(229, 4, 3, 132),
(230, 4, 8, 8),
(231, 4, 8, 4),
(232, 4, 8, 2),
(233, 4, 8, 5),
(234, 4, 8, 10),
(235, 4, 8, 6),
(610, 5, 1, 68),
(611, 4, 1, 70),
(612, 4, 1, 93),
(687, 4, 1, 67),
(688, 4, 1, 69),
(689, 4, 1, 4),
(690, 4, 1, 8),
(691, 4, 1, 9),
(692, 4, 1, 7),
(693, 4, 1, 72),
(694, 4, 1, 2),
(695, 4, 1, 74),
(696, 4, 1, 75),
(697, 4, 1, 77),
(698, 4, 1, 78),
(699, 4, 1, 79),
(700, 4, 1, 80),
(701, 4, 1, 85),
(702, 4, 1, 86),
(703, 4, 1, 105),
(704, 4, 1, 104),
(705, 4, 1, 103),
(706, 4, 1, 89),
(707, 4, 1, 92),
(708, 4, 1, 91),
(709, 4, 1, 94),
(710, 4, 1, 106),
(711, 4, 1, 107),
(712, 4, 1, 95),
(713, 4, 1, 96),
(714, 4, 1, 109),
(715, 4, 1, 110),
(716, 4, 1, 114),
(717, 4, 1, 99),
(718, 4, 1, 115),
(719, 4, 1, 116),
(720, 4, 1, 117),
(721, 4, 1, 118),
(722, 4, 1, 120),
(723, 4, 1, 119),
(724, 4, 1, 124),
(725, 4, 1, 122),
(726, 4, 1, 125),
(969, 4, 1, 126),
(972, 4, 1, 130),
(973, 4, 1, 131),
(974, 4, 1, 132),
(975, 4, 1, 84),
(976, 4, 1, 127),
(1225, 4, 3, 717),
(2478, 4, 3, 1089),
(2479, 4, 1, 1089),
(2480, 4, 3, 120);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recordatorio`
--

CREATE TABLE IF NOT EXISTS `recordatorio` (
  `id` int(11) NOT NULL,
  `contrato_id` int(11) NOT NULL,
  `usuario_registro_id` int(11) DEFAULT NULL,
  `tipo_id` int(11) NOT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `fecha_creacion` datetime NOT NULL,
  `fecha_aviso` date NOT NULL,
  `leido` tinyint(4) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `recordatorio`
--

INSERT INTO `recordatorio` (`id`, `contrato_id`, `usuario_registro_id`, `tipo_id`, `observacion`, `fecha_creacion`, `fecha_aviso`, `leido`) VALUES
(1, 3, 3, 2, 'Debo presentar escritos', '2024-03-08 18:17:29', '2024-03-11', 1),
(2, 3, 3, 3, 'Presentarme con cliente', '2024-03-08 18:19:01', '2024-03-12', 1),
(3, 3, 3, 3, 'vence plazo ci', '2024-03-11 16:43:24', '2024-03-13', 1),
(4, 3, 3, 1, 'ir con JR', '2024-03-11 16:44:00', '2024-03-12', 1),
(5, 5, 3, 1, 'debo presentarme con Isaac', '2024-03-12 18:50:17', '2024-03-15', 0),
(6, 5, 3, 4, 'Cancelada', '2024-03-15 10:42:51', '2024-03-15', 0),
(7, 5, 11, 2, 'Debo realizar escritos para audiencia', '2024-03-15 10:44:11', '2024-03-15', 0),
(8, 7, 3, 4, 'Recepción de CI', '2024-03-15 17:40:42', '2024-03-15', 0),
(9, 7, 11, 2, 'Subir escrito', '2024-03-15 17:42:13', '2024-03-15', 0),
(10, 11, 3, 2, 'eretr', '2024-04-08 19:47:43', '2024-04-10', 0),
(11, 11, 3, 1, 'esscrito', '2024-04-08 20:10:49', '2024-04-11', 0),
(12, 12, 3, 1, '15:00 hrs', '2024-04-09 11:58:36', '2024-04-09', 0);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `recordatorio_tipo`
--

CREATE TABLE IF NOT EXISTS `recordatorio_tipo` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` tinyint(1) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `recordatorio_tipo`
--

INSERT INTO `recordatorio_tipo` (`id`, `empresa_id`, `nombre`, `estado`) VALUES
(1, 1, 'Audencia', 1),
(2, 1, 'Escrito', 1),
(3, 1, 'Plazos', 1),
(4, 1, 'Otros', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `region`
--

CREATE TABLE IF NOT EXISTS `region` (
  `id` int(11) NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `codigo` varchar(3) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `region`
--

INSERT INTO `region` (`id`, `nombre`, `codigo`) VALUES
(1, 'Tarapacá', '01'),
(2, 'Antofagasta', '02'),
(3, 'Atacama', '03'),
(4, 'Coquimbo', '04'),
(5, 'Valparaíso', '05'),
(6, 'Libertador General Bernardo O`Higgins', '06'),
(7, 'Maule', '07'),
(8, 'Biobío', '08'),
(9, 'La Araucanía', '09'),
(10, 'Los Lagos', '10'),
(11, 'Aysén del General Carlos Ibáñez del Campo', '11'),
(12, 'Magallanes y de la Antártica Chilena', '12'),
(13, 'Metropolitana de Santiago', '13'),
(14, 'Los Ríos', '14'),
(15, 'Arica y Parinacota', '15');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reset_password_request`
--

CREATE TABLE IF NOT EXISTS `reset_password_request` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `selector` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `hashed_token` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `requested_at` datetime NOT NULL COMMENT '(DC2Type:datetime_immutable)',
  `expires_at` datetime NOT NULL COMMENT '(DC2Type:datetime_immutable)'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `reunion`
--

CREATE TABLE IF NOT EXISTS `reunion` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `reunion`
--

INSERT INTO `reunion` (`id`, `empresa_id`, `nombre`) VALUES
(1, NULL, 'Presencial'),
(2, NULL, 'Telefónicamente');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `situacion_laboral`
--

CREATE TABLE IF NOT EXISTS `situacion_laboral` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `situacion_laboral`
--

INSERT INTO `situacion_laboral` (`id`, `empresa_id`, `nombre`) VALUES
(1, NULL, 'Dependiente'),
(2, NULL, 'Independiente'),
(3, NULL, 'Jubilado(a)'),
(4, NULL, 'Cesante');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `sucursal`
--

CREATE TABLE IF NOT EXISTS `sucursal` (
  `id` int(11) NOT NULL,
  `cuenta_id` int(11) DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `sucursal`
--

INSERT INTO `sucursal` (`id`, `cuenta_id`, `nombre`) VALUES
(1, 1, 'Santiago');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ticket`
--

CREATE TABLE IF NOT EXISTS `ticket` (
  `id` int(11) NOT NULL,
  `contrato_id` int(11) NOT NULL,
  `origen_id` int(11) NOT NULL,
  `destino_id` int(11) DEFAULT NULL,
  `encargado_id` int(11) DEFAULT NULL,
  `motivo` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `respuesta` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `detalle_cierre` varchar(200) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_nuevo` datetime NOT NULL,
  `fecha_asignado` datetime DEFAULT NULL,
  `fecha_respuesta` datetime DEFAULT NULL,
  `fecha_cierre` datetime DEFAULT NULL,
  `folio` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `estado_id` int(11) DEFAULT NULL,
  `folio_sac` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `ticket`
--

INSERT INTO `ticket` (`id`, `contrato_id`, `origen_id`, `destino_id`, `encargado_id`, `motivo`, `respuesta`, `detalle_cierre`, `fecha_nuevo`, `fecha_asignado`, `fecha_respuesta`, `fecha_cierre`, `folio`, `empresa_id`, `estado_id`, `folio_sac`) VALUES
(1, 4, 3, 3, 3, 'cliente de Isaac reclama que no lo llama', 'cliente grosero', NULL, '2024-03-12 19:18:33', '2024-03-12 19:18:57', NULL, '2024-03-12 19:19:16', 0, 1, 4, 'S0-4');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ticket_estado`
--

CREATE TABLE IF NOT EXISTS `ticket_estado` (
  `id` int(11) NOT NULL,
  `nombre` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `icon` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `color` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `ticket_estado`
--

INSERT INTO `ticket_estado` (`id`, `nombre`, `icon`, `color`) VALUES
(1, 'Nuevo', 'fas fa-retweet', 'warning'),
(2, 'Pendiente', 'fas fa-handshake', 'success'),
(3, 'Resuelto', 'fas fa-handshake', 'success'),
(4, 'Finalizado', 'fas fa-handshake', 'success');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `ticket_historial`
--

CREATE TABLE IF NOT EXISTS `ticket_historial` (
  `id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `usuario_registro_id` int(11) NOT NULL,
  `observacion` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado_id` int(11) DEFAULT NULL,
  `fecha` datetime DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `ticket_historial`
--

INSERT INTO `ticket_historial` (`id`, `ticket_id`, `usuario_registro_id`, `observacion`, `estado_id`, `fecha`) VALUES
(1, 1, 3, 'cliente de Isaac reclama que no lo llama', NULL, NULL),
(2, 1, 3, 'revisar caso', 2, '2024-03-12 19:18:57'),
(3, 1, 3, 'cliente grosero', 4, '2024-03-12 19:19:16');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario`
--

CREATE TABLE IF NOT EXISTS `usuario` (
  `id` int(11) NOT NULL,
  `usuario_tipo_id` int(11) NOT NULL,
  `username` varchar(180) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `estado` tinyint(1) NOT NULL,
  `fecha_activacion` datetime NOT NULL,
  `correo` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` longtext COLLATE utf8mb4_unicode_ci,
  `empresa_actual` int(11) DEFAULT NULL,
  `categoria_id` int(11) DEFAULT NULL,
  `status_id` int(11) DEFAULT NULL,
  `fecha_no_disponible` datetime DEFAULT NULL,
  `whatsapp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `telefono` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rut` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `direccion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sexo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_documento_id` int(11) DEFAULT NULL,
  `color` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_ant` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lunes` tinyint(1) DEFAULT NULL,
  `lunes_start` time DEFAULT NULL,
  `lunes_end` time DEFAULT NULL,
  `martes` tinyint(1) DEFAULT NULL,
  `martes_start` time DEFAULT NULL,
  `martes_end` time DEFAULT NULL,
  `miercoles` tinyint(1) DEFAULT NULL,
  `miercoles_start` time DEFAULT NULL,
  `miercoles_end` time DEFAULT NULL,
  `jueves` tinyint(1) DEFAULT NULL,
  `jueves_start` time DEFAULT NULL,
  `jueves_end` time DEFAULT NULL,
  `viernes` tinyint(1) DEFAULT NULL,
  `viernes_start` time DEFAULT NULL,
  `viernes_end` time DEFAULT NULL,
  `sabado` tinyint(1) DEFAULT NULL,
  `sabado_start` time DEFAULT NULL,
  `sabado_end` time DEFAULT NULL,
  `domingo` tinyint(1) DEFAULT NULL,
  `domingo_start` time DEFAULT NULL,
  `domingo_end` time DEFAULT NULL,
  `sobrecupo` int(11) DEFAULT NULL,
  `lotes` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin,
  `toku_id` longtext COLLATE utf8mb4_unicode_ci,
  `fecha_nacimiento` date DEFAULT NULL,
  `fecha_aviso` date DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario`
--

INSERT INTO `usuario` (`id`, `usuario_tipo_id`, `username`, `password`, `nombre`, `estado`, `fecha_activacion`, `correo`, `token`, `empresa_actual`, `categoria_id`, `status_id`, `fecha_no_disponible`, `whatsapp`, `telefono`, `rut`, `direccion`, `sexo`, `tipo_documento_id`, `color`, `password_ant`, `lunes`, `lunes_start`, `lunes_end`, `martes`, `martes_start`, `martes_end`, `miercoles`, `miercoles_start`, `miercoles_end`, `jueves`, `jueves_start`, `jueves_end`, `viernes`, `viernes_start`, `viernes_end`, `sabado`, `sabado_start`, `sabado_end`, `domingo`, `domingo_start`, `domingo_end`, `sobrecupo`, `lotes`, `toku_id`, `fecha_nacimiento`, `fecha_aviso`) VALUES
(1, 8, 'admin', '$2y$04$IKSwrPJkc.Om72LnFvNQT.q8TTAIDkBOyAaPXmea7x0XG2g2k5zB.', 'Administrador', 1, '2020-10-31 00:00:00', 'jromero@proyectosti.cl', NULL, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2024-04-24'),
(2, 1, 'admin1', '$2y$04$ReXupODGE39FmL0JnpUEVOqNtFq65L3Q0EBQcjuUxQTZpsjdiHuxO', 'Administrador', 1, '2024-02-03 00:00:00', 'hans@codifica.cl', NULL, 1, NULL, NULL, NULL, '(+56 9) 9614 9647', '(+56 9) 9614 9647', '14.197.139-5', 'Padre Mariano 82 oficina 604', 'Masculino', 1, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, '1982-01-01', '2024-04-03'),
(3, 3, 'hans1', '$2y$04$Mz8oEYaWvSoWAE3Anp8zz.3lAelqjWkAwAhOXrjdrHjHb2fnHreSG', 'Hans Zúñiga', 1, '2024-01-01 00:00:00', 'hans@codifica.cl', NULL, 1, NULL, NULL, NULL, '(+56 9) 9614 9647', '(+56 9) 9614 9647', '14.197.139-5', 'Padre Mariano 82 oficina 604', 'Masculino', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, '1981-07-29', '2024-07-23'),
(4, 1, 'admin2', '$2y$04$E2.4XU67e8J.DQcfw/ltQO7HZWzTnXUn0rXypIttZ0tnxrkMmK.Qu', 'Administrador', 1, '2024-02-15 00:00:00', 'ceronolguin@gmail.com', NULL, 2, NULL, NULL, NULL, '(+56 9) 5647 2042', '(+56 9) 5647 2042', '11.605.881-2', 'Huérfanos 1160 oficina 616, Santiago', 'Masculino', 1, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, '1970-07-13', '2024-04-03'),
(5, 3, 'aceron2', '$2y$04$PcScSpnR2fRkMcmL.bieY.Fzup4JeWglY34BHd0c8yxZKm/3q2mgi', 'Alejandro Cerón', 1, '2024-03-15 00:00:00', 'ceronolguin@gmail.com', NULL, 2, NULL, NULL, NULL, '(+56 9) 5647 2042', '(+56 9) 5647 2042', '11.605.881-2', 'Huérfanos 1160 oficina 616, Santiago', 'Masculino', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, '1970-07-13', '2024-04-12'),
(6, 9, 'jp@jpo.cl', '$2y$04$8BZc9ttJvSoEW176KNMLjOsnKI6t7GRpvBghDSDyt7ALlXJQOto1m', 'Juan Pedro', 1, '2024-03-08 14:02:52', 'jp@jpo.cl', NULL, 1, NULL, NULL, NULL, NULL, '+56876456546', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, NULL, NULL),
(7, 9, 'af@af.cl', '$2y$04$y4qDtuqieEVPRo.0qEhrFeM1psKc5/ZX3W7JWBAlMyUEtC23a/4qe', 'Ana Sofía', 1, '2024-03-08 17:28:47', 'af@af.cl', NULL, 1, NULL, NULL, NULL, NULL, '+56736234262', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, NULL, NULL),
(8, 9, 'pl@pl.cl', '$2y$04$ss9KonrXVIOvYxqOm7lLH.q3gDs9FP.78Cl0u8RXdT7qCqSfZFWr2', 'Pedro Lopez', 1, '2024-03-08 17:50:51', 'pl@pl.cl', NULL, 1, NULL, NULL, NULL, NULL, '+56736535272', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, NULL, NULL),
(9, 9, 'jfprimero1010@hotmail.com', '$2y$04$g1g645sKxkz/ub4JGO47eePQRM/uELnqNJiaWfkiqxKVgWDjpmkPm', 'JUAN FRANCISCO PRIMERO', 1, '2024-03-09 08:49:52', 'jfprimero1010@hotmail.com', NULL, 1, NULL, NULL, NULL, NULL, '+56977887788', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, NULL, NULL),
(10, 9, 'jp@jp.cl', '$2y$04$4YkyKiYgzdiHGJLi7e1OieOlFKbmkP/3D1xSjF6e9bRMpBhvnkSJy', 'Juan Pedro Leyton', 1, '2024-03-12 18:48:22', 'jp@jp.cl', NULL, 1, NULL, NULL, NULL, NULL, '+56837363738', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, NULL, NULL),
(11, 3, 'fcortes1', '$2y$04$DsCfJwZSDC4MF3tMdQmQju.g4Y5XD9rzRycFRUxwIEs4OauSJpaRC', 'Fernando Cortes', 1, '2021-07-21 00:00:00', 'fcortes@codifica.cl', NULL, 1, NULL, NULL, NULL, '(+56 9) 5725 1877', '(+56 9) 5725 1877', '09.704.412-0', 'Altos del Carmen E29 Huechuraba', 'Masculino', 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, '1966-05-02', '2024-04-02'),
(12, 9, 'h@h.cl', '$2y$04$fi5M/04qjzcFf.D5Z5gezOHrKi2.C2mU3dZIQlI0rNxItRlQNqaKu', 'Tomas Perez', 1, '2024-03-15 17:37:17', 'h@h.cl', NULL, 1, NULL, NULL, NULL, NULL, '+56625266262', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, NULL, NULL),
(13, 3, 'ifoo2', '$2y$04$4Of5xAqJR9urL9eFJc8r5OssaSjoR84uTyNNMTehl5hafsxCiLiKq', 'Isaac Foo', 1, '2024-03-15 00:00:00', 'isaacfoo.abogado@gmail.com', NULL, 2, NULL, NULL, NULL, '(+56 9) 6166 5770', '(+56 9) 6166 5770', '16.574.637-6', 'Avenida el Maiten 3151, Viña del Mar', 'Masculino', 1, NULL, '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, '1987-05-13', '2024-04-03'),
(14, 9, 'tl@tl.cl', '$2y$04$HexWM4VQGgBlckMkffXAa.e4ZyRs4coUCztquyT3zfYOZLQuiSDGC', 'Tomas Larrain', 1, '2024-03-17 22:43:46', 'tl@tl.cl', NULL, 1, NULL, NULL, NULL, NULL, '+56726353673', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, NULL, NULL),
(15, 9, 'm@m.cl', '$2y$04$jdJYQCHhXFrPzsSB7tw44.n0Z371TO3TZNTO5m9Raez8cd.ZUDK6.', 'Yarela Jessica', 1, '2024-04-08 13:07:52', 'm@m.cl', NULL, 1, NULL, NULL, NULL, NULL, '+56721625237', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, NULL, NULL),
(16, 9, 't@t.cl', '$2y$04$hEZ71xitN3tYLbTwL4jK7.J1aGqSYyYHU3G3fa1/Ynrg34LUofzZm', 'Alonso Leyton', 1, '2024-04-08 17:03:34', 't@t.cl', NULL, 1, NULL, NULL, NULL, NULL, '+56999888888', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, NULL, NULL),
(17, 9, 'fl@fl.cl', '$2y$04$YQ.PnBxsFBOlg4wravoFkOj0D4CveaBfX7GDOZqe178p6lDe/PURC', 'Fernando Larrain', 1, '2024-04-09 22:25:26', 'fl@fl.cl', NULL, 1, NULL, NULL, NULL, NULL, '+56726346382', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, NULL, NULL),
(18, 9, 'j@j.cl', '$2y$04$iOabnXaDGeCXPB9BYOTXTuJ6EuA1aVnNl.tTcVLicvWOeyJw4TpyK', 'Alonso Ignacio', 1, '2024-04-09 22:45:06', 'j@j.cl', NULL, 1, NULL, NULL, NULL, NULL, '+56999999999', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, NULL, NULL),
(19, 9, 'kk@cc.cl', '$2y$04$fTv8YNS.jn7PY6fqjxB4aunai6t2E4LTEmunUaqJ4wQjdMzGre0Ye', 'Alonso Ignacio', 1, '2024-04-10 20:19:27', 'kk@cc.cl', NULL, 1, NULL, NULL, NULL, NULL, '+56999999985', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '[]', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_cartera`
--

CREATE TABLE IF NOT EXISTS `usuario_cartera` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `cartera_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_categoria`
--

CREATE TABLE IF NOT EXISTS `usuario_categoria` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `n_leads` int(11) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario_categoria`
--

INSERT INTO `usuario_categoria` (`id`, `empresa_id`, `nombre`, `n_leads`) VALUES
(1, 1, 'Experto', 3),
(2, 1, 'Medio', 2),
(3, 1, 'Novato', 1),
(24, 2, 'Nivel 1', 1);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_cuenta`
--

CREATE TABLE IF NOT EXISTS `usuario_cuenta` (
  `id` int(11) NOT NULL,
  `cuenta_id` int(11) DEFAULT NULL,
  `usuario_id` int(11) DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=106827 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario_cuenta`
--

INSERT INTO `usuario_cuenta` (`id`, `cuenta_id`, `usuario_id`) VALUES
(1, 1, 1),
(106706, 28, 1),
(106735, 29, 1),
(106744, 1, NULL),
(106745, 2, NULL),
(106746, 3, NULL),
(106747, 4, NULL),
(106748, 7, NULL),
(106749, 30, 1),
(106750, 1, NULL),
(106751, 2, NULL),
(106752, 3, NULL),
(106753, 7, NULL),
(106754, 1, NULL),
(106755, 2, NULL),
(106756, 3, NULL),
(106757, 7, NULL),
(106758, 1, NULL),
(106759, 2, NULL),
(106760, 3, NULL),
(106761, 7, NULL),
(106762, 1, NULL),
(106763, 2, NULL),
(106764, 3, NULL),
(106765, 4, NULL),
(106766, 7, NULL),
(106767, 1, NULL),
(106768, 2, NULL),
(106769, 3, NULL),
(106770, 7, NULL),
(106771, 1, 2),
(106772, 2, 2),
(106773, 3, 2),
(106774, 4, 2),
(106775, 7, 2),
(106776, 1, NULL),
(106777, 2, NULL),
(106778, 3, NULL),
(106779, 7, NULL),
(106780, 1, NULL),
(106781, 2, NULL),
(106782, 3, NULL),
(106783, 7, NULL),
(106784, 1, NULL),
(106785, 2, NULL),
(106786, 3, NULL),
(106787, 7, NULL),
(106788, 1, 11),
(106789, 2, 11),
(106790, 3, 11),
(106791, 4, 11),
(106792, 7, 11),
(106793, 1, 4),
(106794, 2, 4),
(106795, 3, 4),
(106796, 4, 4),
(106797, 7, 4),
(106798, 1, NULL),
(106799, 2, NULL),
(106800, 4, NULL),
(106801, 7, NULL),
(106802, 1, NULL),
(106803, 2, NULL),
(106804, 4, NULL),
(106805, 7, NULL),
(106806, 1, NULL),
(106807, 2, NULL),
(106808, 4, NULL),
(106809, 7, NULL),
(106810, 1, NULL),
(106811, 2, NULL),
(106812, 4, NULL),
(106813, 7, NULL),
(106814, 1, 5),
(106815, 2, 5),
(106816, 4, 5),
(106817, 7, 5),
(106818, 1, 13),
(106819, 2, 13),
(106820, 4, 13),
(106821, 7, 13),
(106822, 1, 3),
(106823, 2, 3),
(106824, 3, 3),
(106825, 4, 3),
(106826, 7, 3);

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_lote`
--

CREATE TABLE IF NOT EXISTS `usuario_lote` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `lote_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_no_disponible`
--

CREATE TABLE IF NOT EXISTS `usuario_no_disponible` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) DEFAULT NULL,
  `fecha` date NOT NULL,
  `hora_inicio` time NOT NULL,
  `hora_fin` time NOT NULL,
  `fecha_inicio` date DEFAULT NULL,
  `fecha_fin` date DEFAULT NULL,
  `anio` int(11) DEFAULT NULL,
  `mes` int(11) DEFAULT NULL,
  `dia` int(11) DEFAULT NULL,
  `concepto` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_status`
--

CREATE TABLE IF NOT EXISTS `usuario_status` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario_status`
--

INSERT INTO `usuario_status` (`id`, `nombre`) VALUES
(1, 'Disponible'),
(2, 'No Disponible');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_tipo`
--

CREATE TABLE IF NOT EXISTS `usuario_tipo` (
  `id` int(11) NOT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `orden` int(11) DEFAULT NULL,
  `fijar` tinyint(1) NOT NULL,
  `nombre_interno` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `menu_cabezera_id` int(11) DEFAULT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `statues` longtext COLLATE utf8mb4_unicode_ci COMMENT '(DC2Type:array)'
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario_tipo`
--

INSERT INTO `usuario_tipo` (`id`, `nombre`, `orden`, `fijar`, `nombre_interno`, `menu_cabezera_id`, `empresa_id`, `statues`) VALUES
(1, 'Administrador de Cuenta', NULL, 1, 'managed_company', 6, NULL, 'a:3:{i:0;s:1:"2";i:1;s:1:"7";i:2;s:1:"8";}'),
(3, 'Jefe', NULL, 1, 'process_manager', 7, NULL, 'a:3:{i:0;s:1:"2";i:1;s:1:"7";i:2;s:1:"8";}'),
(4, 'Jefe de abogado (borrar)', NULL, 1, 'chief_lawyer', 8, NULL, NULL),
(5, 'Agendador', 1, 1, 'scheduler', 9, NULL, 'a:3:{i:0;s:1:"2";i:1;s:1:"7";i:2;s:1:"9";}'),
(6, 'Cerrador', NULL, 1, 'lawyer', 10, NULL, 'a:2:{i:0;s:1:"7";i:1;s:1:"8";}'),
(7, 'Tramitador', NULL, 1, 'client', 11, NULL, NULL),
(8, 'Administrador de Sistema', NULL, 1, 'sys_admin', 1, 1, NULL),
(9, 'Cliente', NULL, 1, 'Cliente', 12, 1, NULL),
(11, 'Administrativo (borrar)', NULL, 1, 'Administrativo', 13, NULL, NULL),
(12, 'Cobrador', NULL, 1, 'Cobradores', 14, NULL, NULL),
(13, 'Secretaria', NULL, 1, 'Secretaria', 15, 1, 'a:1:{i:0;s:1:"5";}');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_tipo_documento`
--

CREATE TABLE IF NOT EXISTS `usuario_tipo_documento` (
  `id` int(11) NOT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `usuario_tipo_documento`
--

INSERT INTO `usuario_tipo_documento` (`id`, `nombre`) VALUES
(1, 'interno'),
(2, 'externo');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `usuario_usuariocategoria`
--

CREATE TABLE IF NOT EXISTS `usuario_usuariocategoria` (
  `id` int(11) NOT NULL,
  `usuario_id` int(11) NOT NULL,
  `cuenta_id` int(11) DEFAULT NULL,
  `agenda_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `vencimiento`
--

CREATE TABLE IF NOT EXISTS `vencimiento` (
  `id` int(11) NOT NULL,
  `empresa_id` int(11) DEFAULT NULL,
  `val_min` int(11) DEFAULT NULL,
  `val_max` int(11) DEFAULT NULL,
  `color` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `icono` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `vencimiento`
--

INSERT INTO `vencimiento` (`id`, `empresa_id`, `val_min`, `val_max`, `color`, `icono`) VALUES
(1, 1, 6, 30, 'text-warning', 'fas fa-circle'),
(2, 1, 31, 60, 'text-orange', 'fas fa-circle'),
(3, 1, 61, NULL, 'text-danger', 'fas fa-circle'),
(4, 27, 0, 30, 'text-warning', 'fas fa-circle'),
(5, 27, 31, 60, 'text-warning', 'fas fa-circle'),
(6, 27, 61, NULL, 'text-danger', 'fas fa-circle'),
(7, 23, 0, 30, 'text-warning', 'fas fa-circle'),
(8, 23, 31, 60, 'text-warning', 'fas fa-circle'),
(9, 23, 61, NULL, 'text-danger', 'fas fa-circle');

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `webhook`
--

CREATE TABLE IF NOT EXISTS `webhook` (
  `id` int(11) NOT NULL,
  `verify_token` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_token` longtext COLLATE utf8mb4_unicode_ci
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `accion`
--
ALTER TABLE `accion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_8A02E3B4521E1991` (`empresa_id`);

--
-- Indices de la tabla `agenda`
--
ALTER TABLE `agenda`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_2CEDC8779AEFF118` (`cuenta_id`),
  ADD KEY `IDX_2CEDC877CA6D16AE` (`gestionar_id`),
  ADD KEY `IDX_2CEDC877BBF3C044` (`agendador_id`),
  ADD KEY `IDX_2CEDC877279A5D5E` (`sucursal_id`),
  ADD KEY `FK_2CEDC8776BF700BD` (`status_id`),
  ADD KEY `IDX_2CEDC877BDBF9863` (`abogado_id`),
  ADD KEY `IDX_2CEDC8774E9B7368` (`reunion_id`),
  ADD KEY `IDX_2CEDC877D88CBC6F` (`agenda_contacto_id`),
  ADD KEY `FK_2CEDC87779FA4603` (`sub_status_id`),
  ADD KEY `IDX_2CEDC87768DB5B2E` (`canal_id`),
  ADD KEY `FK_2CEDC877521E1991` (`empresa_id`);

--
-- Indices de la tabla `agenda_contacto`
--
ALTER TABLE `agenda_contacto`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `agenda_observacion`
--
ALTER TABLE `agenda_observacion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_BB645400EA67784A` (`agenda_id`),
  ADD KEY `IDX_BB6454001EEFD20` (`usuario_registro_id`),
  ADD KEY `IDX_BB6454006BF700BD` (`status_id`),
  ADD KEY `FK_BB64540079FA4603` (`sub_status_id`);

--
-- Indices de la tabla `agenda_status`
--
ALTER TABLE `agenda_status`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `agenda_sub_status`
--
ALTER TABLE `agenda_sub_status`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_73CBC2A82129FD49` (`agenda_status_id`);

--
-- Indices de la tabla `canal`
--
ALTER TABLE `canal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_E181FB59521E1991` (`empresa_id`),
  ADD KEY `IDX_E181FB591EEFD20` (`usuario_registro_id`);

--
-- Indices de la tabla `cartera`
--
ALTER TABLE `cartera`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_EA7592ECB54DBBCB` (`materia_id`);

--
-- Indices de la tabla `causa`
--
ALTER TABLE `causa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_F7B7BBA6516A508C` (`materia_estrategia_id`),
  ADD KEY `IDX_F7B7BBA6AABE9B97` (`juzgado_cuenta_id`),
  ADD KEY `IDX_F7B7BBA6EA67784A` (`agenda_id`),
  ADD KEY `FK_F7B7BBA6C9348664` (`anexo_id`);

--
-- Indices de la tabla `causa_observacion`
--
ALTER TABLE `causa_observacion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_23D9D014E980B549` (`causa_id`),
  ADD KEY `IDX_23D9D0141EEFD20` (`usuario_registro_id`),
  ADD KEY `IDX_23D9D01470AE7BF1` (`contrato_id`);

--
-- Indices de la tabla `ciudad`
--
ALTER TABLE `ciudad`
  ADD PRIMARY KEY (`id`),
  ADD KEY `region_id` (`region_id`);

--
-- Indices de la tabla `cliente_potencial`
--
ALTER TABLE `cliente_potencial`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `cobranza`
--
ALTER TABLE `cobranza`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_AE20EF3D8C185C36` (`funcion_id`),
  ADD KEY `IDX_AE20EF3DD9BA57A2` (`respuesta_id`),
  ADD KEY `IDX_AE20EF3D1EEFD20` (`usuario_registro_id`);

--
-- Indices de la tabla `cobranza_funcion`
--
ALTER TABLE `cobranza_funcion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_79CE3564521E1991` (`empresa_id`);

--
-- Indices de la tabla `cobranza_respuesta`
--
ALTER TABLE `cobranza_respuesta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_B792E924521E1991` (`empresa_id`);

--
-- Indices de la tabla `comuna`
--
ALTER TABLE `comuna`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ciudad_id` (`ciudad_id`);

--
-- Indices de la tabla `configuracion`
--
ALTER TABLE `configuracion`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `contrato`
--
ALTER TABLE `contrato`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UNIQ_66696523EA67784A` (`agenda_id`),
  ADD KEY `IDX_6669652375376D93` (`estado_civil_id`),
  ADD KEY `IDX_666965238577D28` (`situacion_laboral_id`),
  ADD KEY `IDX_6669652362144410` (`estrategia_juridica_id`),
  ADD KEY `IDX_666965235D855194` (`escritura_id`),
  ADD KEY `FK_66696523279A5D5E` (`sucursal_id`),
  ADD KEY `IDX_666965232D21BFE2` (`tramitador_id`),
  ADD KEY `IDX_66696523DE734E51` (`cliente_id`),
  ADD KEY `IDX_66696523C604D5C6` (`pais_id`),
  ADD KEY `IDX_6669652325F7D575` (`vehiculo_id`),
  ADD KEY `IDX_6669652381A75788` (`vivienda_id`),
  ADD KEY `IDX_666965234E9B7368` (`reunion_id`),
  ADD KEY `FK_666965236FEFB00C` (`id_lote_id`),
  ADD KEY `IDX_6669652338692C4C` (`ccomuna_id`),
  ADD KEY `IDX_66696523D73341BF` (`cciudad_id`),
  ADD KEY `IDX_66696523A775C2FE` (`cregion_id`),
  ADD KEY `FK_66696523A5A18135` (`cartera_id`);

--
-- Indices de la tabla `contrato_anexo`
--
ALTER TABLE `contrato_anexo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_9DD8C30E70AE7BF1` (`contrato_id`);

--
-- Indices de la tabla `contrato_archivos`
--
ALTER TABLE `contrato_archivos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_D5B9B41B1EEFD20` (`usuario_registro_id`),
  ADD KEY `IDX_D5B9B41B70AE7BF1` (`contrato_id`);

--
-- Indices de la tabla `contrato_audios`
--
ALTER TABLE `contrato_audios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_4E43327E70AE7BF1` (`contrato_id`),
  ADD KEY `IDX_4E43327E1EEFD20` (`usuario_registro_id`);

--
-- Indices de la tabla `contrato_rol`
--
ALTER TABLE `contrato_rol`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_AF4B3B55B9A57363` (`juzgado_id`),
  ADD KEY `IDX_AF4B3B5570AE7BF1` (`contrato_id`),
  ADD KEY `IDX_AF4B3B55BDBF9863` (`abogado_id`);

--
-- Indices de la tabla `contrato_vehiculo`
--
ALTER TABLE `contrato_vehiculo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_4CEA6AB521E1991` (`empresa_id`);

--
-- Indices de la tabla `contrato_vivienda`
--
ALTER TABLE `contrato_vivienda`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_E0CB1B76521E1991` (`empresa_id`);

--
-- Indices de la tabla `cuenta`
--
ALTER TABLE `cuenta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_31C7BFCF521E1991` (`empresa_id`);

--
-- Indices de la tabla `cuenta_corriente`
--
ALTER TABLE `cuenta_corriente`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `cuenta_materia`
--
ALTER TABLE `cuenta_materia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_FCAF66119AEFF118` (`cuenta_id`),
  ADD KEY `IDX_FCAF6611B54DBBCB` (`materia_id`);

--
-- Indices de la tabla `cuota`
--
ALTER TABLE `cuota`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_763CCB0FBAF036CE` (`usuario_anulacion_id`),
  ADD KEY `IDX_763CCB0F70AE7BF1` (`contrato_id`),
  ADD KEY `IDX_763CCB0FC9348664` (`anexo_id`);

--
-- Indices de la tabla `dias_pago`
--
ALTER TABLE `dias_pago`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `empresa`
--
ALTER TABLE `empresa`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `escritura`
--
ALTER TABLE `escritura`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_2B6F7E72521E1991` (`empresa_id`);

--
-- Indices de la tabla `estado_civil`
--
ALTER TABLE `estado_civil`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_F4222D84521E1991` (`empresa_id`);

--
-- Indices de la tabla `estrategia_juridica`
--
ALTER TABLE `estrategia_juridica`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_B649EC96521E1991` (`empresa_id`),
  ADD KEY `IDX_B649EC9663AA8B75` (`linea_tiempo_id`);

--
-- Indices de la tabla `gestionar`
--
ALTER TABLE `gestionar`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `html_tempaltes`
--
ALTER TABLE `html_tempaltes`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `importacion`
--
ALTER TABLE `importacion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_F483A40E9AEFF118` (`cuenta_id`),
  ADD KEY `IDX_F483A40E8924462A` (`usuario_carga_id`);

--
-- Indices de la tabla `inf_comision_cobradores`
--
ALTER TABLE `inf_comision_cobradores`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_2B0F631370AE7BF1` (`contrato_id`),
  ADD KEY `IDX_2B0F6313A87A7CB6` (`cobranza_id`),
  ADD KEY `IDX_2B0F631363FB8380` (`pago_id`),
  ADD KEY `IDX_2B0F63136A7CF079` (`cuota_id`);

--
-- Indices de la tabla `juzgado`
--
ALTER TABLE `juzgado`
  ADD PRIMARY KEY (`id`),
  ADD KEY `empresa_id` (`empresa_id`);

--
-- Indices de la tabla `juzgado_cuenta`
--
ALTER TABLE `juzgado_cuenta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_FCE1830F9AEFF118` (`cuenta_id`),
  ADD KEY `IDX_FCE1830FB9A57363` (`juzgado_id`);

--
-- Indices de la tabla `linea_tiempo`
--
ALTER TABLE `linea_tiempo`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `linea_tiempo_etapas`
--
ALTER TABLE `linea_tiempo_etapas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_6535CAFD63AA8B75` (`linea_tiempo_id`);

--
-- Indices de la tabla `linea_tiempo_terminada`
--
ALTER TABLE `linea_tiempo_terminada`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_271DA87BE980B549` (`causa_id`),
  ADD KEY `IDX_271DA87BBCFBDE31` (`linea_tiempo_etapas_id`),
  ADD KEY `IDX_271DA87B1EEFD20` (`usuario_registro_id`);

--
-- Indices de la tabla `lotes`
--
ALTER TABLE `lotes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_7BDBF5EC521E1991` (`empresa_id`);

--
-- Indices de la tabla `mails_enviados`
--
ALTER TABLE `mails_enviados`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `materia`
--
ALTER TABLE `materia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_6DF05284521E1991` (`empresa_id`);

--
-- Indices de la tabla `materia_estrategia`
--
ALTER TABLE `materia_estrategia`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_8A1D519EB54DBBCB` (`materia_id`),
  ADD KEY `IDX_8A1D519E62144410` (`estrategia_juridica_id`);

--
-- Indices de la tabla `menu`
--
ALTER TABLE `menu`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_7D053A93521E1991` (`empresa_id`),
  ADD KEY `IDX_7D053A93A53F971C` (`depende_de_id`),
  ADD KEY `IDX_7D053A93975F194D` (`menu_cabezera_id`),
  ADD KEY `IDX_7D053A93C07F55F5` (`modulo_id`);

--
-- Indices de la tabla `menu_cabezera`
--
ALTER TABLE `menu_cabezera`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_431A2F13521E1991` (`empresa_id`);

--
-- Indices de la tabla `migration_versions`
--
ALTER TABLE `migration_versions`
  ADD PRIMARY KEY (`version`);

--
-- Indices de la tabla `modulo`
--
ALTER TABLE `modulo`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `modulo_per`
--
ALTER TABLE `modulo_per`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_ABF22FE5521E1991` (`empresa_id`),
  ADD KEY `IDX_ABF22FE5C07F55F5` (`modulo_id`);

--
-- Indices de la tabla `nacionalidad`
--
ALTER TABLE `nacionalidad`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_931D5FC3521E1991` (`empresa_id`);

--
-- Indices de la tabla `pago`
--
ALTER TABLE `pago`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_F4DF5F3EC6690F67` (`pago_tipo_id`),
  ADD KEY `IDX_F4DF5F3EFF66CCC7` (`pago_canal_id`),
  ADD KEY `IDX_F4DF5F3E1EEFD20` (`usuario_registro_id`),
  ADD KEY `IDX_F4DF5F3E1FB75A3B` (`cuenta_corriente_id`),
  ADD KEY `IDX_F4DF5F3EBAF036CE` (`usuario_anulacion_id`);

--
-- Indices de la tabla `pago_canal`
--
ALTER TABLE `pago_canal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_23705BC1521E1991` (`empresa_id`);

--
-- Indices de la tabla `pago_cuotas`
--
ALTER TABLE `pago_cuotas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_75D1048763FB8380` (`pago_id`),
  ADD KEY `IDX_75D104876A7CF079` (`cuota_id`);

--
-- Indices de la tabla `pago_tipo`
--
ALTER TABLE `pago_tipo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_567222FB521E1991` (`empresa_id`);

--
-- Indices de la tabla `pais`
--
ALTER TABLE `pais`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_7E5D2EFF521E1991` (`empresa_id`);

--
-- Indices de la tabla `privilegio`
--
ALTER TABLE `privilegio`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_D0E1EA51DB38439E` (`usuario_id`),
  ADD KEY `IDX_D0E1EA513F4B5275` (`accion_id`),
  ADD KEY `IDX_D0E1EA5188C77C8D` (`modulo_per_id`);

--
-- Indices de la tabla `privilegio_tipousuario`
--
ALTER TABLE `privilegio_tipousuario`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_BE31D90E3F4B5275` (`accion_id`),
  ADD KEY `IDX_BE31D90E74CA5DCD` (`tipousuario_id`),
  ADD KEY `IDX_BE31D90E88C77C8D` (`modulo_per_id`);

--
-- Indices de la tabla `recordatorio`
--
ALTER TABLE `recordatorio`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_285981DF70AE7BF1` (`contrato_id`),
  ADD KEY `IDX_285981DF1EEFD20` (`usuario_registro_id`),
  ADD KEY `IDX_285981DFA9276E6C` (`tipo_id`);

--
-- Indices de la tabla `recordatorio_tipo`
--
ALTER TABLE `recordatorio_tipo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_4D78EF1F521E1991` (`empresa_id`);

--
-- Indices de la tabla `region`
--
ALTER TABLE `region`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `reset_password_request`
--
ALTER TABLE `reset_password_request`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_7CE748AA76ED395` (`user_id`);

--
-- Indices de la tabla `reunion`
--
ALTER TABLE `reunion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_5B00A482521E1991` (`empresa_id`);

--
-- Indices de la tabla `situacion_laboral`
--
ALTER TABLE `situacion_laboral`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_7F28676521E1991` (`empresa_id`);

--
-- Indices de la tabla `sucursal`
--
ALTER TABLE `sucursal`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_E99C6D569AEFF118` (`cuenta_id`);

--
-- Indices de la tabla `ticket`
--
ALTER TABLE `ticket`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_97A0ADA370AE7BF1` (`contrato_id`),
  ADD KEY `IDX_97A0ADA393529ECD` (`origen_id`),
  ADD KEY `IDX_97A0ADA3E4360615` (`destino_id`),
  ADD KEY `IDX_97A0ADA34D75585E` (`encargado_id`),
  ADD KEY `IDX_97A0ADA3521E1991` (`empresa_id`),
  ADD KEY `IDX_97A0ADA39F5A440B` (`estado_id`);

--
-- Indices de la tabla `ticket_estado`
--
ALTER TABLE `ticket_estado`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `ticket_historial`
--
ALTER TABLE `ticket_historial`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_BCAFDC18700047D2` (`ticket_id`),
  ADD KEY `IDX_BCAFDC181EEFD20` (`usuario_registro_id`),
  ADD KEY `IDX_BCAFDC189F5A440B` (`estado_id`);

--
-- Indices de la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `UNIQ_2265B05DF85E0677` (`username`),
  ADD KEY `IDX_2265B05DD001C42B` (`usuario_tipo_id`),
  ADD KEY `IDX_2265B05D3397707A` (`categoria_id`),
  ADD KEY `IDX_2265B05D6BF700BD` (`status_id`);

--
-- Indices de la tabla `usuario_cartera`
--
ALTER TABLE `usuario_cartera`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_935338ABDB38439E` (`usuario_id`),
  ADD KEY `IDX_935338ABA5A18135` (`cartera_id`);

--
-- Indices de la tabla `usuario_categoria`
--
ALTER TABLE `usuario_categoria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_C72BF83F521E1991` (`empresa_id`);

--
-- Indices de la tabla `usuario_cuenta`
--
ALTER TABLE `usuario_cuenta`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_CBD55CC69AEFF118` (`cuenta_id`),
  ADD KEY `IDX_CBD55CC6DB38439E` (`usuario_id`);

--
-- Indices de la tabla `usuario_lote`
--
ALTER TABLE `usuario_lote`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_CCE488FDB38439E` (`usuario_id`),
  ADD KEY `IDX_CCE488FB172197C` (`lote_id`);

--
-- Indices de la tabla `usuario_no_disponible`
--
ALTER TABLE `usuario_no_disponible`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_7C64E39CDB38439E` (`usuario_id`);

--
-- Indices de la tabla `usuario_status`
--
ALTER TABLE `usuario_status`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuario_tipo`
--
ALTER TABLE `usuario_tipo`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_19576757975F194D` (`menu_cabezera_id`),
  ADD KEY `IDX_19576757521E1991` (`empresa_id`);

--
-- Indices de la tabla `usuario_tipo_documento`
--
ALTER TABLE `usuario_tipo_documento`
  ADD PRIMARY KEY (`id`);

--
-- Indices de la tabla `usuario_usuariocategoria`
--
ALTER TABLE `usuario_usuariocategoria`
  ADD PRIMARY KEY (`id`),
  ADD KEY `usuario_id` (`usuario_id`),
  ADD KEY `cuenta_id` (`cuenta_id`),
  ADD KEY `agenda_id` (`agenda_id`);

--
-- Indices de la tabla `vencimiento`
--
ALTER TABLE `vencimiento`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_66923AA8521E1991` (`empresa_id`);

--
-- Indices de la tabla `webhook`
--
ALTER TABLE `webhook`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `accion`
--
ALTER TABLE `accion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=6;
--
-- AUTO_INCREMENT de la tabla `agenda`
--
ALTER TABLE `agenda`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=23;
--
-- AUTO_INCREMENT de la tabla `agenda_contacto`
--
ALTER TABLE `agenda_contacto`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=8;
--
-- AUTO_INCREMENT de la tabla `agenda_observacion`
--
ALTER TABLE `agenda_observacion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=46;
--
-- AUTO_INCREMENT de la tabla `agenda_status`
--
ALTER TABLE `agenda_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=16;
--
-- AUTO_INCREMENT de la tabla `agenda_sub_status`
--
ALTER TABLE `agenda_sub_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=8;
--
-- AUTO_INCREMENT de la tabla `canal`
--
ALTER TABLE `canal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT de la tabla `cartera`
--
ALTER TABLE `cartera`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=151;
--
-- AUTO_INCREMENT de la tabla `causa`
--
ALTER TABLE `causa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=40;
--
-- AUTO_INCREMENT de la tabla `causa_observacion`
--
ALTER TABLE `causa_observacion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT de la tabla `cliente_potencial`
--
ALTER TABLE `cliente_potencial`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=235;
--
-- AUTO_INCREMENT de la tabla `cobranza`
--
ALTER TABLE `cobranza`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `cobranza_funcion`
--
ALTER TABLE `cobranza_funcion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT de la tabla `cobranza_respuesta`
--
ALTER TABLE `cobranza_respuesta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT de la tabla `configuracion`
--
ALTER TABLE `configuracion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT de la tabla `contrato`
--
ALTER TABLE `contrato`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=18;
--
-- AUTO_INCREMENT de la tabla `contrato_anexo`
--
ALTER TABLE `contrato_anexo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT de la tabla `contrato_archivos`
--
ALTER TABLE `contrato_archivos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT de la tabla `contrato_audios`
--
ALTER TABLE `contrato_audios`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `contrato_rol`
--
ALTER TABLE `contrato_rol`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `contrato_vehiculo`
--
ALTER TABLE `contrato_vehiculo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT de la tabla `contrato_vivienda`
--
ALTER TABLE `contrato_vivienda`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=9;
--
-- AUTO_INCREMENT de la tabla `cuenta`
--
ALTER TABLE `cuenta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=31;
--
-- AUTO_INCREMENT de la tabla `cuenta_corriente`
--
ALTER TABLE `cuenta_corriente`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=6;
--
-- AUTO_INCREMENT de la tabla `cuenta_materia`
--
ALTER TABLE `cuenta_materia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=20;
--
-- AUTO_INCREMENT de la tabla `cuota`
--
ALTER TABLE `cuota`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=160;
--
-- AUTO_INCREMENT de la tabla `dias_pago`
--
ALTER TABLE `dias_pago`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=7;
--
-- AUTO_INCREMENT de la tabla `empresa`
--
ALTER TABLE `empresa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT de la tabla `escritura`
--
ALTER TABLE `escritura`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=35;
--
-- AUTO_INCREMENT de la tabla `estado_civil`
--
ALTER TABLE `estado_civil`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=10;
--
-- AUTO_INCREMENT de la tabla `estrategia_juridica`
--
ALTER TABLE `estrategia_juridica`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=69;
--
-- AUTO_INCREMENT de la tabla `gestionar`
--
ALTER TABLE `gestionar`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `html_tempaltes`
--
ALTER TABLE `html_tempaltes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT de la tabla `importacion`
--
ALTER TABLE `importacion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `inf_comision_cobradores`
--
ALTER TABLE `inf_comision_cobradores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `juzgado`
--
ALTER TABLE `juzgado`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=828;
--
-- AUTO_INCREMENT de la tabla `juzgado_cuenta`
--
ALTER TABLE `juzgado_cuenta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=1798;
--
-- AUTO_INCREMENT de la tabla `linea_tiempo`
--
ALTER TABLE `linea_tiempo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=38;
--
-- AUTO_INCREMENT de la tabla `linea_tiempo_etapas`
--
ALTER TABLE `linea_tiempo_etapas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=332;
--
-- AUTO_INCREMENT de la tabla `linea_tiempo_terminada`
--
ALTER TABLE `linea_tiempo_terminada`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT de la tabla `lotes`
--
ALTER TABLE `lotes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=13;
--
-- AUTO_INCREMENT de la tabla `mails_enviados`
--
ALTER TABLE `mails_enviados`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `materia`
--
ALTER TABLE `materia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=8;
--
-- AUTO_INCREMENT de la tabla `materia_estrategia`
--
ALTER TABLE `materia_estrategia`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=98;
--
-- AUTO_INCREMENT de la tabla `menu`
--
ALTER TABLE `menu`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=1234;
--
-- AUTO_INCREMENT de la tabla `menu_cabezera`
--
ALTER TABLE `menu_cabezera`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=16;
--
-- AUTO_INCREMENT de la tabla `modulo`
--
ALTER TABLE `modulo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=81;
--
-- AUTO_INCREMENT de la tabla `modulo_per`
--
ALTER TABLE `modulo_per`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=1090;
--
-- AUTO_INCREMENT de la tabla `nacionalidad`
--
ALTER TABLE `nacionalidad`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=7;
--
-- AUTO_INCREMENT de la tabla `pago`
--
ALTER TABLE `pago`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT de la tabla `pago_canal`
--
ALTER TABLE `pago_canal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT de la tabla `pago_cuotas`
--
ALTER TABLE `pago_cuotas`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT de la tabla `pago_tipo`
--
ALTER TABLE `pago_tipo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=7;
--
-- AUTO_INCREMENT de la tabla `pais`
--
ALTER TABLE `pais`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=7;
--
-- AUTO_INCREMENT de la tabla `privilegio`
--
ALTER TABLE `privilegio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=9062;
--
-- AUTO_INCREMENT de la tabla `privilegio_tipousuario`
--
ALTER TABLE `privilegio_tipousuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=2481;
--
-- AUTO_INCREMENT de la tabla `recordatorio`
--
ALTER TABLE `recordatorio`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=13;
--
-- AUTO_INCREMENT de la tabla `recordatorio_tipo`
--
ALTER TABLE `recordatorio_tipo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT de la tabla `region`
--
ALTER TABLE `region`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=16;
--
-- AUTO_INCREMENT de la tabla `reset_password_request`
--
ALTER TABLE `reset_password_request`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `reunion`
--
ALTER TABLE `reunion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT de la tabla `situacion_laboral`
--
ALTER TABLE `situacion_laboral`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT de la tabla `sucursal`
--
ALTER TABLE `sucursal`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT de la tabla `ticket`
--
ALTER TABLE `ticket`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=2;
--
-- AUTO_INCREMENT de la tabla `ticket_estado`
--
ALTER TABLE `ticket_estado`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=5;
--
-- AUTO_INCREMENT de la tabla `ticket_historial`
--
ALTER TABLE `ticket_historial`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=4;
--
-- AUTO_INCREMENT de la tabla `usuario`
--
ALTER TABLE `usuario`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=20;
--
-- AUTO_INCREMENT de la tabla `usuario_cartera`
--
ALTER TABLE `usuario_cartera`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `usuario_categoria`
--
ALTER TABLE `usuario_categoria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=25;
--
-- AUTO_INCREMENT de la tabla `usuario_cuenta`
--
ALTER TABLE `usuario_cuenta`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=106827;
--
-- AUTO_INCREMENT de la tabla `usuario_lote`
--
ALTER TABLE `usuario_lote`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `usuario_no_disponible`
--
ALTER TABLE `usuario_no_disponible`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `usuario_status`
--
ALTER TABLE `usuario_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT de la tabla `usuario_tipo`
--
ALTER TABLE `usuario_tipo`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=14;
--
-- AUTO_INCREMENT de la tabla `usuario_tipo_documento`
--
ALTER TABLE `usuario_tipo_documento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=3;
--
-- AUTO_INCREMENT de la tabla `usuario_usuariocategoria`
--
ALTER TABLE `usuario_usuariocategoria`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `vencimiento`
--
ALTER TABLE `vencimiento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=10;
--
-- AUTO_INCREMENT de la tabla `webhook`
--
ALTER TABLE `webhook`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `accion`
--
ALTER TABLE `accion`
  ADD CONSTRAINT `FK_8A02E3B4521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `agenda`
--
ALTER TABLE `agenda`
  ADD CONSTRAINT `FK_2CEDC877279A5D5E` FOREIGN KEY (`sucursal_id`) REFERENCES `sucursal` (`id`) ON DELETE SET NULL ON UPDATE SET NULL,
  ADD CONSTRAINT `FK_2CEDC8774E9B7368` FOREIGN KEY (`reunion_id`) REFERENCES `reunion` (`id`),
  ADD CONSTRAINT `FK_2CEDC877521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`),
  ADD CONSTRAINT `FK_2CEDC8776BF700BD` FOREIGN KEY (`status_id`) REFERENCES `agenda_status` (`id`),
  ADD CONSTRAINT `FK_2CEDC87779FA4603` FOREIGN KEY (`sub_status_id`) REFERENCES `agenda_sub_status` (`id`),
  ADD CONSTRAINT `FK_2CEDC8779AEFF118` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`),
  ADD CONSTRAINT `FK_2CEDC877BBF3C044` FOREIGN KEY (`agendador_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_2CEDC877BDBF9863` FOREIGN KEY (`abogado_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_2CEDC877CA6D16AE` FOREIGN KEY (`gestionar_id`) REFERENCES `gestionar` (`id`),
  ADD CONSTRAINT `FK_2CEDC877D88CBC6F` FOREIGN KEY (`agenda_contacto_id`) REFERENCES `agenda_contacto` (`id`);

--
-- Filtros para la tabla `agenda_observacion`
--
ALTER TABLE `agenda_observacion`
  ADD CONSTRAINT `FK_BB6454001EEFD20` FOREIGN KEY (`usuario_registro_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_BB6454006BF700BD` FOREIGN KEY (`status_id`) REFERENCES `agenda_status` (`id`),
  ADD CONSTRAINT `FK_BB64540079FA4603` FOREIGN KEY (`sub_status_id`) REFERENCES `agenda_sub_status` (`id`),
  ADD CONSTRAINT `FK_BB645400EA67784A` FOREIGN KEY (`agenda_id`) REFERENCES `agenda` (`id`);

--
-- Filtros para la tabla `agenda_sub_status`
--
ALTER TABLE `agenda_sub_status`
  ADD CONSTRAINT `FK_73CBC2A82129FD49` FOREIGN KEY (`agenda_status_id`) REFERENCES `agenda_status` (`id`);

--
-- Filtros para la tabla `canal`
--
ALTER TABLE `canal`
  ADD CONSTRAINT `FK_E181FB591EEFD20` FOREIGN KEY (`usuario_registro_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_E181FB59521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `cartera`
--
ALTER TABLE `cartera`
  ADD CONSTRAINT `FK_EA7592ECB54DBBCB` FOREIGN KEY (`materia_id`) REFERENCES `materia` (`id`);

--
-- Filtros para la tabla `causa`
--
ALTER TABLE `causa`
  ADD CONSTRAINT `FK_F7B7BBA6C9348664` FOREIGN KEY (`anexo_id`) REFERENCES `contrato_anexo` (`id`);

--
-- Filtros para la tabla `causa_observacion`
--
ALTER TABLE `causa_observacion`
  ADD CONSTRAINT `FK_23D9D0141EEFD20` FOREIGN KEY (`usuario_registro_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_23D9D01470AE7BF1` FOREIGN KEY (`contrato_id`) REFERENCES `contrato` (`id`),
  ADD CONSTRAINT `FK_23D9D014E980B549` FOREIGN KEY (`causa_id`) REFERENCES `causa` (`id`);

--
-- Filtros para la tabla `ciudad`
--
ALTER TABLE `ciudad`
  ADD CONSTRAINT `ciudad_ibfk_1` FOREIGN KEY (`region_id`) REFERENCES `region` (`id`);

--
-- Filtros para la tabla `cobranza`
--
ALTER TABLE `cobranza`
  ADD CONSTRAINT `FK_AE20EF3D1EEFD20` FOREIGN KEY (`usuario_registro_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_AE20EF3D8C185C36` FOREIGN KEY (`funcion_id`) REFERENCES `cobranza_funcion` (`id`),
  ADD CONSTRAINT `FK_AE20EF3DD9BA57A2` FOREIGN KEY (`respuesta_id`) REFERENCES `cobranza_respuesta` (`id`);

--
-- Filtros para la tabla `cobranza_funcion`
--
ALTER TABLE `cobranza_funcion`
  ADD CONSTRAINT `FK_79CE3564521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `cobranza_respuesta`
--
ALTER TABLE `cobranza_respuesta`
  ADD CONSTRAINT `FK_B792E924521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `comuna`
--
ALTER TABLE `comuna`
  ADD CONSTRAINT `comuna_ibfk_1` FOREIGN KEY (`ciudad_id`) REFERENCES `comuna` (`id`);

--
-- Filtros para la tabla `contrato`
--
ALTER TABLE `contrato`
  ADD CONSTRAINT `FK_6669652325F7D575` FOREIGN KEY (`vehiculo_id`) REFERENCES `contrato_vehiculo` (`id`),
  ADD CONSTRAINT `FK_66696523279A5D5E` FOREIGN KEY (`sucursal_id`) REFERENCES `sucursal` (`id`) ON DELETE SET NULL ON UPDATE SET NULL,
  ADD CONSTRAINT `FK_666965232D21BFE2` FOREIGN KEY (`tramitador_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_6669652338692C4C` FOREIGN KEY (`ccomuna_id`) REFERENCES `comuna` (`id`),
  ADD CONSTRAINT `FK_666965234E9B7368` FOREIGN KEY (`reunion_id`) REFERENCES `reunion` (`id`),
  ADD CONSTRAINT `FK_666965235D855194` FOREIGN KEY (`escritura_id`) REFERENCES `escritura` (`id`),
  ADD CONSTRAINT `FK_6669652362144410` FOREIGN KEY (`estrategia_juridica_id`) REFERENCES `estrategia_juridica` (`id`),
  ADD CONSTRAINT `FK_666965236FEFB00C` FOREIGN KEY (`id_lote_id`) REFERENCES `lotes` (`id`) ON DELETE SET NULL ON UPDATE NO ACTION,
  ADD CONSTRAINT `FK_6669652375376D93` FOREIGN KEY (`estado_civil_id`) REFERENCES `estado_civil` (`id`),
  ADD CONSTRAINT `FK_6669652381A75788` FOREIGN KEY (`vivienda_id`) REFERENCES `contrato_vivienda` (`id`),
  ADD CONSTRAINT `FK_666965238577D28` FOREIGN KEY (`situacion_laboral_id`) REFERENCES `situacion_laboral` (`id`),
  ADD CONSTRAINT `FK_66696523A5A18135` FOREIGN KEY (`cartera_id`) REFERENCES `cartera` (`id`),
  ADD CONSTRAINT `FK_66696523A775C2FE` FOREIGN KEY (`cregion_id`) REFERENCES `region` (`id`),
  ADD CONSTRAINT `FK_66696523C604D5C6` FOREIGN KEY (`pais_id`) REFERENCES `pais` (`id`),
  ADD CONSTRAINT `FK_66696523D73341BF` FOREIGN KEY (`cciudad_id`) REFERENCES `ciudad` (`id`),
  ADD CONSTRAINT `FK_66696523DE734E51` FOREIGN KEY (`cliente_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_66696523EA67784A` FOREIGN KEY (`agenda_id`) REFERENCES `agenda` (`id`);

--
-- Filtros para la tabla `contrato_anexo`
--
ALTER TABLE `contrato_anexo`
  ADD CONSTRAINT `FK_9DD8C30E70AE7BF1` FOREIGN KEY (`contrato_id`) REFERENCES `contrato` (`id`);

--
-- Filtros para la tabla `contrato_archivos`
--
ALTER TABLE `contrato_archivos`
  ADD CONSTRAINT `FK_D5B9B41B1EEFD20` FOREIGN KEY (`usuario_registro_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_D5B9B41B70AE7BF1` FOREIGN KEY (`contrato_id`) REFERENCES `contrato` (`id`);

--
-- Filtros para la tabla `contrato_audios`
--
ALTER TABLE `contrato_audios`
  ADD CONSTRAINT `FK_4E43327E1EEFD20` FOREIGN KEY (`usuario_registro_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_4E43327E70AE7BF1` FOREIGN KEY (`contrato_id`) REFERENCES `contrato` (`id`);

--
-- Filtros para la tabla `contrato_rol`
--
ALTER TABLE `contrato_rol`
  ADD CONSTRAINT `contrato_rol_ibfk_1` FOREIGN KEY (`contrato_id`) REFERENCES `contrato` (`id`),
  ADD CONSTRAINT `contrato_rol_ibfk_2` FOREIGN KEY (`juzgado_id`) REFERENCES `juzgado` (`id`),
  ADD CONSTRAINT `FK_AF4B3B55BDBF9863` FOREIGN KEY (`abogado_id`) REFERENCES `usuario` (`id`);

--
-- Filtros para la tabla `contrato_vehiculo`
--
ALTER TABLE `contrato_vehiculo`
  ADD CONSTRAINT `FK_4CEA6AB521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `contrato_vivienda`
--
ALTER TABLE `contrato_vivienda`
  ADD CONSTRAINT `FK_E0CB1B76521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `cuenta`
--
ALTER TABLE `cuenta`
  ADD CONSTRAINT `FK_31C7BFCF521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `cuenta_materia`
--
ALTER TABLE `cuenta_materia`
  ADD CONSTRAINT `FK_FCAF66119AEFF118` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`),
  ADD CONSTRAINT `FK_FCAF6611B54DBBCB` FOREIGN KEY (`materia_id`) REFERENCES `materia` (`id`);

--
-- Filtros para la tabla `cuota`
--
ALTER TABLE `cuota`
  ADD CONSTRAINT `FK_763CCB0F70AE7BF1` FOREIGN KEY (`contrato_id`) REFERENCES `contrato` (`id`),
  ADD CONSTRAINT `FK_763CCB0FBAF036CE` FOREIGN KEY (`usuario_anulacion_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_763CCB0FC9348664` FOREIGN KEY (`anexo_id`) REFERENCES `contrato_anexo` (`id`);

--
-- Filtros para la tabla `escritura`
--
ALTER TABLE `escritura`
  ADD CONSTRAINT `FK_2B6F7E72521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `estado_civil`
--
ALTER TABLE `estado_civil`
  ADD CONSTRAINT `FK_F4222D84521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `estrategia_juridica`
--
ALTER TABLE `estrategia_juridica`
  ADD CONSTRAINT `FK_B649EC96521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`),
  ADD CONSTRAINT `FK_B649EC9663AA8B75` FOREIGN KEY (`linea_tiempo_id`) REFERENCES `linea_tiempo` (`id`);

--
-- Filtros para la tabla `importacion`
--
ALTER TABLE `importacion`
  ADD CONSTRAINT `FK_F483A40E8924462A` FOREIGN KEY (`usuario_carga_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_F483A40E9AEFF118` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`);

--
-- Filtros para la tabla `inf_comision_cobradores`
--
ALTER TABLE `inf_comision_cobradores`
  ADD CONSTRAINT `FK_2B0F631363FB8380` FOREIGN KEY (`pago_id`) REFERENCES `pago` (`id`),
  ADD CONSTRAINT `FK_2B0F63136A7CF079` FOREIGN KEY (`cuota_id`) REFERENCES `cuota` (`id`),
  ADD CONSTRAINT `FK_2B0F631370AE7BF1` FOREIGN KEY (`contrato_id`) REFERENCES `contrato` (`id`),
  ADD CONSTRAINT `FK_2B0F6313A87A7CB6` FOREIGN KEY (`cobranza_id`) REFERENCES `cobranza` (`id`);

--
-- Filtros para la tabla `juzgado`
--
ALTER TABLE `juzgado`
  ADD CONSTRAINT `juzgado_ibfk_1` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `juzgado_cuenta`
--
ALTER TABLE `juzgado_cuenta`
  ADD CONSTRAINT `FK_FCE1830F9AEFF118` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`),
  ADD CONSTRAINT `FK_FCE1830FB9A57363` FOREIGN KEY (`juzgado_id`) REFERENCES `juzgado` (`id`);

--
-- Filtros para la tabla `linea_tiempo_etapas`
--
ALTER TABLE `linea_tiempo_etapas`
  ADD CONSTRAINT `FK_6535CAFD63AA8B75` FOREIGN KEY (`linea_tiempo_id`) REFERENCES `linea_tiempo` (`id`);

--
-- Filtros para la tabla `linea_tiempo_terminada`
--
ALTER TABLE `linea_tiempo_terminada`
  ADD CONSTRAINT `FK_271DA87B1EEFD20` FOREIGN KEY (`usuario_registro_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_271DA87BBCFBDE31` FOREIGN KEY (`linea_tiempo_etapas_id`) REFERENCES `linea_tiempo_etapas` (`id`),
  ADD CONSTRAINT `FK_271DA87BE980B549` FOREIGN KEY (`causa_id`) REFERENCES `causa` (`id`);

--
-- Filtros para la tabla `lotes`
--
ALTER TABLE `lotes`
  ADD CONSTRAINT `FK_7BDBF5EC521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `materia`
--
ALTER TABLE `materia`
  ADD CONSTRAINT `FK_6DF05284521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `materia_estrategia`
--
ALTER TABLE `materia_estrategia`
  ADD CONSTRAINT `FK_8A1D519E62144410` FOREIGN KEY (`estrategia_juridica_id`) REFERENCES `estrategia_juridica` (`id`),
  ADD CONSTRAINT `FK_8A1D519EB54DBBCB` FOREIGN KEY (`materia_id`) REFERENCES `materia` (`id`);

--
-- Filtros para la tabla `menu`
--
ALTER TABLE `menu`
  ADD CONSTRAINT `FK_7D053A93521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`),
  ADD CONSTRAINT `FK_7D053A93975F194D` FOREIGN KEY (`menu_cabezera_id`) REFERENCES `menu_cabezera` (`id`),
  ADD CONSTRAINT `FK_7D053A93C07F55F5` FOREIGN KEY (`modulo_id`) REFERENCES `modulo` (`id`);

--
-- Filtros para la tabla `menu_cabezera`
--
ALTER TABLE `menu_cabezera`
  ADD CONSTRAINT `FK_431A2F13521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `modulo_per`
--
ALTER TABLE `modulo_per`
  ADD CONSTRAINT `FK_ABF22FE5521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`),
  ADD CONSTRAINT `FK_ABF22FE5C07F55F5` FOREIGN KEY (`modulo_id`) REFERENCES `modulo` (`id`);

--
-- Filtros para la tabla `nacionalidad`
--
ALTER TABLE `nacionalidad`
  ADD CONSTRAINT `FK_931D5FC3521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `pago`
--
ALTER TABLE `pago`
  ADD CONSTRAINT `FK_F4DF5F3E1EEFD20` FOREIGN KEY (`usuario_registro_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_F4DF5F3E1FB75A3B` FOREIGN KEY (`cuenta_corriente_id`) REFERENCES `cuenta_corriente` (`id`),
  ADD CONSTRAINT `FK_F4DF5F3EBAF036CE` FOREIGN KEY (`usuario_anulacion_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_F4DF5F3EC6690F67` FOREIGN KEY (`pago_tipo_id`) REFERENCES `pago_tipo` (`id`),
  ADD CONSTRAINT `FK_F4DF5F3EFF66CCC7` FOREIGN KEY (`pago_canal_id`) REFERENCES `pago_canal` (`id`);

--
-- Filtros para la tabla `pago_canal`
--
ALTER TABLE `pago_canal`
  ADD CONSTRAINT `FK_23705BC1521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `pago_cuotas`
--
ALTER TABLE `pago_cuotas`
  ADD CONSTRAINT `FK_75D1048763FB8380` FOREIGN KEY (`pago_id`) REFERENCES `pago` (`id`),
  ADD CONSTRAINT `FK_75D104876A7CF079` FOREIGN KEY (`cuota_id`) REFERENCES `cuota` (`id`);

--
-- Filtros para la tabla `pago_tipo`
--
ALTER TABLE `pago_tipo`
  ADD CONSTRAINT `FK_567222FB521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `pais`
--
ALTER TABLE `pais`
  ADD CONSTRAINT `FK_7E5D2EFF521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `privilegio`
--
ALTER TABLE `privilegio`
  ADD CONSTRAINT `FK_D0E1EA513F4B5275` FOREIGN KEY (`accion_id`) REFERENCES `accion` (`id`),
  ADD CONSTRAINT `FK_D0E1EA5188C77C8D` FOREIGN KEY (`modulo_per_id`) REFERENCES `modulo_per` (`id`),
  ADD CONSTRAINT `FK_D0E1EA51DB38439E` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`);

--
-- Filtros para la tabla `privilegio_tipousuario`
--
ALTER TABLE `privilegio_tipousuario`
  ADD CONSTRAINT `FK_BE31D90E3F4B5275` FOREIGN KEY (`accion_id`) REFERENCES `accion` (`id`),
  ADD CONSTRAINT `FK_BE31D90E74CA5DCD` FOREIGN KEY (`tipousuario_id`) REFERENCES `usuario_tipo` (`id`),
  ADD CONSTRAINT `FK_BE31D90E88C77C8D` FOREIGN KEY (`modulo_per_id`) REFERENCES `modulo_per` (`id`);

--
-- Filtros para la tabla `recordatorio`
--
ALTER TABLE `recordatorio`
  ADD CONSTRAINT `FK_285981DF1EEFD20` FOREIGN KEY (`usuario_registro_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_285981DF70AE7BF1` FOREIGN KEY (`contrato_id`) REFERENCES `contrato` (`id`),
  ADD CONSTRAINT `FK_285981DFA9276E6C` FOREIGN KEY (`tipo_id`) REFERENCES `recordatorio_tipo` (`id`);

--
-- Filtros para la tabla `recordatorio_tipo`
--
ALTER TABLE `recordatorio_tipo`
  ADD CONSTRAINT `FK_4D78EF1F521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `reset_password_request`
--
ALTER TABLE `reset_password_request`
  ADD CONSTRAINT `FK_7CE748AA76ED395` FOREIGN KEY (`user_id`) REFERENCES `usuario` (`id`);

--
-- Filtros para la tabla `reunion`
--
ALTER TABLE `reunion`
  ADD CONSTRAINT `FK_5B00A482521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `situacion_laboral`
--
ALTER TABLE `situacion_laboral`
  ADD CONSTRAINT `FK_7F28676521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

--
-- Filtros para la tabla `sucursal`
--
ALTER TABLE `sucursal`
  ADD CONSTRAINT `FK_E99C6D569AEFF118` FOREIGN KEY (`cuenta_id`) REFERENCES `cuenta` (`id`);

--
-- Filtros para la tabla `ticket`
--
ALTER TABLE `ticket`
  ADD CONSTRAINT `FK_97A0ADA34D75585E` FOREIGN KEY (`encargado_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_97A0ADA3521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`),
  ADD CONSTRAINT `FK_97A0ADA370AE7BF1` FOREIGN KEY (`contrato_id`) REFERENCES `contrato` (`id`),
  ADD CONSTRAINT `FK_97A0ADA393529ECD` FOREIGN KEY (`origen_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_97A0ADA39F5A440B` FOREIGN KEY (`estado_id`) REFERENCES `ticket_estado` (`id`),
  ADD CONSTRAINT `FK_97A0ADA3E4360615` FOREIGN KEY (`destino_id`) REFERENCES `usuario_tipo` (`id`);

--
-- Filtros para la tabla `ticket_historial`
--
ALTER TABLE `ticket_historial`
  ADD CONSTRAINT `FK_BCAFDC181EEFD20` FOREIGN KEY (`usuario_registro_id`) REFERENCES `usuario` (`id`),
  ADD CONSTRAINT `FK_BCAFDC18700047D2` FOREIGN KEY (`ticket_id`) REFERENCES `ticket` (`id`),
  ADD CONSTRAINT `FK_BCAFDC189F5A440B` FOREIGN KEY (`estado_id`) REFERENCES `ticket_estado` (`id`);

--
-- Filtros para la tabla `usuario`
--
ALTER TABLE `usuario`
  ADD CONSTRAINT `FK_2265B05D3397707A` FOREIGN KEY (`categoria_id`) REFERENCES `usuario_categoria` (`id`),
  ADD CONSTRAINT `FK_2265B05D6BF700BD` FOREIGN KEY (`status_id`) REFERENCES `usuario_status` (`id`),
  ADD CONSTRAINT `FK_2265B05DD001C42B` FOREIGN KEY (`usuario_tipo_id`) REFERENCES `usuario_tipo` (`id`);

--
-- Filtros para la tabla `usuario_cartera`
--
ALTER TABLE `usuario_cartera`
  ADD CONSTRAINT `FK_935338ABA5A18135` FOREIGN KEY (`cartera_id`) REFERENCES `cartera` (`id`),
  ADD CONSTRAINT `FK_935338ABDB38439E` FOREIGN KEY (`usuario_id`) REFERENCES `usuario` (`id`);

--
-- Filtros para la tabla `usuario_categoria`
--
ALTER TABLE `usuario_categoria`
  ADD CONSTRAINT `FK_C72BF83F521E1991` FOREIGN KEY (`empresa_id`) REFERENCES `empresa` (`id`);

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
