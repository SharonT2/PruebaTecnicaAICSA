USE prueba_tecnica;

CREATE TABLE `usuarios` (
  `id_usuario` int PRIMARY KEY AUTO_INCREMENT,
  `nombre_usuario` varchar(80) UNIQUE NOT NULL,
  `es_admin` boolean NOT NULL DEFAULT false,
  `creado_en` datetime NOT NULL DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE `tareas` (
  `id_tarea` int PRIMARY KEY AUTO_INCREMENT,
  `titulo` varchar(150) NOT NULL,
  `estado` ENUM ('pendiente', 'completada') NOT NULL DEFAULT 'pendiente',
  `fecha_creacion` date NOT NULL,
  `fecha_vencimiento` date NOT NULL,
  `id_usuario` int NOT NULL
);

CREATE INDEX `tareas_index_0` ON `tareas` (`fecha_vencimiento`);
CREATE INDEX `tareas_index_1` ON `tareas` (`estado`);
CREATE INDEX `tareas_index_2` ON `tareas` (`id_usuario`);
ALTER TABLE `tareas` ADD FOREIGN KEY (`id_usuario`) REFERENCES `usuarios` (`id_usuario`);

SELECT * FROM usuarios;
SELECT * FROM tareas;

INSERT INTO usuarios (nombre_usuario, is_admin)
VALUES ('admin', 1),
('Sharon', 0);

INSERT INTO tareas (titulo, estado, fecha_creacion, fecha_vencimiento, id_usuario)
VALUES ('Las bases de datos', 'pendiente', NOW(), '2025-11-08 10:30:00', 1),
		('Aplicaciones moviles', 'pendiente', NOW(), '2025-12-09 11:30:00', 2);
        
INSERT INTO tareas (titulo, estado, fecha_creacion, fecha_vencimiento, id_usuario)
VALUES ('Sistemas', 'completada', NOW(), '2025-11-11 10:30:00', 1),
		('La nube', 'completada', NOW(), '2025-12-13 12:20:00', 2);

-- --------------------------------- CONSULTAS ---------------------------------------

SELECT * FROM tareas ORDER BY fecha_vencimiento ASC;

SELECT COUNT(*) AS total_pendientes FROM tareas WHERE estado = 'pendiente';
SELECT COUNT(*) AS total_pendientes FROM tareas WHERE estado = 'completada';

SELECT t.id_tarea, t.titulo, t.estado, t.fecha_creacion, t.fecha_vencimiento, u.nombre_usuario AS asignada_a
FROM tareas t
JOIN usuarios u ON u.id_usuario = t.id_usuario
WHERE t.estado = 'pendiente' AND t.fecha_vencimiento < CURRENT_DATE()
ORDER BY t.fecha_vencimiento;


SELECT * FROM tareas WHERE id_usuario = 1;


SELECT t.id_tarea, t.titulo, t.estado, t.fecha_creacion, t.fecha_vencimiento, u.nombre_usuario AS asignada_a
FROM tareas t
JOIN usuarios u  ON u.id_usuario = t.id_usuario
JOIN usuarios cu ON cu.id_usuario = @usuario_id
WHERE cu.es_admin = 1
ORDER BY t.fecha_vencimiento;
