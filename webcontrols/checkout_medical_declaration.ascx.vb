Option Explicit On
Option Strict On

Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports CompassCC.ProSolution.Business
Imports System.Data
Imports System.Data.SqlClient
Imports System.IO
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary
Imports System.Collections.Generic
Imports System.Linq
Imports CompassCC.ProSolution.Business.EBMSSOAPHeader
Imports System.Drawing.Imaging
Imports System.Web.UI.WebControls

Partial Class webcontrols_checkout_enrolments4
    Inherits CheckoutBaseControl

    Private Property _lastAttachmentID() As Integer
        Get
            Return CInt(HttpContext.Current.Session("LastAttachmentID"))
        End Get
        Set(ByVal value As Integer)
            HttpContext.Current.Session("LastAttachmentID") = value
        End Set
    End Property

    Protected Sub Page_PreRender(ByVal sender As Object, ByVal e As EventArgs) Handles Me.PreRender

    End Sub

    Protected Overrides Sub OnLoad(e As EventArgs)
        MyBase.OnLoad(e)

        Page.Title = "Medical Declaration | Hartlepool College of Further Education"

        If Not Page.IsPostBack Then

        End If

        'Load Disability Categories
        If Not Page.IsPostBack Then
            ' Only bind data on first load
            Dim tblDisabilityCategory As New DisabilityCategoryDataTable
            Dim vDisabilityCategory As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataViewDefault(tblDisabilityCategory)
            vDisabilityCategory.Columns.AddPKColumns()
            vDisabilityCategory.Filters.SetColumnFilter(tblDisabilityCategory.EnabledColumn, 1, FilterOperator.OperatorEquals)
            vDisabilityCategory.SortOrders.SetColumnSortOrder(CompassCC.CCCSystem.CCCCommon.SortDirection.Ascending, tblDisabilityCategory.DescriptionColumn)
            tblDisabilityCategory.TableAdapter.Load(tblDisabilityCategory, vDisabilityCategory)

            chklstDisabilityCategory.DataSource = tblDisabilityCategory
            chklstDisabilityCategory.DataTextField = "Description"
            chklstDisabilityCategory.DataValueField = "DisabilityCategoryID"
            chklstDisabilityCategory.DataBind()
        End If

        'Load Medical Conditions - need to use custom SQL as the table adapter does not support this object
        If Not Page.IsPostBack Then
            ' Only bind data on first load
            Dim sql As String = "SELECT MED.MedicalConditionTypeID, MED.Description FROM MedicalConditionType MED ORDER BY Description"
            Dim connString As String = ConfigurationManager.ConnectionStrings("ProSolution").ConnectionString
            Using SQLConn As New SqlConnection(connString)
                Using SQLCmd As New SqlCommand(sql, SQLConn)
                    SQLConn.Open()
                    Dim reader As SqlDataReader = SQLCmd.ExecuteReader(CommandBehavior.CloseConnection)
                    If reader.HasRows Then
                        chklstMedicalCondition.DataSource = reader
                        chklstMedicalCondition.DataTextField = "Description"
                        chklstMedicalCondition.DataValueField = "MedicalConditionTypeID"
                        chklstMedicalCondition.DataBind()
                    End If
                    reader.Close()
                End Using
            End Using

            'Dim tblMedicalCondition As New MedicalConditionTypeDataTable
            'Dim vMedicalCondition As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataViewDefault(tblMedicalCondition)
            'vMedicalCondition.Columns.AddPKColumns()
            'vMedicalCondition.SortOrders.SetColumnSortOrder(SortDirection.Ascending, tblMedicalCondition.DescriptionColumn)
            'tblMedicalCondition.TableAdapter.Load(tblMedicalCondition, vMedicalCondition)

            'chklstMedicalCondition.DataSource = tblMedicalCondition
            'chklstMedicalCondition.DataTextField = "Description"
            'chklstMedicalCondition.DataValueField = "MedicalConditionTypeID"
            'chklstMedicalCondition.DataBind()
        End If

        If Page.IsPostBack Then
            'NumDisabilitiesSelected.Text = "Number of options selected: " + chklstDisabilityCategory.Items.Cast(Of ListItem)().Where(Function(n) n.Selected).Count().ToString()
        End If

        'Pre-select values based on enrolment request data
        For Each item As ListItem In chklstDisabilityCategory.Items
            If WorkingData.EnrolmentRequestDisabilityCategory IsNot Nothing AndAlso
               WorkingData.EnrolmentRequestDisabilityCategory.Select("DisabilityCategoryID = '" & item.Value & "'").Length > 0 Then
                item.Selected = True
            End If
        Next

        'For Each item As ListItem In chklstDisabilityCategory.Items
        '    If WorkingData.EnrolmentRequestDisabilityCategory IsNot Nothing AndAlso
        '       WorkingData.EnrolmentRequestDisabilityCategory.Rows.Find(item.Value) IsNot Nothing Then
        '        item.Selected = True
        '    End If
        'Next

        For Each item As ListItem In chklstMedicalCondition.Items
            If WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth2 IsNot Nothing AndAlso
               WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth2.Split(","c).Contains(item.Value) Then
                item.Selected = True
            End If
        Next

    End Sub

    Public Overrides Sub RenderControl(writer As HtmlTextWriter)

        If WorkingData.EnrolmentRequestRow.IsRegisteredDisabled = True Then
            radIsRegisteredDisabled.SelectedValue = "Y"
        ElseIf WorkingData.EnrolmentRequestRow.IsRegisteredDisabled = False Then
            radIsRegisteredDisabled.SelectedValue = "N"
        End If

        If WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth1 = "True" Then
            radHasEHCPlan.SelectedValue = "Y"
        ElseIf WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth1 = "False" Then
            radHasEHCPlan.SelectedValue = "N"
        End If

        If WorkingData.EnrolmentRequestRow.LearningDiffOrDisID = "1" Then
            HasHealthProblems.SelectedValue = "Y"
        ElseIf WorkingData.EnrolmentRequestRow.LearningDiffOrDisID = "2" Then
            HasHealthProblems.SelectedValue = "N"
        End If

        'Set disability notes
        If Not String.IsNullOrEmpty(WorkingData.EnrolmentRequestRow.DisabilityNotes) Then
            fldDisabilityNotes.Value = WorkingData.EnrolmentRequestRow.DisabilityNotes
        End If

        'If Not String.IsNullOrEmpty(WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth2) Then
        '    HasMedicalConditions.SelectedValue = "Y"
        'Else
        '    HasMedicalConditions.SelectedValue = "N"
        'End If

        'Set medical condition notes
        If Not String.IsNullOrEmpty(WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth3) Then
            fldMedicalConditionNotes.Value = WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth3
        End If

        If WorkingData.EnrolmentRequestRow.ParentConsentGiven = True Then
            rad18ConsentContactNOK.SelectedValue = "Y"
        ElseIf WorkingData.EnrolmentRequestRow.ParentConsentGiven = False Then
            rad18ConsentContactNOK.SelectedValue = "N"
        End If

        MyBase.RenderControl(writer)

    End Sub

    Protected Sub btnBack_Click(sender As Object, e As EventArgs) Handles btnBack.Click
        Response.Redirect(Resources.Resource.checkout_enrolments4_aspx)

    End Sub

    Protected Sub btnContinue_Click(sender As Object, e As EventArgs) Handles btnContinue.Click

        'If Me.Page.IsValid() Then

        Me.Page.Validate()
        If Page.Validators.Cast(Of BaseValidator)().Count(Function(v) Not v.IsValid) > 0 Then
            ScrollToBottom()
        End If

        If radIsRegisteredDisabled.SelectedValue = "Y" Then
            WorkingData.EnrolmentRequestRow.IsRegisteredDisabled = True
        Else
            WorkingData.EnrolmentRequestRow.IsRegisteredDisabled = False
        End If

        If radHasEHCPlan.SelectedValue = "Y" Then
            WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth1 = "True"
        Else
            WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth1 = "False"
        End If

        If rad18ConsentContactNOK.SelectedValue = "Y" Then
            WorkingData.EnrolmentRequestRow.ParentConsentGiven = True
        Else
            WorkingData.EnrolmentRequestRow.ParentConsentGiven = False
        End If

        'Save updated disability categories
        WorkingData.EnrolmentRequestDisabilityCategory.Clear()

        Dim selectedDisabilities As List(Of ListItem) = chklstDisabilityCategory.Items.Cast(Of ListItem)().Where(Function(n) n.Selected).ToList()

        'If items selected then indicates learner has difficulties or disabilities
        'If selectedDisabilities.Count > 0 Then
        '    WorkingData.EnrolmentRequestRow.LearningDiffOrDisID = "1"
        'Else
        '    WorkingData.EnrolmentRequestRow.LearningDiffOrDisID = "9"
        'End If

        If HasHealthProblems.SelectedValue = "Y" Then
            WorkingData.EnrolmentRequestRow.LearningDiffOrDisID = "1"
        Else
            WorkingData.EnrolmentRequestRow.LearningDiffOrDisID = "2"
        End If

        Dim disabilityRowNum = 0
        If HasHealthProblems.SelectedValue = "Y" Then
            For Each item As ListItem In selectedDisabilities
                disabilityRowNum += 1

                Dim disabilityCategoryID As Integer = CInt(item.Value)
                Dim newRow As EnrolmentRequestDisabilityCategoryRow = CType(WorkingData.EnrolmentRequestDisabilityCategory.Rows.Add(), EnrolmentRequestDisabilityCategoryRow)
                newRow.DisabilityCategoryID = disabilityCategoryID

                ' Set the primary disability if this is the first selected item
                If disabilityRowNum = 1 Then
                    newRow.IsPrimary = True
                Else
                    newRow.IsPrimary = False
                End If
            Next
        Else
            WorkingData.EnrolmentRequestRow.DisabilityNotes = ""
        End If

        'Set disability notes
        If Not String.IsNullOrEmpty(CStr(fldDisabilityNotes.Value)) Then
            WorkingData.EnrolmentRequestRow.DisabilityNotes = fldDisabilityNotes.Value
        End If

        'Set medical condition notes
        If Not String.IsNullOrEmpty(CStr(fldMedicalConditionNotes.Value)) Then
            WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth3 = fldMedicalConditionNotes.Value
        End If

        'For Each item As ListItem In chklstDisabilityCategory.Items
        '    If item.Selected Then
        '        Dim disabilityCategoryID As Integer = CInt(item.Value)
        '        Dim newRow As EnrolmentRequestDisabilityCategoryRow = WorkingData.EnrolmentRequestDisabilityCategoryRow
        '        newRow.DisabilityCategoryID = disabilityCategoryID
        '        WorkingData.EnrolmentRequestDisabilityCategory.Rows.Add(newRow)
        '    End If
        'Next

        'Save updated medical conditions
        If HasMedicalConditions.SelectedValue = "Y" Then
            If chklstMedicalCondition.Items.Cast(Of ListItem)().Where(Function(n) n.Selected).Count > 0 Then
                WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth2 =
                    chklstMedicalCondition.Items.Cast(Of ListItem)().Where(Function(n) n.Selected).Select(Function(n) n.Value).ToList().Aggregate(Function(a, b) a & "," & b)
            End If
        Else
            WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth2 = ""
            WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth3 = ""
        End If

    End Sub

    Public Overrides Sub ValidateControl()
        'If String.IsNullOrEmpty(radIsRegisteredDisabled.SelectedValue) Then
        '    Dim v As New CustomValidator() With {
        '        .ErrorMessage = "Please specify if you are registered As disabled or not.",
        '        .IsValid = False
        '    }
        '    Me.Page.Validators.Add(v)
        'End If

        'Registered Disabled
        If Not IsNothing(radIsRegisteredDisabled) Then
            If String.IsNullOrEmpty(radIsRegisteredDisabled.SelectedValue) Then
                radIsRegisteredDisabledValidator.ErrorMessage = "Please specify if you are registered as disabled or not."
                radIsRegisteredDisabledValidator.IsValid = False
                radIsRegisteredDisabledValidator.CssClass = "error alert alert-danger"
                radIsRegisteredDisabled.CssClass = "ErrorInput"
            End If
        End If

        'EHCP
        If Not IsNothing(radHasEHCPlan) Then
            If String.IsNullOrEmpty(radHasEHCPlan.SelectedValue) Then
                radHasEHCPlanValidator.ErrorMessage = "Please specify if you have an Education Health Care Plan."
                radHasEHCPlanValidator.IsValid = False
                radHasEHCPlanValidator.CssClass = "error alert alert-danger"
                radHasEHCPlan.CssClass = "ErrorInput"
            End If
        End If

        'Health Problems
        If Not IsNothing(HasHealthProblems) Then
            If String.IsNullOrEmpty(HasHealthProblems.SelectedValue) Then
                HasHealthProblemsValidator.ErrorMessage = "Please specify if you have any health problems."
                HasHealthProblemsValidator.IsValid = False
                HasHealthProblemsValidator.CssClass = "error alert alert-danger"
                HasHealthProblems.CssClass = "ErrorInput"
            ElseIf HasHealthProblems.SelectedValue = "Y" And chklstDisabilityCategory.Items.Cast(Of ListItem)().Where(Function(n) n.Selected).ToList().Count = 0 Then
                chklstDisabilityCategoryValidator.ErrorMessage = "You have specified you have health problems but then not specified any. Please either specify any conditions you have, or if none then please change your answer above to no."
                chklstDisabilityCategoryValidator.IsValid = False
                chklstDisabilityCategoryValidator.CssClass = "error alert alert-danger"
                chklstDisabilityCategory.CssClass = "ErrorInput"
            End If
        End If

        'Medical Conditions
        If Not IsNothing(HasMedicalConditions) Then
            If String.IsNullOrEmpty(HasMedicalConditions.SelectedValue) Then
                HasMedicalConditionsValidator.ErrorMessage = "Please specify if you have any medical conditions."
                HasMedicalConditionsValidator.IsValid = False
                HasMedicalConditionsValidator.CssClass = "error alert alert-danger"
                HasMedicalConditions.CssClass = "ErrorInput"
            ElseIf HasMedicalConditions.SelectedValue = "Y" And chklstMedicalCondition.Items.Cast(Of ListItem)().Where(Function(n) n.Selected).ToList().Count = 0 Then
                chklstMedicalConditionValidator.ErrorMessage = "You have specified you have medical conditions but then not specified any. Please either specify any conditions you have, or if none then please change your answer above to no."
                chklstMedicalConditionValidator.IsValid = False
                chklstMedicalConditionValidator.CssClass = "error alert alert-danger"
                chklstMedicalCondition.CssClass = "ErrorInput"
            End If
        End If

        'Contact Consent for 18+
        If Not IsNothing(rad18ConsentContactNOK) Then
            If String.IsNullOrEmpty(rad18ConsentContactNOK.SelectedValue) Then
                rad18ConsentContactNOKValidator.ErrorMessage = "Please specify If you permit us to contact your parent/guardian (If under 18 Then please Select Yes)."
                rad18ConsentContactNOKValidator.IsValid = False
                rad18ConsentContactNOKValidator.CssClass = "error alert alert-danger"
                rad18ConsentContactNOK.CssClass = "ErrorInput"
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


    Protected Sub chklstMedicalCondition_SelectedIndexChanged(sender As Object, e As EventArgs)
        WorkingData.EnrolmentRequestRow.StudentDetailUserDefinedHealth2 = chklstMedicalCondition.Items.Cast(Of ListItem)().Where(Function(n) n.Selected).Select(Function(n) n.Value).ToList().Aggregate(Function(a, b) a & "," & b)
    End Sub
End Class
