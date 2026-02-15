Public Class Persona
    Inherits System.Web.UI.Page

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

    End Sub

    Protected Sub BtnGuardar_Click(sender As Object, e As EventArgs)
        Dim persona = New Models.Persona()

        'Validar la fecha desde aodebehind
        'Tiene prioridad la Validacion del aspx sobre la del codebehind
        If IsDate(TxtFechaNac.Text) = False Then
            lblMensaje.Text = "La fecha de nacimiento no es valida."
            Return
        End If


        persona.Nombre = TxtNombre.Text
        persona.Apellidos = txtApellido.Text
        persona.Correo = txtCorreo.Text
        persona.FechaNacimiento = TxtNombre.Text
        persona.NumeroDocumento = ddlTipoDocumento.SelectedItem.Text
        persona.TipoDocumento = txtNumero.Text
        lblMensaje.Text = persona.Resumen()
    End Sub
End Class