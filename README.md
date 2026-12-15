# Plataforma de exámenes | Programación II

## Descripción del proyecto

Este proyecto corresponde al examen final del curso de Programación II. Consiste en una aplicación web que permite administrar un banco de preguntas, gestionar usuarios y realizar exámenes con calificación automática.

El proyecto fue desarrollado de manera individual debido a inconvenientes en la organización del equipo de trabajo.

Durante su desarrollo, realicé modificaciones en la estructura original del sistema, la base de datos, la arquitectura, la seguridad y la interfaz gráfica, con el propósito de mejorar su funcionamiento y organización.

## Tecnologías utilizadas

- ASP.NET Web Forms.
- C#.
- .NET Framework 4.7.2.
- SQL Server Express.
- SQL Server Management Studio (SSMS).
- Visual Studio.
- HTML y CSS.
- Git y GitHub.

## Funcionalidades del sistema

### Administrador

- Inicio y cierre de sesión.
- Administración de roles.
- Administración de tipos.
- Administración de personas.
- Administración de usuarios.
- Administración de preguntas y opciones de respuesta.
- Consulta del historial general de exámenes.
- Validación de datos y control de acceso según el rol.

### Estudiante

- Inicio y cierre de sesión.
- Realización de exámenes.
- Navegación entre preguntas mediante los botones Anterior y Siguiente.
- Almacenamiento y recuperación de las respuestas seleccionadas.
- Modificación de respuestas durante el examen.
- Obtención de una calificación automática en escala de 0 a 100.
- Visualización de resultados.
- Consulta del historial personal de intentos.

## Credenciales de acceso

### Administrador

| Campo | Valor |
|---|---|
| Correo electrónico | admin@examen.cr |
| Contraseña | Admin2026* |


## Instalación y ejecución

1. Descargar o clonar el repositorio.
2. Contar con Visual Studio, .NET Framework 4.7.2, SQL Server Express y SQL Server Management Studio.
3. Abrir el archivo `BaseDatos/ExamenDB.sql` en SQL Server Management Studio.
4. Ejecutar el script para generar la base de datos, las tablas, los procedimientos almacenados y los datos iniciales.
5. Abrir la solución `ExamenBase.sln` en Visual Studio.
6. Verificar la cadena de conexión ubicada en el archivo `Web.config`.
7. Ejecutar el proyecto mediante IIS Express o presionando F5.
8. Iniciar sesión
