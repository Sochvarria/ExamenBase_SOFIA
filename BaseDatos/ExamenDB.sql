/* Plataforma de exámenes - SQL Server
   Script de reconstrucción. ADVERTENCIA: elimina ExamenBaseDB si ya existe. */
USE master;
GO
IF DB_ID('ExamenBaseDB') IS NOT NULL
BEGIN
    ALTER DATABASE ExamenBaseDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ExamenBaseDB;
END
GO
CREATE DATABASE ExamenBaseDB;
GO
USE ExamenBaseDB;
GO

CREATE TABLE Roles (RolId INT IDENTITY PRIMARY KEY, Nombre NVARCHAR(40) NOT NULL UNIQUE);
CREATE TABLE Tipo (TipoId INT IDENTITY PRIMARY KEY, Nombre NVARCHAR(40) NOT NULL UNIQUE);
CREATE TABLE Persona (
 PersonaId INT IDENTITY PRIMARY KEY, TipoId INT NOT NULL REFERENCES Tipo(TipoId),
 Identificacion NVARCHAR(25) NOT NULL UNIQUE, Nombre NVARCHAR(50) NOT NULL, Apellidos NVARCHAR(70) NOT NULL);
CREATE TABLE Usuario (
 UsuarioId INT IDENTITY PRIMARY KEY, PersonaId INT NOT NULL REFERENCES Persona(PersonaId),
 RolId INT NOT NULL REFERENCES Roles(RolId), Correo NVARCHAR(100) NOT NULL UNIQUE,
 Hash VARBINARY(32) NOT NULL, Sal VARBINARY(16) NOT NULL, Activo BIT NOT NULL DEFAULT 1);
CREATE TABLE Pregunta (PreguntaId INT IDENTITY PRIMARY KEY, Enunciado NVARCHAR(400) NOT NULL, Activa BIT NOT NULL DEFAULT 1);
CREATE TABLE Respuesta (
 RespuestaId INT IDENTITY PRIMARY KEY, PreguntaId INT NOT NULL REFERENCES Pregunta(PreguntaId),
 Texto NVARCHAR(250) NOT NULL, EsCorrecta BIT NOT NULL DEFAULT 0,
 CONSTRAINT UQ_Respuesta_Pregunta_Texto UNIQUE(PreguntaId, Texto));
CREATE UNIQUE INDEX UX_Respuesta_UnaCorrecta ON Respuesta(PreguntaId) WHERE EsCorrecta = 1;
CREATE TABLE Intento (
 IntentoId INT IDENTITY PRIMARY KEY, UsuarioId INT NOT NULL REFERENCES Usuario(UsuarioId),
 Inicio DATETIME2 NOT NULL DEFAULT SYSDATETIME(), Fin DATETIME2 NULL,
 Nota DECIMAL(5,2) NULL, Terminado BIT NOT NULL DEFAULT 0);
CREATE TABLE IntentoRespuesta (
 IntentoId INT NOT NULL REFERENCES Intento(IntentoId), PreguntaId INT NOT NULL,
 RespuestaId INT NULL,
 CONSTRAINT PK_IntentoRespuesta PRIMARY KEY(IntentoId, PreguntaId));
GO

INSERT Roles(Nombre) VALUES(N'Administrador'),(N'Estudiante');
INSERT Tipo(Nombre) VALUES(N'Cédula'),(N'Pasaporte');
INSERT Persona(TipoId,Identificacion,Nombre,Apellidos) VALUES(1,N'100000001',N'Admin',N'Principal');
-- Clave inicial: Admin2026*. Hash PBKDF2-SHA1 de 10 000 iteraciones, según Seguridad.cs.
INSERT Usuario(PersonaId,RolId,Correo,Hash,Sal) VALUES
(1,1,N'admin@examen.cr',0x7F7DF55A7AC1D8A0A51E48D61355BC900AA9E63BD0016F609CD0893E66E8176F,0x51CF1A5C4524FA1D989AB5ED011A8F30);
GO

