# 🗄️ ASGBD · Administración de Sistemas Gestores de Bases de Datos

Base de datos `servibar` de la empresa, en **MySQL 8 sobre AWS RDS**.

**Autores:** Grupo 4 · Diego Collado ([@Colladin](https://github.com/Colladin)) · Bosco Perez · Nerea Jimenes · Hector Moran

---

## 🧭 Índice

| Orden | Script | Contenido |
|:---:|:---:|:---|
| 1 | 🧱 [tablas_datos.sql](scripts/tablas_datos.sql) | Base de datos, tablas y datos ficticios |
| 2 | 👁️ [vistas.sql](scripts/vistas.sql) | Vistas para cada perfil |
| 3 | 👥 [usuarios_roles.sql](scripts/usuarios_roles.sql) | Roles, usuarios y permisos |

> ⚠️ `tablas_datos.sql` borra la base de datos `servibar` si ya existe.

## 📂 Estructura

```
ASGBD/
├── scripts/
│   ├── tablas_datos.sql
│   ├── vistas.sql
│   └── usuarios_roles.sql
└── readme.md
```

## 🧱 Modelo de datos

| Tabla | Descripción | Registros |
|:---:|:---|:---:|
| `departamento` | Departamentos | 4 |
| `empleado` | Plantilla y usuario de BD | 10 |
| `cliente` | Clientes y su comercial | 15 |
| `contrato` | Servicios, importe y estado | 20 |

## 👁️ Vistas

| Vista | Qué muestra |
|:---|:---|
| `v_comercial_clientes` | Clientes sin el IBAN |
| `v_comercial_mis_clientes` | Clientes del comercial conectado |
| `v_comercial_empleados` | Nombre, email y teléfono de empleados |
| `v_rrhh_empleados` | Departamento, puesto, salario y antigüedad |
| `v_direccion_departamentos` | Empleados y salario medio por departamento |
| `v_direccion_importe_cliente` | Importe total por cliente |
| `v_direccion_importe_mes` | Importe total por mes |

## 👥 Roles y usuarios

| Rol | Usuarios |
|:---:|:---:|
| `rol_direccion` | jperez |
| `rol_rrhh` | lgarcia |
| `rol_comercial` | mruiz, acano, dmolina |

Se conectan solo desde `10.0.3.71`, con contraseña aleatoria que deben cambiar en el primer acceso.

## 📚 ¿Qué es ASGBD?

Asignatura en la que se trabaja:

- Instalación y configuración de gestores de bases de datos.
- Usuarios, roles y permisos.
- Automatización de tareas.
- Optimización y monitorización.
