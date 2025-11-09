Option Explicit On
Option Strict On

Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary

Partial Class webcontrols_checkout_enrolments3
    Inherits CheckoutBaseControl

    Protected Overrides Sub OnLoad(e As EventArgs)
        MyBase.OnLoad(e)

        Page.Title = "Other Details | Hartlepool College of Further Education"

        If Not IsPostBack Then
            'drpLearningDiffOrDis.SelectedValue = WorkingData.EnrolmentRequestRow.LearningDiffOrDisID

            If HartlepoolCollege.HCFESessionHandler.AgeOn31Aug <= 18 Then
                HHSDiv.Visible = False
            End If

            If HartlepoolCollege.HCFESessionHandler.IsWBLOffering Then
                HHSDiv.Visible = True
            End If
        End If

        If Me.Page.Validators.Count > 0 Then
            ScrollToBottom()
        End If

    End Sub

    Public Overrides Sub ValidateControl()
        'If String.IsNullOrEmpty(drpLearningDiffOrDis.SelectedValue) Then
        '    Dim v As New CustomValidator With {
        '        .ErrorMessage = "You must declare if you do/do not have a learning difficulty or disability",
        '        .IsValid = False
        '    }
        '    Me.Page.Validators.Add(v)
        'End If

        'If drpLearningDiffOrDis.SelectedValue = "1" And String.IsNullOrEmpty(fldDisabilityCategory1ID.ToString()) Then
        '    Dim v As New CustomValidator With {
        '        .ErrorMessage = "You must select a primary learning difficulty or disability",
        '        .IsValid = False
        '    }
        '    Me.Page.Validators.Add(v)
        'End If

        'If apprenticeship offering
        'If HartlepoolCollege.HCFESessionHandler.IsWBLOffering Then
        '    If String.IsNullOrEmpty(StudentEnrolmentField19.Value.ToString) Then
        '        Dim v As New CustomValidator With {
        '            .ErrorMessage = "You must enter a household situation",
        '            .IsValid = False
        '        }
        '        Me.Page.Validators.Add(v)
        '    End If
        'End If

        'If flupStudentPhoto.HasFile() Then

        '   Dim hfc As HttpFileCollection = Request.Files

        '   If hfc.Count = 1 Then
        '       For i As Integer = 0 To hfc.Count - 1
        '           Dim hpf As HttpPostedFile = hfc(i)

        '           If Not hpf.ContentLength > 0 Then
        '               Dim v As New CustomValidator() With {
        '                   .ErrorMessage = "You have uploaded an invalid photo. This file may be corrupt or empty. File at fault: " & hfc(i).FileName,
        '                   .IsValid = False
        '                 }
        '               Me.Page.Validators.Add(v)
        '           End If

        '           'If file is bigger than 10MB
        '           If hpf.ContentLength > 10485760 Then
        '               Dim v As New CustomValidator() With {
        '                    .ErrorMessage = "The file you have uploaded is too big. The limit is 10MB. File at fault: " & hfc(i).FileName,
        '                   .IsValid = False
        '                }
        '               Me.Page.Validators.Add(v)
        '           End If

        '           If Not Regex.Match(hfc(i).FileName.ToUpper, "(.*?)\.(JPG|JPEG|PNG|GIF)$").Success Then
        '               Dim v As New CustomValidator() With {
        '                    .ErrorMessage = "The file type you have tried to upload is not allowed. The following files are allowed: jpg, jpeg, png, or gif at a limit of 10MB. File at fault: " & hfc(i).FileName,
        '                   .IsValid = False
        '                }
        '               Me.Page.Validators.Add(v)
        '           End If

        '       Next
        '   Else
        '       Dim v As New CustomValidator() With {
        '               .ErrorMessage = "You can only upload 1 photo. Maximum file size limit: 10MB",
        '               .IsValid = False
        '           }
        '       Me.Page.Validators.Add(v)
        '   End If

        'End If

    End Sub

    Protected Sub btnContinue_Click(sender As Object, e As EventArgs) Handles btnContinue.Click


        If Me.Page.IsValid() Then

            'If Not String.IsNullOrEmpty(drpLearningDiffOrDis.SelectedValue) Then
            '    WorkingData.EnrolmentRequestRow.LearningDiffOrDisID = drpLearningDiffOrDis.SelectedValue
            'End If

            'If flupStudentPhoto.HasFile Then
            '    Dim fs As System.IO.Stream = flupStudentPhoto.PostedFile.InputStream()
            '    Dim PhotoData(CInt(fs.Length)) As Byte
            '    fs.Read(PhotoData, 0, CInt(fs.Length))
            '    fs.Close()

            '    WorkingData.EnrolmentRequestRow.Photo = PhotoData
            'End If

            If HartlepoolCollege.HCFESessionHandler.IsWBLOffering Then
                Response.Redirect(Resources.Resource.checkout_enrolments4_aspx)
            Else
                Response.Redirect(Resources.Resource.checkout_employment)

                'Select Case HartlepoolCollege.HCFESessionHandler.AcademicYearID
                '    Case "19/20"
                '        Response.Redirect(Resources.Resource.checkout_employment)
                '    Case "20/21"
                '        Response.Redirect(Resources.Resource.checkout_employment_2021)
                '    Case "21/22"
                '        Response.Redirect(Resources.Resource.checkout_employment_2122)
                '    'Case "22/23"
                '    '    Response.Redirect(Resources.Resource.checkout_employment_2223)
                '    Case Else
                '        Response.Redirect(Resources.Resource.checkout_employment_2324)

                'End Select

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
