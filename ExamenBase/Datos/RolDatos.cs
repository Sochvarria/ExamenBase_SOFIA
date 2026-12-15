using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using ExamenBase.Modelos;

namespace ExamenBase.Datos
{
    // Patrón para los demás CRUD: Listar, Guardar (nuevo o editar) y Eliminar.
    public static class RolDatos
    {
        public static List<Rol> Listar()
        {
            List<Rol> lista = new List<Rol>();
            foreach (DataRow f in Conexion.Consultar("pa_Roles_Listar").Rows)
            {
                lista.Add(new Rol { RolId = Convert.ToInt32(f["RolId"]), Nombre = f["Nombre"].ToString() });
            }
            return lista;
        }

        public static void Guardar(Rol rol)
        {
            Conexion.Ejecutar("pa_Roles_Guardar",
                new SqlParameter("@RolId", rol.RolId),
                new SqlParameter("@Nombre", rol.Nombre));
        }

        public static void Eliminar(int rolId)
        {
            Conexion.Ejecutar("pa_Roles_Eliminar", new SqlParameter("@RolId", rolId));
        }
    }
}
