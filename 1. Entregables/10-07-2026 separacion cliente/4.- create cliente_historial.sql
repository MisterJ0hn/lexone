
CREATE TABLE IF NOT EXISTS `cliente_historial` (
  `id` int(11) NOT NULL,
  `cliente_id` int(11) NOT NULL,
  `nombre` varchar(255) NOT NULL,
  `rut` varchar(255) NOT NULL,
  `correo` varchar(255) NOT NULL,
  `telefono` varchar(255) NOT NULL,
  telefono_recado varchar(255) NOT NULL,
  `sexo` varchar(20) NOT NULL,
  `clave_unica` varchar(255) DEFAULT NULL,
  direccion varchar(255) NOT NULL,
  `fecha_modificacion` datetime NOT NULL,
  `usuario_modificacion` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `cliente_historial`
--
ALTER TABLE `cliente_historial`
  ADD PRIMARY KEY (`id`),
  ADD KEY `FK_cliente_historial_cliente` (`cliente_id`);

--
-- AUTO_INCREMENT de las tablas volcadas
--

--
-- AUTO_INCREMENT de la tabla `cliente_historial`
--
ALTER TABLE `cliente_historial`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Filtros para la tabla `cliente_historial`
--
ALTER TABLE `cliente_historial`
  ADD CONSTRAINT `FK_cliente_historial_cliente` FOREIGN KEY (`cliente_id`) REFERENCES `cliente` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT;
