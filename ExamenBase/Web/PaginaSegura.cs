using System;
using System.Web;
using System.Web.UI;
using ExamenBase.Modelos;
using ExamenBase.Negocio;

namespace ExamenBase.Web
{
    // Las páginas internas heredan de aquí: exige sesión y, si SoloAdmin es true, el rol de administrador.
    public class PaginaSegura : Page
    {
        protected virtual bool SoloAdmin { get { return false; } }

        protected Usuario UsuarioActual { get { return Session["Usuario"] as Usuario; } }

        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);
            ViewStateUserKey = Session.SessionID;

            // Sin caché: después de cerrar sesión, "Atrás" no muestra páginas internas.
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();

            if (UsuarioActual == null)
                Response.Redirect("~/Web/Login.aspx");
            else if (SoloAdmin && UsuarioActual.RolId != UsuarioNegocio.RolAdministrador)
                Response.Redirect("~/Web/Inicio.aspx");
        }
    }
}
