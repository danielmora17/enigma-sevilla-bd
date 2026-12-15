
SET NAMES utf8mb4;
USE enigma_sevilla;

INSERT INTO cliente (id_cliente, nombre, apellidos, email, telefono) VALUES
(1,  'Lucía',   'Fernández Ruiz',    'lucia.fernandez@example.com', '654111001'),
(2,  'Carlos',  'Gómez Pérez',       'carlos.gomez@example.com',    '654111002'),
(3,  'Marta',   'López Díaz',        'marta.lopez@example.com',     '654111003'),
(4,  'Pablo',   'Martín Sánchez',    'pablo.martin@example.com',    NULL),
(5,  'Elena',   'Romero Castro',     'elena.romero@example.com',    '654111005'),
(6,  'Javier',  'Navarro Gil',       'javier.navarro@example.com',  '654111006'),
(7,  'Sara',    'Jiménez Ortega',    'sara.jimenez@example.com',    '654111007'),
(8,  'Andrés',  'Molina Vega',       'andres.molina@example.com',   NULL),
(9,  'Rocío',   'Herrera Blanco',    'rocio.herrera@example.com',   '654111009'),
(10, 'Miguel',  'Serrano Cano',      'miguel.serrano@example.com',  '654111010');


INSERT INTO sala (id_sala, nombre, tematica, dificultad, duracion_min, min_jugadores, max_jugadores, precio_persona, activa) VALUES
(1, 'El Secreto de la Giralda',      'Misterio histórico', 3, 60, 2, 6, 15.00, TRUE),
(2, 'El Laboratorio Prohibido',      'Ciencia',            4, 60, 3, 6, 16.00, TRUE),
(3, 'La Fábrica de Juguetes',        'Terror',             5, 75, 4, 8, 18.00, TRUE),
(4, 'El Tesoro del Guadalquivir',    'Aventura',           2, 60, 2, 8, 14.00, TRUE),
(5, 'Misión Hispalis',               'Ciencia ficción',    3, 60, 2, 6, 17.00, TRUE),
(6, 'La Mansión del Inquisidor',     'Terror',             4, 90, 3, 7, 20.00, FALSE);


INSERT INTO empleado (id_empleado, nombre, apellidos, dni, email, rol) VALUES
(1,  'Alba',    'Reyes Campos',     '10000001A', 'alba.reyes@enigmasevilla.example',     'game_master'),
(2,  'Diego',   'Cruz Morales',     '10000002B', 'diego.cruz@enigmasevilla.example',     'game_master'),
(3,  'Irene',   'Vázquez Soto',     '10000003C', 'irene.vazquez@enigmasevilla.example',  'game_master'),
(4,  'Hugo',    'Prieto Lara',      '10000004D', 'hugo.prieto@enigmasevilla.example',    'game_master'),
(5,  'Noelia',  'Ibáñez Ríos',      '10000005E', 'noelia.ibanez@enigmasevilla.example',  'game_master'),
(6,  'Raúl',    'Delgado Mena',     '10000006F', 'raul.delgado@enigmasevilla.example',   'game_master'),
(7,  'Paula',   'Ortiz Cabrera',    '10000007G', 'paula.ortiz@enigmasevilla.example',    'recepcion'),
(8,  'Sergio',  'Peña Santos',      '10000008H', 'sergio.pena@enigmasevilla.example',    'recepcion'),
(9,  'Carmen',  'Rubio Aguilar',    '10000009J', 'carmen.rubio@enigmasevilla.example',   'encargado'),
(10, 'Manuel',  'Torres Luna',      '10000010K', 'manuel.torres@enigmasevilla.example',  'encargado');


