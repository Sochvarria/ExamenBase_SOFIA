using System;
using System.Web.UI.WebControls;
using ExamenBase.Modelos;
using ExamenBase.Negocio;

namespace ExamenBase.Web
{
    public partial class TipoPagina : PaginaSegura
    {
        protected override bool SoloAdmin { get { return true; } }
        protected void Page_Load(object sender, EventArgs e) { if (!IsPostBack) Cargar(); }
        private void Cargar() { gvTipos.DataSource = TipoNegocio.Listar(); gvTipos.DataBind(); }
        private void Mostrar(Resultado r) { lblMensaje.Text = Server.HtmlEncode(r.Mensaje); lblMensaje.CssClass = r.Exito ? "ok" : "error"; }
        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            int id; if (!int.TryParse(hfId.Value, out id)) id = 0;
            Resultado r = TipoNegocio.Guardar(new Tipo { TipoId = id, Nombre = txtNombre.Text });
            Mostrar(r); if (r.Exito) { btnNuevo_Click(null, null); Cargar(); }
        }
        protected void btnNuevo_Click(object sender, EventArgs e) { hfId.Value = "0"; txtNombre.Text = ""; }
        protected void gvTipos_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int fila = Convert.ToInt32(e.CommandArgument); int id = Convert.ToInt32(gvTipos.DataKeys[fila].Value);
            if (e.CommandName == "Editar") { hfId.Value = id.ToString(); txtNombre.Text = Server.HtmlDecode(gvTipos.Rows[fila].Cells[0].Text); }
            else if (e.CommandName == "Borrar") { Mostrar(TipoNegocio.Eliminar(id)); Cargar(); }
        }
    }
}
