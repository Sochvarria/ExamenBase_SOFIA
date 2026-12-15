<%@ Page Title="Roles" Language="C#" MasterPageFile="~/Web/Principal.Master" AutoEventWireup="true" CodeBehind="Roles.aspx.cs" Inherits="ExamenBase.Web.Roles" %>
<asp:Content ContentPlaceHolderID="Cuerpo" runat="server">
    <div class="caja">
        <h1>Roles</h1>
        <asp:Label ID="lblMensaje" runat="server" EnableViewState="false"></asp:Label>

        <asp:Panel runat="server" DefaultButton="btnGuardar" CssClass="fila">
            <asp:HiddenField ID="hfId" runat="server" Value="0" />
            <asp:TextBox ID="txtNombre" runat="server" placeholder="Nombre del rol"></asp:TextBox>
            <asp:Button ID="btnGuardar" runat="server" Text="Guardar" CssClass="boton" OnClick="btnGuardar_Click" />
            <asp:Button ID="btnNuevo" runat="server" Text="Nuevo" CssClass="boton gris" OnClick="btnNuevo_Click" />
        </asp:Panel>

        <asp:GridView ID="gvRoles" runat="server" AutoGenerateColumns="false" CssClass="tabla" GridLines="None"
            DataKeyNames="RolId" OnRowCommand="gvRoles_RowCommand">
            <Columns>
                <asp:BoundField DataField="Nombre" HeaderText="Nombre" />
                <asp:ButtonField CommandName="Editar" Text="Editar" />
                <asp:ButtonField CommandName="Borrar" Text="Eliminar" />
            </Columns>
        </asp:GridView>
    </div>
</asp:Content>
