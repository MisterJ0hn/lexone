
CREATE TABLE `causa_letra` (
  `id` int(11) NOT NULL,
  `materia_id` int(11) NOT NULL,
  `nombre` varchar(5) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Volcado de datos para la tabla `causa_letra`
--

INSERT INTO `causa_letra` (`id`, `materia_id`, `nombre`) VALUES
(1, 1, 'V'),
(2, 1, 'E'),
(3, 1, 'A'),
(4, 1, 'F'),
(5, 1, 'I'),
(6, 11, 'V'),
(7, 11, 'E'),
(8, 11, 'A'),
(9, 11, 'F'),
(10, 11, 'I'),
(11, 12, 'T'),
(12, 12, 'M'),
(13, 12, 'E'),
(14, 12, 'S'),
(15, 12, 'U'),
(16, 12, 'V'),
(17, 12, 'I'),
(18, 1, 'C'),
(19, 11, 'C');

--
-- Índices para tablas volcadas
--

--
-- Indices de la tabla `causa_letra`
--
ALTER TABLE `causa_letra`
  ADD PRIMARY KEY (`id`),
  ADD KEY `IDX_F018D44AB54DBBCB` (`materia_id`);
COMMIT;