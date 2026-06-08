# 🏋️ ZonaFit

Aplicación desktop básica desarrollada como proyecto de práctica para aprender la integración de Spring Boot, Java Swing y MariaDB mediante Spring Data JPA.

## 📖 Descripción

ZonaFit es un laboratorio de aprendizaje enfocado en comprender cómo conectar una interfaz gráfica de escritorio desarrollada con Swing con una capa de persistencia basada en Spring Boot y JPA.

El sistema implementa un CRUD básico de clientes, permitiendo registrar, consultar, actualizar y eliminar información almacenada en una base de datos MariaDB.

## 🎯 Objetivos del Proyecto

- Comprender la arquitectura en capas.
- Practicar Inyección de Dependencias con Spring.
- Utilizar Spring Data JPA para persistencia.
- Conectar una aplicación Swing con servicios Spring Boot.
- Implementar operaciones CRUD básicas.
- Trabajar con MariaDB desde Java.

## 🛠 Tecnologías Utilizadas

- Java 21
- Spring Boot 3.2.x
- Spring Data JPA
- Hibernate
- MariaDB
- Lombok
- Swing
- FlatLaf
- Maven

## ⚙️ Configuración de Base de Datos

Crear la base de datos:

```sql
CREATE DATABASE zona_fit_db;
```

Configuración para trabajar esta base de datos:

```sql
USE zona_fit_db;
```

Crear la tabla:

```sql
CREATE TABLE clientes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(45) NOT NULL,
    apellido VARCHAR(50),
    membresia INT NOT NULL
);
```

## 🔧 application.properties

```properties
spring.datasource.url=jdbc:mariadb://localhost:3306/zona_fit_db
spring.datasource.username=root
spring.datasource.password=12345
spring.datasource.driver-class-name=org.mariadb.jdbc.Driver

spring.jpa.hibernate.ddl-auto=none
spring.jpa.show-sql=false

spring.main.web-application-type=none
spring.main.banner-mode=off
```

## 🚀 Ejecución

Compilar:

```bash
mvn clean install
```

Ejecutar:

```bash
mvn spring-boot:run
```

O ejecutar desde IntelliJ IDEA mediante la clase principal del proyecto.

## 📁 Estructura General

```text
src/main/java/gm/zona_fit
│
├── gui/
├── modelo/
├── repositorio/
├── servicio/
└── ZonaFitApplication.java
```

## 🏗 Arquitectura

```text
Swing (GUI)
      │
      ▼
Servicio
      │
      ▼
Repositorio JPA
      │
      ▼
MariaDB
```

## 📝 Nota

Este proyecto fue desarrollado con fines educativos para practicar conceptos fundamentales de Spring Boot, JPA, MariaDB y aplicaciones de escritorio con Swing.