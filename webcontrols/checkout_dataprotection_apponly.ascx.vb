Imports CompassCC.ProSolution.PSWebEnrolmentKit

Partial Class checkout_dataprotection_apponly
    Inherits CheckoutBaseControl

    Public OfferingID1 As Integer?
    Public AcademicYearID As String

    Protected Overrides Sub OnLoad(ByVal e As System.EventArgs)

        MyBase.OnLoad(e)

        If WorkingData.ShoppingCart.Items.Count = 0 Then
            Response.Redirect("https://www.hartlepoolfe.ac.uk/")
        End If

        OfferingID1 = WorkingData.ShoppingCart.Items(0).OfferingID

        Dim offeringRow As OfferingRow = OfferingHelper.GetOfferingDetails(OfferingID1)

        AcademicYearID = offeringRow.AcademicYearID
        AcademicYear.Text = "20" + offeringRow.AcademicYearID
        CourseDetails.Text = offeringRow.Code & " - " & offeringRow.Name

    End Sub

    Public Overrides Sub ValidateControl()

        If Not chkConfirm.Checked Then
            Dim v As New CustomValidator()
            v.ErrorMessage = "Please confirm that you have read the declaration above."
            v.IsValid = False
            Me.Page.Validators.Add(v)

            Me.ValidationSummary1.ShowSummary = True
        End If
    End Sub

    Protected Sub btnContinue_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnContinue.Click
        Me.Page.Validate()

        If Me.Page.IsValid Then

            If chkConsentToSMS.Checked Then
                WorkingData.ApplicationRequestRow.CanBeContactBySMS = True
            End If

            If chkGDPRAllowContactEmail.Checked Then
                WorkingData.ApplicationRequestRow.GDPRAllowContactByEmail = True
            End If

            If chkGDPRAllowContactPhone.Checked Then
                WorkingData.ApplicationRequestRow.GDPRAllowContactByPhone = True
            End If

            If chkAcceptMarketingConsent.Checked Then
                WorkingData.ApplicationRequestRow.AcceptMarketingConsent = True
            End If

            Server.Transfer(GetResourceValue("checkout_makepayment_aspx"))
        End If

    End Sub

End Class
