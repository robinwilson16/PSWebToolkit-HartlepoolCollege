Option Explicit On
Option Strict On

Imports System.Linq
Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary

Partial Class checkout_applications2
    Inherits CheckoutBaseControl

    Public OfferingID1 As Integer?
    Public AcademicYearID As String

    Protected Overrides Sub OnLoad(ByVal e As System.EventArgs)
        'MyBase.OnLoad(e)
        'Reset to look at main address again (If user is navigating backwards
        'PSWebEnrolmentProperties.IsCurrentlyTakingAltAddress = False

        Page.Title = "Address Details | Hartlepool College of Further Education"

        If WorkingData.ShoppingCart.Items.Count = 0 Then
            Response.Redirect("https://www.hartlepoolfe.ac.uk/")
        End If

        OfferingID1 = WorkingData.ShoppingCart.Items(0).OfferingID

        Dim offeringRow As OfferingRow = OfferingHelper.GetOfferingDetails(OfferingID1)

        AcademicYearID = offeringRow.AcademicYearID
        AcademicYear.Text = "20" + offeringRow.AcademicYearID
        CourseDetails.Text = offeringRow.Code & " - " & offeringRow.Name

        If Not IsPostBack Then
            postcode.Value = WorkingData.ApplicationRequestRow.PostcodeOut & " " & WorkingData.ApplicationRequestRow.PostcodeIn

            If Not String.IsNullOrEmpty(WorkingData.ApplicationRequestRow.PostcodeOut) Then
                postcode.Value = WorkingData.ApplicationRequestRow.PostcodeOut & " " & WorkingData.ApplicationRequestRow.PostcodeIn
            Else
                postcode.Value = WorkingData.EnrolmentRequestRow.PostcodeOut & " " & WorkingData.EnrolmentRequestRow.PostcodeIn
            End If

            PopulateEthnicOriginDropDown()
            If Not String.IsNullOrEmpty(WorkingData.ApplicationRequestRow.EthnicGroupID) Then
                drpEthnicGroup.SelectedIndex = drpEthnicGroup.Items.IndexOf(drpEthnicGroup.Items.FindByValue(WorkingData.ApplicationRequestRow.EthnicGroupID))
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

    Public Overrides Sub ValidateControl()
        MyBase.ValidateControl()


        If Len(postcode.Value.Trim) = 0 Then
            Dim v As New CustomValidator With {
                .IsValid = False,
                .ErrorMessage = "Postcode must not be blank"
            }
            Me.Page.Validators.Add(v)
            ValidationSummary1.ShowSummary = True

        End If

        If Len(drpEthnicGroup.SelectedItem.Value) = 0 Then
            Dim c As New CustomValidator With {
                .IsValid = False,
                .ErrorMessage = "You must select your ethnic origin"
            }
            Me.Page.Validators.Add(c)
            ValidationSummary1.ShowSummary = True
        End If

    End Sub

    Private Sub PopulateEthnicOriginDropDown()

        drpEthnicGroup.DataSource = GetEthnicOriginDataTable()
        drpEthnicGroup.DataTextField = "Description"
        drpEthnicGroup.DataValueField = "EthnicGroupID"
        drpEthnicGroup.DataBind()

        drpEthnicGroup.Items.Insert(0, New ListItem(String.Empty, String.Empty))

        'Find the index of Ethnicity 31 (English/Welsh/Scottish etc) and move it to the top of the list

        Dim EnglishListItem As ListItem = drpEthnicGroup.Items.FindByValue("31")
        Dim EnglishIndex As Integer = drpEthnicGroup.Items.IndexOf(EnglishListItem)

        drpEthnicGroup.Items.RemoveAt(EnglishIndex)
        drpEthnicGroup.Items.Insert(1, EnglishListItem)

    End Sub


    Private Sub btnContinue_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnContinue.Click

        Me.Page.Validate()

        If Page.Validators.Cast(Of BaseValidator)().Count(Function(v) Not v.IsValid) > 0 Then
            ScrollToBottom()
        End If

        If Me.Page.IsValid Then

            Dim strTrimmedPostCode As String = postcode.Value.Replace(" ", "")
            WorkingData.ApplicationRequestRow.PostcodeOut = strTrimmedPostCode.Substring(0, strTrimmedPostCode.Length - 3)
            WorkingData.ApplicationRequestRow.PostcodeIn = strTrimmedPostCode.Substring(WorkingData.ApplicationRequestRow.PostcodeOut.Length, strTrimmedPostCode.Length - WorkingData.ApplicationRequestRow.PostcodeOut.Length)

            'Save ethnic origin
            If Not String.IsNullOrEmpty(WorkingData.ApplicationRequestRow.EthnicGroupID) Then
                drpEthnicGroup.SelectedIndex = drpEthnicGroup.Items.IndexOf(drpEthnicGroup.Items.FindByValue(WorkingData.ApplicationRequestRow.EthnicGroupID))
            End If

        End If
    End Sub
End Class
