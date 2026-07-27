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
        'If user has already uploaded files, hide the upload and show the 'already uploaded label'
        If HartlepoolCollege.HCFESessionHandler.UploadedLRSVerification Then
            CCCflupLRSID.Visible = False
            lblAlreadyUploadedLRS.Visible = True
        End If
        If HartlepoolCollege.HCFESessionHandler.UploadedGCSEResults Then
            CCCflupGCSEResults.Visible = False
            lblAlreadyUploadedGCSE.Visible = True
        End If
    End Sub

    Protected Overrides Sub OnLoad(e As EventArgs)
        MyBase.OnLoad(e)

        Page.Title = "Prior Attainment | Hartlepool College of Further Education"

        If Not Page.IsPostBack Then
            PopulateLRSVerificationTypeDropDown()
            If Not String.IsNullOrEmpty(WorkingData.EnrolmentRequestRow.VerificationTypeID) Then
                drpLRSVerificationType.SelectedIndex = drpLRSVerificationType.Items.IndexOf(drpLRSVerificationType.Items.FindByValue(WorkingData.EnrolmentRequestRow.VerificationTypeID))
            End If
        End If

        If HartlepoolCollege.HCFESessionHandler.UploadedLRSVerification Then
            lblAlreadyUploadedLRS.Visible = True
            btnUploadLRSIDAgain.Visible = True
        End If

        If HartlepoolCollege.HCFESessionHandler.UploadedGCSEResults Then
            lblAlreadyUploadedGCSE.Visible = True
            btnUploadGCSEAgain.Visible = True
        End If

        If Not HartlepoolCollege.HCFESessionHandler.AgeOn31Aug >= 16 And HartlepoolCollege.HCFESessionHandler.AgeOn31Aug < 18 Then
            StatementOfGCSEResults.Visible = False
        End If

        If HartlepoolCollege.HCFESessionHandler.IsWBLOffering Then
            StatementOfGCSEResults.Visible = False
        End If

    End Sub

    Public Overrides Sub RenderControl(writer As HtmlTextWriter)

        'Prior Attainment - Order By Value
        Dim ctlPriorCurrentValue As String = fldPriorAttainmentLevelID.Value.ToString

        Dim ctlPrior As DropDownList = TryCast(fldPriorAttainmentLevelID.InternalFieldControl, DropDownList)
        Dim ctlPriorList As New List(Of ListItem)
        Dim ctlPriorListOrdered As New List(Of ListItem)

        For Each item As ListItem In ctlPrior.Items
            ctlPriorList.Add(New ListItem(item.Text, item.Value))
        Next

        ctlPriorListOrdered = ctlPriorList.OrderBy(Function(item) item.Value).ToList()
        ctlPrior.Items.Clear()

        For Each item As ListItem In ctlPriorListOrdered
            ctlPrior.Items.Add(New ListItem(item.Text, item.Value))
        Next

        'Set value back to what it was
        ctlPrior.SelectedValue = ctlPriorCurrentValue

        'Order Select List by Value
        'Dim ctlPriorAttainmentLevelID As DropDownList = TryCast(fldPriorAttainmentLevelID.InternalFieldControl, DropDownList)
        'Dim ctlPriorAttainmentLevelItems As New List(Of ListItem)

        'For Each item As ListItem In ctlPriorAttainmentLevelID.Items
        '    ctlPriorAttainmentLevelItems.Add(item)
        'Next

        'Dim ctlPriorAttainmentLevelItemsOrdered = ctlPriorAttainmentLevelItems.OrderBy(Function(item) item.Value)

        'ctlPriorAttainmentLevelID.DataSource = ctlPriorAttainmentLevelItemsOrdered
        'ctlPriorAttainmentLevelID.DataBind()

        MyBase.RenderControl(writer)

    End Sub

    Protected Sub btnBack_Click(sender As Object, e As EventArgs) Handles btnBack.Click

        If HartlepoolCollege.HCFESessionHandler.IsWBLOffering Then
            Response.Redirect(Resources.Resource.checkout_enrolments3_aspx)
        Else
            Response.Redirect(Resources.Resource.checkout_employment)
            'Select Case HartlepoolCollege.HCFESessionHandler.AcademicYearID
            '    Case "22/23"
            '        Response.Redirect(Resources.Resource.checkout_employment_2223)
            '    Case "21/22"
            '        Response.Redirect(Resources.Resource.checkout_employment_2122)
            '    Case "20/21"
            '        Response.Redirect(Resources.Resource.checkout_employment_2021)
            '    Case Else
            '        Response.Redirect(Resources.Resource.checkout_employment)
            'End Select
        End If

    End Sub

    Protected Sub btnContinue_Click(sender As Object, e As EventArgs) Handles btnContinue.Click

        Me.Page.Validate()
        If Page.Validators.Cast(Of BaseValidator)().Count(Function(v) Not v.IsValid) > 0 Then
            ScrollToBottom()
        End If

        If Me.Page.IsValid() Then

            WorkingData.EnrolmentRequestRow.VerificationTypeID = drpLRSVerificationType.SelectedValue
            WorkingData.EnrolmentRequestRow.AbilityToShareID = 1


            'Save LRS ID Upload
            If CCCflupLRSID.HasFile() Then
                Dim rowAttachment = WorkingData.EnrolmentRequestAttachments.NewRow
                _lastAttachmentID -= 1
                With rowAttachment
                    .AttachmentID = _lastAttachmentID
                    .TypeOfEvidence = "Uploaded Identification"
                    .Attachment = CCCflupLRSID.FileBytes
                    .FileName = CCCflupLRSID.FileName
                    .Size = CCCflupLRSID.FileBytes.Length
                    .Notes = "ID Type: " & drpLRSVerificationType.Items(drpLRSVerificationType.SelectedIndex).Text
                    If CCCAttachmentThumbnailGenerator.FilenameIndicatesFileIsCompatibleImage(CCCflupLRSID.FileName) Then
                        Try
                            .ImageThumb = CCCAttachmentThumbnailGenerator.CreateThumbnailAsByteArray(.Attachment, 96)
                        Catch ex As Exception
                            ' Cannot create thumb nail- ignore error
                            .ImageThumb = Nothing ' No thumb-nail
                        End Try
                    End If
                    .CreatedDate = DateTime.Now
                End With
                WorkingData.EnrolmentRequestAttachments.AddRow(rowAttachment)
                HartlepoolCollege.HCFESessionHandler.UploadedLRSVerification = True
            End If

            'Save GCSE Results upload
            If CCCflupGCSEResults.HasFile Then
                Dim rowAttachment = WorkingData.EnrolmentRequestAttachments.NewRow
                _lastAttachmentID -= 1
                With rowAttachment
                    .AttachmentID = _lastAttachmentID
                    .TypeOfEvidence = "GCSE Results Statement"
                    .Attachment = CCCflupGCSEResults.FileBytes
                    .FileName = CCCflupGCSEResults.FileName
                    .Size = CCCflupGCSEResults.FileBytes.Length
                    If CCCAttachmentThumbnailGenerator.FilenameIndicatesFileIsCompatibleImage(CCCflupGCSEResults.FileName) Then
                        Try
                            .ImageThumb = CCCAttachmentThumbnailGenerator.CreateThumbnailAsByteArray(.Attachment, 96)
                        Catch ex As Exception
                            ' Cannot create thumb nail- ignore error
                            .ImageThumb = Nothing ' No thumb-nail
                        End Try
                    End If
                    .CreatedDate = DateTime.Now
                End With
                WorkingData.EnrolmentRequestAttachments.AddRow(rowAttachment)
                HartlepoolCollege.HCFESessionHandler.UploadedGCSEResults = True
            End If

            'If LIC completed, go straight to declaration
            ' else go to LIC for academic year
            'If HartlepoolCollege.HCFESessionHandler.MedDecCompleted Then
            '    Response.Redirect(Resources.Resource.checkout_dataprotection_aspx)
            '    'Select Case HartlepoolCollege.HCFESessionHandler.AcademicYearID
            '    '    Case "21/22"
            '    '        Response.Redirect(Resources.Resource.checkout_dataprotection_2122_aspx)
            '    '    Case "20/21"
            '    '        Response.Redirect(Resources.Resource.checkout_dataprotection_2021_aspx)
            '    '    Case "19/20"
            '    '        Response.Redirect(Resources.Resource.checkout_dataprotection_aspx)
            '    '    Case Else
            '    '        Response.Redirect(Resources.Resource.checkout_dataprotection_2324_aspx)
            '    'End Select
            'Else
            '    Response.Redirect(Resources.Resource.hcfe_forms_learnercontactconsent)
            '    'Select Case HartlepoolCollege.HCFESessionHandler.AcademicYearID
            '    '    Case "23/24"
            '    '        Response.Redirect(Resources.Resource.hcfe_forms_LIC_2324)
            '    '    'Case "22/23"
            '    '    '    Response.Redirect(Resources.Resource.hcfe_forms_LIC_2223)
            '    '    Case "21/22"
            '    '        Response.Redirect(Resources.Resource.hcfe_forms_LIC_2122)
            '    '    Case "20/21"
            '    '        Response.Redirect(Resources.Resource.hcfe_forms_LIC_2021)
            '    '    Case Else
            '    '        Response.Redirect(Resources.Resource.hcfe_forms_LIC_2324)
            '    'End Select
            'End If

        End If

    End Sub

    Protected Sub btnUploadLRSIDAgain_Click(sender As Object, e As EventArgs) Handles btnUploadLRSIDAgain.Click

        HartlepoolCollege.HCFESessionHandler.UploadedLRSVerification = False
        lblAlreadyUploadedLRS.Visible = False
        CCCflupLRSID.Visible = True
        btnUploadLRSIDAgain.Visible = False

    End Sub

    Protected Sub btnUploadGCSEAgain_Click(sender As Object, e As EventArgs) Handles btnUploadGCSEAgain.Click

        HartlepoolCollege.HCFESessionHandler.UploadedGCSEResults = False
        lblAlreadyUploadedGCSE.Visible = False
        CCCflupGCSEResults.Visible = True
        btnUploadGCSEAgain.Visible = False

    End Sub

    Private Sub PopulateLRSVerificationTypeDropDown()

        drpLRSVerificationType.DataSource = GetVerificationTypeDataTable()
        drpLRSVerificationType.DataTextField = "Description"
        drpLRSVerificationType.DataValueField = "VerificationTypeID"
        drpLRSVerificationType.DataBind()

        drpLRSVerificationType.Items.Insert(0, New ListItem(String.Empty, String.Empty))

    End Sub

    Public Overrides Sub ValidateControl()

        If CCCflupLRSID.HasFile Then

        Else
            If HartlepoolCollege.HCFESessionHandler.UploadedLRSVerification Then

            ElseIf drpLRSVerificationType.SelectedValue = "2" Or drpLRSVerificationType.SelectedValue = "3" _
               Or drpLRSVerificationType.SelectedValue = "4" Or drpLRSVerificationType.SelectedValue = "5" _
               Or drpLRSVerificationType.SelectedValue = "6" Or drpLRSVerificationType.SelectedValue = "7" Then
                Dim v As New CustomValidator() With {
                    .ErrorMessage = "Due to your selected verification type, you must upload a copy of your chosen identification.",
                    .IsValid = False
                }
                Me.Page.Validators.Add(v)
            End If

        End If

        If Len(drpLRSVerificationType.SelectedItem.Value) = 0 Then
            Dim v As New CustomValidator With {
                .IsValid = False,
                .ErrorMessage = "You must select a LRS Verification type."
            }
            Me.Page.Validators.Add(v)
        End If

        If HartlepoolCollege.HCFESessionHandler.AgeOn31Aug >= 16 And HartlepoolCollege.HCFESessionHandler.AgeOn31Aug < 18 Then
            If Not HartlepoolCollege.HCFESessionHandler.IsWBLOffering Then
                If Not HartlepoolCollege.HCFESessionHandler.UploadedGCSEResults Then
                    If Not chkPreviousStudent.Checked Then
                        If Not CCCflupGCSEResults.HasFile Then
                            Dim v As New CustomValidator With {
                            .IsValid = False,
                            .ErrorMessage = "You must upload your statement of GCSE Results"
                        }
                            Me.Page.Validators.Add(v)
                        End If
                    End If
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

End Class