/* Banco de 20 preguntas, cuatro opciones y una correcta por pregunta. */
INSERT Pregunta(Enunciado) VALUES
(N'¿Qué significa SQL?'),
(N'¿Cuál instrucción consulta datos en SQL?'),
(N'¿Qué es una clave primaria?'),
(N'¿Para qué sirve una clave foránea?'),
(N'¿Qué lenguaje se utiliza principalmente en este proyecto Web Forms?'),
(N'¿Qué representa ASP.NET Web Forms?'),
(N'¿Qué responsabilidad corresponde a la capa de datos?'),
(N'¿Qué responsabilidad corresponde a la capa de lógica?'),
(N'¿Qué debe utilizarse para enviar valores a un procedimiento almacenado?'),
(N'¿Qué riesgo reduce el uso de parámetros SQL?'),
(N'¿Dónde se almacena el usuario autenticado durante la sesión Web Forms?'),
(N'¿Qué debe hacerse con las contraseñas antes de almacenarlas?'),
(N'¿Qué propiedad de una respuesta identifica la opción correcta?'),
(N'¿Qué debe ocurrir al volver a una pregunta anterior?'),
(N'¿En qué rango solicita el examen calcular la nota?'),
(N'¿Qué ocurre si dos estudiantes realizan el examen al mismo tiempo?'),
(N'¿Qué patrón permite separar presentación, negocio y datos?'),
(N'¿Qué es un procedimiento almacenado?'),
(N'¿Qué debe validar el sistema al guardar una respuesta?'),
(N'¿Qué información debe conservar un intento de examen?');
GO
INSERT Respuesta(PreguntaId,Texto,EsCorrecta) VALUES
(1,N'Structured Query Language',1),(1,N'Simple Question Language',0),(1,N'Server Query Logic',0),(1,N'Standard Queue Language',0),
(2,N'SELECT',1),(2,N'INSERT',0),(2,N'DROP',0),(2,N'ALTER',0),
(3,N'Un identificador único de cada fila',1),(3,N'Una columna que acepta duplicados',0),(3,N'Una consulta guardada',0),(3,N'Un tipo de dato',0),
(4,N'Relacionar tablas y mantener integridad referencial',1),(4,N'Cambiar el diseño CSS',0),(4,N'Encriptar contraseñas',0),(4,N'Ordenar resultados',0),
(5,N'C#',1),(5,N'Python',0),(5,N'Ruby',0),(5,N'Kotlin',0),
(6,N'Un modelo de desarrollo web basado en páginas y controles de servidor',1),(6,N'Un motor de base de datos',0),(6,N'Un sistema operativo',0),(6,N'Un lenguaje de estilos',0),
(7,N'Consultar y modificar la base de datos',1),(7,N'Mostrar botones y formularios',0),(7,N'Decidir colores',0),(7,N'Autenticar visualmente al usuario',0),
(8,N'Aplicar reglas y validaciones del negocio',1),(8,N'Abrir conexiones directamente desde la página',0),(8,N'Dibujar controles HTML',0),(8,N'Administrar archivos CSS',0),
(9,N'Parámetros tipados',1),(9,N'Concatenación de cadenas',0),(9,N'Valores escritos en CSS',0),(9,N'Variables globales',0),
(10,N'Inyección SQL',1),(10,N'Pérdida de estilos',0),(10,N'Recarga de imágenes',0),(10,N'Errores de resolución',0),
(11,N'En Session de ASP.NET',1),(11,N'En una variable static',0),(11,N'En el archivo CSS',0),(11,N'En el nombre de la página',0),
(12,N'Aplicar un algoritmo de derivación con sal',1),(12,N'Guardarlas en texto plano',0),(12,N'Convertirlas a mayúsculas',0),(12,N'Guardarlas en el HTML',0),
(13,N'EsCorrecta',1),(13,N'TextoVisible',0),(13,N'PreguntaActiva',0),(13,N'UsuarioId',0),
(14,N'Mostrar la respuesta que el estudiante había seleccionado',1),(14,N'Borrar la respuesta anterior',0),(14,N'Crear otro intento',0),(14,N'Sumar puntos otra vez',0),
(15,N'0 a 100',1),(15,N'1 a 10 000',0),(15,N'0 a 5',0),(15,N'10 a 20',0),
(16,N'Cada intento debe mantener sus propios datos',1),(16,N'Compartir una variable global',0),(16,N'Bloquear todas las sesiones',0),(16,N'Usar la misma respuesta para todos',0),
(17,N'Arquitectura en capas',1),(17,N'Monolito visual sin separación',0),(17,N'Herencia múltiple de páginas',0),(17,N'Duplicación de código',0),
(18,N'Una rutina SQL guardada y ejecutable en el servidor',1),(18,N'Un archivo de estilos',0),(18,N'Una página Web Forms',0),(18,N'Una clase de C# obligatoria',0),
(19,N'Que la respuesta pertenezca a la pregunta y al intento activo',1),(19,N'Solo que el texto no esté vacío',0),(19,N'Que el navegador mande una nota',0),(19,N'Que sea la primera opción',0),
(20,N'Usuario, fecha, respuestas y nota obtenida',1),(20,N'Solo el nombre del navegador',0),(20,N'Únicamente el color del formulario',0),(20,N'Solo el orden de los botones',0);
GO

