Imports CompassCC.ProSolution.PSWebEnrolmentKit

Partial Class checkout_makepayment
    Inherits CheckoutBaseControl

    Protected Overrides Sub OnLoad(ByVal e As System.EventArgs)
        MyBase.OnLoad(e)

      

        If System.Configuration.ConfigurationManager.AppSettings("UseWorldPay") = "1" Then
            PaymentSubmitter1.DisplayTextForWorldPayTransfer = "Thank you, you are now being forwarded to WorldPay to complete this transaction..."
        ElseIf System.Configuration.ConfigurationManager.AppSettings("UseRealEx") = "1" Then
            PaymentSubmitter1.DisplayTextForWorldPayTransfer = "Thank you, you are now being forwarded to RealEx to complete this transaction..."
        End If

        'Show error message if no javascript 
        Panel1.Visible = Not Me.Request.Browser.EcmaScriptVersion.Major >= 1

    End Sub


End Class
