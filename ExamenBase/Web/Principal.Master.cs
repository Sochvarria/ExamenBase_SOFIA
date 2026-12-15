using System;
using ExamenBase.Modelos;
using ExamenBase.Negocio;

namespace ExamenBase.Web
{
    public partial class Principal : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Usuario u = Session["Usuario"] as Usuario;
            phMenu.Visible = u != null;                 // sin sesión no hay menú
            if (u == null) return;

            lblUsuario.Text = Server.HtmlEncode(u.NombreCompleto + " (" + u.Rol + ")");
            lnkRoles.Visible = u.RolId == UsuarioNegocio.RolAdministrador;   // menú según el rol
            lnkTipos.Visible = u.RolId == UsuarioNegocio.RolAdministrador;
            lnkPersonas.Visible = u.RolId == UsuarioNegocio.RolAdministrador;
            lnkUsuarios.Visible = u.RolId == UsuarioNegocio.RolAdministrador;
            lnkPreguntas.Visible = u.RolId == UsuarioNegocio.RolAdministrador;
        }

        protected void btnSalir_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("~/Web/Login.aspx");
        }
    }
}
