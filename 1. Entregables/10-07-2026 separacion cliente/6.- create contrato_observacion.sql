CREATE TABLE IF NOT EXISTS `contrato_observacion` (
  `id` int(11) NOT NULL,
  `usuario_registro_id` int(11) NOT NULL,
  `contrato_id` int(11) NOT NULL,
  `fecha_registro` datetime NOT NULL,
  `observacion` longtext COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `contrato_observacion`
--
ALTER TABLE `contrato_observacion`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_1AA2E2DE1EEFD20` (`usuario_registro_id`),
  ADD KEY `IDX_1AA2E2DE70AE7BF1` (`contrato_id`),
  ADD KEY `idx_contrato_obs` (`contrato_id`,`fecha_registro`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `contrato_observacion`
--
ALTER TABLE `contrato_observacion`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;