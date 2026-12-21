
USE servibar;

-- Se borran los usuarios que existan para poder volver a ejecutar el script.
DROP USER IF EXISTS 'jperez'@'10.0.3.71','lgarcia'@'10.0.3.71','mruiz'@'10.0.3.71',
                    'acano'@'10.0.3.71','dmolina'@'10.0.3.71';
DROP ROLE IF EXISTS 'rol_rrhh','rol_comercial','rol_direccion';

-- Se crean los roles.
CREATE ROLE 'rol_rrhh','rol_comercial','rol_direccion';

-- Se asignan los permisos de la matriz de permisos sobre las vistas.
GRANT SELECT, INSERT, UPDATE ON servibar.v_comercial_clientes     TO 'rol_comercial';
GRANT SELECT                 ON servibar.v_comercial_empleados    TO 'rol_comercial';

GRANT SELECT                 ON servibar.v_rrhh_empleados         TO 'rol_rrhh';
GRANT SELECT, INSERT, UPDATE ON servibar.v_rrhh_gestion_empleados TO 'rol_rrhh';

GRANT SELECT ON servibar.v_direccion_departamentos   TO 'rol_direccion';
GRANT SELECT ON servibar.v_direccion_importe_cliente TO 'rol_direccion';
GRANT SELECT ON servibar.v_direccion_importe_mes     TO 'rol_direccion';

-- Se crean usuarios con nombre de personas. El host es la máquina de administración.
CREATE USER 'jperez'@'10.0.3.71'  IDENTIFIED BY RANDOM PASSWORD PASSWORD EXPIRE;  -- Pertenece a Dirección
CREATE USER 'lgarcia'@'10.0.3.71' IDENTIFIED BY RANDOM PASSWORD PASSWORD EXPIRE;  -- Pertenece a RRHH
CREATE USER 'mruiz'@'10.0.3.71'   IDENTIFIED BY RANDOM PASSWORD PASSWORD EXPIRE;  -- Pertenece a Comercial
CREATE USER 'acano'@'10.0.3.71'   IDENTIFIED BY RANDOM PASSWORD PASSWORD EXPIRE;  -- Pertenece a Comercial, pero se hará un cambio de puesto a RRHH.
CREATE USER 'dmolina'@'10.0.3.71' IDENTIFIED BY RANDOM PASSWORD PASSWORD EXPIRE;  -- Pertenece a Comercial, pero se le aplicará una baja.

-- Se asignan y activan los roles por defecto.
GRANT 'rol_direccion' TO 'jperez'@'10.0.3.71';
GRANT 'rol_rrhh'      TO 'lgarcia'@'10.0.3.71';
GRANT 'rol_comercial' TO 'mruiz'@'10.0.3.71','acano'@'10.0.3.71','dmolina'@'10.0.3.71';

SET DEFAULT ROLE 'rol_direccion' TO 'jperez'@'10.0.3.71';
SET DEFAULT ROLE 'rol_rrhh'      TO 'lgarcia'@'10.0.3.71';
SET DEFAULT ROLE 'rol_comercial' TO 'mruiz'@'10.0.3.71','acano'@'10.0.3.71','dmolina'@'10.0.3.71';
