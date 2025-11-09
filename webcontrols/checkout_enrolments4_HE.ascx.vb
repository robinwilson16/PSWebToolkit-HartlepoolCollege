Option Explicit On
Option Strict On

Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports CompassCC.ProSolution.Business
Imports System.Data
Imports System.Data.SqlClient
Imports System.IO
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary

Partial Class webcontrols_checkout_enrolments4_HE
    Inherits CheckoutBaseControl

    Protected Sub Page_PreRender(ByVal sender As Object, ByVal e As EventArgs) Handles Me.PreRender

    End Sub

    Protected Overrides Sub OnLoad(e As EventArgs)
        MyBase.OnLoad(e)

        Page.Title = "Prior Attainment | Hartlepool College of Further Education"


        If Me.Page.Validators.Count > 0 Then
            ScrollToBottom()
        End If
    End Sub

    Protected Sub btnContinue_Click(sender As Object, e As EventArgs) Handles btnContinue.Click

        If Me.Page.IsValid() Then

            'If LIC completed, go straight to declaration
            ' else go to LIC for academic year
            If HartlepoolCollege.HCFESessionHandler.MedDecCompleted Then
                Select Case HartlepoolCollege.HCFESessionHandler.AcademicYearID
                    Case "22/23"
                        Response.Redirect(Resources.Resource.checkout_dataprotection_aspx)
                    Case "21/22"
                        Response.Redirect(Resources.Resource.checkout_dataprotection_2122_aspx)
                    Case "20/21"
                        Response.Redirect(Resources.Resource.checkout_dataprotection_2021_aspx)
                    Case Else
                        Response.Redirect(Resources.Resource.checkout_dataprotection_2223_aspx)
                End Select
            Else
                Select Case HartlepoolCollege.HCFESessionHandler.AcademicYearID
                    Case "22/23"
                        Response.Redirect(Resources.Resource.hcfe_forms_LIC_2223)
                    Case "21/22"
                        Response.Redirect(Resources.Resource.hcfe_forms_LIC_2122)
                    Case "20/21"
                        Response.Redirect(Resources.Resource.hcfe_forms_LIC_2021)
                    Case Else
                        Response.Redirect(Resources.Resource.hcfe_forms_LIC)
                End Select
            End If

        End If

    End Sub

    Public Overrides Sub ValidateControl()


    End Sub

    Protected Sub ScrollToBottom()

        Dim ScriptStr As New System.Text.StringBuilder

        ScriptStr.Append("<script language='javascript'>")
        ScriptStr.Append("try {")
        ScriptStr.Append("window.scrollTo(0, 100000);")
        ScriptStr.Append("} catch (e) {}")
        ScriptStr.Append("</script>")

        Page.ClientScript.RegisterStartupScript(Me.GetType, "ScrollToBottom", ScriptStr.ToString)

    End Sub

End Class