/* LOGIN */
CREATE PROCEDURE pa_Usuario_BuscarPorCorreo @Correo NVARCHAR(100) AS
 SELECT u.UsuarioId,u.RolId,r.Nombre AS Rol,u.Correo,u.Hash,u.Sal,u.Activo,
        p.Nombre+N' '+p.Apellidos AS NombreCompleto
 FROM Usuario u JOIN Roles r ON r.RolId=u.RolId JOIN Persona p ON p.PersonaId=u.PersonaId
 WHERE u.Correo=@Correo;
GO

/* CRUD de catálogos. Los DELETE respetan las FK y no borran registros en uso. */
CREATE PROCEDURE pa_Roles_Listar AS SELECT RolId,Nombre FROM Roles ORDER BY Nombre;
GO
CREATE PROCEDURE pa_Roles_Guardar @RolId INT,@Nombre NVARCHAR(40) AS
BEGIN
 IF NULLIF(LTRIM(RTRIM(@Nombre)),N'') IS NULL BEGIN RAISERROR('El nombre es obligatorio.',16,1); RETURN; END
 IF EXISTS(SELECT 1 FROM Roles WHERE Nombre=@Nombre AND RolId<>@RolId) BEGIN RAISERROR('Ya existe un rol con ese nombre.',16,1); RETURN; END
 IF @RolId=0 INSERT Roles(Nombre) VALUES(@Nombre); ELSE UPDATE Roles SET Nombre=@Nombre WHERE RolId=@RolId;
END;
GO
CREATE PROCEDURE pa_Roles_Eliminar @RolId INT AS
BEGIN
 IF EXISTS(SELECT 1 FROM Usuario WHERE RolId=@RolId) BEGIN RAISERROR('No se puede eliminar: hay usuarios con este rol.',16,1); RETURN; END
 DELETE Roles WHERE RolId=@RolId;
END;
GO
CREATE PROCEDURE pa_Tipo_Listar AS SELECT TipoId,Nombre FROM Tipo ORDER BY Nombre;
GO
CREATE PROCEDURE pa_Tipo_Guardar @TipoId INT,@Nombre NVARCHAR(40) AS
BEGIN
 IF NULLIF(LTRIM(RTRIM(@Nombre)),N'') IS NULL BEGIN RAISERROR('El nombre es obligatorio.',16,1); RETURN; END
 IF EXISTS(SELECT 1 FROM Tipo WHERE Nombre=@Nombre AND TipoId<>@TipoId) BEGIN RAISERROR('Ya existe ese tipo.',16,1); RETURN; END
 IF @TipoId=0 INSERT Tipo(Nombre) VALUES(@Nombre); ELSE UPDATE Tipo SET Nombre=@Nombre WHERE TipoId=@TipoId;
