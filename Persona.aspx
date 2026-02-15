<%@ Page Title="Persona" Language="vb" AutoEventWireup="false" MasterPageFile="~/Site.Master" CodeBehind="Persona.aspx.vb" Inherits="PERSONA.Persona" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <%-- Nombre --%>
    <div class="form-group">
        <asp:Label ID="lblNombre" runat="server" Text="Nombre:" CssClass="control-label"></asp:Label>
        <asp:TextBox ID="TxtNombre" runat="server" placeholder="" CssClass="form-control"></asp:TextBox>
    </div>

    <%-- apellido --%>

    <div class="form-group">
        <asp:Label ID="lblApellido" runat="server" Text="Apellido:" CssClass="control-label"></asp:Label>
        <asp:TextBox ID="TxtApellido" runat="server" placeholder="" CssClass="form-control"></asp:TextBox>
    </div>

    <%-- Fecha Nacimiento --%>
    <div class="form-group">
        <asp:Label ID="lblFechaNac" runat="server" Text="Fecha Nacimiento:" CssClass="control-label"></asp:Label>
        <asp:TextBox ID="TxtFechaNac" runat="server" placeholder="01/01/2026" CssClass="form-control" TextMode="Date"></asp:TextBox>
    </div>
    <%-- Validar Fecha Nacimiento --%>

    <asp:RequiredFieldValidator ID="rfvFecha" runat="server"
        CssClass="text-danger"
        ControlToValidate="txtFechaNac"
        ErrorMessage="Es necesario indicar la fecha"></asp:RequiredFieldValidator>



    <%-- correo --%>
    <div class="form-group">
        <asp:Label ID="lblcorreo" runat="server" Text="correo:" CssClass="control-label"></asp:Label>
        <asp:TextBox ID="Txtcorreo" runat="server" placeholder="" CssClass="form-control" TextMode="Email"></asp:TextBox>
    </div>
    <%-- Tipo de documento --%>
    <div class="form-group">
        <asp:Label ID="lblTipoDoc" runat="server" Text="Tipo de Documento:" CssClass="control-label"></asp:Label>
        <asp:DropDownList ID="ddlTipoDocumento" runat="server" CssClass="form-control">

            <asp:ListItem Text="Cedula Fisica" Value="0"></asp:ListItem>
            <asp:ListItem Text="Cedula Juridica" Value="1"></asp:ListItem>
            <asp:ListItem Text="Pasaporte" Value="2"></asp:ListItem>

        </asp:DropDownList>
    </div>
    <%-- Numero de Documento --%>
    <div class="form-group">
        <asp:Label ID="lblNumeroDoc" runat="server" Text="Numero de Documento:" CssClass="control-label"></asp:Label>
        <asp:TextBox ID="txtNumero" runat="server" placeholder="Numero de Documento" CssClass="form-control"></asp:TextBox>
    </div>
    <%-- Boton Guardar --%>
    <div class="py-3">
        <asp:Button ID="BtnGuardar" runat="server" Text="Guardar" CssClass="btn btn-primary" OnClick="BtnGuardar_Click" />

    </div>
    <asp:Label ID="lblMensaje" runat="server" Text="Mensaje" CssClass="dnone"></asp:Label>
</asp:Content>
