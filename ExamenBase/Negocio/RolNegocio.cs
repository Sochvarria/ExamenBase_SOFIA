using System;
using System.Collections.Generic;
using ExamenBase.Datos;
using ExamenBase.Modelos;

namespace ExamenBase.Negocio
{
    public static class RolNegocio
    {
        public static List<Rol> Listar()
        {
            return RolDatos.Listar();
        }

        public static Resultado Guardar(Rol rol)
        {
            if (string.IsNullOrWhiteSpace(rol.Nombre)) return Resultado.Error("El nombre es obligatorio.");
            if (rol.Nombre.Trim().Length > 40) return Resultado.Error("El nombre admite máximo 40 caracteres.");

            rol.Nombre = rol.Nombre.Trim();
            try
            {
                RolDatos.Guardar(rol);
                return Resultado.Bien("Rol guardado.");
            }
            catch (InvalidOperationException ex)
            {
                return Resultado.Error(ex.Message);
            }
        }

        public static Resultado Eliminar(int rolId)
        {
            if (rolId == UsuarioNegocio.RolAdministrador) return Resultado.Error("El rol Administrador no se puede eliminar.");
            try
            {
                RolDatos.Eliminar(rolId);
                return Resultado.Bien("Rol eliminado.");
            }
            catch (InvalidOperationException ex)
            {
                return Resultado.Error(ex.Message);
            }
        }
    }
}
