-- 1. Crear la base de datos
CREATE DATABASE clinica_veterinaria;

USE clinica_veterinaria;

-- 2. Crear Tablas
-- Tabla Dueño: No tiene llaves Foraneas.
CREATE TABLE Dueño (
    id_dueño SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    direccion varchar(200) NOT NULL,
    telefono varchar(20) NOT NULL
);

-- Tabla Profesional: No tiene llaves Foraneas
CREATE TABLE Profesional (
    id_profesional SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    especialidad VARCHAR(100) NOT NULL
);

-- Tabla Mascota: Depende del dueño
CREATE TABLE Mascota (
    id_mascota SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    id_dueño INT,
    FOREIGN KEY (id_dueño) REFERENCES Dueño(id_dueño)
);

-- Tabla Atencion: Depende de Mascota y Profesional
CREATE TABLE Atencion (
    id_atencion SERIAL PRIMARY KEY,
    fecha_atencion DATE NOT NULL,
    descripcion TEXT NOT NULL,
    id_mascota INT NOT NULL,
    id_profesional INT NOT NULL,
    FOREIGN KEY (id_mascota) REFERENCES Mascota(id_mascota),
    FOREIGN KEY (id_profesional) REFERENCES Profesional(id_profesional)
);

-- 3. Datos iniciales
-- Datos Dueños 
INSERT INTO Dueño (id_dueño, nombre, direccion, telefono) VALUES
(1, 'Juan Pérez', 'Calle Falsa 123', '555-1234'),
(2, 'Ana Gómez', 'Avenida Siempre Viva 456', '555-5678'),
(3, 'Carlos Ruiz', 'Calle 8 de Octubre 789', '555-8765');

-- Datos Profesionales
INSERT INTO Profesional (id_profesional, nombre, especialidad) VALUES
(1, 'Dr. Martínez', 'Veterinario'),
(2, 'Dr. Pérez', 'Especialista en dermatología'),
(3, 'Dr. López', 'Cardiologo Veterinario');

-- Datos Mascotas
INSERT INTO Mascota (id_mascota, nombre, tipo, fecha_nacimiento, id_dueño) VALUES
(1, 'Rex', 'Perro', '2020-05-01', 1),
(2, 'Luna', 'Gato', '2019-02-20', 2),
(3, 'Fido', 'Perro', '2021-03-15', 3);

-- Datos Atenciones
INSERT INTO Atencion (id_atencion, fecha_atencion, descripcion, id_mascota, id_profesional) VALUES
(1, '2025-03-01', 'Chequeo General', 1, 1),
(2, '2025-03-05', 'Tratamiento Dermatológico', 2, 2),
(3, '2025-03-07', 'Consulta de Cardiología', 3, 3);

-- Consultas de la evaluacion
-- Obtener todos los dueños y sus Mascotas
SELECT 
    d.id_dueño,
    nombre AS Dueño, 
    m.nombre AS Mascota, 
    m.tipo
FROM Dueño d
JOIN Mascota m ON d.id_dueño = m.id_dueño;

-- Obtener las atenciones realizadas con los detalles del profesional que lo atendio
SELECT 
    a.id_atencion, 
    a.fecha_atencion, 
    m.nombre AS Mascota, 
    p.nombre AS Profesional, 
    a.descripcion
FROM Atencion a
JOIN Mascota m ON a.id_mascota = m.id_mascota
JOIN Profesional p ON a.id_profesional = p.id_profesional;

-- Contar la cantidad de atenciones por profesional
SELECT
    p.nombre AS Profesional,
    COUNT(a.id_atencion) AS Cantidad_Atenciones
FROM Profesional p
LEFT JOIN Atencion a ON p.id_profesional = a.id_profesional
GROUP BY p.id_profesional, p.nombre;

-- Actualizar la dirección de Juan Pérez
UPDATE Dueño
SET direccion = 'Calle el salto cuantico 001'
WHERE nombre = 'Juan Pérez';

-- Eliminar la atencion con ID"2"
DELETE FROM Atencion
WHERE id_atencion = 2;

-- Antes de la transacción, Se incluye el comando setval para resincronizar los contadores ya que los datos que se insertaron al inicio son IDS manuales.
SELECT setval('mascota_id_mascota_seq', (SELECT MAX(id_mascota) FROM mascota));
SELECT setval('dueño_id_dueño_seq', (SELECT MAX(id_dueño) FROM dueño));
SELECT setval('atencion_id_atencion_seq', (SELECT MAX(id_atencion) FROM atencion));

-- Transacción para agregar una nueva mascota, atención y actualizar informacion Ocuparemos a Carlos
BEGIN;

-- 1. Insertamos la mascota dejando que el ID sea automático
INSERT INTO mascota (nombre, tipo, fecha_nacimiento, id_dueño)
VALUES ('Capitán', 'Perro', '2026-03-12', 3); 

-- 2. Insertamos la atención usando el nombre para buscar el ID generado
INSERT INTO atencion (fecha_atencion, descripcion, id_mascota, id_profesional)
VALUES (CURRENT_DATE, 'Implementacion de CHIP', 
       (SELECT id_mascota FROM mascota WHERE nombre = 'Capitán' ORDER BY id_mascota DESC LIMIT 1), 
       1);

-- 3. Actualizamos el dueño
UPDATE dueño 
SET telefono = '555-1245' 
WHERE id_dueño = 3;

COMMIT;

-- Verificamos Lo nuevo
SELECT 
    d.nombre AS dueño, 
    d.telefono AS telefono_actualizado,
    m.nombre AS mascota_nueva, 
    a.descripcion AS detalle_atencion,
    a.fecha_atencion
FROM dueño d
JOIN mascota m ON d.id_dueño = m.id_dueño
JOIN atencion a ON m.id_mascota = a.id_mascota
WHERE m.nombre = 'Capitán';
