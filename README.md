# Sistema de Control de Mantenimiento de Motocicletas

## Descripción del Proyecto

Esta base de datos permite almacenar la información de los propietarios de motocicletas y registrar los mantenimientos realizados.

El sistema está diseñado para llevar un historial básico de mantenimientos y facilitar futuras consultas y reportes.

---

## Descripción Técnica

- Motor de Base de Datos: postgre
- Cantidad de tablas: 4

Tablas:

1. Clientes
2. TipoMoto
3. TipoMantenimiento
4. Mantenimientos

---

## Diccionario de Datos

### Clientes

| Campo | Tipo |
|---------|---------|
| IdCliente | INT |
| NombreCompleto | VARCHAR(100) |
| Documento | VARCHAR(20) |
| FechaNacimiento | DATE |

### TipoMoto

| Campo | Tipo |
|---------|---------|
| IdTipoMoto | INT |
| NombreTipo | VARCHAR(50) |

### TipoMantenimiento

| Campo | Tipo |
|---------|---------|
| IdTipoMantenimiento | INT |
| NombreMantenimiento | VARCHAR(50) |

### Mantenimientos

| Campo | Tipo |
|---------|---------|
| IdMantenimiento | INT |
| IdCliente | INT |
| IdTipoMoto | INT |
| FechaMantenimiento | DATE |
| LugarMantenimiento | VARCHAR(100) |
| Observaciones | VARCHAR(250) |
| IdTipoMantenimiento | INT |

---
