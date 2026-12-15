<%@ Page Title="Preguntas" Language="C#" MasterPageFile="~/Web/Principal.Master" AutoEventWireup="true" CodeBehind="Preguntas.aspx.cs" Inherits="ExamenBase.Web.PreguntasPagina" %>

<asp:Content ID="c" ContentPlaceHolderID="Cuerpo" runat="server">

    <div class="caja">

        <h1>Preguntas y respuestas</h1>

        <p>
            Administra cada pregunta y sus opciones en una misma pantalla.
            Marca una única opción correcta.
        </p>

        <asp:Label ID="msg" runat="server"/>

        <h3>Pregunta</h3>

        <asp:HiddenField ID="qid" runat="server" Value="0"/>

        <div class="fila">

            <asp:TextBox ID="enunciado" runat="server"
                placeholder="Escribe el enunciado"/>

            <asp:CheckBox ID="activa" runat="server"
                Text="Activa" Checked="true"/>

            <asp:Button ID="saveq" runat="server"
                Text="Guardar pregunta"
                CssClass="boton"
                OnClick="GuardarPregunta"/>

            <asp:Button ID="newq" runat="server"
                Text="Nueva"
                CssClass="boton gris"
                OnClick="Nueva"
                CausesValidation="false"/>

        </div>

        <asp:GridView ID="gq" runat="server"
            AutoGenerateColumns="false"
            CssClass="tabla"
            DataKeyNames="PreguntaId"
            OnRowCommand="ComandoPregunta">

            <Columns>

                <asp:BoundField DataField="Enunciado"
                    HeaderText="Pregunta"/>

                <asp:CheckBoxField DataField="Activa"
                    HeaderText="Activa"/>

                <asp:BoundField DataField="CantidadRespuestas"
                    HeaderText="Opciones"/>

                <asp:ButtonField Text="Administrar opciones"
                    CommandName="Editar"/>

                <asp:TemplateField HeaderText="Acciones">

                    <ItemTemplate>

                        <asp:LinkButton
                            ID="btnEliminarPregunta"
                            runat="server"
                            Text="Eliminar"
                            CommandName="Eliminar"
                            CommandArgument='<%# ((System.Web.UI.WebControls.GridViewRow)Container).RowIndex %>'
                            CssClass="boton eliminar"
                            CausesValidation="false"
                            OnClientClick="return confirm('¿Está seguro de eliminar esta pregunta?');"/>

                    </ItemTemplate>

                </asp:TemplateField>

            </Columns>

        </asp:GridView>

        <h3>Opciones de la pregunta seleccionada</h3>

        <asp:HiddenField ID="rid" runat="server" Value="0"/>

        <div class="fila">

            <asp:Label ID="sel" runat="server"
                Text="Seleccione una pregunta."/>

            <asp:TextBox ID="texto" runat="server"
                placeholder="Texto de respuesta"/>

            <asp:CheckBox ID="correcta" runat="server"
                Text="Es la correcta"/>

            <asp:Button ID="saver" runat="server"
                Text="Guardar opción"
                CssClass="boton"
                OnClick="GuardarRespuesta"/>

            <asp:Button ID="newr" runat="server"
                Text="Nueva opción"
                CssClass="boton gris"
                OnClick="NuevaRespuesta"
                CausesValidation="false"/>

        </div>

        <asp:GridView ID="gr" runat="server"
            AutoGenerateColumns="false"
            CssClass="tabla"
            DataKeyNames="RespuestaId"
            OnRowCommand="ComandoRespuesta">

            <Columns>

                <asp:BoundField DataField="Texto"
                    HeaderText="Opción"/>

                <asp:CheckBoxField DataField="EsCorrecta"
                    HeaderText="Correcta"/>

                <asp:ButtonField Text="Editar"
                    CommandName="Editar"/>

                <asp:ButtonField Text="Eliminar"
                    CommandName="Eliminar"/>

            </Columns>

        </asp:GridView>

    </div>

</asp:Content>