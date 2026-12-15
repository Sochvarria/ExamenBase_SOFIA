USE ExamenBaseDB;
GO
IF OBJECT_ID(N'dbo.IntentoPregunta', N'U') IS NULL
CREATE TABLE IntentoPregunta (IntentoId INT NOT NULL REFERENCES Intento(IntentoId), Numero INT NOT NULL, PreguntaId INT NOT NULL, Enunciado NVARCHAR(400) NOT NULL, PRIMARY KEY(IntentoId,Numero), UNIQUE(IntentoId,PreguntaId));
IF OBJECT_ID(N'dbo.IntentoOpcion', N'U') IS NULL
CREATE TABLE IntentoOpcion (IntentoId INT NOT NULL, PreguntaId INT NOT NULL, RespuestaId INT NOT NULL, Texto NVARCHAR(250) NOT NULL, EsCorrecta BIT NOT NULL, PRIMARY KEY(IntentoId,PreguntaId,RespuestaId), FOREIGN KEY(IntentoId,PreguntaId) REFERENCES IntentoPregunta(IntentoId,PreguntaId));
GO
CREATE OR ALTER PROCEDURE pa_Examen_Iniciar @UsuarioId INT AS
BEGIN
 SET NOCOUNT ON; SET XACT_ABORT ON; BEGIN TRAN;
 IF NOT EXISTS(SELECT 1 FROM Pregunta WHERE Activa=1) OR EXISTS(SELECT 1 FROM Pregunta p WHERE Activa=1 AND ((SELECT COUNT(*) FROM Respuesta r WHERE r.PreguntaId=p.PreguntaId AND EsCorrecta=1)<>1 OR (SELECT COUNT(*) FROM Respuesta r WHERE r.PreguntaId=p.PreguntaId)<2)) BEGIN ROLLBACK; THROW 50000,'Revise el banco de preguntas activas.',1; END;
 INSERT Intento(UsuarioId) VALUES(@UsuarioId); DECLARE @Id INT= SCOPE_IDENTITY();
 INSERT IntentoPregunta SELECT @Id,ROW_NUMBER() OVER(ORDER BY PreguntaId),PreguntaId,Enunciado FROM Pregunta WHERE Activa=1;
 INSERT IntentoOpcion SELECT @Id,r.PreguntaId,r.RespuestaId,r.Texto,r.EsCorrecta FROM Respuesta r JOIN IntentoPregunta p ON p.PreguntaId=r.PreguntaId AND p.IntentoId=@Id;
 COMMIT; SELECT @Id AS IntentoId;
END;
GO
CREATE OR ALTER PROCEDURE pa_Examen_Pregunta @IntentoId INT,@UsuarioId INT,@Numero INT AS
 SELECT p.PreguntaId,p.Enunciado,p.Numero,(SELECT COUNT(*) FROM IntentoPregunta WHERE IntentoId=@IntentoId) Total,ir.RespuestaId Seleccionada,o.RespuestaId,o.Texto FROM IntentoPregunta p JOIN Intento i ON i.IntentoId=p.IntentoId JOIN IntentoOpcion o ON o.IntentoId=p.IntentoId AND o.PreguntaId=p.PreguntaId LEFT JOIN IntentoRespuesta ir ON ir.IntentoId=p.IntentoId AND ir.PreguntaId=p.PreguntaId WHERE p.IntentoId=@IntentoId AND i.UsuarioId=@UsuarioId AND i.Terminado=0 AND p.Numero=@Numero ORDER BY o.RespuestaId;
GO
CREATE OR ALTER PROCEDURE pa_Examen_GuardarRespuesta @IntentoId INT,@UsuarioId INT,@PreguntaId INT,@RespuestaId INT AS
BEGIN
 SET XACT_ABORT ON; BEGIN TRAN;
 IF NOT EXISTS(SELECT 1 FROM Intento WITH(UPDLOCK,HOLDLOCK) WHERE IntentoId=@IntentoId AND UsuarioId=@UsuarioId AND Terminado=0) OR NOT EXISTS(SELECT 1 FROM IntentoOpcion WHERE IntentoId=@IntentoId AND PreguntaId=@PreguntaId AND RespuestaId=@RespuestaId) BEGIN ROLLBACK; THROW 50000,'Respuesta o intento invalido.',1; END;
 UPDATE IntentoRespuesta SET RespuestaId=@RespuestaId WHERE IntentoId=@IntentoId AND PreguntaId=@PreguntaId;
 IF @@ROWCOUNT=0 INSERT IntentoRespuesta VALUES(@IntentoId,@PreguntaId,@RespuestaId);
 COMMIT;
END;
GO
CREATE OR ALTER PROCEDURE pa_Examen_Conteo @IntentoId INT,@UsuarioId INT AS
 SELECT COUNT(*) Total,COALESCE(SUM(CASE WHEN o.EsCorrecta=1 THEN 1 ELSE 0 END),0) Aciertos FROM IntentoPregunta p JOIN Intento i ON i.IntentoId=p.IntentoId LEFT JOIN IntentoRespuesta r ON r.IntentoId=p.IntentoId AND r.PreguntaId=p.PreguntaId LEFT JOIN IntentoOpcion o ON o.IntentoId=p.IntentoId AND o.PreguntaId=p.PreguntaId AND o.RespuestaId=r.RespuestaId WHERE i.IntentoId=@IntentoId AND i.UsuarioId=@UsuarioId AND i.Terminado=0;
GO
CREATE OR ALTER PROCEDURE pa_Examen_Finalizar @IntentoId INT,@UsuarioId INT,@Nota DECIMAL(5,2) AS
 UPDATE Intento SET Nota=@Nota,Fin=SYSDATETIME(),Terminado=1 WHERE IntentoId=@IntentoId AND UsuarioId=@UsuarioId AND Terminado=0;
GO
CREATE OR ALTER PROCEDURE pa_Examen_Resultado @IntentoId INT,@UsuarioId INT AS
 SELECT i.Nota,p.Enunciado,sel.Texto RespuestaElegida,c.Texto RespuestaCorrecta,CAST(CASE WHEN sel.RespuestaId=c.RespuestaId THEN 1 ELSE 0 END AS BIT) Acerto FROM Intento i JOIN IntentoPregunta p ON p.IntentoId=i.IntentoId JOIN IntentoOpcion c ON c.IntentoId=p.IntentoId AND c.PreguntaId=p.PreguntaId AND c.EsCorrecta=1 LEFT JOIN IntentoRespuesta r ON r.IntentoId=p.IntentoId AND r.PreguntaId=p.PreguntaId LEFT JOIN IntentoOpcion sel ON sel.IntentoId=p.IntentoId AND sel.PreguntaId=p.PreguntaId AND sel.RespuestaId=r.RespuestaId WHERE i.IntentoId=@IntentoId AND i.Terminado=1 AND (i.UsuarioId=@UsuarioId OR EXISTS(SELECT 1 FROM Usuario WHERE UsuarioId=@UsuarioId AND RolId=1 AND Activo=1)) ORDER BY p.Numero;
GO
CREATE OR ALTER PROCEDURE pa_Intento_Historial @UsuarioId INT AS
 SELECT i.IntentoId,u.Correo,i.Inicio,i.Fin,i.Nota,i.Terminado FROM Intento i JOIN Usuario u ON u.UsuarioId=i.UsuarioId WHERE i.UsuarioId=@UsuarioId OR EXISTS(SELECT 1 FROM Usuario WHERE UsuarioId=@UsuarioId AND RolId=1 AND Activo=1) ORDER BY i.Inicio DESC;
GO
