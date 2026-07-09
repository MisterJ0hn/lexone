
CREATE TABLE IF NOT EXISTS `corte` (
  `id` int(11) NOT NULL,
  `pjud_corte_id` bigint(20) DEFAULT NULL,
  `nombre` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `corte`
--

INSERT INTO `corte` (`id`, `pjud_corte_id`, `nombre`) VALUES
(1, 10, 'C.A. de Arica'),
(2, 11, 'C.A. de Iquique'),
(3, 15, 'C.A. de Antofagasta'),
(4, 20, 'C.A. de Copiapó'),
(5, 25, 'C.A. de La Serena'),
(6, 30, 'C.A. de Valparaíso'),
(7, 35, 'C.A. de Rancagua'),
(8, 40, 'C.A. de Talca'),
(9, 45, 'C.A. de Chillan'),
(10, 46, 'C.A. de Concepción'),
(11, 50, 'C.A. de Temuco'),
(12, 55, 'C.A. de Valdivia'),
(13, 56, 'C.A. de Puerto Montt'),
(14, 60, 'C.A. de Coyhaique'),
(15, 61, 'C.A. de Punta Arenas'),
(16, 90, 'C.A. de Santiago'),
(17, 91, 'C.A. de San Miguel'),
(19, 0, 'Corte Familia');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `corte`
--
ALTER TABLE `corte`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `corte`
--
ALTER TABLE `corte`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=20;