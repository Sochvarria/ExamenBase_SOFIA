# Plataforma de exámenes | Programación 2

Aplicación web para administrar preguntas y realizar exámenes, desarrollada con ASP.NET Web Forms, C#, .NET Framework 4.7.2 y SQL Server.

## Funcionalidades

- Inicio y cierre de sesión con roles de administrador y estudiante.
- Administración de roles, tipos, personas, usuarios, preguntas y opciones de respuesta.
- Examen con navegación Anterior/Siguiente y recuperación de la respuesta seleccionada.
- Calificación de 0 a 100, resultado detallado e historial de intentos.
- Interfaz con página maestra y hoja de estilos externa en tonos rosados.

El inicio de sesión, el inicio del examen y la visualización de preguntas se han comprobado durante las pruebas locales comunicadas. Las demás funcionalidades están implementadas en la versión revisada, pero requieren pruebas finales.

## Requisitos e instalación

1. Instalar Visual Studio con desarrollo ASP.NET y .NET Framework 4.7.2, SQL Server Express, SSMS e IIS Express.
2. En una instancia de prueba limpia, abrir y ejecutar `BaseDatos/ExamenDB.sql` en SSMS. **Advertencia:** el script contiene `DROP DATABASE ExamenBaseDB`; no ejecutarlo sobre una base con datos que se deseen conservar.
3. Si se está actualizando la instalación anterior, respaldar la base y utilizar `ActualizarMotorExamen.sql`, que incorpora las tablas históricas y los procedimientos del motor sin eliminar la base. Los intentos anteriores pueden carecer de detalle histórico.
4. Abrir `ExamenBase.sln` en Visual Studio.
5. Revisar `ExamenBase/Web.config`. La conexión local utilizada es:

```xml
<add name="ExamenBaseDB" connectionString="Data Source=.\SQLEXPRESS;Initial Catalog=ExamenBaseDB;Integrated Security=True" providerName="System.Data.SqlClient" />
```

6. Ajustar el nombre de servidor si corresponde y ejecutar con F5 mediante IIS Express.
7. En una instalación nueva, el usuario de demostración documentado es `admin@examen.cr` con clave `Admin2026*`. Cambiar la clave de demostración y crear un estudiante desde administración. En una base existente utilizar las credenciales vigentes.

## Arquitectura

```mermaid
flowchart TD
    A[Web: ASPX y MasterPage] --> B[Negocio: reglas y calificación]
    B --> C[Datos: acceso parametrizado]
    C --> D[(SQL Server)]
```

- `Web/`: presentación, eventos, sesión, navegación y estilos.
- `Negocio/`: validaciones, autenticación y cálculo de calificaciones.
- `Datos/`: conexión y ejecución de procedimientos almacenados mediante parámetros.
- `Modelos/`: entidades compartidas, como Usuario, Rol, Tipo y Resultado.
- `BaseDatos/`: estructura, datos iniciales y procedimientos SQL.

El flujo de Siguiente comienza en `Examen.aspx.cs`: se guarda la selección mediante `ExamenNegocio.Guardar`, que llama a `ExamenDatos.Guardar` y al procedimiento `pa_Examen_GuardarRespuesta`. Luego se incrementa el número de pregunta y se consulta `pa_Examen_Pregunta` a través de las mismas capas. La página enlaza las opciones y recupera la selección anterior.

## Decisiones de diseño

1. **Separar responsabilidades.** La página maneja controles y eventos, mientras Negocio calcula la nota y Datos ejecuta SQL. Esto facilita localizar errores y modificar reglas sin cambiar toda la interfaz.
2. **Usar procedimientos parametrizados.** Los valores se envían con `SqlParameter`, evitando construir instrucciones SQL mediante concatenación de entradas del usuario.
3. **Conservar el contenido de cada intento.** `IntentoPregunta` e `IntentoOpcion` guardan una copia de las preguntas y opciones al iniciar el examen. Así, editar el banco no debería cambiar el contenido de un intento ya creado.
4. **Proteger sesión y credenciales.** Las contraseñas se verifican mediante PBKDF2 con sal; `PaginaSegura` exige sesión y restringe las páginas administrativas según el rol.
5. **Guardar respuestas y calcular la nota una sola vez por intento.** Se actualiza la selección por intento y pregunta, se verifica la pertenencia de la opción y se bloquea la modificación de intentos terminados. Negocio calcula `aciertos * 100 / total`, redondeado a dos decimales; la aprobación se establece desde 70.

## Base de datos y motor

El banco inicial contiene 20 preguntas. `Intento` registra usuario, inicio, fin y nota; `IntentoRespuesta` conserva las selecciones. `IntentoPregunta` e `IntentoOpcion` almacenan el contenido histórico. El índice filtrado de Respuesta impide más de una opción correcta y el inicio del examen verifica exactamente una correcta y al menos dos opciones por pregunta activa.

Los procedimientos principales son `pa_Examen_Iniciar`, `pa_Examen_Pregunta`, `pa_Examen_GuardarRespuesta`, `pa_Examen_Conteo`, `pa_Examen_Finalizar`, `pa_Examen_Resultado` y `pa_Intento_Historial`. El historial recibe el usuario y consulta su rol en SQL Server; la versión anterior requería un parámetro adicional `@EsAdmin`.

## Variante asignada

No se ha comunicado la variante específica en la información disponible. Completar esta sección con la asignación real del profesor antes de entregar; no se afirma que una variante particular esté implementada.

## Uso de inteligencia artificial

Se utilizó ChatGPT para analizar requisitos y errores, generar y adaptar fragmentos y módulos de C# y SQL, revisar la integración del motor, corregir la codificación HTML y redactar documentación. El equipo debe revisar las soluciones, comprobar su ejecución y poder explicar y modificar el código durante la defensa.

## Verificación final antes de entregar

- [ ] Ejecutar el SQL definitivo en una instancia limpia y comprobar que incluye las últimas correcciones locales.
- [ ] Probar las cuatro operaciones de cada CRUD, validaciones y restricciones de eliminación.
- [ ] Probar navegación, cambio de respuesta, nota, resultado e historial de ambos roles.
- [ ] Verificar aislamiento entre estudiantes, bloqueo de intentos finalizados y acceso sin sesión.
- [ ] Comprobar diseño móvil y eliminar mensajes técnicos de depuración.
- [ ] Confirmar variante, credenciales de prueba e historial real de GitHub.

La versión local posterior a los cambios manuales no se ha auditado íntegramente; esta lista distingue implementación de validación.