INSERT INTO jugador (id_jugador, nombre, apodo, email) VALUES
(1,  'Lucía',    'Lu',         'lucia.f@example.com'),
(2,  'Álvaro',   'Alvarito',   'alvaro.m@example.com'),
(3,  'Beatriz',  'Bea',        NULL),
(4,  'Carlos',   'Charly',     'carlos.g@example.com'),
(5,  'Daniela',  'Dani',       'daniela.r@example.com'),
(6,  'Esteban',  NULL,         NULL),
(7,  'Fátima',   'Fati',       'fatima.s@example.com'),
(8,  'Gonzalo',  'Gonzo',      NULL),
(9,  'Helena',   'Lena',       'helena.c@example.com'),
(10, 'Ismael',   'Isma',       'ismael.p@example.com'),
(11, 'Julia',    'Juls',       NULL),
(12, 'Kike',     'Kikín',      'kike.t@example.com');

INSERT INTO habilitado (id_empleado, id_sala, fecha_formacion) VALUES
(1, 1, '2025-09-01'),
(1, 2, '2025-10-15'),
(2, 2, '2025-09-01'),
(2, 3, '2025-11-20'),
(3, 3, '2025-09-01'),
(3, 4, '2026-01-12'),
(4, 4, '2025-09-01'),
(4, 5, '2026-02-03'),
(5, 5, '2025-09-01'),
(5, 1, '2026-03-10'),
(6, 1, '2025-09-15'),
(6, 5, '2026-04-21');

INSERT INTO reserva (id_reserva, id_cliente, id_sala, fecha, hora, num_jugadores, estado, precio_total, fecha_creacion) VALUES
(1,  1,  1, '2026-11-07', '17:00:00', 3, 'confirmada', 45.00, '2026-10-28 10:15:00'),
(2,  2,  2, '2026-11-07', '18:30:00', 3, 'confirmada', 48.00, '2026-10-28 12:40:00'),
(3,  3,  3, '2026-11-08', '17:00:00', 4, 'confirmada', 72.00, '2026-10-29 09:05:00'),
(4,  4,  4, '2026-11-08', '19:00:00', 2, 'confirmada', 28.00, '2026-10-30 18:20:00'),
(5,  5,  5, '2026-11-14', '17:30:00', 3, 'confirmada', 51.00, '2026-11-02 11:00:00'),
(6,  6,  1, '2026-11-14', '20:00:00', 2, 'confirmada', 30.00, '2026-11-03 16:45:00'),
(7,  7,  2, '2026-11-15', '18:00:00', 3, 'confirmada', 48.00, '2026-11-04 13:30:00'),
(8,  8,  3, '2026-11-21', '21:00:00', 4, 'confirmada', 72.00, '2026-11-08 20:10:00'),
(9,  9,  4, '2026-11-22', '12:00:00', 3, 'confirmada', 42.00, '2026-11-10 09:50:00'),
(10, 10, 5, '2026-11-28', '17:00:00', 2, 'confirmada', 34.00, '2026-11-15 19:25:00'),
(11, 1,  1, '2026-12-20', '17:00:00', 3, 'pendiente',  45.00, '2026-12-10 10:00:00'),
(12, 2,  2, '2026-12-21', '18:00:00', 4, 'cancelada',  64.00, '2026-12-11 17:35:00');

