using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using ExamenBase.Modelos;

namespace ExamenBase.Datos
{
    public static class TipoDatos
    {
        public static List<Tipo> Listar()
        {
            List<Tipo> lista = new List<Tipo>();
            foreach (DataRow f in Conexion.Consultar("pa_Tipo_Listar").Rows)
                lista.Add(new Tipo { TipoId = Convert.ToInt32(f["TipoId"]), Nombre = f["Nombre"].ToString() });
            return lista;
        }

        public static void Guardar(Tipo tipo)
        {
            Conexion.Ejecutar("pa_Tipo_Guardar", new SqlParameter("@TipoId", tipo.TipoId), new SqlParameter("@Nombre", tipo.Nombre));
        }

        public static void Eliminar(int tipoId)
        {
            Conexion.Ejecutar("pa_Tipo_Eliminar", new SqlParameter("@TipoId", tipoId));
        }
    }
}
