Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports CompassCC.ProSolution.Business
Imports CompassCC.CCCSystem.CCCCommon
Imports System.Runtime.Remoting.Messaging
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary

Partial Class webcontrols_checkout_employment
    Inherits CheckoutBaseControl

    Public OfferingID As Integer
    Public AcademicYearID As String
    Public Course As OfferingRow

    Protected Overrides Sub OnLoad(e As EventArgs)
        MyBase.OnLoad(e)

        OfferingID = GetOfferingID()

        Course = OfferingDataTable.GetOfferingRowByID(OfferingID)

        AcademicYearID = Course.AcademicYearID

        Page.Title = "Employment Details " & AcademicYearID & " | Hartlepool College of Further Education"



        If Not IsPostBack Then
            postcode.Value = WorkingData.EnrolmentRequestRow.EmployerPostcodeOut & WorkingData.EnrolmentRequestRow.EmployerPostcodeIn
            PopulateLengthOfEmploymentDropDown()
            PopulateLengthOfUnemploymentDropDown()
            If Not String.IsNullOrEmpty(WorkingData.EnrolmentRequestEmploymentHistoryRow.LengthOfEmploymentID) Then
                drpLengthOfEmployment.SelectedIndex = drpLengthOfEmployment.Items.IndexOf(drpLengthOfEmployment.Items.FindByValue(WorkingData.EnrolmentRequestEmploymentHistory(0).LengthOfEmploymentID))
            End If
            If Not String.IsNullOrEmpty(WorkingData.EnrolmentRequestEmploymentHistoryRow.LengthOfUnemploymentID) Then
                drpLengthOfUnemployment.SelectedIndex = drpLengthOfUnemployment.Items.IndexOf(drpLengthOfUnemployment.Items.FindByValue(WorkingData.EnrolmentRequestEmploymentHistory(0).LengthOfUnemploymentID))
            End If
        End If


    End Sub

    Private Sub PopulateLengthOfUnemploymentDropDown()

        'Custom sub for populating Length of Unemployment box (fixes sort order to make sense)

        drpLengthOfUnemployment.DataSource = GetLengthOfUnemploymentDataTable()
        drpLengthOfUnemployment.DataTextField = "Description"
        drpLengthOfUnemployment.DataValueField = "LengthOfUnemploymentID"
        drpLengthOfUnemployment.DataBind()

        'Add blank entry at the top
        drpLengthOfUnemployment.Items.Insert(0, New ListItem(String.Empty, String.Empty))

    End Sub

    Private Sub PopulateLengthOfEmploymentDropDown()

        'Custom sub for populating Length of Employment box (fixes sort order to make sense)

        drpLengthOfEmployment.DataSource = GetLengthOfEmploymentDataTable()
        drpLengthOfEmployment.DataTextField = "Description"
        drpLengthOfEmployment.DataValueField = "LengthOfEmploymentID"
        drpLengthOfEmployment.DataBind()

        'Add blank entry at the top
        drpLengthOfEmployment.Items.Insert(0, New ListItem(String.Empty, String.Empty))

    End Sub

    Public Overrides Sub ValidateControl()
        'MyBase.ValidateControl()


        Select Case WorkingData.EnrolmentRequestEmploymentHistoryRow.EmploymentStatusID
            Case "10"
                If Len(WorkingData.EnrolmentRequestEmploymentHistoryRow.EmploymentIntensityID) = 0 Then
                    Dim v As New CustomValidator With {
                        .IsValid = False,
                        .ErrorMessage = "If Employment Status is 'In Paid Employment', then Employment Intensity must be completed."
                    }
                    Me.Page.Validators.Add(v)
                    ValidationSummary1.ShowSummary = True
                End If
                If Len(drpLengthOfEmployment.SelectedValue) = 0 Then
                    Dim v As New CustomValidator With {
                        .IsValid = False,
                        .ErrorMessage = "If Employment Status is 'In Paid Employment', then Length of Employment must be completed."
                    }
                    Me.Page.Validators.Add(v)
                    ValidationSummary1.ShowSummary = True
                End If
                If Len(WorkingData.EnrolmentRequestEmploymentHistoryRow.DateFrom) = 0 Then
                    Dim v As New CustomValidator With {
                        .IsValid = False,
                        .ErrorMessage = "If Employment Status is 'In Paid Employment', you must enter your employment start date."
                    }
                    Me.Page.Validators.Add(v)
                    ValidationSummary1.ShowSummary = True
                End If
                If Len(WorkingData.EnrolmentRequestRow.EmployerName) = 0 Then
                    Dim v As New CustomValidator With {
                        .IsValid = False,
                        .ErrorMessage = "If Employment Status is 'In Paid Employment', then Employer Name must be completed."
                    }
                    Me.Page.Validators.Add(v)
                    ValidationSummary1.ShowSummary = True
                End If
                If Len(WorkingData.EnrolmentRequestRow.EmployerAddress1) = 0 Then
                    Dim v As New CustomValidator With {
                        .IsValid = False,
                        .ErrorMessage = "If Employment Status is 'In Paid Employment', then Employer Address 1 must be completed."
                    }
                    Me.Page.Validators.Add(v)
                    ValidationSummary1.ShowSummary = True
                End If
                If Len(postcode.Value) = 0 Then
                    Dim v As New CustomValidator With {
                        .IsValid = False,
                        .ErrorMessage = "If Employment Status is 'In Paid Employment', then Employer Postcode must be completed."
                    }
                    Me.Page.Validators.Add(v)
                    ValidationSummary1.ShowSummary = True
                End If
            Case "11"
                If Len(WorkingData.EnrolmentRequestEmploymentHistoryRow.BenefitStatusIndicatorID) = 0 Then
                    Dim v As New CustomValidator With {
                        .IsValid = False,
                        .ErrorMessage = "If Employment Status is 'Unemployed, looking for work and available to start work', then Benefit Status Indicator must be completed."
                    }
                    Me.Page.Validators.Add(v)
                    ValidationSummary1.ShowSummary = True
                End If
                If Len(drpLengthOfUnemployment.SelectedValue) = 0 Then
                    Dim v As New CustomValidator With {
                        .IsValid = False,
                        .ErrorMessage = "If Employment Status is 'Unemployed, looking for work and available to start work', then Length of Unemployment must be completed."
                    }
                    Me.Page.Validators.Add(v)
                    ValidationSummary1.ShowSummary = True
                End If
            Case "12"
                If Len(drpLengthOfUnemployment.SelectedValue) = 0 Then
                    Dim v As New CustomValidator With {
                        .IsValid = False,
                        .ErrorMessage = "If Employment Status is 'Unemployed, not looking for work and/or not available to start work', then Length of Unemployment must be completed."
                    }
                    Me.Page.Validators.Add(v)
                    ValidationSummary1.ShowSummary = True
                End If

        End Select

    End Sub

    Public Overrides Sub RenderControl(writer As HtmlTextWriter)

        'Show older guidance for learners enrolling to current year rather than next year
        If AcademicYearID <= "23/24" Then
            chkLowWage.Text = "Tick this box if you are employed and/or self-employed and your annual gross salary is less than &pound;20,319, or &pound;33,210 if you are a Tees Valley Resident"
        ElseIf AcademicYearID <= "24/25" Then
            chkLowWage.Text = "Tick this box if you are employed and/or self-employed and your annual gross salary is less than &pound;25,000, or &pound;33,210 if you are a Tees Valley Resident"
        ElseIf AcademicYearID <= "25/26" Then
            chkLowWage.Text = "Tick this box if you are employed and/or self-employed and your annual gross salary is less than &pound;33,210 (for Tees Valley resident), &pound;25,750 (for non-devolved areas) or &pound;30,000 (North East Combined Authority resident)"
        End If

        MyBase.RenderControl(writer)
    End Sub

    Private Sub btnContinue_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnContinue.Click

        Me.Page.Validate()

        If Me.Page.IsValid() Then


            'Set Postcode In/Out
            If Not String.IsNullOrEmpty(postcode.Value) Then
                Dim strTrimmedPostCode As String = postcode.Value.Replace(" ", "")
                WorkingData.EnrolmentRequestEmploymentHistoryRow.WorkplacePostcodeOut = strTrimmedPostCode.Substring(0, strTrimmedPostCode.Length - 3)
                WorkingData.EnrolmentRequestEmploymentHistoryRow.WorkplacePostcodeIn = strTrimmedPostCode.Substring(WorkingData.EnrolmentRequestEmploymentHistoryRow.WorkplacePostcodeOut.Length, strTrimmedPostCode.Length - WorkingData.EnrolmentRequestEmploymentHistoryRow.WorkplacePostcodeOut.Length)
            End If

            'Set unemployment date from (ILR requirement) and length of (un)employment
            Dim rowEmpHis As EnrolmentRequestEmploymentHistoryRow = WorkingData.EnrolmentRequestEmploymentHistoryRow
            Select Case rowEmpHis.EmploymentStatusID
                Case "11"
                    WorkingData.EnrolmentRequestEmploymentHistoryRow.DateFrom = FormatDateTime(DateAdd(DateInterval.Month, 1, DirectCast(HartlepoolCollege.HCFESessionHandler.AcademicYearDataTable.Rows(0)("StartDate"), DateTime)), DateFormat.ShortDate)
                    WorkingData.EnrolmentRequestEmploymentHistoryRow.LengthOfUnemploymentID = drpLengthOfUnemployment.SelectedItem.Value
                Case "12"
                    WorkingData.EnrolmentRequestEmploymentHistoryRow.DateFrom = FormatDateTime(DateAdd(DateInterval.Month, 1, DirectCast(HartlepoolCollege.HCFESessionHandler.AcademicYearDataTable.Rows(0)("StartDate"), DateTime)), DateFormat.ShortDate)
                    WorkingData.EnrolmentRequestEmploymentHistoryRow.LengthOfUnemploymentID = drpLengthOfUnemployment.SelectedItem.Value
                Case "10"
                    WorkingData.EnrolmentRequestEmploymentHistoryRow.LengthOfEmploymentID = drpLengthOfEmployment.SelectedItem.Value
            End Select

            'Set 'Include in Return' flag for ILR Requirement
            WorkingData.EnrolmentRequestEmploymentHistoryRow.IncludeInReturn = True

            'If user is enrolling for HE, go direct to Enrolments 4 (HE) Page
            'else, check if they have selected a benefit
            If HartlepoolCollege.HCFESessionHandler.IsHEOffering Then
                Response.Redirect(Resources.Resource.checkout_enrolments4_HE)
            Else
                If Not String.IsNullOrEmpty(WorkingData.EnrolmentRequestEmploymentHistoryRow.BenefitStatusIndicatorID) _
                Or chkLowWage.Checked Then
                    ' If DoB enteres makes them 19+ on 31st of aug for AcYr enrolling to, go to SelfDec
                    ' else go to Enrolments4
                    If HartlepoolCollege.HCFESessionHandler.AgeOn31Aug >= 19 Then
                        Session("NeedsToCompleteSelfDecEnrolment") = "true"
                        'Response.Redirect(Resources.Resource.hcfe_forms_self_dec_2324) 'changed the AY for this
                        Response.Redirect(Resources.Resource.hcfe_forms_selfdeclaration)
                    Else
                        Response.Redirect(Resources.Resource.checkout_enrolments4_aspx)
                    End If
                Else
                    Response.Redirect(Resources.Resource.checkout_enrolments4_aspx)
                End If
            End If
        End If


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
