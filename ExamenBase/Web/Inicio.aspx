<%@ Page Title="Inicio" Language="C#" MasterPageFile="~/Web/Principal.Master" AutoEventWireup="true" CodeBehind="Inicio.aspx.cs" Inherits="ExamenBase.Web.Inicio" %>
<asp:Content ContentPlaceHolderID="Cuerpo" runat="server">
    <div class="caja">
        <h1><asp:Literal ID="litBienvenida" runat="server"></asp:Literal></h1>
        <p>Desde aquí puede acceder a las funciones disponibles según su rol. El examen guarda cada intento de forma independiente.</p>
        <p>La administración de catálogos y preguntas corresponde al rol administrador.</p>
    </div>
</asp:Content>
