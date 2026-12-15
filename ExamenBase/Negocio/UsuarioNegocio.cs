using ExamenBase.Datos;
using ExamenBase.Modelos;

namespace ExamenBase.Negocio
{
    public static class UsuarioNegocio
    {
        public const int RolAdministrador = 1;

        // Devuelve null si el correo o la clave no coinciden (sin decir cuál de los dos).
        public static Usuario IniciarSesion(string correo, string clave)
        {
            if (string.IsNullOrWhiteSpace(correo) || string.IsNullOrEmpty(clave)) return null;

            Usuario u = UsuarioDatos.BuscarPorCorreo(correo.Trim());
            if (u == null || !u.Activo) return null;
            if (!Seguridad.Verificar(clave, u.Sal, u.Hash)) return null;

            u.Hash = null;   // no se guarda en la sesión
            u.Sal = null;
            return u;
        }
    }
}
