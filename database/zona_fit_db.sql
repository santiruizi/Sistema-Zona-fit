-- =====================================================
-- Script de Base de Datos para ZonaFit
-- Sistema de Gestión de Clientes de Gimnasio
-- =====================================================

-- Eliminar la base de datos si existe (opcional - comentar en producción)
-- DROP DATABASE IF EXISTS zona_fit_db;

-- Crear la base de datos zona_fit_db
CREATE DATABASE IF NOT EXISTS zona_fit_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

-- Mostrar mensaje de confirmación
SELECT 'Base de datos zona_fit_db creada exitosamente' AS mensaje;

-- Seleccionar la base de datos para usarla
USE zona_fit_db;

-- =====================================================
-- Crear la tabla clientes
-- =====================================================
-- Descripción: Almacena la información de los clientes del gimnasio
-- =====================================================

CREATE TABLE IF NOT EXISTS clientes (
    -- Campo id: Identificador único del cliente
    -- Tipo: INT entero
    -- AUTO_INCREMENT: Se incrementa automáticamente
    -- PRIMARY KEY: Es la llave primaria de la tabla
    id INT AUTO_INCREMENT PRIMARY KEY,
    
    -- Campo nombre: Nombre del cliente
    -- Tipo: VARCHAR(45) cadena de hasta 45 caracteres
    -- NOT NULL: Es obligatorio, no puede ser nulo
    nombre VARCHAR(45) NOT NULL,
    
    -- Campo apellido: Apellido del cliente
    -- Tipo: VARCHAR(50) cadena de hasta 50 caracteres
    -- Puede ser nulo (opcional)
    apellido VARCHAR(50),
    
    -- Campo membresia: Tipo de membresía del cliente
    -- Tipo: INT entero
    -- NOT NULL: Es obligatorio, no puede ser nulo
    membresia INT NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Mostrar mensaje de confirmación
SELECT 'Tabla clientes creada exitosamente' AS mensaje;

-- =====================================================
-- Datos de ejemplo (opcional)
-- =====================================================
-- Insertar algunos clientes de prueba para verificar la aplicación
-- Comentar estas líneas si no deseas datos de prueba

INSERT INTO clientes (nombre, apellido, membresia) VALUES
('Juan', 'Pérez', 1),
('María', 'García', 2),
('Carlos', 'López', 1),
('Ana', 'Martínez', 3),
('Pedro', 'Sánchez', 2);

-- Mostrar mensaje de confirmación
SELECT 'Datos de ejemplo insertados exitosamente' AS mensaje;

-- =====================================================
-- Verificar la estructura de la tabla
-- =====================================================
DESCRIBE clientes;

-- =====================================================
-- Verificar los datos insertados
-- =====================================================
SELECT * FROM clientes;

-- =====================================================
-- Notas de configuración
-- =====================================================
-- 1. Este script debe ejecutarse en MariaDB o MySQL 5.7+
-- 2. La aplicación Spring Boot está configurada para usar esta base de datos
-- 3. El archivo application.properties debe tener las credenciales correctas
-- 4. La configuración ddl-auto=none evita que Hibernate modifique el esquema
-- 5. El charset utf8mb4 permite caracteres especiales y emojis
-- =====================================================
