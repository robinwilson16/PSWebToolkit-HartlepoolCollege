Option Explicit On
Option Strict On

Imports System.Globalization
Imports System.Linq
Imports System.Windows.Forms
Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary
Imports Microsoft.Graph

Partial Class checkout_applications
    Inherits CheckoutBaseControl

    Public OfferingID1 As Integer?
    Public AcademicYearID As String
    Public DateOfBirthYear As String
    Public ReferenceDate As Date
    Public Age16MinDOB As Date?
    Public Age19MinDOB As Date?
    Public Age100MaxDOB As Date?
    Public IsUnder16 As Boolean?
    Public IsUnder19 As Boolean?
    Public IsOver100 As Boolean?

    Protected Overrides Sub OnLoad(ByVal e As System.EventArgs)
        MyBase.OnLoad(e)

        Page.Title = "Personal Details | Hartlepool College of Further Education"

        If WorkingData.ShoppingCart.Items.Count = 0 Then
            Response.Redirect("https://www.hartlepoolfe.ac.uk/")
        End If

        OfferingID1 = WorkingData.ShoppingCart.Items(0).OfferingID

        Dim offeringRow As OfferingRow = OfferingHelper.GetOfferingDetails(OfferingID1)

        AcademicYearID = offeringRow.AcademicYearID
        AcademicYear.Text = "20" + offeringRow.AcademicYearID
        CourseDetails.Text = offeringRow.Code & " - " & offeringRow.Name

        If Not IsNothing(AcademicYearID) Then
            DateOfBirthYear = "20" & AcademicYearID.Substring(0, 2)
        Else
            DateOfBirthYear = Today().Year.ToString()
        End If

        AgeYear.Value = DateOfBirthYear

        DateTime.TryParseExact(DateOfBirthYear & "-08-31", "yyyy-MM-dd", System.Globalization.CultureInfo.InvariantCulture, DateTimeStyles.None, ReferenceDate)
        'ReferenceDate = CDate(Today().Year & "-08-31")
        Age16MinDOB = ReferenceDate.AddYears(-16)
        Age19MinDOB = ReferenceDate.AddYears(-19)
        Age100MaxDOB = ReferenceDate.AddYears(-100)

        CheckAge()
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

    Public Overrides Sub ValidateControl()

        CheckAge()

        Dim CurrentDOB As Date

        DateTime.TryParseExact(CStr(fldDateOfBirth.Value), "dd/MM/yyyy", System.Globalization.CultureInfo.InvariantCulture, DateTimeStyles.None, CurrentDOB)

        If IsNothing(CurrentDOB) Then
            fldDateOfBirthValidator.ErrorMessage = "Please enter your Date of Birth"
            fldDateOfBirthValidator.IsValid = False
            fldDateOfBirthValidator.CssClass = "error alert alert-danger"
            fldDateOfBirth.CssClass = "ErrorInput"
        ElseIf IsUnder16 = True Then
            fldDateOfBirthValidator.ErrorMessage = "You cannot be aged under 16 (on " & CDate(ReferenceDate).ToString("dd MMM yyyy") & ")"
            fldDateOfBirthValidator.IsValid = False
            fldDateOfBirthValidator.CssClass = "error alert alert-danger"
            fldDateOfBirth.CssClass = "ErrorInput"
        ElseIf IsOver100 = True Then
            fldDateOfBirthValidator.ErrorMessage = "You cannot be aged over 100 (on " & CDate(ReferenceDate).ToString("dd MMM yyyy") & ")"
            fldDateOfBirthValidator.IsValid = False
            fldDateOfBirthValidator.CssClass = "error alert alert-danger"
            fldDateOfBirth.CssClass = "ErrorInput"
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

        'If Not String.IsNullOrEmpty(datepicker.Value.ToString) Then
        '    If GetAgeOn31AugFromBasketOffering(Convert.ToDateTime(datepicker.Value)) < 16 Then
        '        Dim v As New CustomValidator With {
        '            .ErrorMessage = "The Date of Birth you have entered means you are not at least 16 years of age on the 31st of August (in the academic year you are applying for). Please check your Date of Birth or contact the College.",
        '            .IsValid = False
        '        }
        '        Me.Page.Validators.Add(v)
        '    End If
        'End If

    End Sub

    Public Sub CheckAge()
        Dim dob As Date? = WorkingData.EnrolmentRequestRow.DateOfBirth
        IsUnder16 = dob > Age16MinDOB
        IsUnder19 = dob > Age19MinDOB
        IsOver100 = dob < Age100MaxDOB
    End Sub

    Private Sub btnContinue_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnContinue.Click

        Page.Validate()
        If Page.Validators.Cast(Of BaseValidator)().Count(Function(v) Not v.IsValid) > 0 Then
            ScrollToBottom()
        End If

    End Sub

End Class
