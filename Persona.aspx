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
    <%-- Validar Apellido --%>

<asp:RequiredFieldValidator ID="rvfApellido" runat="server"
    CssClass="text-danger"
    Display="Dynamic"
    ControlToValidate="txtApellido"
    ErrorMessage="Es necesario indicar el Apellido"></asp:RequiredFieldValidator>

    <%-- Fecha Nacimiento --%>
    <div class="form-group">
        <asp:Label ID="lblFechaNac" runat="server" Text="Fecha Nacimiento:" CssClass="control-label"></asp:Label>
        <asp:TextBox ID="TxtFechaNac" runat="server" placeholder="01/01/2026" CssClass="form-control" TextMode="Date"></asp:TextBox>
    </div>
    <%-- Validar Fecha Nacimiento --%>

    <asp:RequiredFieldValidator ID="rfvFecha" runat="server"
        CssClass="text-danger"
        Display="Dynamic"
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

    <asp:GridView ID="gvPersonas" runat="server" AutoGenerateColumns="False" DataKeyNames="id_Persona" DataSourceID="SqlDataSource1">
        <Columns>
            <asp:BoundField DataField="id_Persona" HeaderText="id_Persona" InsertVisible="False" ReadOnly="True" SortExpression="id_Persona" />
            <asp:BoundField DataField="Nombre" HeaderText="Nombre" SortExpression="Nombre" />
            <asp:BoundField DataField="Apellidos" HeaderText="Apellidos" SortExpression="Apellidos" />
            <asp:BoundField DataField="Fecha_Nacimiento" HeaderText="Fecha_Nacimiento" SortExpression="Fecha_Nacimiento" />
            <asp:BoundField DataField="Correo" HeaderText="Correo" SortExpression="Correo" />
            <asp:BoundField DataField="Numero_Documento" HeaderText="Numero_Documento" SortExpression="Numero_Documento" />
            <asp:BoundField DataField="Tipo_Documento" HeaderText="Tipo_Documento" SortExpression="Tipo_Documento" />
        </Columns>
</asp:GridView>
<asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:II-46_PROGIIIConnectionString %>" ProviderName="<%$ ConnectionStrings:II-46_PROGIIIConnectionString.ProviderName %>" SelectCommand="SELECT * FROM [Personas] ORDER BY [Apellidos]"></asp:SqlDataSource>
</asp:Content>
