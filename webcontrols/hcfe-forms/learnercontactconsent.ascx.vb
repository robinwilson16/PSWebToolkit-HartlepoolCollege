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
Imports jSignature
Imports HartlepoolCollege.HCFEFormsLibrary
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary

Partial Class hcfe_forms_learnercontactconsent
    Inherits CheckoutBaseControl

    Public OfferingID As Integer
    Public AcademicYearID As String
    Public Course As OfferingRow

    Protected Overrides Sub OnLoad(ByVal e As System.EventArgs)
        MyBase.OnLoad(e)

        OfferingID = GetOfferingID()

        Course = OfferingDataTable.GetOfferingRowByID(OfferingID)

        AcademicYearID = Course.AcademicYearID

        Page.Title = "Learner Contact Consent Form " & AcademicYearID & " | Hartlepool College of Further Education"

        If Me.Page.Validators.Count > 0 Then
            ScrollToBottom()
        End If

        Dim HasEnrolments As Boolean = WorkingData.ShoppingCart IsNot Nothing AndAlso WorkingData.ShoppingCart.ContainsItemsOfType("Enrolment")

        'If user is completing form standalone, then hide steps & back button
        If Not HasEnrolments Then
            steps.Visible = False
            btnBack.Visible = False
            btnContinue.Text = "Submit"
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

    Public Overrides Sub RenderControl(writer As HtmlTextWriter)

        'Title - Contact 1
        Dim drpContact1TitleDropdown As DropDownList = drpContact1Title

        Dim titleMr1 = drpContact1TitleDropdown.Items.FindByValue("Mr")
        drpContact1TitleDropdown.Items.Remove(titleMr1)
        drpContact1TitleDropdown.Items.Insert(1, titleMr1)

        Dim titleMrs1 = drpContact1TitleDropdown.Items.FindByValue("Mrs")
        drpContact1TitleDropdown.Items.Remove(titleMrs1)
        drpContact1TitleDropdown.Items.Insert(2, titleMrs1)

        Dim titleMiss1 = drpContact1TitleDropdown.Items.FindByValue("Miss")
        drpContact1TitleDropdown.Items.Remove(titleMiss1)
        drpContact1TitleDropdown.Items.Insert(3, titleMiss1)

        Dim titleMs1 = drpContact1TitleDropdown.Items.FindByValue("Ms")
        drpContact1TitleDropdown.Items.Remove(titleMs1)
        drpContact1TitleDropdown.Items.Insert(4, titleMs1)

        'Title - Contact 2
        Dim drpContact2TitleDropdown As DropDownList = drpContact2Title

        Dim titleMr2 = drpContact2TitleDropdown.Items.FindByValue("Mr")
        drpContact2TitleDropdown.Items.Remove(titleMr2)
        drpContact2TitleDropdown.Items.Insert(1, titleMr2)

        Dim titleMrs2 = drpContact2TitleDropdown.Items.FindByValue("Mrs")
        drpContact2TitleDropdown.Items.Remove(titleMrs2)
        drpContact2TitleDropdown.Items.Insert(2, titleMrs2)

        Dim titleMiss2 = drpContact2TitleDropdown.Items.FindByValue("Miss")
        drpContact2TitleDropdown.Items.Remove(titleMiss2)
        drpContact2TitleDropdown.Items.Insert(3, titleMiss2)

        Dim titleMs2 = drpContact2TitleDropdown.Items.FindByValue("Ms")
        drpContact2TitleDropdown.Items.Remove(titleMs2)
        drpContact2TitleDropdown.Items.Insert(4, titleMs2)

        MyBase.RenderControl(writer)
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

            If String.IsNullOrEmpty(txtContact1Email.Text) And radContact1Type.SelectedValue = "1" Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - Email Address must not be blank for a parent/guardian.",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If


            If String.IsNullOrEmpty(radContact1ConsentForVisits.SelectedValue) And radContact1Type.SelectedValue = "1" Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Contact 1 - You must choose whether you consent to external visits or not.",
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

            'If radContact1Type.SelectedValue = "1" Then
            '    If GenerateSignatureBytesFromString(hidSigContact1.Value) Is Nothing And chkContact1AgreeToPGSMS.Checked Then
            '        Dim v As New CustomValidator() With {
            '    .ErrorMessage = "Contact 1 - Parent/Guardian must sign to agree to SMS contact",
            '    .IsValid = False
            '}
            '        Me.Page.Validators.Add(v)
            '    End If
            'End If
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

            'If radContact2Type.SelectedValue = "1" Then
            '    If GenerateSignatureBytesFromString(hidSigContact2.Value) Is Nothing And chkContact2AgreeToPGSMS.Checked Then
            '        Dim v As New CustomValidator() With {
            '        .ErrorMessage = "Contact 2 - Parent/Guardian must sign to agree to SMS contact",
            '        .IsValid = False
            '    }
            '        Me.Page.Validators.Add(v)
            '    End If
            'End If

        End If

        'Student Signature
        If sigStudent.Signature Is Nothing Then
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

    Private Sub btnContinue_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnContinue.Click

        Me.Page.Validate()

        If Me.Page.IsValid Then

            Dim CourseCode As String = String.Empty
            Dim IsWBL As Boolean?

            If WorkingData.ShoppingCart IsNot Nothing AndAlso WorkingData.ShoppingCart.ContainsItemsOfType("Enrolment") Then
                CourseCode = HartlepoolCollege.HCFESessionHandler.OfferingCode

                If HartlepoolCollege.HCFESessionHandler.IsWBLOffering Then
                    IsWBL = True
                End If
            End If

            If Not String.IsNullOrEmpty(Request.QueryString("IsWBL")) Then
                IsWBL = True
            End If

            Dim data As New LICForm.LICData With {
                .DateFormCompleted = Date.Now(),
                .AcademicYearID = AcademicYearID,
                .FirstForename = fldFirstForename.Value.ToString(),
                .Surname = fldSurname.Value.ToString(),
                .RefNo = txtRefNo.Text,
                .StudentSignature = sigStudent.Signature,
                .DateOfBirth = Convert.ToDateTime(fldDateOfBirth.Value),
                .CourseCode = CourseCode,
                .IsWBL = IsWBL,
                .IsRegisteredDisabled = CBool(IIf(radIsRegisteredDisabled.SelectedValue = "1", True, False)),
                .HasEHCPlan = CBool(IIf(radHasEHCPlan.SelectedValue = "1", True, False)),
                .DisabilityCategories = GetSelectedCBLValuesAsCommaSeperated(chklstDisabilityCategory),
                .MedicalCategories = GetSelectedCBLValuesAsCommaSeperated(chklstPhysicalHealth, chklstMentalHealth, chklstLearningAndInteraction, chklstAllergies),
                .HasEpiPen = CBool(IIf(radHasEpiPen.SelectedValue = "1", True, False)),
                .ReceivingMedicalAttentionMedication = CBool(IIf(radMedicalAttentionMedication.SelectedValue = "1", True, False)),
                .IsPregnant = CBool(IIf(radIsPregnant.SelectedValue = "1", True, False)),
                .OtherMedicalInfo = txtOtherMedicalInfo.Text,
                .ConsentToContactPG18Plus = CBool(IIf(rad18PlusConsentToContactPG.SelectedValue = "1", True, False)),
                .NoOfEmergencyContacts = CInt(drpNoOfContacts.SelectedValue),
                .Contact1TypeID = CInt(radContact1Type.SelectedValue),
                .Contact1FirstName = txtContact1FirstName.Text,
                .Contact1Surname = txtContact1Surname.Text,
                .Contact1AddressLine1 = txtContact1AddressLine1.Text,
                .Contact1AddressLine2 = txtContact1AddressLine2.Text,
                .Contact1AddressLine3 = txtContact1AddressLine3.Text,
                .Contact1AddressLine4 = txtContact1AddressLine4.Text,
                .Contact1PostcodeOut = GetPostcodeOut(txtContact1PostCode.Text),
                .Contact1PostcodeIn = GetPostcodeIn(txtContact1PostCode.Text),
                .Contact1Tel = txtContact1Tel.Text,
                .Contact1MobileTel = txtContact1MobileTel.Text,
                .Contact1Email = txtContact1Email.Text,
                .Contact1RelationshipID = CInt(drpContact1Relationship.SelectedValue),
                .Contact1IsLivingWithContact = CBool(IIf(radContact1LivingWith.SelectedValue = "1", True, False)),
                .Contact1ConsentForVisits = CBool(IIf(radContact1ConsentForVisits.SelectedValue = "1", True, IIf(radContact1Type.SelectedValue = "1", False, Nothing)))
            }

            If drpNoOfContacts.SelectedItem.Value = "2" Then
                With data
                    .Contact2TypeID = CInt(radContact2Type.SelectedValue)
                    .Contact2FirstName = txtContact2FirstName.Text
                    .Contact2Surname = txtContact2Surname.Text
                    .Contact2AddressLine1 = txtContact2AddressLine1.Text
                    .Contact2AddressLine2 = txtContact2AddressLine2.Text
                    .Contact2AddressLine3 = txtContact2AddressLine3.Text
                    .Contact2AddressLine4 = txtContact2AddressLine4.Text
                    .Contact2PostcodeOut = GetPostcodeOut(txtContact2PostCode.Text)
                    .Contact2PostcodeIn = GetPostcodeIn(txtContact2PostCode.Text)
                    .Contact2Tel = txtContact2Tel.Text
                    .Contact2MobileTel = txtContact2MobileTel.Text
                    .Contact2Email = txtContact2Email.Text
                    .Contact2RelationshipID = CInt(IIf(String.IsNullOrEmpty(drpContact2Relationship.SelectedValue), 0, drpContact2Relationship.SelectedValue))
                    .Contact2IsLivingWithContact = CBool(IIf(String.IsNullOrEmpty(radContact2LivingWith.SelectedValue), True, False))
                End With

            End If

            data.WriteToDB()

            Session.Remove("CAPTCHAPass")

            If WorkingData.ShoppingCart IsNot Nothing AndAlso WorkingData.ShoppingCart.ContainsItemsOfType("Enrolment") Then
                HartlepoolCollege.HCFESessionHandler.MedDecCompleted = True
                Response.Redirect(Resources.Resource.checkout_dataprotection_aspx)
                'Select Case HartlepoolCollege.HCFESessionHandler.AcademicYearID
                '    Case "22/23"
                '        Response.Redirect(Resources.Resource.checkout_dataprotection_2324_aspx)
                '    Case "21/22"
                '        Response.Redirect(Resources.Resource.checkout_dataprotection_2122_aspx)
                '    Case "20/21"
                '        Response.Redirect(Resources.Resource.checkout_dataprotection_2021_aspx)
                '    Case Else
                '        Response.Redirect(Resources.Resource.checkout_dataprotection_2324_aspx)
                'End Select
            Else
                Response.Redirect(Resources.Resource.hcfe_forms_thankyou)
            End If

        End If

    End Sub

    Private Sub btnBack_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnBack.Click

        If WorkingData.ShoppingCart IsNot Nothing AndAlso WorkingData.ShoppingCart.ContainsItemsOfType("Enrolment") Then
            Response.Redirect(Resources.Resource.checkout_employment)
            'Select Case HartlepoolCollege.HCFESessionHandler.AcademicYearID
            '    Case "22/23"
            '        Response.Redirect(Resources.Resource.checkout_employment_2324)
            '    Case "21/22"
            '        Response.Redirect(Resources.Resource.checkout_employment_2122)
            '    Case "20/21"
            '        Response.Redirect(Resources.Resource.checkout_employment_2021)
            '    Case Else
            '        Response.Redirect(Resources.Resource.checkout_employment_2324)
            'End Select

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


    Private Function GetSelectedCBLValuesAsCommaSeperated(ParamArray cbls As CheckBoxList()) As String

        Dim strSelectedCategories As String = String.Empty
        For Each cbl As CheckBoxList In cbls
            For i As Integer = 0 To cbl.Items.Count - 1
                If cbl.Items(i).Selected Then
                    If Len(strSelectedCategories) = 0 Then
                        strSelectedCategories &= cbl.Items(i).Value
                    Else
                        strSelectedCategories &= "," & cbl.Items(i).Value
                    End If
                End If
            Next
        Next

        Return strSelectedCategories

    End Function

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