END;
GO
CREATE PROCEDURE pa_Tipo_Eliminar @TipoId INT AS
BEGIN
 IF EXISTS(SELECT 1 FROM Persona WHERE TipoId=@TipoId) BEGIN RAISERROR('No se puede eliminar: el tipo está asignado a personas.',16,1); RETURN; END
 DELETE Tipo WHERE TipoId=@TipoId;
END;
GO
CREATE PROCEDURE pa_Persona_Listar AS
 SELECT p.PersonaId,p.TipoId,t.Nombre AS Tipo,p.Identificacion,p.Nombre,p.Apellidos FROM Persona p JOIN Tipo t ON t.TipoId=p.TipoId ORDER BY p.Apellidos,p.Nombre;
GO
CREATE PROCEDURE pa_Persona_Guardar @PersonaId INT,@TipoId INT,@Identificacion NVARCHAR(25),@Nombre NVARCHAR(50),@Apellidos NVARCHAR(70) AS
BEGIN
 IF NULLIF(LTRIM(RTRIM(@Identificacion)),N'') IS NULL OR NULLIF(LTRIM(RTRIM(@Nombre)),N'') IS NULL OR NULLIF(LTRIM(RTRIM(@Apellidos)),N'') IS NULL BEGIN RAISERROR('Complete todos los campos.',16,1); RETURN; END
 IF EXISTS(SELECT 1 FROM Persona WHERE Identificacion=@Identificacion AND PersonaId<>@PersonaId) BEGIN RAISERROR('La identificación ya existe.',16,1); RETURN; END
 IF @PersonaId=0 INSERT Persona(TipoId,Identificacion,Nombre,Apellidos) VALUES(@TipoId,@Identificacion,@Nombre,@Apellidos);
 ELSE UPDATE Persona SET TipoId=@TipoId,Identificacion=@Identificacion,Nombre=@Nombre,Apellidos=@Apellidos WHERE PersonaId=@PersonaId;
END;
GO
CREATE PROCEDURE pa_Persona_Eliminar @PersonaId INT AS
BEGIN
 IF EXISTS(SELECT 1 FROM Usuario WHERE PersonaId=@PersonaId) BEGIN RAISERROR('No se puede eliminar: la persona tiene usuario asociado.',16,1); RETURN; END
 DELETE Persona WHERE PersonaId=@PersonaId;
END;
GO
CREATE PROCEDURE pa_Usuario_Listar AS
 SELECT u.UsuarioId,u.PersonaId,u.RolId,u.Correo,u.Activo,p.Nombre+N' '+p.Apellidos AS Persona,r.Nombre AS Rol
 FROM Usuario u JOIN Persona p ON p.PersonaId=u.PersonaId JOIN Roles r ON r.RolId=u.RolId ORDER BY u.Correo;
GO
CREATE PROCEDURE pa_Usuario_Guardar @UsuarioId INT,@PersonaId INT,@RolId INT,@Correo NVARCHAR(100),@Hash VARBINARY(32),@Sal VARBINARY(16),@Activo BIT AS
BEGIN
 IF NULLIF(LTRIM(RTRIM(@Correo)),N'') IS NULL BEGIN RAISERROR('El correo es obligatorio.',16,1); RETURN; END
 IF EXISTS(SELECT 1 FROM Usuario WHERE Correo=@Correo AND UsuarioId<>@UsuarioId) BEGIN RAISERROR('El correo ya está registrado.',16,1); RETURN; END
 IF @UsuarioId=0
 BEGIN
  IF @Hash IS NULL OR @Sal IS NULL BEGIN RAISERROR('La clave es obligatoria para usuarios nuevos.',16,1); RETURN; END
  INSERT Usuario(PersonaId,RolId,Correo,Hash,Sal,Activo) VALUES(@PersonaId,@RolId,@Correo,@Hash,@Sal,@Activo);
 END
 ELSE
 BEGIN
  UPDATE Usuario SET PersonaId=@PersonaId,RolId=@RolId,Correo=@Correo,Activo=@Activo,
   Hash=COALESCE(@Hash,Hash),Sal=COALESCE(@Sal,Sal) WHERE UsuarioId=@UsuarioId;
 END
