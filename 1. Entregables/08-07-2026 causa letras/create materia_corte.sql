
CREATE TABLE IF NOT EXISTS `materia_corte` (
  `id` int(11) NOT NULL,
  `materia_id` int(11) NOT NULL,
  `corte_id` int(11) NOT NULL
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `materia_corte`
--

INSERT INTO `materia_corte` (`id`, `materia_id`, `corte_id`) VALUES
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
(18, 11, 1),
(19, 11, 2),
(20, 11, 3),
(21, 11, 4),
(22, 11, 5),
(23, 11, 6),
(24, 11, 7),
(25, 11, 8),
(26, 11, 9),
(27, 11, 10),
(28, 11, 11),
(29, 11, 12),
(30, 11, 13),
(31, 11, 14),
(32, 11, 15),
(33, 11, 16),
(34, 11, 17),
(35, 12, 1),
(36, 12, 2),
(37, 12, 3),
(38, 12, 4),
(39, 12, 5),
(40, 12, 6),
(41, 12, 7),
(42, 12, 8),
(43, 12, 9),
(44, 12, 10),
(45, 12, 11),
(46, 12, 12),
(47, 12, 13),
(48, 12, 14),
(49, 12, 15),
(50, 12, 16),
(51, 12, 17),
(52, 13, 19);

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `materia_corte`
--
ALTER TABLE `materia_corte`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_D1A8E0E3B54DBBCB` (`materia_id`),
  ADD KEY `IDX_D1A8E0E399F8B5EB` (`corte_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `materia_corte`
--
ALTER TABLE `materia_corte`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT,AUTO_INCREMENT=53;
--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `materia_corte`
--
ALTER TABLE `materia_corte`
  ADD CONSTRAINT `FK_D1A8E0E399F8B5EB` FOREIGN KEY (`corte_id`) REFERENCES `corte` (`id`),
  ADD CONSTRAINT `FK_D1A8E0E3B54DBBCB` FOREIGN KEY (`materia_id`) REFERENCES `materia` (`id`);
