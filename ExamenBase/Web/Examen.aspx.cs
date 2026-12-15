using System;
using System.Data;
using ExamenBase.Negocio;

namespace ExamenBase.Web
{
    public partial class Examen : PaginaSegura
    {
        int Id
        {
            get { return (int)(ViewState["Id"] ?? 0); }
            set { ViewState["Id"] = value; }
        }

        int Numero
        {
            get { return (int)(ViewState["N"] ?? 1); }
            set { ViewState["N"] = value; }
        }

        int Q
        {
            get { return (int)(ViewState["Q"] ?? 0); }
            set { ViewState["Q"] = value; }
        }

        int U
        {
            get { return UsuarioActual.UsuarioId; }
        }

        // Control de errores
        void Accion(Action a)
        {
            try
            {
                msg.Text = "";
                msg.CssClass = "";

                a();
            }
            catch (Exception ex)
            {
                msg.CssClass = "error";
                msg.Text = Server.HtmlEncode(ex.Message);
            }
        }

        // Iniciar el examen
        protected void Iniciar(object s, EventArgs e)
        {
            Accion(() =>
            {
                Id = ExamenNegocio.Iniciar(U);

                if (Id <= 0)
                {
                    throw new InvalidOperationException(
                        "No se pudo generar el intento del examen.");
                }

                Numero = 1;

                Mostrar();
            });
        }

        // Mostrar la pregunta actual
        void Mostrar()
        {
            var t = ExamenNegocio.Pregunta(Id, U, Numero);

            if (t.Rows.Count == 0)
            {
                panel.Visible = false;
                inicio.Visible = true;

                throw new InvalidOperationException(
                    "No se encontraron preguntas disponibles para el examen.");
            }

            var r = t.Rows[0];

            Q = Convert.ToInt32(r["PreguntaId"]);

            int total = Convert.ToInt32(r["Total"]);

            titulo.Text = Numero + " / " + total + ": " +
                   Convert.ToString(r["Enunciado"]);

            opciones.DataSource = t;
            opciones.DataTextField = "Texto";
            opciones.DataValueField = "RespuestaId";
            opciones.DataBind();

            // Recuperar la respuesta seleccionada anteriormente
            opciones.ClearSelection();

            if (r["Seleccionada"] != DBNull.Value)
            {
                string seleccionada = r["Seleccionada"].ToString();

                if (opciones.Items.FindByValue(seleccionada) != null)
                {
                    opciones.SelectedValue = seleccionada;
                }
            }

            // Controlar los botones de navegación
            anterior.Enabled = Numero > 1;
            siguiente.Enabled = Numero < total;

            panel.Visible = true;
            inicio.Visible = false;
        }

        // Guardar la respuesta seleccionada
        void Guardar()
        {
            int r;

            if (int.TryParse(opciones.SelectedValue, out r))
            {
                ExamenNegocio.Guardar(Id, U, Q, r);
            }
        }

        // Regresar a la pregunta anterior
        protected void Anterior(object s, EventArgs e)
        {
            Accion(() =>
            {
                if (Numero > 1)
                {
                    Guardar();

                    Numero--;

                    Mostrar();
                }
            });
        }

        // Avanzar a la siguiente pregunta
        protected void Siguiente(object s, EventArgs e)
        {
            Accion(() =>
            {
                Guardar();

                Numero++;

                Mostrar();
            });
        }

        // Finalizar el examen
        protected void Finalizar(object s, EventArgs e)
        {
            Accion(() =>
            {
                if (Id <= 0)
                {
                    throw new InvalidOperationException(
                        "Primero debe iniciar un examen.");
                }

                Guardar();

                ExamenNegocio.Finalizar(Id, U);

                Response.Redirect(
                    "Notafinal.aspx?id=" + Id, false);

                Context.ApplicationInstance.CompleteRequest();
            });
        }
    }
}