END;
GO
CREATE PROCEDURE pa_Usuario_Eliminar @UsuarioId INT AS
BEGIN
 IF EXISTS(SELECT 1 FROM Intento WHERE UsuarioId=@UsuarioId) BEGIN RAISERROR('No se puede eliminar: el usuario tiene intentos registrados.',16,1); RETURN; END
 DELETE Usuario WHERE UsuarioId=@UsuarioId;
END;
GO

/* Pregunta y opciones se guardan como una unidad lógica mediante transacción. */
CREATE PROCEDURE pa_Pregunta_Listar AS
 SELECT p.PreguntaId,p.Enunciado,p.Activa,COUNT(r.RespuestaId) AS CantidadRespuestas
 FROM Pregunta p LEFT JOIN Respuesta r ON r.PreguntaId=p.PreguntaId GROUP BY p.PreguntaId,p.Enunciado,p.Activa ORDER BY p.PreguntaId;
GO
CREATE PROCEDURE pa_Pregunta_Obtener @PreguntaId INT AS
BEGIN
 SELECT PreguntaId,Enunciado,Activa FROM Pregunta WHERE PreguntaId=@PreguntaId;
 SELECT RespuestaId,PreguntaId,Texto,EsCorrecta FROM Respuesta WHERE PreguntaId=@PreguntaId ORDER BY RespuestaId;
END;
GO
CREATE PROCEDURE pa_Pregunta_Guardar @PreguntaId INT,@Enunciado NVARCHAR(400),@Activa BIT AS
BEGIN
 IF NULLIF(LTRIM(RTRIM(@Enunciado)),N'') IS NULL BEGIN RAISERROR('El enunciado es obligatorio.',16,1); RETURN; END
 IF @PreguntaId=0 INSERT Pregunta(Enunciado,Activa) VALUES(@Enunciado,@Activa); ELSE UPDATE Pregunta SET Enunciado=@Enunciado,Activa=@Activa WHERE PreguntaId=@PreguntaId;
END;
GO
CREATE PROCEDURE pa_Pregunta_Eliminar @PreguntaId INT AS
BEGIN
 IF EXISTS(SELECT 1 FROM IntentoRespuesta WHERE PreguntaId=@PreguntaId) BEGIN RAISERROR('No se puede eliminar: la pregunta ya forma parte de intentos.',16,1); RETURN; END
 DELETE Respuesta WHERE PreguntaId=@PreguntaId; DELETE Pregunta WHERE PreguntaId=@PreguntaId;
END;
GO
CREATE PROCEDURE pa_Respuesta_Listar @PreguntaId INT AS SELECT RespuestaId,PreguntaId,Texto,EsCorrecta FROM Respuesta WHERE PreguntaId=@PreguntaId ORDER BY RespuestaId;
GO
CREATE PROCEDURE pa_Respuesta_Guardar @RespuestaId INT,@PreguntaId INT,@Texto NVARCHAR(250),@EsCorrecta BIT AS
BEGIN
 IF NULLIF(LTRIM(RTRIM(@Texto)),N'') IS NULL BEGIN RAISERROR('El texto de la respuesta es obligatorio.',16,1); RETURN; END
 IF EXISTS(SELECT 1 FROM IntentoRespuesta WHERE RespuestaId=@RespuestaId AND @RespuestaId<>0) BEGIN RAISERROR('No se puede editar una opción que ya fue respondida.',16,1); RETURN; END
 BEGIN TRAN;
 BEGIN TRY
  IF @EsCorrecta=1 UPDATE Respuesta SET EsCorrecta=0 WHERE PreguntaId=@PreguntaId;
  IF @RespuestaId=0 INSERT Respuesta(PreguntaId,Texto,EsCorrecta) VALUES(@PreguntaId,@Texto,@EsCorrecta);
  ELSE UPDATE Respuesta SET PreguntaId=@PreguntaId,Texto=@Texto,EsCorrecta=@EsCorrecta WHERE RespuestaId=@RespuestaId;
  COMMIT;
 END TRY BEGIN CATCH IF @@TRANCOUNT>0 ROLLBACK; THROW; END CATCH
