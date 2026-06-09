-- ============================================================
--  Política Colombiana — Base de datos MySQL
--  Ejecutar en phpMyAdmin o mysql -u root -p < database.sql
-- ============================================================

CREATE DATABASE IF NOT EXISTS politica_col CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE politica_col;

-- -----------------------------------------------------------
-- PARTIDOS
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS partidos (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    sigla       VARCHAR(10)  NOT NULL,
    nombre      VARCHAR(100) NOT NULL,
    posicion    VARCHAR(50)  NOT NULL,
    ideologia   VARCHAR(255) NOT NULL,
    lider       VARCHAR(100) NOT NULL,
    fundacion   INT,
    descripcion TEXT         NOT NULL,
    color_hex   VARCHAR(7)   NOT NULL,
    color_bg    VARCHAR(7)   NOT NULL,
    color_text  VARCHAR(7)   NOT NULL,
    activo      TINYINT(1)   DEFAULT 1,
    created_at  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------------------
-- CURULES (Senado y Cámara por partido)
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS curules (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    partido_id  INT         NOT NULL,
    camara      ENUM('senado','camara') NOT NULL,
    cantidad    INT         NOT NULL DEFAULT 0,
    periodo     VARCHAR(20) NOT NULL DEFAULT '2022-2026',
    FOREIGN KEY (partido_id) REFERENCES partidos(id) ON DELETE CASCADE
);

-- -----------------------------------------------------------
-- APROBACION PRESIDENCIAL (serie temporal)
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS aprobacion (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    periodo       VARCHAR(20)    NOT NULL,
    fecha_ref     DATE           NOT NULL,
    aprobacion    DECIMAL(5,2)   NOT NULL,
    desaprobacion DECIMAL(5,2)   NOT NULL,
    fuente        VARCHAR(100)   DEFAULT 'Estimado'
);

-- -----------------------------------------------------------
-- APROBACION POR TEMA
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS aprobacion_temas (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    tema       VARCHAR(80)  NOT NULL,
    porcentaje DECIMAL(5,2) NOT NULL,
    sentido    ENUM('positivo','negativo','neutral') DEFAULT 'neutral',
    anio       INT          NOT NULL DEFAULT 2025
);

-- -----------------------------------------------------------
-- PRESIDENTES
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS presidentes (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(100) NOT NULL,
    iniciales   VARCHAR(4)   NOT NULL,
    partido     VARCHAR(100) NOT NULL,
    posicion    VARCHAR(50)  NOT NULL,
    anio_inicio INT          NOT NULL,
    anio_fin    INT          NOT NULL,
    color_bg    VARCHAR(7)   NOT NULL,
    color_text  VARCHAR(7)   NOT NULL,
    descripcion TEXT
);

-- -----------------------------------------------------------
-- HITOS HISTORICOS
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS hitos (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    anio        INT          NOT NULL,
    titulo      VARCHAR(150) NOT NULL,
    descripcion TEXT         NOT NULL,
    categoria   VARCHAR(50)  DEFAULT 'general',
    orden       INT          DEFAULT 0
);

-- -----------------------------------------------------------
-- RAMAS DEL ESTADO
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS ramas (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(80)  NOT NULL,
    icono       VARCHAR(50)  NOT NULL,
    color       VARCHAR(20)  NOT NULL,
    descripcion TEXT         NOT NULL
);

-- -----------------------------------------------------------
-- ENTES DE CONTROL
-- -----------------------------------------------------------
CREATE TABLE IF NOT EXISTS entes_control (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    nombre      VARCHAR(100) NOT NULL,
    icono       VARCHAR(50)  NOT NULL,
    descripcion TEXT         NOT NULL,
    orden       INT          DEFAULT 0
);

-- ===========================================================
-- DATOS INICIALES
-- ===========================================================

INSERT INTO partidos (sigla,nombre,posicion,ideologia,lider,fundacion,descripcion,color_hex,color_bg,color_text) VALUES
('PH',  'Pacto Histórico',      'Izquierda',     'Socialismo democrático, ecologismo, feminismo',                    'Gustavo Petro',      2021, 'Coalición de izquierda que llevó a Petro a la presidencia en 2022. Agrupa movimientos como Colombia Humana, Unión Patriótica, Comunes (ex-FARC) y otros sectores progresistas. Es la fuerza de gobierno.', '#d4874a','#3a2010','#d4874a'),
('CD',  'Centro Democrático',   'Derecha',        'Uribismo, seguridad democrática, conservadurismo social',          'Álvaro Uribe Vélez', 2013, 'Fundado por el expresidente Uribe tras separarse del Partido de la U. Es la principal fuerza de oposición al gobierno Petro, con base electoral en zonas urbanas y de clase media-alta.',               '#4a8fd4','#0a1a2e','#4a8fd4'),
('PC',  'Partido Conservador',  'Centro-derecha', 'Conservadurismo, democracia cristiana, regionalismo',              'David Barguil',      1849, 'Uno de los dos partidos históricos de Colombia fundado en 1849. Tiene fuerte base electoral en regiones rurales y electorado tradicional y religioso. Actualmente en la oposición.',              '#4aad7a','#0f2410','#4aad7a'),
('PL',  'Partido Liberal',      'Centro',         'Liberalismo social, progresismo moderado, pragmatismo',            'César Gaviria',      1848, 'El partido más antiguo de Colombia, fundado en 1848. Históricamente alternó el poder con los conservadores. Hoy apoya parcialmente al gobierno Petro desde el legislativo.',                   '#d45a5a','#2a0f0f','#d45a5a'),
('CR',  'Cambio Radical',       'Centro-derecha', 'Liberalismo económico, tecnocracia, pragmatismo político',         'Germán Vargas Lleras',2004,'Partido de centro-derecha fundado por el exvicepresidente Vargas Lleras. Tiene fuerte presencia regional en la Costa Atlántica y zonas urbanas. Actualmente en la oposición.',             '#c9a84c','#2a200a','#c9a84c'),
('LaU', 'Partido de la U',      'Centro',         'Social-liberalismo, tercera vía, pragmatismo',                    'Dilian Francisca Toro',2005,'Creado en 2005 para apoyar la reelección de Uribe. Con los años se consolidó como partido de centro. Hoy apoya parcialmente al gobierno Petro en el Congreso.',                            '#8f6ad4','#1a1030','#8f6ad4'),
('PV',  'Partido Verde',        'Centro',         'Ecologismo, progresismo, reformismo institucional',               'Antonio Navarro Wolf',2009,'Partido de centro progresista fundado en 2009. Se enfoca en sostenibilidad ambiental, lucha anticorrupción y modernización del sistema político colombiano.',                                '#7ac44a','#152210','#7ac44a'),
('OT',  'Otros partidos',       'Varios',         'Diversa según el movimiento',                                     'Varios representantes',NULL,'Incluye MIRA, Colombia Justa Libres, Comunes (FARC), ASI, y otros movimientos regionales y minorías étnicas con representación en el Congreso colombiano.',                              '#5a5f74','#1a1c22','#9ea3b8');

INSERT INTO curules (partido_id,camara,cantidad,periodo) VALUES
(1,'senado',20,'2022-2026'),(1,'camara',27,'2022-2026'),
(2,'senado',13,'2022-2026'),(2,'camara',16,'2022-2026'),
(3,'senado',15,'2022-2026'),(3,'camara',25,'2022-2026'),
(4,'senado',14,'2022-2026'),(4,'camara',32,'2022-2026'),
(5,'senado',11,'2022-2026'),(5,'camara',16,'2022-2026'),
(6,'senado',10,'2022-2026'),(6,'camara',15,'2022-2026'),
(7,'senado', 8,'2022-2026'),(7,'camara', 9,'2022-2026'),
(8,'senado',17,'2022-2026'),(8,'camara',47,'2022-2026');

INSERT INTO aprobacion (periodo,fecha_ref,aprobacion,desaprobacion,fuente) VALUES
('Ago 2022','2022-08-01',58.0,30.0,'Invamer'),
('Dic 2022','2022-12-01',52.0,36.0,'Invamer'),
('Abr 2023','2023-04-01',48.0,42.0,'Centro Nacional de Consultoría'),
('Ago 2023','2023-08-01',44.0,47.0,'Invamer'),
('Dic 2023','2023-12-01',42.0,50.0,'Gallup Colombia'),
('Abr 2024','2024-04-01',40.0,53.0,'Invamer'),
('Ago 2024','2024-08-01',39.0,55.0,'Centro Nacional de Consultoría'),
('Dic 2024','2024-12-01',37.0,57.0,'Gallup Colombia'),
('Abr 2025','2025-04-01',38.0,55.0,'Estimado');

INSERT INTO aprobacion_temas (tema,porcentaje,sentido,anio) VALUES
('Medio ambiente', 52.0,'positivo',2025),
('Educación',      47.0,'positivo',2025),
('Paz total',      45.0,'positivo',2025),
('Reforma salud',  32.0,'negativo',2025),
('Economía',       28.0,'negativo',2025),
('Seguridad',      25.0,'negativo',2025);

INSERT INTO presidentes (nombre,iniciales,partido,posicion,anio_inicio,anio_fin,color_bg,color_text,descripcion) VALUES
('Gustavo Petro',         'GP','Pacto Histórico',    'Izquierda',     2022,2026,'#3a1f0a','#d4874a','Primer presidente de izquierda en la historia de Colombia. Exguerillero del M-19 y exalcalde de Bogotá.'),
('Iván Duque Márquez',    'ID','Centro Democrático', 'Derecha',       2018,2022,'#0a1a2e','#4a8fd4','Presidente más joven del siglo XXI en Colombia. Impulsó la política de seguridad y enfrentó la pandemia de COVID-19.'),
('Juan Manuel Santos',    'JS','Partido de la U',    'Centro',        2010,2018,'#0f2410','#4aad7a','Premio Nobel de Paz 2016 por el acuerdo de paz con las FARC-EP firmado en La Habana.'),
('Álvaro Uribe Vélez',    'AU','Colombia Primero',   'Derecha',       2002,2010,'#2a1a3a','#8f6ad4','Dos períodos presidenciales. Impulsó la Política de Seguridad Democrática y la desmovilización de paramilitares.'),
('Andrés Pastrana Arango','AP','P. Conservador',     'Centro-derecha',1998,2002,'#1a2010','#8ab44a','Intentó un proceso de paz fallido con las FARC conocido como el Caguán. Período marcado por la crisis económica.'),
('Ernesto Samper Pizano', 'ES','Partido Liberal',    'Centro-izquierda',1994,1998,'#2a1020','#d45a8a','Su gobierno estuvo marcado por el escándalo del Proceso 8000 por supuesta financiación del narcotráfico.');

INSERT INTO hitos (anio,titulo,descripcion,categoria,orden) VALUES
(1886,'Constitución de 1886',  'Rigió Colombia por más de 100 años. Centralismo y fuerte presencia de la Iglesia Católica en el Estado.','constitucional',1),
(1948,'El Bogotazo',           'Asesinato de Jorge Eliécer Gaitán. Desencadena La Violencia bipartidista Liberal-Conservadora.','conflicto',2),
(1958,'Frente Nacional',       'Acuerdo para alternar la presidencia entre liberales y conservadores durante 16 años (1958-1974).','politico',3),
(1991,'Nueva Constitución',    'Estado Social de Derecho, pluripartidismo, derechos fundamentales y mecanismos de participación ciudadana.','constitucional',4),
(2016,'Acuerdo de Paz FARC',   'Firma histórica en La Habana. Las FARC-EP se desarman y se convierten en partido político (Comunes).','paz',5),
(2022,'Primer presidente izquierda','Gustavo Petro gana la presidencia. Francia Márquez es la primera vicepresidenta afrocolombiana del país.','elecciones',6);

INSERT INTO ramas (nombre,icono,color,descripcion) VALUES
('Rama Legislativa', 'ti-building',      'var(--blue)', 'Congreso bicameral: Senado (108 escaños) y Cámara de Representantes (187). Crea, reforma y deroga leyes.'),
('Rama Ejecutiva',   'ti-crown',         'var(--gold)', 'Presidente Gustavo Petro y vicepresidenta Francia Márquez. Dirige la política del gobierno y ejecuta las leyes.'),
('Rama Judicial',    'ti-scale',         'var(--green)','Corte Suprema, Corte Constitucional, Consejo de Estado y Consejo Superior de la Judicatura.');

INSERT INTO entes_control (nombre,icono,descripcion,orden) VALUES
('Procuraduría General', 'ti-gavel',          'Disciplina a los servidores públicos y defiende el interés colectivo y los derechos fundamentales.',1),
('Contraloría General',  'ti-calculator',     'Vigila el uso correcto de los recursos y el patrimonio público de la nación.',2),
('Fiscalía General',     'ti-search',         'Investiga y acusa ante los jueces a quienes infringen la ley penal colombiana.',3),
('Defensoría del Pueblo','ti-heart-handshake','Promueve, ejerce y divulga los derechos humanos de todos los ciudadanos.',4);
