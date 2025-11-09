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
Imports System.Security.Principal
Imports HartlepoolCollege.HCFEFormsLibrary
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary

Partial Class hcfe_forms_LearnerInformationContactForm
    Inherits CheckoutBaseControl

    Protected Overrides Sub OnLoad(ByVal e As System.EventArgs)

        If Me.Page.Validators.Count > 0 Then
            ScrollToBottom()
        End If

        Dim HasEnrolments As Boolean = WorkingData.ShoppingCart IsNot Nothing AndAlso WorkingData.ShoppingCart.ContainsItemsOfType("Enrolment")

        'If user is completing form standalone, then hide steps & back button
        If Not HasEnrolments Then
            steps.Visible = False
            btnBack.Visible = False
            btnSubmit.Text = "Submit"
        End If

        If Not Me.IsPostBack Then
            PopulateDisabilityCategories()
            PopulateNoOfContactsDropdown()
            PopulateTitleDropdowns()
            PopulateContactRelationshipDropdowns()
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

        If String.IsNullOrEmpty(radIsRegisteredDisabled.SelectedValue) Then
            Dim v As New CustomValidator() With {
                .ErrorMessage = "You must specify if you are registered as disabled or not.",
                .IsValid = False
            }
            Me.Page.Validators.Add(v)
        End If

        If String.IsNullOrEmpty(radHasEHCPlan.SelectedValue) Then
            Dim v As New CustomValidator() With {
                .ErrorMessage = "You must specify if you do/do not have an Education Health Care Plan.",
                .IsValid = False
            }
            Me.Page.Validators.Add(v)
        End If

        If String.IsNullOrEmpty(radHasEpiPen.SelectedValue) Then
            Dim v As New CustomValidator() With {
                .ErrorMessage = "You must specify if you do/do not have an EpiPen.",
                .IsValid = False
            }
            Me.Page.Validators.Add(v)
        End If

        If String.IsNullOrEmpty(radMedicalAttentionMedication.SelectedValue) Then
            Dim v As New CustomValidator() With {
                .ErrorMessage = "You must specify if you are/are not receiving medical attention or taking medication.",
                .IsValid = False
            }
            Me.Page.Validators.Add(v)
        End If

        If String.IsNullOrEmpty(radIsPregnant.SelectedValue) Then
            Dim v As New CustomValidator() With {
                .ErrorMessage = "You must specify if you are/are not pregnant.",
                .IsValid = False
            }
            Me.Page.Validators.Add(v)
        End If

        ' Contacts
        If String.IsNullOrEmpty(drpNoOfContacts.SelectedValue) Then
            Dim v As New CustomValidator() With {
                .ErrorMessage = "You must specify at least one emergency contact",
                .IsValid = False
            }
            Me.Page.Validators.Add(v)
        End If

        If drpNoOfContacts.SelectedValue = "1" Or drpNoOfContacts.SelectedValue = "2" Then

            'Contact 1
            If String.IsNullOrEmpty(radContact1Type.SelectedValue) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - You must specify the contact type",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(txtContact1FirstName.Text) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - First name cannot be blank",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(txtContact1Surname.Text) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - Surname cannot be blank",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(txtContact1AddressLine1.Text) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - Address Line 1 cannot be blank",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(txtContact1AddressLine3.Text) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - Town cannot be blank",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(txtContact1PostCode.Text) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - Postcode cannot be blank",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            ElseIf Not Regex.Match(txtContact1PostCode.Text, "^([Gg][Ii][Rr]�0[Aa]{2})|((([A-Za-z][0-9]{1,2})|(([A-Za-z][A-Ha-hJ-Yj-y][0-9]{1,2})|(([A-Za-z][0-9][A-Za-z])|([A-Za-z][A-Ha-hJ-Yj-y][0-9][A-Za-z]?))))\s?[0-9][A-Za-z]{2})$").Success Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - Postcode is not valid",
                    .IsValid = False
                 }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(txtContact1Tel.Text) And String.IsNullOrEmpty(txtContact1MobileTel.Text) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - You must specify either a home or mobile telephone number",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            ElseIf Not String.IsNullOrEmpty(txtContact1MobileTel.Text) AndAlso Not Regex.Match(txtContact1MobileTel.Text, "^07[0-9]{3}\s*[0-9]{6}$").Success Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - Mobile number is not valid",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(drpContact1Relationship.SelectedValue) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - You must specify the contact's relationship to you",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(radContact1LivingWith.SelectedValue) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - You must specify if you do/do not live with the contact",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If radContact1Type.SelectedValue = "1" Then
                If GenerateSignatureBytesFromString(hidSigContact1.Value) Is Nothing And chkContact1AgreeToPGSMS.Checked Then
                    Dim v As New CustomValidator() With {
                .ErrorMessage = "Contact 1 - Parent/Guardian must sign to agree to SMS contact",
                .IsValid = False
            }
                    Me.Page.Validators.Add(v)
                End If
            End If
        End If

        'Contact 2
        If drpNoOfContacts.SelectedValue = "2" Then

            'Contact 1
            If String.IsNullOrEmpty(radContact2Type.SelectedValue) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 2 - You must specify the contact type",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(txtContact2FirstName.Text) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 2 - First name cannot be blank",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(txtContact2Surname.Text) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 2 - Surname cannot be blank",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(txtContact2AddressLine1.Text) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 2 - Address Line 1 cannot be blank",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(txtContact2AddressLine3.Text) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 2 - Town cannot be blank",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(txtContact2PostCode.Text) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 2 - Postcode cannot be blank",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            ElseIf Not Regex.Match(txtContact2PostCode.Text, "^([Gg][Ii][Rr]�0[Aa]{2})|((([A-Za-z][0-9]{1,2})|(([A-Za-z][A-Ha-hJ-Yj-y][0-9]{1,2})|(([A-Za-z][0-9][A-Za-z])|([A-Za-z][A-Ha-hJ-Yj-y][0-9][A-Za-z]?))))\s?[0-9][A-Za-z]{2})$").Success Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 2 - Postcode is not valid",
                    .IsValid = False
                 }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(txtContact2Tel.Text) And String.IsNullOrEmpty(txtContact1MobileTel.Text) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 2 - You must specify either a home or mobile telephone number",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            ElseIf Not String.IsNullOrEmpty(txtContact2MobileTel.Text) AndAlso Not Regex.Match(txtContact2MobileTel.Text, "^07[0-9]{3}\s*[0-9]{6}$").Success Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 2 - Mobile number is not valid",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(drpContact2Relationship.SelectedValue) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 2 - You must specify the contact's relationship to you",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If String.IsNullOrEmpty(radContact2LivingWith.SelectedValue) Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 2 - You must specify if you do/do not live with the contact",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

            If radContact2Type.SelectedValue = "1" Then
                If GenerateSignatureBytesFromString(hidSigContact2.Value) Is Nothing And chkContact2AgreeToPGSMS.Checked Then
                    Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 2 - Parent/Guardian must sign to agree to SMS contact",
                    .IsValid = False
                }
                    Me.Page.Validators.Add(v)
                End If
            End If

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

    Private Sub btnSubmit_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnSubmit.Click

        Me.Page.Validate()

        If Me.Page.IsValid Then

            LICForm.WriteLICData(Date.Now(),
                                 "19/20",
                                 fldFirstForename.Value.ToString,
                                 fldSurname.Value.ToString,
                                 txtRefNo.Text,
                                 StudentSignature.Signature,
                                 Convert.ToDateTime(fldDateOfBirth.Value),
                                 CBool(IIf(radIsRegisteredDisabled.SelectedValue = "1", True, False)),
                                 CBool(IIf(radHasEHCPlan.SelectedValue = "1", True, False)),
                                 GetSelectedDisabilityCategories(),
                                 CBool(IIf(radHasEpiPen.SelectedValue = "1", True, False)),
                                 CBool(IIf(radMedicalAttentionMedication.SelectedValue = "1", True, False)),
                                 CBool(IIf(radIsPregnant.SelectedValue = "1", True, False)),
                                 txtOtherMedicalInfo.Text,
                                 CBool(IIf(rad18PlusConsentToContactPG.SelectedValue = "1", True, False)),
                                 CInt(drpNoOfContacts.SelectedValue),
                                 CInt(radContact1Type.SelectedValue),
                                 txtContact1FirstName.Text,
                                 txtContact1Surname.Text,
                                 txtContact1AddressLine1.Text,
                                 txtContact1AddressLine2.Text,
                                 txtContact1AddressLine3.Text,
                                 txtContact1AddressLine4.Text,
                                 GetPostcodeOut(txtContact1PostCode.Text),
                                 GetPostcodeIn(txtContact1PostCode.Text),
                                 txtContact1Tel.Text,
                                 txtContact1MobileTel.Text,
                                 txtContact1Email.Text,
                                 CInt(drpContact1Relationship.SelectedValue),
                                 CBool(IIf(radContact1LivingWith.SelectedValue = "1", True, False)),
                                 CBool(IIf(chkContact1AgreeToPGSMS.Checked, True, False)),
                                 GenerateSignatureBytesFromString(hidSigContact1.Value),
                                 CInt(IIf(String.IsNullOrEmpty(radContact2Type.SelectedValue), "0", radContact2Type.SelectedValue)),
                                 txtContact2FirstName.Text,
                                 txtContact2Surname.Text,
                                 txtContact2AddressLine1.Text,
                                 txtContact2AddressLine2.Text,
                                 txtContact2AddressLine3.Text,
                                 txtContact2AddressLine4.Text,
                                 GetPostcodeOut(txtContact2PostCode.Text),
                                 GetPostcodeIn(txtContact2PostCode.Text),
                                 txtContact2Tel.Text,
                                 txtContact2MobileTel.Text,
                                 txtContact2Email.Text,
                                 CInt(IIf(String.IsNullOrEmpty(drpContact2Relationship.SelectedValue), 0, drpContact2Relationship.SelectedValue)),
                                 CBool(IIf(String.IsNullOrEmpty(radContact2LivingWith.SelectedValue), True, False)),
                                 CBool(IIf(chkContact2AgreeToPGSMS.Checked, True, False)),
                                 GenerateSignatureBytesFromString(hidSigContact2.Value)
                                 )

            Session.Remove("CAPTCHAPass")


            If WorkingData.ShoppingCart IsNot Nothing AndAlso WorkingData.ShoppingCart.ContainsItemsOfType("Enrolment") Then
                HartlepoolCollege.HCFESessionHandler.MedDecCompleted = True
                Select Case HartlepoolCollege.HCFESessionHandler.AcademicYearID
                    Case "20/21"
                        Response.Redirect(Resources.Resource.checkout_dataprotection_2021_aspx)
                    Case Else
                        Response.Redirect(Resources.Resource.checkout_dataprotection_aspx)
                End Select
            Else
                Response.Redirect(Resources.Resource.hcfe_forms_thankyou)
            End If

        End If

    End Sub

    Private Sub btnBack_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnBack.Click

        If WorkingData.ShoppingCart IsNot Nothing AndAlso WorkingData.ShoppingCart.ContainsItemsOfType("Enrolment") Then
            Select Case HartlepoolCollege.HCFESessionHandler.AcademicYearID
                Case "20/21"
                    Response.Redirect(Resources.Resource.checkout_employment_2021)
                Case Else
                    Response.Redirect(Resources.Resource.checkout_employment)
            End Select

        End If

    End Sub

    Private Sub PopulateDisabilityCategories()

        Dim tblDisabilityCategory As DisabilityCategoryDataTable = GetDisabilityCategoriesDataTable()

        chklstDisabilityCategory.DataSource = tblDisabilityCategory
        chklstDisabilityCategory.DataTextField = "Description"
        chklstDisabilityCategory.DataValueField = "DisabilityCategoryID"
        chklstDisabilityCategory.DataBind()


    End Sub

    Private Sub PopulateNoOfContactsDropdown()

        drpNoOfContacts.Items.Insert(0, New ListItem(String.Empty, String.Empty))
        drpNoOfContacts.Items.Add(New ListItem("One", "1"))
        drpNoOfContacts.Items.Add(New ListItem("Two", "2"))

    End Sub

    Private Sub PopulateTitleDropdowns()

        Dim tblTitle As TitleDataTable = GetTitleDataTable()

        drpContact1Title.DataSource = tblTitle
        drpContact1Title.DataTextField = "Title"
        drpContact1Title.DataValueField = "Title"
        drpContact1Title.DataBind()

        drpContact1Title.Items.Insert(0, New ListItem(String.Empty, String.Empty))

        drpContact2Title.DataSource = tblTitle
        drpContact2Title.DataTextField = "Title"
        drpContact2Title.DataValueField = "Title"
        drpContact2Title.DataBind()
        drpContact2Title.Items.Insert(0, New ListItem(String.Empty, String.Empty))

    End Sub

    Private Sub PopulateContactRelationshipDropdowns()

        Dim tblStudentContactRelationship As StudentContactRelationshipDataTable = GetStudentContactRelationshipDataTable()

        drpContact1Relationship.DataSource = tblStudentContactRelationship
        drpContact1Relationship.DataTextField = "Description"
        drpContact1Relationship.DataValueField = "StudentContactRelationshipID"
        drpContact1Relationship.DataBind()
        drpContact1Relationship.Items.Insert(0, New ListItem(String.Empty, String.Empty))

        drpContact2Relationship.DataSource = tblStudentContactRelationship
        drpContact2Relationship.DataTextField = "Description"
        drpContact2Relationship.DataValueField = "StudentContactRelationshipID"
        drpContact2Relationship.DataBind()
        drpContact2Relationship.Items.Insert(0, New ListItem(String.Empty, String.Empty))

    End Sub


    Private Function GetSelectedDisabilityCategories() As String

        Dim strDisabilityCategories As String = String.Empty

        For i As Integer = 0 To chklstDisabilityCategory.Items.Count - 1
            If chklstDisabilityCategory.Items(i).Selected Then
                If Len(strDisabilityCategories) = 0 Then
                    strDisabilityCategories &= chklstDisabilityCategory.Items(i).Value
                Else
                    strDisabilityCategories &= "," & chklstDisabilityCategory.Items(i).Value
                End If
            End If
        Next

        Return strDisabilityCategories

    End Function

End Class
