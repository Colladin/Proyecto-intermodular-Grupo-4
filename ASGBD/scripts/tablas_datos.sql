DROP DATABASE IF EXISTS servibar;
CREATE DATABASE servibar CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE servibar;

CREATE TABLE departamento (
  id_departamento TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre          VARCHAR(50) NOT NULL,
  PRIMARY KEY (id_departamento),
  UNIQUE KEY uq_dep_nombre (nombre)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE empleado (
  id_empleado     INT UNSIGNED NOT NULL AUTO_INCREMENT,
  nombre          VARCHAR(40)  NOT NULL,
  apellidos       VARCHAR(80)  NOT NULL,
  dni_nie         CHAR(9)      NOT NULL,
  email           VARCHAR(100) NOT NULL,
  telefono        VARCHAR(15)  NOT NULL,
  puesto          VARCHAR(60)  NOT NULL,
  fecha_alta      DATE         NOT NULL,
  salario         DECIMAL(8,2) NOT NULL CHECK (salario > 0),
  iban_nomina     CHAR(24)     NOT NULL,
  id_departamento TINYINT UNSIGNED NOT NULL,
  usuario_bd      VARCHAR(32)  NULL,          
  PRIMARY KEY (id_empleado),
  UNIQUE KEY uq_emp_dni (dni_nie),
  UNIQUE KEY uq_emp_email (email),
  UNIQUE KEY uq_emp_usuario (usuario_bd),
  CONSTRAINT fk_emp_dep FOREIGN KEY (id_departamento) REFERENCES departamento(id_departamento)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE cliente (
  id_cliente           INT UNSIGNED NOT NULL AUTO_INCREMENT,
  razon_social         VARCHAR(100) NOT NULL,
  nif_cif              CHAR(9)      NOT NULL,
  email                VARCHAR(100) NOT NULL,
  telefono             VARCHAR(15)  NOT NULL,
  direccion            VARCHAR(150) NOT NULL,
  iban                 CHAR(24)     NULL,      
  forma_pago           ENUM('domiciliacion','transferencia','tarjeta') NOT NULL,
  fecha_alta           DATE         NOT NULL,
  id_empleado_comercial INT UNSIGNED NOT NULL,
  PRIMARY KEY (id_cliente),
  UNIQUE KEY uq_cli_nif (nif_cif),
  UNIQUE KEY uq_cli_email (email),
  CONSTRAINT fk_cli_emp FOREIGN KEY (id_empleado_comercial) REFERENCES empleado(id_empleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Tabla de nuestro negocio.
CREATE TABLE contrato (
  id_contrato INT UNSIGNED NOT NULL AUTO_INCREMENT,
  id_cliente  INT UNSIGNED NOT NULL,
  id_empleado INT UNSIGNED NOT NULL,
  servicio    VARCHAR(80)  NOT NULL,
  fecha       DATE         NOT NULL,
  importe     DECIMAL(10,2) NOT NULL CHECK (importe >= 0),
  estado      ENUM('borrador','activo','finalizado','cancelado') NOT NULL,
  PRIMARY KEY (id_contrato),
  CONSTRAINT fk_con_cli FOREIGN KEY (id_cliente)  REFERENCES cliente(id_cliente),
  CONSTRAINT fk_con_emp FOREIGN KEY (id_empleado) REFERENCES empleado(id_empleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO departamento (nombre) VALUES
 ('Dirección'),('Recursos Humanos'),('Comercial'),('Soporte Técnico');

INSERT INTO empleado (nombre,apellidos,dni_nie,email,telefono,puesto,fecha_alta,salario,iban_nomina,id_departamento,usuario_bd) VALUES
('Javier','Pérez Soto','10000001A','jperez@servibar.example','600100001','Director general','2024-01-10',4200.00,'ES6621000418450200051301',1,'jperez'),
('Laura','García Mora','10000002B','lgarcia@servibar.example','600100002','Responsable de RRHH','2024-02-01',2600.00,'ES6621000418450200051302',2,'lgarcia'),
('Pablo','Díaz Rey','10000003C','pdiaz@servibar.example','600100003','Administrativo de RRHH','2025-03-15',1900.00,'ES6621000418450200051303',2,NULL),
('Sara','Núñez Gil','10000004D','snunez@servibar.example','600100004','Responsable comercial','2024-03-01',2800.00,'ES6621000418450200051304',3,NULL),
('Mario','Ruiz Vega','10000005E','mruiz@servibar.example','600100005','Comercial','2025-01-13',2100.00,'ES6621000418450200051305',3,'mruiz'),
('Ana','Cano Lastra','10000006F','acano@servibar.example','600100006','Comercial','2025-06-02',2050.00,'ES6621000418450200051306',3,'acano'),
('Daniel','Molina Ortiz','10000007G','dmolina@servibar.example','600100007','Comercial','2025-09-01',2000.00,'ES6621000418450200051307',3,'dmolina'),
('Lucía','Herrera Pino','10000008H','lherrera@servibar.example','600100008','Técnica de soporte','2024-09-16',1950.00,'ES6621000418450200051308',4,NULL),
('Raúl','Ibáñez Cos','10000009J','ribanez@servibar.example','600100009','Técnico de soporte','2025-11-03',1900.00,'ES6621000418450200051309',4,NULL),
('Elena','Marín Sáez','10000010K','emarin@servibar.example','600100010','Técnica de soporte','2026-02-02',1850.00,'ES6621000418450200051310',4,NULL);

INSERT INTO cliente (razon_social,nif_cif,email,telefono,direccion,iban,forma_pago,fecha_alta,id_empleado_comercial) VALUES
('Bar El Muelle S.L.','B39000001','info@elmuelle.example','942000001','C/ Castelar 12, Santander','ES6630000001230000004101','domiciliacion','2025-02-10',4),
('Cervecería La Sardinera S.L.','B39000002','hola@lasardinera.example','942000002','Paseo de Pereda 8, Santander','ES6630000001230000004102','domiciliacion','2025-02-24',5),
('Taberna Casa Pepe C.B.','E39000003','casapepe@taberna.example','942000003','C/ Hernán Cortés 21, Santander',NULL,'transferencia','2025-03-05',6),
('Café Bahía S.L.','B39000004','contacto@cafebahia.example','942000004','C/ Cádiz 5, Santander','ES6630000001230000004104','domiciliacion','2025-03-18',7),
('Pub Puerto Chico S.L.','B39000005','pub@puertochico.example','942000005','C/ Castelar 30, Santander',NULL,'tarjeta','2025-04-02',4),
('Restaurante Las Dunas S.L.','B39000006','reservas@lasdunas.example','942000006','Avda. Reina Victoria 14, Santander','ES6630000001230000004106','domiciliacion','2025-04-22',5),
('Bar Sardinero S.L.','B39000007','bar@sardinero.example','942000007','Plaza de Italia 3, Santander',NULL,'transferencia','2025-05-09',6),
('Cafetería El Faro S.L.','B39000008','info@elfaro.example','942000008','C/ Menéndez Pelayo 40, Santander','ES6630000001230000004108','domiciliacion','2025-06-01',7),
('Mesón La Plaza S.L.','B39000009','meson@laplaza.example','942000009','Plaza Porticada 2, Santander','ES6630000001230000004109','domiciliacion','2025-06-17',4),
('Coctelería Mar Azul S.L.','B39000010','hola@marazul.example','942000010','Paseo Marítimo 18, Santander',NULL,'tarjeta','2025-07-03',5),
('Bar Peñacastillo S.L.','B39000011','info@penacastillo.example','942000011','C/ Peñacastillo 7, Santander','ES6630000001230000004111','domiciliacion','2025-09-12',6),
('Chiringuito La Magdalena S.L.','B39000012','chiri@lamagdalena.example','942000012','Península de la Magdalena s/n, Santander',NULL,'transferencia','2025-10-01',7),
('Taberna del Norte S.L.','B39000013','norte@taberna.example','942000013','C/ Daoiz y Velarde 11, Santander','ES6630000001230000004113','domiciliacion','2026-01-14',4),
('Bar Cañadío S.L.','B39000014','info@canadio.example','942000014','C/ Cañadío 6, Santander','ES6630000001230000004114','domiciliacion','2026-02-20',5),
('Café Gamazo S.L.','B39000015','hola@cafegamazo.example','942000015','C/ Gamazo 9, Santander',NULL,'tarjeta','2026-03-11',6);

INSERT INTO contrato (id_cliente,id_empleado,servicio,fecha,importe,estado) VALUES
(1,4,'Gestión de comandas y TPV','2025-02-15',1800.00,'activo'),
(2,5,'Instalación de red WiFi','2025-03-01',950.00,'finalizado'),
(3,6,'Copias de seguridad','2025-03-20',600.00,'activo'),
(4,7,'Soporte técnico 24/7','2025-04-01',2400.00,'activo'),
(5,4,'Gestión de comandas y TPV','2025-04-10',1800.00,'activo'),
(6,5,'Soporte técnico 24/7','2025-05-02',2400.00,'activo'),
(7,6,'Instalación de red WiFi','2025-05-20',950.00,'finalizado'),
(8,7,'Copias de seguridad','2025-06-10',600.00,'activo'),
(9,4,'Gestión de comandas y TPV','2025-07-01',1800.00,'activo'),
(10,5,'Instalación de red WiFi','2025-07-15',950.00,'cancelado'),
(11,6,'Soporte técnico 24/7','2025-09-20',2400.00,'activo'),
(12,7,'Copias de seguridad','2025-10-10',600.00,'activo'),
(13,4,'Gestión de comandas y TPV','2026-01-20',1800.00,'activo'),
(14,5,'Soporte técnico 24/7','2026-03-01',2400.00,'activo'),
(15,6,'Instalación de red WiFi','2026-03-25',950.00,'borrador'),
(1,4,'Copias de seguridad','2025-08-05',600.00,'activo'),
(2,5,'Soporte técnico 24/7','2025-09-01',2400.00,'activo'),
(3,6,'Gestión de comandas y TPV','2025-11-12',1800.00,'finalizado'),
(5,4,'Copias de seguridad','2026-02-14',600.00,'activo'),
(6,5,'Copias de seguridad','2026-04-02',600.00,'activo');