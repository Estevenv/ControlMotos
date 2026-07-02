1. Debe contener toda la creación (DDL), la inserción de datos (DML) y añadir:

CREATE DATABASE ControlMotos;

CREATE TABLE Clientes (
    IdCliente SERIAL PRIMARY KEY,
    NombreCompleto VARCHAR(100) NOT NULL,
    Documento VARCHAR(20) NOT NULL,
    FechaNacimiento DATE NOT NULL
);

CREATE TABLE TipoMoto (
    IdTipoMoto SERIAL PRIMARY KEY,
    NombreTipo VARCHAR(50) NOT NULL
);

CREATE TABLE TipoMantenimiento (
    IdTipoMantenimiento SERIAL PRIMARY KEY,
    NombreMantenimiento VARCHAR(50) NOT NULL
);

CREATE TABLE Mantenimientos (
    IdMantenimiento SERIAL PRIMARY KEY,
    IdCliente INT NOT NULL,
    IdTipoMoto INT NOT NULL,
    FechaMantenimiento DATE NOT NULL,
    LugarMantenimiento VARCHAR(100) NOT NULL,
    Observaciones VARCHAR(250),
    IdTipoMantenimiento INT NOT NULL,
    FOREIGN KEY (IdCliente) REFERENCES Clientes(IdCliente),
    FOREIGN KEY (IdTipoMoto) REFERENCES TipoMoto(IdTipoMoto),
    FOREIGN KEY (IdTipoMantenimiento) REFERENCES TipoMantenimiento(IdTipoMantenimiento)
);

INSERT INTO TipoMoto (NombreTipo)
VALUES
('Deportiva'),
('Scooter'),
('Naked'),
('Touring');

INSERT INTO TipoMantenimiento (NombreMantenimiento)
VALUES
('Preventivo'),
('Correctivo'),
('Cambio de Aceite'),
('Revisión General');

INSERT INTO Clientes (NombreCompleto, Documento, FechaNacimiento)
VALUES
('Juan Perez', '12345678', '1995-04-10'),
('Maria Gomez', '87654321', '1998-08-21'),
('Carlos Torres', '10203040', '1990-12-15');

INSERT INTO Mantenimientos
(IdCliente, IdTipoMoto, FechaMantenimiento, LugarMantenimiento, Observaciones, IdTipoMantenimiento)
VALUES
(1,1,'2026-06-15','MotoCenter','Cambio de aceite completo',3),
(2,2,'2026-06-20','Taller Medellin','Revisión preventiva',1),
(3,3,'2026-06-25','Motors Service','Ajuste de frenos',2);

2. Procedimiento Almacenado, parámetros de entrada

CREATE OR REPLACE FUNCTION sp_registrar_mantenimiento(
    p_IdCliente INT,
    p_IdTipoMoto INT,
    p_FechaMantenimiento DATE,
    p_LugarMantenimiento VARCHAR,
    p_Observaciones VARCHAR,
    p_IdTipoMantenimiento INT
)
RETURNS VOID AS $$
BEGIN
    INSERT INTO Mantenimientos
    (IdCliente, IdTipoMoto, FechaMantenimiento, LugarMantenimiento, Observaciones, IdTipoMantenimiento)
    VALUES
    (p_IdCliente, p_IdTipoMoto, p_FechaMantenimiento, p_LugarMantenimiento, p_Observaciones, p_IdTipoMantenimiento);
END;
$$ LANGUAGE plpgsql;

3. Procedimiento Almacenado, parámetros de salida x

CREATE OR REPLACE FUNCTION sp_reporte_mantenimientos(
    p_FechaInicio DATE,
    p_FechaFin DATE
)
RETURNS TABLE(
    NombreCompleto VARCHAR,
    Documento VARCHAR,
    TipoMoto VARCHAR,
    FechaMantenimiento DATE,
    LugarMantenimiento VARCHAR,
    NombreMantenimiento VARCHAR,
    Observaciones VARCHAR
) AS $$
BEGIN
    RETURN QUERY
    SELECT
        C.NombreCompleto,
        C.Documento,
        TM.NombreTipo,
        M.FechaMantenimiento,
        M.LugarMantenimiento,
        TPM.NombreMantenimiento,
        M.Observaciones
    FROM Mantenimientos M
        INNER JOIN Clientes C ON M.IdCliente = C.IdCliente
        INNER JOIN TipoMoto TM ON M.IdTipoMoto = TM.IdTipoMoto
        INNER JOIN TipoMantenimiento TPM ON M.IdTipoMantenimiento = TPM.IdTipoMantenimiento
    WHERE M.FechaMantenimiento BETWEEN p_FechaInicio AND p_FechaFin;
END;
$$ LANGUAGE plpgsql;



README.md	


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

