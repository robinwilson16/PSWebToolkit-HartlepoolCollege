Option Explicit On
Option Strict On

Imports System.Linq
Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit

Partial Class checkout_applications3
    Inherits CheckoutBaseControl

    Public OfferingID1 As Integer?
    Public AcademicYearID As String

    Protected Overrides Sub OnLoad(ByVal e As System.EventArgs)

        MyBase.OnLoad(e)

        Page.Title = "Other Details | Hartlepool College of Further Education"

        If WorkingData.ShoppingCart.Items.Count = 0 Then
            Response.Redirect("https://www.hartlepoolfe.ac.uk/")
        End If

        OfferingID1 = WorkingData.ShoppingCart.Items(0).OfferingID

        Dim offeringRow As OfferingRow = OfferingHelper.GetOfferingDetails(OfferingID1)

        AcademicYearID = offeringRow.AcademicYearID
        AcademicYear.Text = "20" + offeringRow.AcademicYearID
        CourseDetails.Text = offeringRow.Code & " - " & offeringRow.Name

        If Not IsPostBack Then
            drpLearningDiffOrDis.SelectedValue = WorkingData.ApplicationRequestRow.LearningDiffOrDisID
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

        If String.IsNullOrEmpty(drpLearningDiffOrDis.SelectedValue) Then
            Dim v As New CustomValidator With {
                .ErrorMessage = "You must declare if you do/do not have a learning difficulty or disability",
                .IsValid = False
            }
            Me.Page.Validators.Add(v)
        End If

        If drpLearningDiffOrDis.SelectedValue = "1" And String.IsNullOrEmpty(fldDisabilityCategory1ID.ToString()) Then
            Dim v As New CustomValidator With {
                .ErrorMessage = "You must select a primary learning difficulty or disability",
                .IsValid = False
            }
            Me.Page.Validators.Add(v)
        End If

    End Sub


    Private Sub btnContinue_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnContinue.Click

        Me.Page.Validate()

        If Page.Validators.Cast(Of BaseValidator)().Count(Function(v) Not v.IsValid) > 0 Then
            ScrollToBottom()
        End If

        If Me.Page.IsValid Then

            If Not String.IsNullOrEmpty(drpLearningDiffOrDis.SelectedValue) Then
                WorkingData.ApplicationRequestRow.LearningDiffOrDisID = drpLearningDiffOrDis.SelectedValue
            End If

        End If

    End Sub

End Class
