using System;
using System.Web.UI.WebControls;
using ExamenBase.Modelos;
using ExamenBase.Negocio;

namespace ExamenBase.Web
{
    // CRUD de ejemplo. Para Tipo, Persona, Usuario, Pregunta y Respuesta se repite este patrón.
    public partial class Roles : PaginaSegura
    {
        protected override bool SoloAdmin { get { return true; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) Cargar();
        }

        private void Cargar()
        {
            gvRoles.DataSource = RolNegocio.Listar();
            gvRoles.DataBind();
        }

        private void Mostrar(Resultado r)
        {
            lblMensaje.Text = Server.HtmlEncode(r.Mensaje);
            lblMensaje.CssClass = r.Exito ? "ok" : "error";
        }

        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            Resultado r = RolNegocio.Guardar(new Rol { RolId = int.Parse(hfId.Value), Nombre = txtNombre.Text });
            Mostrar(r);
            if (r.Exito) { btnNuevo_Click(null, null); Cargar(); }
        }

        protected void btnNuevo_Click(object sender, EventArgs e)
        {
            hfId.Value = "0";
            txtNombre.Text = "";
        }

        protected void gvRoles_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            // En un ButtonField, CommandArgument es el número de fila.
            int fila = Convert.ToInt32(e.CommandArgument);
            int id = (int)gvRoles.DataKeys[fila].Value;

            if (e.CommandName == "Editar")
            {
                hfId.Value = id.ToString();
                txtNombre.Text = Server.HtmlDecode(gvRoles.Rows[fila].Cells[0].Text);
            }
            else if (e.CommandName == "Borrar")
            {
                Mostrar(RolNegocio.Eliminar(id));
                Cargar();
            }
        }
    }
}
