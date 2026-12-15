using System.Data; using ExamenBase.Datos; namespace ExamenBase.Negocio { public static class CrudExtraNegocio {
 public static DataTable Personas() { return CrudExtraDatos.Personas(); }
 public static DataTable Tipos() { return CrudExtraDatos.Tipos(); }
 public static void Persona(int id,int tipo,string doc,string nombre,string ap) { CrudExtraDatos.Persona(id, tipo, doc, nombre, ap); }
 public static void DelPersona(int id) { CrudExtraDatos.DelPersona(id); }
 public static DataTable Usuarios() { return CrudExtraDatos.Usuarios(); }
 public static DataTable Roles() { return CrudExtraDatos.Roles(); }
 public static void Usuario(int id,int persona,int rol,string correo,byte[] hash,byte[] sal,bool activo) { CrudExtraDatos.Usuario(id, persona, rol, correo, hash, sal, activo); }
 public static void DelUsuario(int id) { CrudExtraDatos.DelUsuario(id); }
 public static DataTable Preguntas() { return CrudExtraDatos.Preguntas(); }
 public static DataTable Respuestas(int id) { return CrudExtraDatos.Respuestas(id); }
 public static void Pregunta(int id,string texto,bool activa) { CrudExtraDatos.Pregunta(id, texto, activa); }
 public static void DelPregunta(int id) { CrudExtraDatos.DelPregunta(id); }
 public static void Respuesta(int id,int pregunta,string texto,bool correcta) { CrudExtraDatos.Respuesta(id, pregunta, texto, correcta); }
 public static void DelRespuesta(int id) { CrudExtraDatos.DelRespuesta(id); }
}}