Option Explicit On
Option Strict On

Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports System.Data
Imports System.Data.SqlClient
Imports System.Configuration
Imports System.IO
Imports System.Net
Imports System.Web.Script.Serialization
Imports HartlepoolCollege.HCFEFormsLibrary
Imports HCFEFormsLibrary

Partial Class hcfe_forms_selfdeclaration
    Inherits CheckoutBaseControl

    Public OfferingID As Integer
    Public AcademicYearID As String
    Public Course As OfferingRow

    Protected Overrides Sub OnLoad(ByVal e As System.EventArgs)
        MyBase.OnLoad(e)

        OfferingID = GetOfferingID()

        Course = OfferingDataTable.GetOfferingRowByID(OfferingID)

        AcademicYearID = Course.AcademicYearID

        Page.Title = "Self Declaration " & AcademicYearID & " | Hartlepool College of Further Education"

        If Me.Page.Validators.Count > 0 Then
            ScrollToBottom()
        End If

        Dim HasEnrolments As Boolean = WorkingData.ShoppingCart IsNot Nothing AndAlso WorkingData.ShoppingCart.ContainsItemsOfType("Enrolment")

        If Not String.IsNullOrEmpty(Request.QueryString("StudentRef")) Then
            txtRefNo.Text = Request.QueryString("StudentRef")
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

    Public Overrides Sub ValidateControl()

        'Validate boxes

        'Benefit Type List
        If Not String.IsNullOrEmpty(radListBenefitType.SelectedValue) Then

            If radListBenefitType.Items.FindByValue("4").Selected Then
                If String.IsNullOrEmpty(chkListOtherBenefit.SelectedValue) Then
                    Dim v As New CustomValidator() With {
                        .ErrorMessage = "Please select the type of 'Other State Benefit' you are receiving",
                        .IsValid = False
                    }
                    Me.Page.Validators.Add(v)
                End If
            End If
        Else
            Dim v As New CustomValidator() With {
                .ErrorMessage = "You must select a benefit type",
                .IsValid = False
            }
            Me.Page.Validators.Add(v)
        End If

        'Other Benefit List
        If chkListOtherBenefit.Items.FindByValue("OS").Selected Then
            If Not Len(txtOtherStateBenefit.Text) = 0 Then
                If Not Len(txtOtherStateBenefit.Text) >= 70 Then
                    If Not Regex.Match(txtOtherStateBenefit.Text, "^[a-zA-Z\d\-\s]+$").Success Then
                        Dim v As New CustomValidator() With {
                            .ErrorMessage = "Other State Benefit contains invalid characters.",
                            .IsValid = False
                        }
                        Me.Page.Validators.Add(v)
                    End If
                Else
                    Dim v As New CustomValidator() With {
                        .ErrorMessage = "Other State Benefit text is too long.",
                        .IsValid = False
                    }
                    Me.Page.Validators.Add(v)
                End If
            Else
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "As you have selected other state benefit, you must enter the type in the text box provided",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If
        End If

        'Ref No
        Dim strCheckRefNo As String = FormatStudentNumber(txtRefNo.Text)
        If Len(txtRefNo.Text) > 0 Then
            If Len(strCheckRefNo) <= 13 Then
                If Not Regex.Match(strCheckRefNo, "^\d+$").Success Then
                    Dim v As New CustomValidator() With {
                        .ErrorMessage = "Student number is invalid",
                        .IsValid = False
                    }
                    Me.Page.Validators.Add(v)
                End If
            Else
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Student number is too long",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If
        End If

        'Date of Birth
        If Not Len(datepicker.Value.ToString) = 0 Then
            If Not Regex.Match(datepicker.Value.ToString, "^\d{1,2}\/\d{1,2}\/\d{4}$").Success Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Date of Birth is not valid. Please enter as: dd/MM/yyyy (e.g. 01/01/1990)",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If
        Else
            Dim v As New CustomValidator() With {
                .ErrorMessage = "Date of Birth must not be blank",
                .IsValid = False
            }
            Me.Page.Validators.Add(v)
        End If

        'File Upload
        If flupBenefitEvidence.HasFile Then
            Dim hfc As HttpFileCollection = Request.Files

            If hfc.Count <= 5 Then
                For i As Integer = 0 To hfc.Count - 1
                    Dim hpf As HttpPostedFile = hfc(i)

                    If Not hpf.ContentLength > 0 Then
                        Dim v As New CustomValidator() With {
                            .ErrorMessage = "You have uploaded an invalid file. This file may be corrupt or empty. File at fault: " & hfc(i).FileName,
                            .IsValid = False
                          }
                        Me.Page.Validators.Add(v)
                    End If

                    'If file is bigger than 10MB
                    If hpf.ContentLength > 10485760 Then
                        Dim v As New CustomValidator() With {
                             .ErrorMessage = "The file you have uploaded is too big. The limit is 10MB. File at fault: " & hfc(i).FileName,
                            .IsValid = False
                         }
                        Me.Page.Validators.Add(v)
                    End If

                    If Not Regex.Match(hfc(i).FileName, "(.*?)\.(jpg|jpeg|png|gif|doc|docx|pdf|JPG|JPEG|PNG|GIF|DOC|DOCX|PDF)$").Success Then
                        Dim v As New CustomValidator() With {
                             .ErrorMessage = "The file type you have tried to upload is not allowed. The following files are allowed: jpg, jpeg, png, gif, doc, docx, pdf at a limit of 10MB per file. File at fault: " & hfc(i).FileName,
                            .IsValid = False
                         }
                        Me.Page.Validators.Add(v)
                    End If

                Next
            Else
                Dim v As New CustomValidator() With {
                        .ErrorMessage = "You can only upload a maximum of 5 files. Maximum file size limit: 10MB",
                        .IsValid = False
                    }
                Me.Page.Validators.Add(v)
            End If

        Else
            Dim v As New CustomValidator() With {
                        .ErrorMessage = "You must upload at least one file to evidence your benefits. A maximum of 5 files can be uploaded. Maximum file size limit: 10MB",
                        .IsValid = False
                    }
            Me.Page.Validators.Add(v)
        End If

        'Student Signature
        If StudentSignature.Signature Is Nothing Then
            Dim v As New CustomValidator() With {
                        .ErrorMessage = "You must sign in the digital signature box.",
                        .IsValid = False
                    }
            Me.Page.Validators.Add(v)
        End If

        ' If Session("CAPTCHAPass") Is Nothing Then
        '     If Not Captcha.CaptchaValidate() Then
        '         Dim v As New CustomValidator() With {
        '                     .ErrorMessage = "You must successfully complete the CAPTCHA verification.",
        '                     .IsValid = False
        '                 }
        '         Me.Page.Validators.Add(v)
        '     Else
        '         Session("CAPTCHAPass") = "true"
        '     End If
        ' End If

    End Sub

    Public Overrides Sub RenderControl(writer As HtmlTextWriter)

        'Show older guidance for learners enrolling to current year rather than next year
        If AcademicYearID <= "23/24" Then
            Dim benefitTypeUC = radListBenefitType.Items.FindByValue("3")
            benefitTypeUC.Text = "I/We receive Universal Credit, and earn less than 16 times the NMW a week or &pound;617 a month (individual) or &pound;988 (household claims)"

            benefitLabelUC1.Text = "Universal Credit (UC) statement printout or screen print displaying the value of take home pay (&pound;0-&pound;617 individual claims, &pound;988 household claims), date of the evidence covers the day prior to course start date/enrolment date"
            benefitLabelUC2.Text = "Universal Credit statements that evidence take home pay greater than &pound;617 a month per individual/&pound;988 for household claims"


            Dim benefitTypeOther = radListBenefitType.Items.FindByValue("4")
            benefitTypeOther.Text = "I am in receipt of another state benefit (not listed above) and earn less than 16 times the NMW a week or &pound;617 a month (individual) or &pound;988 (household claims) and want to be employed or progress into more sustainable employment."

            benefitLabelOther.Text = "Payslips for the last six months for those learners who are employed and earn 16 times less than the NMW a week or &pound;617 a month"


            Dim benefitTypeLW = radListBenefitType.Items.FindByValue("5")
            benefitTypeLW.Text = "I am employed and/or self-employed and my annual gross salary is less than &pound;20,319, or &pound;33,210 if you are a Tees Valley Resident"

            benefitLabelLW.Text = "I am employed and/or self-employed and my annual gross salary is less than &pound;20,319, or &pound;33,210 if you are a Tees Valley Resident"

        ElseIf AcademicYearID <= "24/25" Then
            Dim benefitTypeLW = radListBenefitType.Items.FindByValue("5")
            benefitTypeLW.Text = "I am employed and/or self-employed and my annual gross salary is less than &pound;25,000, or &pound;33,210 if you are a Tees Valley Resident"

            benefitLabelLW.Text = "I am employed and/or self-employed and my annual gross salary is less than &pound;25,000, or &pound;33,210 if you are a Tees Valley Resident"

        ElseIf AcademicYearID <= "25/26" Then
            Dim benefitTypeLW = radListBenefitType.Items.FindByValue("5")
            benefitTypeLW.Text = "I am employed and/or self-employed and my annual gross salary is annual gross salary is less than &pound;33,210 (for Tees Valley resident), &pound;25,750 (for non-devolved areas) or &pound;30,000 (North East Combined Authority resident)"

            benefitLabelLW.Text = "I am employed and/or self-employed and my annual gross salary is less than &pound;33,210 (for Tees Valley resident), &pound;25,750 (for non-devolved areas) or &pound;30,000 (North East Combined Authority resident)"

        End If

        MyBase.RenderControl(writer)
    End Sub

    Private Sub btnContinue_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnContinue.Click

        Me.Page.Validate()

        If Me.Page.IsValid Then

            Dim data As New SelfDec.SelfDecData With {
                .DateFormCompleted = Date.Now(),
                .AcademicYearID = AcademicYearID,
                .FirstForename = txtFirstName.Value.ToString(),
                .Surname = txtSurname.Value.ToString(),
                .OtherForenames = txtOtherForenames.Value.ToString(),
                .RefNo = txtRefNo.Text,
                .DateOfBirth = Convert.ToDateTime(datepicker.Value),
                .StudentSignature = StudentSignature.Signature,
                .BenefitTypeID = CInt(radListBenefitType.SelectedValue),
                .OtherBenefitIncSupp = CBool(IIf(chkListOtherBenefit.Items.FindByValue("IS").Selected, True, False)),
                .OtherBenefitCounTax = CBool(IIf(chkListOtherBenefit.Items.FindByValue("CT").Selected, True, False)),
                .OtherBenefitWorkCred = CBool(IIf(chkListOtherBenefit.Items.FindByValue("WT").Selected, True, False)),
                .OtherBenefitState = CBool(IIf(chkListOtherBenefit.Items.FindByValue("OS").Selected, True, False)),
                .OtherBenefitStateText = txtOtherStateBenefit.Text
            }

            data.WriteToDB()

            SelfDec.WriteSelfDecEvidenceUpload(data.x_SelfDecID, Request.Files)

            Session.Remove("CAPTCHAPass")
            If Convert.ToString(Session("NeedsToCompleteSelfDecEnrolment")) = "true" Then
                Session.Remove("NeedsToCompleteSelfDecEnrolment")
                Response.Redirect(Resources.Resource.checkout_enrolments4_aspx)
            Else
                Response.Redirect(Resources.Resource.hcfe_forms_thankyou)
            End If
        End If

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
