using System.Data; using System.Data.SqlClient;
namespace ExamenBase.Datos { public static class ExamenDatos {
 static SqlParameter P(string n,object v){return new SqlParameter(n,v);}
 public static DataTable Leer(string proc,int id,int usuario,params SqlParameter[] extra){var ps=new System.Collections.Generic.List<SqlParameter>{P("@IntentoId",id),P("@UsuarioId",usuario)};ps.AddRange(extra);return Conexion.Consultar(proc,ps.ToArray());}
 public static int Iniciar(int u){return (int)Conexion.Consultar("pa_Examen_Iniciar",P("@UsuarioId",u)).Rows[0][0];}
 public static DataTable Pregunta(int i,int u,int n){return Leer("pa_Examen_Pregunta",i,u,P("@Numero",n));}
 public static void Guardar(int i,int u,int q,int r){Conexion.Ejecutar("pa_Examen_GuardarRespuesta",P("@IntentoId",i),P("@UsuarioId",u),P("@PreguntaId",q),P("@RespuestaId",r));}
 public static void Finalizar(int i,int u,decimal nota){Conexion.Ejecutar("pa_Examen_Finalizar",P("@IntentoId",i),P("@UsuarioId",u),P("@Nota",nota));}
 public static DataTable Historial(int u){return Conexion.Consultar("pa_Intento_Historial",P("@UsuarioId",u));}
 }}