<%@ Page Title="Tipos" Language="C#" MasterPageFile="~/Web/Principal.Master" AutoEventWireup="true" CodeBehind="Tipo.aspx.cs" Inherits="ExamenBase.Web.TipoPagina" %>
<asp:Content ContentPlaceHolderID="Cuerpo" runat="server">
    <div class="caja">
        <h1>Tipos</h1>
        <asp:Label ID="lblMensaje" runat="server" EnableViewState="false"></asp:Label>
        <asp:Panel ID="pnlFormulario" runat="server" DefaultButton="btnGuardar" CssClass="fila">
            <asp:HiddenField ID="hfId" runat="server" Value="0" />
            <asp:TextBox ID="txtNombre" runat="server" MaxLength="40" placeholder="Nombre del tipo"></asp:TextBox>
            <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="boton" OnClick="btnGuardar_Click" />
            <asp:Button ID="btnNuevo" runat="server" Text="Nuevo" CssClass="boton gris" OnClick="btnNuevo_Click" CausesValidation="false" />
        </asp:Panel>
        <asp:GridView ID="gvTipos" runat="server" AutoGenerateColumns="false" CssClass="tabla" GridLines="None" DataKeyNames="TipoId" OnRowCommand="gvTipos_RowCommand">
            <Columns>
                <asp:BoundField DataField="Nombre" HeaderText="Nombre" />
                <asp:ButtonField CommandName="Editar" Text="Editar" />
                <asp:ButtonField CommandName="Borrar" Text="Eliminar" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
