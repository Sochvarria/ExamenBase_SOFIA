using System;
using System.Data;
using System.Data.SqlClient;
using ExamenBase.Modelos;

namespace ExamenBase.Datos
{
    public static class UsuarioDatos
    {
        public static Usuario BuscarPorCorreo(string correo)
        {
            DataTable t = Conexion.Consultar("pa_Usuario_BuscarPorCorreo", new SqlParameter("@Correo", correo));
            if (t.Rows.Count == 0) return null;

            DataRow f = t.Rows[0];
            return new Usuario
            {
                UsuarioId = Convert.ToInt32(f["UsuarioId"]),
                RolId = Convert.ToInt32(f["RolId"]),
                Rol = f["Rol"].ToString(),
                Correo = f["Correo"].ToString(),
                NombreCompleto = f["NombreCompleto"].ToString(),
                Activo = Convert.ToBoolean(f["Activo"]),
                Hash = (byte[])f["Hash"],
                Sal = (byte[])f["Sal"]
            };
        }
    }
}
