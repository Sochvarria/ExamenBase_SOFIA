using System;
using ExamenBase.Modelos;
using ExamenBase.Negocio;

namespace ExamenBase.Web
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Usuario"] != null) Response.Redirect("~/Web/Inicio.aspx");
        }

        protected void btnIngresar_Click(object sender, EventArgs e)
        {
            Usuario u = UsuarioNegocio.IniciarSesion(txtCorreo.Text, txtClave.Text);
            if (u == null)
            {
                lblError.Text = "Correo o clave incorrectos.";   // no revela cuál falló
                return;
            }
            Session["Usuario"] = u;
            Response.Redirect("~/Web/Inicio.aspx");
        }
    }
}
