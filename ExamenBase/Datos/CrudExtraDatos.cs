using System.Data; using System.Data.SqlClient;
namespace ExamenBase.Datos {
 public static class CrudExtraDatos {
  public static DataTable Personas(){return Conexion.Consultar("pa_Persona_Listar");}
  public static DataTable Tipos(){return Conexion.Consultar("pa_Tipo_Listar");}
  public static void Persona(int id,int tipo,string doc,string nombre,string ap){Conexion.Ejecutar("pa_Persona_Guardar",new SqlParameter("@PersonaId",id),new SqlParameter("@TipoId",tipo),new SqlParameter("@Identificacion",doc),new SqlParameter("@Nombre",nombre),new SqlParameter("@Apellidos",ap));}
  public static void DelPersona(int id){Conexion.Ejecutar("pa_Persona_Eliminar",new SqlParameter("@PersonaId",id));}
  public static DataTable Usuarios(){return Conexion.Consultar("pa_Usuario_Listar");}
  public static DataTable Roles(){return Conexion.Consultar("pa_Roles_Listar");}
  public static void Usuario(int id,int persona,int rol,string correo,byte[] hash,byte[] sal,bool activo){Conexion.Ejecutar("pa_Usuario_Guardar",new SqlParameter("@UsuarioId",id),new SqlParameter("@PersonaId",persona),new SqlParameter("@RolId",rol),new SqlParameter("@Correo",correo),new SqlParameter("@Hash",(object)hash??System.DBNull.Value),new SqlParameter("@Sal",(object)sal??System.DBNull.Value),new SqlParameter("@Activo",activo));}
  public static void DelUsuario(int id){Conexion.Ejecutar("pa_Usuario_Eliminar",new SqlParameter("@UsuarioId",id));}
  public static DataTable Preguntas(){return Conexion.Consultar("pa_Pregunta_Listar");}
  public static DataTable Respuestas(int id){return Conexion.Consultar("pa_Respuesta_Listar",new SqlParameter("@PreguntaId",id));}
  public static void Pregunta(int id,string texto,bool activa){Conexion.Ejecutar("pa_Pregunta_Guardar",new SqlParameter("@PreguntaId",id),new SqlParameter("@Enunciado",texto),new SqlParameter("@Activa",activa));}
  public static void DelPregunta(int id){Conexion.Ejecutar("pa_Pregunta_Eliminar",new SqlParameter("@PreguntaId",id));}
  public static void Respuesta(int id,int pregunta,string texto,bool correcta){Conexion.Ejecutar("pa_Respuesta_Guardar",new SqlParameter("@RespuestaId",id),new SqlParameter("@PreguntaId",pregunta),new SqlParameter("@Texto",texto),new SqlParameter("@EsCorrecta",correcta));}
  public static void DelRespuesta(int id){Conexion.Ejecutar("pa_Respuesta_Eliminar",new SqlParameter("@RespuestaId",id));}
 }
}
