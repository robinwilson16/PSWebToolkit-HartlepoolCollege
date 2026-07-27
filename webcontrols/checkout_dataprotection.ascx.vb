Imports System.Linq
Imports CompassCC.ProSolution.PSWebEnrolmentKit

Partial Class checkout_dataprotection
    Inherits CheckoutBaseControl

    Public OfferingID As Integer
    Public AcademicYearID As String
    Public Course As OfferingRow

    Protected Overrides Sub OnLoad(e As EventArgs)
        MyBase.OnLoad(e)

        OfferingID = GetOfferingID()

        Course = OfferingDataTable.GetOfferingRowByID(OfferingID)

        AcademicYearID = Course.AcademicYearID

        Page.Title = "Declaration " & AcademicYearID & " | Hartlepool College of Further Education"

        WorkingData.EnrolmentRequestRow.ALSRequested = False

        If Not IsPostBack Then
            WorkingData.EnrolmentRequestRow.RestrictedUseAllowLearningOpportunities = False
            WorkingData.EnrolmentRequestRow.RestrictedUseAllowResearch = False
            WorkingData.EnrolmentRequestRow.RestrictedUseAllowContactByEmail = False
            WorkingData.EnrolmentRequestRow.RestrictedUseAllowContactByPost = False
            WorkingData.EnrolmentRequestRow.RestrictedUseAllowContactByTelephone = False
        End If

        If WorkingData.EnrolmentRequestRow.StudentDetailUserDefined34 = "True" Then
            fldConfirmUnderstandDataCollectionReasons.Checked = True
        ElseIf WorkingData.EnrolmentRequestRow.StudentDetailUserDefined34 = "False" Then
            fldConfirmUnderstandDataCollectionReasons.Checked = False
        End If

        If WorkingData.EnrolmentRequestRow.StudentDetailUserDefined35 = "True" Then
            fldDoNotRoutinelyContactParents.Checked = True
        ElseIf WorkingData.EnrolmentRequestRow.StudentDetailUserDefined35 = "False" Then
            fldDoNotRoutinelyContactParents.Checked = False
        End If

        Dim p As New PaymentSubmitter

        If p.ShouldTransferToPaymentSite AndAlso System.Configuration.ConfigurationManager.AppSettings("UsePayPal") = "1" Then
            btnContinue.ImageResource = "PayPalButton"
        End If
    End Sub

    Public Overrides Sub RenderControl(writer As HtmlTextWriter)

        'Show older guidance for learners enrolling to current year rather than next year
        If AcademicYearID <= "23/24" Then
            DFEPrivacyPolicyURL.HRef = "https://guidance.submit-learner-data.service.gov.uk/23-24/ilr/ilrprivacynotice"
            DFEPrivacyPolicyURL.InnerText = "https://guidance.submit-learner-data.service.gov.uk/23-24/ilr/ilrprivacynotice"
        ElseIf AcademicYearID <= "24/25" Then
            DFEPrivacyPolicyURL.HRef = "https://guidance.submit-learner-data.service.gov.uk/24-25/ilr/ilrprivacynotice"
            DFEPrivacyPolicyURL.InnerText = "https://guidance.submit-learner-data.service.gov.uk/24-25/ilr/ilrprivacynotice"
        ElseIf AcademicYearID <= "25/26" Then
            DFEPrivacyPolicyURL.HRef = "https://guidance.submit-learner-data.service.gov.uk/25-26/ilr/ilrprivacynotice"
            DFEPrivacyPolicyURL.InnerText = "https://guidance.submit-learner-data.service.gov.uk/25-26/ilr/ilrprivacynotice"
        End If

        MyBase.RenderControl(writer)
    End Sub

    Public Overrides Sub ValidateControl()

        'MyBase.ValidateControl()

        If String.IsNullOrEmpty(rblCriminalConviction.SelectedValue) Then
            Dim v As New CustomValidator With {
                .ErrorMessage = "Please confirm your criminal conviction status.",
                .IsValid = False
            }
            Me.Page.Validators.Add(v)
        End If

        If fldConfirmUnderstandDataCollectionReasons.Checked = False Then
            fldConfirmUnderstandDataCollectionReasonsValidator.ErrorMessage = "Please confirm you understand the reasons detailed throughout the enrolment form for the collection of your personal data and where you can find further details"
            fldConfirmUnderstandDataCollectionReasonsValidator.IsValid = False
            fldConfirmUnderstandDataCollectionReasonsValidator.CssClass = "error alert alert-danger"
            'fldConfirmUnderstandDataCollectionReasons.CssClass = "ErrorInput"
            fldConfirmUnderstandDataCollectionReasons.Style.Add("border", "1px solid red")
        End If

        If Not chkConfirm.Checked Then
            Dim v As New CustomValidator With {
                .ErrorMessage = "Please confirm that you have read the declaration above.",
                .IsValid = False
            }
            Me.Page.Validators.Add(v)
        End If

        If StudentSignature.Signature Is Nothing Then
            Dim v As New CustomValidator() With {
                        .ErrorMessage = "You must sign in the digital signature box.",
                        .IsValid = False
                    }
            Me.Page.Validators.Add(v)
        End If

        ' If Not Captcha.CaptchaValidate() Then
        '     Dim v As New CustomValidator() With {
        '                 .ErrorMessage = "You must successfully complete the CAPTCHA verification.",
        '                 .IsValid = False
        '             }
        '     Me.Page.Validators.Add(v)
        ' End If
    End Sub

    Protected Sub btnContinue_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnContinue.Click

        'Me.Page.Validate()

        Me.Page.Validate()
        If Page.Validators.Cast(Of BaseValidator)().Count(Function(v) Not v.IsValid) > 0 Then
            ScrollToBottom()
        End If

        If Me.Page.IsValid Then
            If rblCriminalConviction.SelectedValue = "1" Then
                WorkingData.EnrolmentRequestRow.CriminalConvictionID = "2"
            Else
                WorkingData.EnrolmentRequestRow.CriminalConvictionID = "3"
            End If

            If fldConfirmUnderstandDataCollectionReasons.Checked = True Then
                WorkingData.EnrolmentRequestRow.StudentDetailUserDefined34 = "True"
            ElseIf fldConfirmUnderstandDataCollectionReasons.Checked = False Then
                WorkingData.EnrolmentRequestRow.StudentDetailUserDefined34 = "False"
            End If

            If fldDoNotRoutinelyContactParents.Checked = True Then
                WorkingData.EnrolmentRequestRow.StudentDetailUserDefined35 = "True"
            ElseIf fldDoNotRoutinelyContactParents.Checked = False Then
                WorkingData.EnrolmentRequestRow.StudentDetailUserDefined35 = "False"
            End If

            If chkConsentToSMS.Checked Then
                WorkingData.EnrolmentRequestRow.CanBeContactBySMS = True
            End If

            If chkGDPRAllowContactEmail.Checked Then
                WorkingData.EnrolmentRequestRow.GDPRAllowContactByEmail = True
            End If

            If chkGDPRAllowContactPhone.Checked Then
                WorkingData.EnrolmentRequestRow.GDPRAllowContactByPhone = True
            End If

            If chkAcceptMarketingConsent.Checked Then
                WorkingData.EnrolmentRequestRow.AcceptMarketingConsent = True
            End If

            WorkingData.EnrolmentRequestRow.StudentSignature = StudentSignature.Signature

            Server.Transfer(GetResourceValue("checkout_makepayment_aspx"))
        End If

    End Sub

    Protected Sub ScrollToBottom()

        Dim strScript As New System.Text.StringBuilder

        strScript.Append("<script language='javascript'>")
        strScript.Append("try {")
        strScript.Append("window.scrollTo(0, 100000);")
        strScript.Append("} catch (e) {}")
        strScript.Append("</script>")

        Page.ClientScript.RegisterStartupScript(Me.GetType, "ScrollToBottom", strScript.ToString)

    End Sub

    Public Shared Function GetOfferingID() As Integer
        Dim offeringID As Integer

        If CInt(HttpContext.Current.Request.QueryString("OfferingID")) > 0 Then
            offeringID = CInt(HttpContext.Current.Request.QueryString("OfferingID"))
        ElseIf Not IsNothing(WorkingData.ShoppingCart.Items(0).OfferingID) Then
            offeringID = WorkingData.ShoppingCart.Items(0).OfferingID
        Else
            offeringID = Nothing
        End If

        Return offeringID
    End Function

End Class
