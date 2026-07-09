
CREATE TABLE IF NOT EXISTS `pjud_anexo_causa` (
  `id` int(11) NOT NULL,
  `pjud_causa_id` int(11) DEFAULT NULL,
  `doc` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `referencia` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `archivo_descargado` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pjud_anexo_movimiento`
--

CREATE TABLE IF NOT EXISTS `pjud_anexo_movimiento` (
  `id` int(11) NOT NULL,
  `pjud_movimiento_id` int(11) NOT NULL,
  `tipo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombre_archivo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `mime_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `referencia` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `archivo_descargado` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pjud_causa`
--

CREATE TABLE IF NOT EXISTS `pjud_causa` (
  `id` int(11) NOT NULL,
  `causa_id` int(11) DEFAULT NULL,
  `rit` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `caratulado` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tribunal_nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_ingreso` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `etapa` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_movimientos` int(11) NOT NULL,
  `total_pdfs` int(11) NOT NULL,
  `created_at` datetime DEFAULT NULL,
  `doc_ebook` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doc_ebook_base64` longtext COLLATE utf8mb4_unicode_ci,
  `doc_demanda` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doc_demanda_base64` longtext COLLATE utf8mb4_unicode_ci,
  `doc_certificado_envio` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doc_certificado_envio_base64` longtext COLLATE utf8mb4_unicode_ci,
  `estado_administracion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proceso` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ubicacion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doc_certificado_envio_descargado` tinyint(1) DEFAULT NULL,
  `doc_demanda_descargado` tinyint(1) DEFAULT NULL,
  `doc_ebook_descargado` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pjud_ebook`
--

CREATE TABLE IF NOT EXISTS `pjud_ebook` (
  `id` int(11) NOT NULL,
  `pjud_causa_id` int(11) DEFAULT NULL,
  `nombre_archivo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `ruta_relativa` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tamano_bytes` int(11) NOT NULL,
  `descargado` tinyint(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pjud_escritos`
--

CREATE TABLE IF NOT EXISTS `pjud_escritos` (
  `id` int(11) NOT NULL,
  `pjud_causa_id` int(11) DEFAULT NULL,
  `doc` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `doc_base64` longtext COLLATE utf8mb4_unicode_ci,
  `doc_mime_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `anexo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `anexo_base64` longtext COLLATE utf8mb4_unicode_ci,
  `anexo_mime_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_ingreso` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_escrito` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `solicitante` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `visible_en_pjud` tinyint(1) NOT NULL DEFAULT '1',
  `doc_descargado` tinyint(1) DEFAULT NULL,
  `anexo_descargado` tinyint(1) DEFAULT NULL,
  `cuaderno_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pjud_exhortos`
--

CREATE TABLE IF NOT EXISTS `pjud_exhortos` (
  `id` int(11) NOT NULL,
  `pjud_causa_id` int(11) DEFAULT NULL,
  `rol_origen` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_exhorto` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rol_destino` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_orden` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_ingreso` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tribunal_destino` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_exhorto` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuaderno_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pjud_informacion_receptor`
--

CREATE TABLE IF NOT EXISTS `pjud_informacion_receptor` (
  `id` int(11) NOT NULL,
  `pjud_causa_id` int(11) DEFAULT NULL,
  `cuaderno` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `datos_retiro` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_retiro` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pjud_litigantes`
--

CREATE TABLE IF NOT EXISTS `pjud_litigantes` (
  `id` int(11) NOT NULL,
  `pjud_causa_id` int(11) DEFAULT NULL,
  `participante` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rut` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `persona` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `razon_social` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuaderno_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pjud_movimiento`
--

CREATE TABLE IF NOT EXISTS `pjud_movimiento` (
  `id` int(11) NOT NULL,
  `pjud_causa_id` int(11) DEFAULT NULL,
  `folio` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tiene_pdf` tinyint(1) NOT NULL,
  `etapa` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tramite` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descripcion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foja` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `indice` int(11) DEFAULT NULL,
  `cuaderno_id` int(11) DEFAULT NULL,
  `cuaderno_nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pjud_notificaciones`
--

CREATE TABLE IF NOT EXISTS `pjud_notificaciones` (
  `id` int(11) NOT NULL,
  `pjud_causa_id` int(11) DEFAULT NULL,
  `rol` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estado_notificacion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_notificacion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `fecha_tramite` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tipo_part` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nombre` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tramite` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observacion` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `cuaderno_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pjud_pdf`
--

CREATE TABLE IF NOT EXISTS `pjud_pdf` (
  `id` int(11) NOT NULL,
  `movimiento_id` int(11) DEFAULT NULL,
  `pjud_movimiento_id` int(11) DEFAULT NULL,
  `tipo` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nombre_archivo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `contenido_base64` longtext COLLATE utf8mb4_unicode_ci,
  `tamano_bytes` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT NULL,
  `archivo_descargado` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Estructura de tabla para la tabla `pjud_scraping_log`
--

CREATE TABLE IF NOT EXISTS `pjud_scraping_log` (
  `id` int(11) NOT NULL,
  `agenda_id` int(11) DEFAULT NULL,
  `fecha_registro` datetime NOT NULL,
  `request` longtext COLLATE utf8mb4_unicode_ci,
  `response` longtext COLLATE utf8mb4_unicode_ci,
  `exito` tinyint(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `pjud_anexo_causa`
--
ALTER TABLE `pjud_anexo_causa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_7E0391441D50053` (`pjud_causa_id`);

--
-- Indices de la tabla `pjud_anexo_movimiento`
--
ALTER TABLE `pjud_anexo_movimiento`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_7D72BE51A4CB7196` (`pjud_movimiento_id`);

--
-- Indices de la tabla `pjud_causa`
--
ALTER TABLE `pjud_causa`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_8B8AE74FE980B549` (`causa_id`);

--
-- Indices de la tabla `pjud_ebook`
--
ALTER TABLE `pjud_ebook`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_16C2FE41D50053` (`pjud_causa_id`);

--
-- Indices de la tabla `pjud_escritos`
--
ALTER TABLE `pjud_escritos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_FB31EFAA1D50053` (`pjud_causa_id`);

--
-- Indices de la tabla `pjud_exhortos`
--
ALTER TABLE `pjud_exhortos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_8C99C83E1D50053` (`pjud_causa_id`);

--
-- Indices de la tabla `pjud_informacion_receptor`
--
ALTER TABLE `pjud_informacion_receptor`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_B18323341D50053` (`pjud_causa_id`);

--
-- Indices de la tabla `pjud_litigantes`
--
ALTER TABLE `pjud_litigantes`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_DA7E6611D50053` (`pjud_causa_id`);

--
-- Indices de la tabla `pjud_movimiento`
--
ALTER TABLE `pjud_movimiento`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_C3D945F71D50053` (`pjud_causa_id`);

--
-- Indices de la tabla `pjud_notificaciones`
--
ALTER TABLE `pjud_notificaciones`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_27B713301D50053` (`pjud_causa_id`);

--
-- Indices de la tabla `pjud_pdf`
--
ALTER TABLE `pjud_pdf`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_B3360DC758E7D5A2` (`movimiento_id`),
  ADD KEY `IDX_B3360DC7A4CB7196` (`pjud_movimiento_id`);

--
-- Indices de la tabla `pjud_scraping_log`
--
ALTER TABLE `pjud_scraping_log`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_324FE63BEA67784A` (`agenda_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `pjud_anexo_causa`
--
ALTER TABLE `pjud_anexo_causa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `pjud_anexo_movimiento`
--
ALTER TABLE `pjud_anexo_movimiento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `pjud_causa`
--
ALTER TABLE `pjud_causa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `pjud_ebook`
--
ALTER TABLE `pjud_ebook`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `pjud_escritos`
--
ALTER TABLE `pjud_escritos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `pjud_exhortos`
--
ALTER TABLE `pjud_exhortos`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `pjud_informacion_receptor`
--
ALTER TABLE `pjud_informacion_receptor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `pjud_litigantes`
--
ALTER TABLE `pjud_litigantes`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `pjud_movimiento`
--
ALTER TABLE `pjud_movimiento`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `pjud_notificaciones`
--
ALTER TABLE `pjud_notificaciones`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `pjud_pdf`
--
ALTER TABLE `pjud_pdf`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- AUTO_INCREMENT de la tabla `pjud_scraping_log`
--
ALTER TABLE `pjud_scraping_log`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;
--
-- Restricciones para tablas volcadas
--

--
-- Filtros para la tabla `pjud_anexo_causa`
--
ALTER TABLE `pjud_anexo_causa`
  ADD CONSTRAINT `FK_7E0391441D50053` FOREIGN KEY (`pjud_causa_id`) REFERENCES `pjud_causa` (`id`);

--
-- Filtros para la tabla `pjud_anexo_movimiento`
--
ALTER TABLE `pjud_anexo_movimiento`
  ADD CONSTRAINT `FK_7D72BE51A4CB7196` FOREIGN KEY (`pjud_movimiento_id`) REFERENCES `pjud_movimiento` (`id`);

--
-- Filtros para la tabla `pjud_causa`
--
ALTER TABLE `pjud_causa`
  ADD CONSTRAINT `FK_8B8AE74FE980B549` FOREIGN KEY (`causa_id`) REFERENCES `causa` (`id`);

--
-- Filtros para la tabla `pjud_ebook`
--
ALTER TABLE `pjud_ebook`
  ADD CONSTRAINT `FK_16C2FE41D50053` FOREIGN KEY (`pjud_causa_id`) REFERENCES `pjud_causa` (`id`);

--
-- Filtros para la tabla `pjud_escritos`
--
ALTER TABLE `pjud_escritos`
  ADD CONSTRAINT `FK_FB31EFAA1D50053` FOREIGN KEY (`pjud_causa_id`) REFERENCES `pjud_causa` (`id`);

--
-- Filtros para la tabla `pjud_exhortos`
--
ALTER TABLE `pjud_exhortos`
  ADD CONSTRAINT `FK_8C99C83E1D50053` FOREIGN KEY (`pjud_causa_id`) REFERENCES `pjud_causa` (`id`);

--
-- Filtros para la tabla `pjud_informacion_receptor`
--
ALTER TABLE `pjud_informacion_receptor`
  ADD CONSTRAINT `FK_B18323341D50053` FOREIGN KEY (`pjud_causa_id`) REFERENCES `pjud_causa` (`id`);

--
-- Filtros para la tabla `pjud_litigantes`
--
ALTER TABLE `pjud_litigantes`
  ADD CONSTRAINT `FK_DA7E6611D50053` FOREIGN KEY (`pjud_causa_id`) REFERENCES `pjud_causa` (`id`);

--
-- Filtros para la tabla `pjud_movimiento`
--
ALTER TABLE `pjud_movimiento`
  ADD CONSTRAINT `FK_C3D945F71D50053` FOREIGN KEY (`pjud_causa_id`) REFERENCES `pjud_causa` (`id`);

--
-- Filtros para la tabla `pjud_notificaciones`
--
ALTER TABLE `pjud_notificaciones`
  ADD CONSTRAINT `FK_27B713301D50053` FOREIGN KEY (`pjud_causa_id`) REFERENCES `pjud_causa` (`id`);

--
-- Filtros para la tabla `pjud_pdf`
--
ALTER TABLE `pjud_pdf`
  ADD CONSTRAINT `FK_B3360DC758E7D5A2` FOREIGN KEY (`movimiento_id`) REFERENCES `pjud_movimiento` (`id`),
  ADD CONSTRAINT `FK_B3360DC7A4CB7196` FOREIGN KEY (`pjud_movimiento_id`) REFERENCES `pjud_movimiento` (`id`);
