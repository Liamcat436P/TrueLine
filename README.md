# TrueLine

Aplicación web Full-Stack desarrollada en Java para la gestión de servicios, usuarios y seguimiento de proyectos bajo la arquitectura **MVC (Modelo - Vista - Controlador)**.

## Características principales

* **Arquitectura MVC:** Separación entre vistas (`JSP`, `HTML`, `CSS`), controladores (`Servlets`) y acceso a datos (`JDBC` / `MySQL`).
* **Gestión de usuarios y roles:** Flujos diferenciados según el perfil en el sistema (administración, diseño y cliente) con control de sesión.
* **Operaciones CRUD:** Creación, consulta, edición y eliminación de registros conectados a MySQL, incluyendo vista de edición con codificación UTF-8.
* **Respaldo de base de datos:** Script SQL (`trueline_db.sql`) incluido en el repositorio para recrear la estructura y datos base.

## Credenciales de prueba

La base de datos incluye tres usuarios registrados con distintos roles para probar los permisos y vistas de la aplicación:

| Rol | Nombre | Correo Electrónico | Contraseña |
| :--- | :--- | :--- | :--- |
| **Administrador** | Juan Carlos Ramirez Salvador | `Juan@gmail.com` | `123` |
| **Diseñador** | Juana Lopez Gómez | `Juana@gmail.com` | `147` |
| **Cliente** | Stiven Valencia Cardona | `Stiven@gmail.com` | `369` |

## Tecnologías utilizadas

* **Backend:** Java, Servlets, JSP, JDBC
* **Frontend:** HTML5, CSS3, JavaScript
* **Base de datos:** MySQL (`trueline_db`)
* **Servidor de aplicaciones:** Apache Tomcat
* **Control de versiones:** Git y GitHub

## Ejecución en entorno local

1. **Clonar el repositorio:**
   ```bash
   git clone [https://github.com/Liamcat436P/TrueLine.git](https://github.com/Liamcat436P/TrueLine.git)
Importar la base de datos:

Inicia MySQL (en tu entorno local, configurado en el puerto 3307).

Crea la base de datos trueline_db e importa el archivo trueline_db.sql.

Configurar la conexión:

Revisa en la clase de conexión los parámetros de URL, USER y PASSWORD (1234 en el entorno local) y verifica que el conector mysql-connector-j-9.7.0.jar esté disponible en las librerías del proyecto.

Desplegar en Apache Tomcat:

Configura el proyecto en Apache Tomcat y accede desde el navegador a la ruta local correspondiente.

Oscar Julián Daza Rodríguez

GitHub: Liamcat436P