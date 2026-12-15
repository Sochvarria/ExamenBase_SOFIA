using System;

namespace ExamenBase.Web
{
    public partial class Inicio : PaginaSegura
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            litBienvenida.Text = Server.HtmlEncode("Bienvenido, " + UsuarioActual.NombreCompleto);
        }
    }
}
