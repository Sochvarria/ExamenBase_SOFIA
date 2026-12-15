using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace ExamenBase.Datos
{
    // Único punto de acceso a SQL Server. Siempre usa procedimientos almacenados con parámetros.
    public static class Conexion
    {
        private static SqlConnection Abrir()
        {
            SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ExamenBaseDB"].ConnectionString);
            cn.Open();
            return cn;
        }

        // Ejecuta un procedimiento que devuelve filas.
        public static DataTable Consultar(string procedimiento, params SqlParameter[] parametros)
        {
            try
            {
                using (SqlConnection cn = Abrir())
                using (SqlCommand cmd = new SqlCommand(procedimiento, cn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddRange(parametros);
                    DataTable tabla = new DataTable();
                    tabla.Load(cmd.ExecuteReader());
                    return tabla;
                }
            }
            catch (SqlException ex) { throw Convertir(ex); }
        }

        // Ejecuta un procedimiento que no devuelve filas (insertar, actualizar, eliminar).
        public static void Ejecutar(string procedimiento, params SqlParameter[] parametros)
        {
            try
            {
                using (SqlConnection cn = Abrir())
                using (SqlCommand cmd = new SqlCommand(procedimiento, cn))
                {
                    cmd.CommandType = CommandType.StoredProcedure;
                    cmd.Parameters.AddRange(parametros);
                    cmd.ExecuteNonQuery();
                }
            }
            catch (SqlException ex) { throw Convertir(ex); }
        }

        // Los RAISERROR de los procedimientos (número 50000) son mensajes para el usuario.
        private static Exception Convertir(SqlException ex)
        {
            if (ex.Number == 50000) return new InvalidOperationException(ex.Message);
            if (ex.Number == 547) return new InvalidOperationException("El registro está en uso y no se puede modificar.");
            return ex;
        }
    }
}
