<%@ Page Title="Ingresar" Language="C#" MasterPageFile="~/Web/Principal.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="ExamenBase.Web.Login" %>
<asp:Content ContentPlaceHolderID="Cuerpo" runat="server">
    <div class="caja angosta">
        <h1>Ingresar</h1>
        <asp:Label ID="lblError" runat="server" CssClass="error" EnableViewState="false"></asp:Label>
        <asp:Panel runat="server" DefaultButton="btnIngresar">
            <asp:Label runat="server" AssociatedControlID="txtCorreo" Text="Correo"></asp:Label>
            <asp:TextBox ID="txtCorreo" runat="server" TextMode="Email"></asp:TextBox>
            <asp:Label runat="server" AssociatedControlID="txtClave" Text="Clave"></asp:Label>
            <asp:TextBox ID="txtClave" runat="server" TextMode="Password"></asp:TextBox>
            <asp:Button ID="btnIngresar" runat="server" Text="Ingresar" CssClass="boton" OnClick="btnIngresar_Click" />
        </asp:Panel>
    </div>
</asp:Content>
