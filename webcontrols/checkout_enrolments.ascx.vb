Option Explicit On
Option Strict On

Imports System.Linq
Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary

Partial Class webcontrols_checkout_enrolments
    Inherits CheckoutBaseControl

    Protected Overrides Sub OnLoad(e As EventArgs)
        MyBase.OnLoad(e)

        Page.Title = "Personal Details | Hartlepool College of Further Education"

        If Not IsPostBack Then
            ' Initialise the variables stored in the HCFESessionHandler class
            ' using the OfferingID of item at position 0
            InitialiseSessionVariablesForEnrolment(WorkingData.ShoppingCart.Items(0).OfferingID)

            If HartlepoolCollege.HCFESessionHandler.IsWBLOffering Then
                divAnyPreviousNames.Visible = True
            Else
                divAnyPreviousNames.Visible = False
            End If

            If WorkingData.EnrolmentRequestRow.StudentDetailUserDefined20 = "True" Then
                fldEnrolledAtAnotherProvider.SelectedValue = "True"
            ElseIf WorkingData.EnrolmentRequestRow.StudentDetailUserDefined20 = "False" Then
                fldEnrolledAtAnotherProvider.SelectedValue = "False"
            End If
        End If
    End Sub

    Public Overrides Sub RenderControl(writer As HtmlTextWriter)

        'Title
        Dim fldTitleDropdown As DropDownList = TryCast(fldTitle.InternalFieldControl, DropDownList)
        Dim numTitles As Integer = fldTitleDropdown.Items.Count

        Dim titleMr = fldTitleDropdown.Items.FindByValue("Mr")
        fldTitleDropdown.Items.Remove(titleMr)
        fldTitleDropdown.Items.Insert(1, titleMr)

        Dim titleMrs = fldTitleDropdown.Items.FindByValue("Mrs")
        fldTitleDropdown.Items.Remove(titleMrs)
        fldTitleDropdown.Items.Insert(2, titleMrs)

        Dim titleMiss = fldTitleDropdown.Items.FindByValue("Miss")
        fldTitleDropdown.Items.Remove(titleMiss)
        fldTitleDropdown.Items.Insert(3, titleMiss)

        Dim titleMs = fldTitleDropdown.Items.FindByValue("Ms")
        fldTitleDropdown.Items.Remove(titleMs)
        fldTitleDropdown.Items.Insert(4, titleMs)

        'Gender
        Dim fldGenderDropdown As DropDownList = TryCast(fldGender.InternalFieldControl, DropDownList)
        fldGenderDropdown.Items.FindByValue("M").Text = "Male"
        fldGenderDropdown.Items.FindByValue("F").Text = "Female"

        MyBase.RenderControl(writer)
    End Sub

    Public Overrides Sub ValidateControl()

        If fldEnrolledAtAnotherProvider.SelectedValue = "" Then
            fldEnrolledAtAnotherProviderValidator.ErrorMessage = "Please confirm If you are enrolled at another college/training provider currently"
            fldEnrolledAtAnotherProviderValidator.IsValid = False
            fldEnrolledAtAnotherProviderValidator.CssClass = "Error alert alert-danger"
            'fldEnrolledAtAnotherProvider.CssClass = "ErrorInput"
            fldEnrolledAtAnotherProvider.Style.Add("border", "1px solid red")
        End If

        If Not IsNothing(datepicker.Value) Then
            If Not String.IsNullOrEmpty(datepicker.Value.ToString) Then
                Dim AgeOn31Aug As Integer = GetAgeOn31AugFromAcademicYear(Convert.ToDateTime(datepicker.Value), HartlepoolCollege.HCFESessionHandler.AcademicYearDataTable.Rows(0)("Number").ToString)
                If AgeOn31Aug < 16 Then
                    Dim v As New CustomValidator With {
                    .ErrorMessage = "The Date Of Birth you have entered means you are Not at least 16 years Of age On the 31St Of August (In the academic year you are enrolling For). Please check your Date Of Birth Or contact the College.",
                    .IsValid = False
                }
                    Page.Validators.Add(v)
                Else
                    ' If AgeOn31Aug is valid, save it in the Session for later
                    HartlepoolCollege.HCFESessionHandler.AgeOn31Aug = AgeOn31Aug
                End If
            End If
        End If

        ' Validate ULN
        If Not IsNothing(fldULN.Value) Then
            If Not String.IsNullOrEmpty(fldULN.Value.ToString) Then
                Dim intULN As Integer = 0
                ' If the ULN value is not numeric or is not 10 digits, throw validator
                If Integer.TryParse(fldULN.Value.ToString, intULN) = False Or Len(fldULN.Value.ToString) <> 10 Then
                    Dim v As New CustomValidator With {
                    .ErrorMessage = "Your Unique Learner Number Is invalid. Note: Your ULN is not your HCFE student number! If you do not know your 10-digit ULN, leave the box blank.",
                    .IsValid = False
                }
                    Page.Validators.Add(v)
                End If
            End If
        End If

        'Mobile Tel
        Dim regexMobileTel As New Regex("^(07[\d]{9,12}|447[\d]{7,11})$") ' Mobile numbers should start with 07 and be 11 digits long
        If Not IsNothing(fldMobileTel.Value) Then
            If Not String.IsNullOrEmpty(fldMobileTel.Value.ToString) Then
                If Not regexMobileTel.IsMatch(fldMobileTel.Value.ToString) Then
                    fldMobileTelValidator.ErrorMessage = "Your mobile telephone number is invalid. It should start with 07 and be 11 digits long."
                    fldMobileTelValidator.IsValid = False
                    fldMobileTelValidator.CssClass = "error alert alert-danger"
                    fldMobileTel.CssClass = "ErrorInput"
                End If
            End If
        End If

        'Validate NI
        If HartlepoolCollege.HCFESessionHandler.IsWBLOffering Then
            If String.IsNullOrEmpty(StudentEnrolmentField6.Value.ToString()) Then
                Dim v As New CustomValidator With {
                    .ErrorMessage = "You must enter your National Insurance number, as you are enrolling to an Apprenticeship (Employer Responsive) course.",
                    .IsValid = False
                }
                Page.Validators.Add(v)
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

    Private Sub btnContinue_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnContinue.Click

        Page.Validate()
        If Page.Validators.Cast(Of BaseValidator)().Count(Function(v) Not v.IsValid) > 0 Then
            ScrollToBottom()
        End If

        If fldEnrolledAtAnotherProvider.SelectedValue = "True" Then
            WorkingData.EnrolmentRequestRow.StudentDetailUserDefined20 = "True"
        ElseIf fldEnrolledAtAnotherProvider.SelectedValue = "False" Then
            WorkingData.EnrolmentRequestRow.StudentDetailUserDefined20 = "False"
        End If
    End Sub

End Class