INSERT INTO pista (id_pista, id_sala, num_orden, texto, penalizacion_seg) VALUES
(1,  1, 1, 'Fíjate en las campanas: una no suena igual que las demás.',      60),
(2,  1, 2, 'El número de la puerta está escondido en el mosaico del suelo.', 120),
(3,  1, 3, 'La llave está dentro del reloj de la torre.',                    180),
(4,  2, 1, 'Mezcla los dos líquidos que tienen la etiqueta con el mismo color.', 60),
(5,  2, 2, 'La fórmula está escrita con tinta invisible en la pizarra.',     120),
(6,  2, 3, 'Usa la luz ultravioleta sobre el cuaderno del doctor.',          180),
(7,  3, 1, 'Los juguetes de la estantería deben ordenarse por antigüedad.',  60),
(8,  3, 2, 'La caja de música solo se abre con una melodía concreta.',       120),
(9,  3, 3, 'El osito de peluche guarda la última pieza dentro.',             180),
(10, 4, 1, 'El mapa del tesoro está incompleto: busca la otra mitad.',       60),
(11, 4, 2, 'Las coordenadas coinciden con las marcas del cofre.',            120),
(12, 4, 3, 'La brújula no apunta al norte: sigue la flecha roja.',           180),
(13, 5, 1, 'El código de la esclusa está en el panel de control.',           60),
(14, 5, 2, 'Reinicia el ordenador de a bordo con la secuencia de colores.',  120),
(15, 5, 3, 'La palanca de emergencia está detrás del traje espacial.',       180),
(16, 6, 1, 'Los retratos de la sala miran hacia la puerta secreta.',         60),
(17, 6, 2, 'El cuarto verso del libro indica el orden de las velas.',        120),
(18, 6, 3, 'La llave está oculta bajo la última losa del confesionario.',    180);

INSERT INTO partida (id_partida, id_reserva, id_empleado, nombre_equipo, hora_inicio, hora_fin, escapado) VALUES
(1,  1,  1, 'Los Campaneros',        '17:00:00', '17:52:00', TRUE),
(2,  2,  2, 'Química Letal',         '18:30:00', '19:30:00', FALSE),
(3,  3,  3, 'Muñecos Rotos',         '17:00:00', '18:09:00', TRUE),
(4,  4,  4, 'Los Piratas del Betis', '19:00:00', '19:41:00', TRUE),
(5,  5,  5, 'Astronautas de Triana', '17:30:00', '18:30:00', FALSE),
(6,  6,  6, 'Dúo Dinámico',          '20:00:00', '20:48:00', TRUE),
(7,  7,  1, 'Los Científicos Locos', '18:00:00', '18:57:00', TRUE),
(8,  8,  2, 'Pesadilla Sevillana',   '21:00:00', '22:15:00', FALSE),
(9,  9,  3, 'Cazatesoros',           '12:00:00', '12:50:00', TRUE),
(10, 10, 4, 'Gravedad Cero',         '17:00:00', '17:38:00', TRUE);

INSERT INTO participa (id_partida, id_jugador, es_capitan, valoracion) VALUES
(1,  1,  TRUE,  5),
(1,  2,  FALSE, 4),
(1,  3,  FALSE, NULL),
(2,  4,  TRUE,  3),
(2,  5,  FALSE, 3),
(2,  6,  FALSE, NULL),
(3,  7,  TRUE,  5),
(3,  8,  FALSE, 5),
(3,  9,  FALSE, 4),
(3,  10, FALSE, NULL),
(4,  11, TRUE,  4),
(4,  12, FALSE, 4),
(5,  1,  TRUE,  4),
(5,  4,  FALSE, 2),
(5,  7,  FALSE, NULL),
(6,  2,  TRUE,  5),
(6,  3,  FALSE, 5),
(7,  5,  TRUE,  4),
(7,  6,  FALSE, NULL),
(7,  8,  FALSE, 4),
(8,  9,  TRUE,  2),
(8,  10, FALSE, 3),
(8,  11, FALSE, NULL),
(8,  12, FALSE, 3),
(9,  3,  TRUE,  5),
(9,  7,  FALSE, 4),
(9,  10, FALSE, 5),
(10, 4,  TRUE,  5),
(10, 12, FALSE, NULL);

INSERT INTO usa_pista (id_partida, id_pista, minuto) VALUES
(1,  1,  10),
(1,  2,  25),
(2,  4,  8),
(2,  5,  22),
(2,  6,  40),
(3,  7,  15),
(4,  10, 12),
(5,  13, 9),
(5,  14, 31),
(5,  15, 50),
(6,  1,  14),
(7,  4,  11),
(7,  5,  30),
(8,  7,  20),
(8,  8,  45),
(9,  11, 18),
(10, 13, 16);
