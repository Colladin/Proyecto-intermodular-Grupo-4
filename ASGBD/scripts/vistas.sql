USE servibar;

-- Oculta las columnas del IBAN a los clientes a los comerciales.
CREATE OR REPLACE DEFINER = CURRENT_USER SQL SECURITY DEFINER VIEW v_comercial_clientes AS
SELECT id_cliente, razon_social, nif_cif, email, telefono, direccion,
       forma_pago, fecha_alta, id_empleado_comercial
FROM cliente;

-- Los comerciales solo pueden ver el nombre, el email y el teléfono de los empleados.
CREATE OR REPLACE DEFINER = CURRENT_USER SQL SECURITY DEFINER VIEW v_comercial_empleados AS
SELECT id_empleado, CONCAT(nombre,' ',apellidos) AS nombre_completo, email, telefono
FROM empleado;


-- Combina tablas con un JOIN para que recursos humanos pueda ver los datos de los empleados, su departamento y la antigüedad, en años.
CREATE OR REPLACE DEFINER = CURRENT_USER SQL SECURITY DEFINER VIEW v_rrhh_empleados AS
SELECT e.id_empleado, e.nombre, e.apellidos, d.nombre AS departamento,
       e.puesto, e.salario, TIMESTAMPDIFF(YEAR, e.fecha_alta, CURDATE()) AS antiguedad_anios
FROM empleado e
JOIN departamento d ON d.id_departamento = e.id_departamento;

CREATE OR REPLACE DEFINER = CURRENT_USER SQL SECURITY DEFINER VIEW v_rrhh_gestion_empleados AS
SELECT id_empleado, nombre, apellidos, dni_nie, email, telefono, puesto,
       fecha_alta, salario, iban_nomina, id_departamento
FROM empleado;

-- Dirección solo puede ver el número de empleados y el salario medio por cada departamento.
CREATE OR REPLACE DEFINER = CURRENT_USER SQL SECURITY DEFINER VIEW v_direccion_departamentos AS
SELECT d.nombre AS departamento, COUNT(e.id_empleado) AS num_empleados,
       ROUND(AVG(e.salario),2) AS salario_medio
FROM departamento d
LEFT JOIN empleado e ON e.id_departamento = d.id_departamento
GROUP BY d.id_departamento, d.nombre;

-- Dirección puede ver el importe total por cada cliente.
CREATE OR REPLACE DEFINER = CURRENT_USER SQL SECURITY DEFINER VIEW v_direccion_importe_cliente AS
SELECT c.id_cliente, c.razon_social, COUNT(k.id_contrato) AS num_contratos,
       SUM(k.importe) AS importe_total
FROM cliente c
JOIN contrato k ON k.id_cliente = c.id_cliente
WHERE k.estado <> 'cancelado'
GROUP BY c.id_cliente, c.razon_social;

-- Dirección puede ver el importe total de cada mes.
CREATE OR REPLACE DEFINER = CURRENT_USER SQL SECURITY DEFINER VIEW v_direccion_importe_mes AS
SELECT DATE_FORMAT(fecha,'%Y-%m') AS mes, COUNT(*) AS num_contratos, SUM(importe) AS importe_total
FROM contrato
WHERE estado <> 'cancelado'
GROUP BY DATE_FORMAT(fecha,'%Y-%m');

-- Vista de nivel avanzado: Cada comercial puede ver únicamente sus clientes.
CREATE OR REPLACE DEFINER = CURRENT_USER SQL SECURITY DEFINER VIEW v_comercial_mis_clientes AS
SELECT c.id_cliente, c.razon_social, c.nif_cif, c.email, c.telefono, c.direccion, c.forma_pago
FROM cliente c
WHERE c.id_empleado_comercial = (
  SELECT e.id_empleado FROM empleado e
  WHERE e.usuario_bd = SUBSTRING_INDEX(USER(), '@', 1));