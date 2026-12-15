using System; using System.Data; using ExamenBase.Datos;
namespace ExamenBase.Negocio { public static class ExamenNegocio {
 public static int Iniciar(int u){return ExamenDatos.Iniciar(u);}
 public static DataTable Pregunta(int i,int u,int n){return ExamenDatos.Pregunta(i,u,n);}
 public static void Guardar(int i,int u,int q,int r){ExamenDatos.Guardar(i,u,q,r);}
 public static decimal CalcularNota(int a,int t){return t==0?0:Math.Round(a*100m/t,2);}
 public static bool Aprobado(decimal nota){return nota>=70;}
 public static void Finalizar(int i,int u){var r=ExamenDatos.Leer("pa_Examen_Conteo",i,u).Rows[0];int t=(int)r["Total"];if(t>0)ExamenDatos.Finalizar(i,u,CalcularNota((int)r["Aciertos"],t));}
 public static DataTable Resultado(int i,int u){return ExamenDatos.Leer("pa_Examen_Resultado",i,u);}
 public static DataTable Historial(int u){return ExamenDatos.Historial(u);}
 }}