END;
GO
CREATE PROCEDURE pa_Respuesta_Eliminar @RespuestaId INT AS
BEGIN
 IF EXISTS(SELECT 1 FROM IntentoRespuesta WHERE RespuestaId=@RespuestaId) BEGIN RAISERROR('No se puede eliminar: la opción ya fue seleccionada en un intento.',16,1); RETURN; END
 DELETE Respuesta WHERE RespuestaId=@RespuestaId;
END;
GO

/* Motor del examen: cada intento y respuesta queda aislado por IntentoId/UsuarioId. */
CREATE TABLE IntentoPregunta (IntentoId INT NOT NULL REFERENCES Intento(IntentoId), Numero INT NOT NULL, PreguntaId INT NOT NULL, Enunciado NVARCHAR(400) NOT NULL, PRIMARY KEY(IntentoId,Numero), UNIQUE(IntentoId,PreguntaId));
CREATE TABLE IntentoOpcion (IntentoId INT NOT NULL, PreguntaId INT NOT NULL, RespuestaId INT NOT NULL, Texto NVARCHAR(250) NOT NULL, EsCorrecta BIT NOT NULL, PRIMARY KEY(IntentoId,PreguntaId,RespuestaId), FOREIGN KEY(IntentoId,PreguntaId) REFERENCES IntentoPregunta(IntentoId,PreguntaId));
GO
CREATE PROCEDURE pa_Examen_Iniciar @UsuarioId INT AS
BEGIN
 SET NOCOUNT ON; SET XACT_ABORT ON; BEGIN TRAN;
 IF NOT EXISTS(SELECT 1 FROM Pregunta WHERE Activa=1) OR EXISTS(SELECT 1 FROM Pregunta p WHERE Activa=1 AND ((SELECT COUNT(*) FROM Respuesta r WHERE r.PreguntaId=p.PreguntaId AND EsCorrecta=1)<>1 OR (SELECT COUNT(*) FROM Respuesta r WHERE r.PreguntaId=p.PreguntaId)<2)) BEGIN ROLLBACK; THROW 50000,'Revise el banco de preguntas activas.',1; END;
 INSERT Intento(UsuarioId) VALUES(@UsuarioId); DECLARE @Id INT= SCOPE_IDENTITY();
 INSERT IntentoPregunta SELECT @Id,ROW_NUMBER() OVER(ORDER BY PreguntaId),PreguntaId,Enunciado FROM Pregunta WHERE Activa=1;
 INSERT IntentoOpcion SELECT @Id,r.PreguntaId,r.RespuestaId,r.Texto,r.EsCorrecta FROM Respuesta r JOIN IntentoPregunta p ON p.PreguntaId=r.PreguntaId AND p.IntentoId=@Id;
 COMMIT; SELECT @Id AS IntentoId;
END;
GO
CREATE PROCEDURE pa_Examen_Pregunta @IntentoId INT,@UsuarioId INT,@Numero INT AS
 SELECT p.PreguntaId,p.Enunciado,p.Numero,(SELECT COUNT(*) FROM IntentoPregunta WHERE IntentoId=@IntentoId) Total,ir.RespuestaId Seleccionada,o.RespuestaId,o.Texto FROM IntentoPregunta p JOIN Intento i ON i.IntentoId=p.IntentoId JOIN IntentoOpcion o ON o.IntentoId=p.IntentoId AND o.PreguntaId=p.PreguntaId LEFT JOIN IntentoRespuesta ir ON ir.IntentoId=p.IntentoId AND ir.PreguntaId=p.PreguntaId WHERE p.IntentoId=@IntentoId AND i.UsuarioId=@UsuarioId AND i.Terminado=0 AND p.Numero=@Numero ORDER BY o.RespuestaId;
