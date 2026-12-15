

CREATE DATABASE IF NOT EXISTS enigma_sevilla
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE enigma_sevilla;



CREATE TABLE cliente (
  id_cliente INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre     VARCHAR(50)  NOT NULL,
  apellidos  VARCHAR(100) NOT NULL,
  email      VARCHAR(100) NOT NULL,
  telefono   VARCHAR(15)  NULL,
  PRIMARY KEY (id_cliente),
  UNIQUE KEY uq_cliente_email (email)
) ENGINE=InnoDB;

CREATE TABLE sala (
  id_sala        INT UNSIGNED      NOT NULL AUTO_INCREMENT,
  nombre         VARCHAR(60)       NOT NULL,
  tematica       VARCHAR(60)       NOT NULL,
  dificultad     TINYINT UNSIGNED  NOT NULL,
  duracion_min   SMALLINT UNSIGNED NOT NULL DEFAULT 60,
  min_jugadores  TINYINT UNSIGNED  NOT NULL,
  max_jugadores  TINYINT UNSIGNED  NOT NULL,
  precio_persona DECIMAL(5,2)      NOT NULL,
  activa         BOOLEAN           NOT NULL DEFAULT TRUE,
  PRIMARY KEY (id_sala),
  UNIQUE KEY uq_sala_nombre (nombre),
  CONSTRAINT ck_sala_dificultad CHECK (dificultad BETWEEN 1 AND 5),
  CONSTRAINT ck_sala_duracion   CHECK (duracion_min > 0),
  CONSTRAINT ck_sala_min        CHECK (min_jugadores >= 1),
  CONSTRAINT ck_sala_max        CHECK (max_jugadores >= min_jugadores),
  CONSTRAINT ck_sala_precio     CHECK (precio_persona >= 0)
) ENGINE=InnoDB;

CREATE TABLE empleado (
  id_empleado INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre      VARCHAR(50)  NOT NULL,
  apellidos   VARCHAR(100) NOT NULL,
  dni         CHAR(9)      NOT NULL,
  email       VARCHAR(100) NOT NULL,
  rol         ENUM('game_master','recepcion','encargado') NOT NULL DEFAULT 'game_master',
  PRIMARY KEY (id_empleado),
  UNIQUE KEY uq_empleado_dni (dni),
  UNIQUE KEY uq_empleado_email (email)
) ENGINE=InnoDB;

CREATE TABLE jugador (
  id_jugador INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre     VARCHAR(50)  NOT NULL,
  apodo      VARCHAR(30)  NULL,
  email      VARCHAR(100) NULL,
  PRIMARY KEY (id_jugador),
  UNIQUE KEY uq_jugador_email (email)
) ENGINE=InnoDB;



CREATE TABLE reserva (
  id_reserva     INT UNSIGNED     NOT NULL AUTO_INCREMENT,
  id_cliente     INT UNSIGNED     NOT NULL,
  id_sala        INT UNSIGNED     NOT NULL,
  fecha          DATE             NOT NULL,
  hora           TIME             NOT NULL,
  num_jugadores  TINYINT UNSIGNED NOT NULL,
  estado         ENUM('pendiente','confirmada','cancelada') NOT NULL DEFAULT 'pendiente',
  precio_total   DECIMAL(6,2)     NOT NULL,
  fecha_creacion DATETIME         NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id_reserva),
  UNIQUE KEY uq_reserva_sala_fecha_hora (id_sala, fecha, hora),
  CONSTRAINT fk_reserva_cliente FOREIGN KEY (id_cliente) REFERENCES cliente (id_cliente),
  CONSTRAINT fk_reserva_sala    FOREIGN KEY (id_sala)    REFERENCES sala (id_sala),
  CONSTRAINT ck_reserva_jugadores CHECK (num_jugadores > 0),
  CONSTRAINT ck_reserva_precio    CHECK (precio_total >= 0)
) ENGINE=InnoDB;

CREATE TABLE pista (
  id_pista         INT UNSIGNED      NOT NULL AUTO_INCREMENT,
  id_sala          INT UNSIGNED      NOT NULL,
  num_orden        TINYINT UNSIGNED  NOT NULL,
  texto            VARCHAR(255)      NOT NULL,
  penalizacion_seg SMALLINT UNSIGNED NOT NULL DEFAULT 120,
  PRIMARY KEY (id_pista),
  UNIQUE KEY uq_pista_sala_orden (id_sala, num_orden),
  CONSTRAINT fk_pista_sala FOREIGN KEY (id_sala) REFERENCES sala (id_sala)
) ENGINE=InnoDB;


CREATE TABLE habilitado (
  id_empleado     INT UNSIGNED NOT NULL,
  id_sala         INT UNSIGNED NOT NULL,
  fecha_formacion DATE         NOT NULL,
  PRIMARY KEY (id_empleado, id_sala),
  CONSTRAINT fk_habilitado_empleado FOREIGN KEY (id_empleado) REFERENCES empleado (id_empleado),
  CONSTRAINT fk_habilitado_sala     FOREIGN KEY (id_sala)     REFERENCES sala (id_sala)
) ENGINE=InnoDB;

CREATE TABLE partida (
  id_partida    INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_reserva    INT UNSIGNED NOT NULL,
  id_empleado   INT UNSIGNED NOT NULL,
  nombre_equipo VARCHAR(50)  NULL,
  hora_inicio   TIME         NOT NULL,
  hora_fin      TIME         NULL,
  escapado      BOOLEAN      NOT NULL DEFAULT FALSE,
  PRIMARY KEY (id_partida),
  UNIQUE KEY uq_partida_reserva (id_reserva),
  CONSTRAINT fk_partida_reserva  FOREIGN KEY (id_reserva)  REFERENCES reserva (id_reserva),
  CONSTRAINT fk_partida_empleado FOREIGN KEY (id_empleado) REFERENCES empleado (id_empleado),
  CONSTRAINT ck_partida_horas CHECK (hora_fin > hora_inicio)
) ENGINE=InnoDB;


CREATE TABLE participa (
  id_partida INT UNSIGNED     NOT NULL,
  id_jugador INT UNSIGNED     NOT NULL,
  es_capitan BOOLEAN          NOT NULL DEFAULT FALSE,
  valoracion TINYINT UNSIGNED NULL,
  PRIMARY KEY (id_partida, id_jugador),
  CONSTRAINT fk_participa_partida FOREIGN KEY (id_partida) REFERENCES partida (id_partida),
  CONSTRAINT fk_participa_jugador FOREIGN KEY (id_jugador) REFERENCES jugador (id_jugador),
  CONSTRAINT ck_participa_valoracion CHECK (valoracion BETWEEN 1 AND 5)
) ENGINE=InnoDB;

CREATE TABLE usa_pista (
  id_partida INT UNSIGNED     NOT NULL,
  id_pista   INT UNSIGNED     NOT NULL,
  minuto     TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (id_partida, id_pista),
  CONSTRAINT fk_usa_pista_partida FOREIGN KEY (id_partida) REFERENCES partida (id_partida),
  CONSTRAINT fk_usa_pista_pista   FOREIGN KEY (id_pista)   REFERENCES pista (id_pista)
) ENGINE=InnoDB;
