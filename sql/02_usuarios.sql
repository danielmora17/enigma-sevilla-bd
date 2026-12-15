
CREATE USER IF NOT EXISTS 'appenigma'@'%' IDENTIFIED BY 'trabajo_BD1';

GRANT SELECT, INSERT, UPDATE, DELETE ON enigma_sevilla.* TO 'appenigma'@'%';