GO
CREATE PROCEDURE pa_Examen_GuardarRespuesta @IntentoId INT,@UsuarioId INT,@PreguntaId INT,@RespuestaId INT AS
BEGIN
 SET XACT_ABORT ON; BEGIN TRAN;
 IF NOT EXISTS(SELECT 1 FROM Intento WITH(UPDLOCK,HOLDLOCK) WHERE IntentoId=@IntentoId AND UsuarioId=@UsuarioId AND Terminado=0) OR NOT EXISTS(SELECT 1 FROM IntentoOpcion WHERE IntentoId=@IntentoId AND PreguntaId=@PreguntaId AND RespuestaId=@RespuestaId) BEGIN ROLLBACK; THROW 50000,'Respuesta o intento invalido.',1; END;
 UPDATE IntentoRespuesta SET RespuestaId=@RespuestaId WHERE IntentoId=@IntentoId AND PreguntaId=@PreguntaId;
 IF @@ROWCOUNT=0 INSERT IntentoRespuesta VALUES(@IntentoId,@PreguntaId,@RespuestaId);
 COMMIT;
END;
GO
CREATE PROCEDURE pa_Examen_Conteo @IntentoId INT,@UsuarioId INT AS
 SELECT COUNT(*) Total,COALESCE(SUM(CASE WHEN o.EsCorrecta=1 THEN 1 ELSE 0 END),0) Aciertos FROM IntentoPregunta p JOIN Intento i ON i.IntentoId=p.IntentoId LEFT JOIN IntentoRespuesta r ON r.IntentoId=p.IntentoId AND r.PreguntaId=p.PreguntaId LEFT JOIN IntentoOpcion o ON o.IntentoId=p.IntentoId AND o.PreguntaId=p.PreguntaId AND o.RespuestaId=r.RespuestaId WHERE i.IntentoId=@IntentoId AND i.UsuarioId=@UsuarioId AND i.Terminado=0;
GO
CREATE PROCEDURE pa_Examen_Finalizar @IntentoId INT,@UsuarioId INT,@Nota DECIMAL(5,2) AS
 UPDATE Intento SET Nota=@Nota,Fin=SYSDATETIME(),Terminado=1 WHERE IntentoId=@IntentoId AND UsuarioId=@UsuarioId AND Terminado=0;
GO
CREATE PROCEDURE pa_Examen_Resultado @IntentoId INT,@UsuarioId INT AS
 SELECT i.Nota,p.Enunciado,sel.Texto RespuestaElegida,c.Texto RespuestaCorrecta,CAST(CASE WHEN sel.RespuestaId=c.RespuestaId THEN 1 ELSE 0 END AS BIT) Acerto FROM Intento i JOIN IntentoPregunta p ON p.IntentoId=i.IntentoId JOIN IntentoOpcion c ON c.IntentoId=p.IntentoId AND c.PreguntaId=p.PreguntaId AND c.EsCorrecta=1 LEFT JOIN IntentoRespuesta r ON r.IntentoId=p.IntentoId AND r.PreguntaId=p.PreguntaId LEFT JOIN IntentoOpcion sel ON sel.IntentoId=p.IntentoId AND sel.PreguntaId=p.PreguntaId AND sel.RespuestaId=r.RespuestaId WHERE i.IntentoId=@IntentoId AND i.Terminado=1 AND (i.UsuarioId=@UsuarioId OR EXISTS(SELECT 1 FROM Usuario WHERE UsuarioId=@UsuarioId AND RolId=1 AND Activo=1)) ORDER BY p.Numero;
GO
CREATE PROCEDURE pa_Intento_Historial @UsuarioId INT AS
 SELECT i.IntentoId,u.Correo,i.Inicio,i.Fin,i.Nota,i.Terminado FROM Intento i JOIN Usuario u ON u.UsuarioId=i.UsuarioId WHERE i.UsuarioId=@UsuarioId OR EXISTS(SELECT 1 FROM Usuario WHERE UsuarioId=@UsuarioId AND RolId=1 AND Activo=1) ORDER BY i.Inicio DESC;
GO
