Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports CompassCC.CCCSystem.CCCCommon

Partial Class account_ccc_UserAccount
    Inherits webenrolmentcontrolvalidate

    Private m_errortext As String

    Protected Overrides Sub OnPreRender(e As EventArgs)
        MyBase.OnPreRender(e)
        errtext.InnerText = m_errortext
    End Sub

    Protected Overrides Sub OnLoad(e As EventArgs)

        errtext.InnerText = m_errortext

        If WorkingData.CurrentLoggedOnUserRow Is Nothing Then
            Response.Redirect("webenrolment.aspx?page=~/account/ccc/Register.ascx")
        End If

        Dim tblApplicationInterviews As New ApplicationRequestInterviewDataTable
        Dim v As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblApplicationInterviews)
        v.Columns.AddDBColumns(False, False)
        v.Filters.SetColumnFilter(tblApplicationInterviews.ApplicationRequestEmailColumn, WorkingData.CurrentLoggedOnUserRow.Email)
        v.SortOrders.SetColumnSortOrder(SortDirection.Descending, tblApplicationInterviews.RefNoColumn)
        tblApplicationInterviews.TableAdapter.Load(tblApplicationInterviews, v)

        If tblApplicationInterviews.Rows.Count > 0 Then
            strRefNo.InnerText = tblApplicationInterviews(0).RefNo
        Else
            strRefNo.InnerText = "N/A"
        End If

        Me.GridView1.DataSource = tblApplicationInterviews
        Me.GridView1.DataBind()
        Me.GridView1.Visible = True

		WorkingData.PopulateWorkingData(WorkingData.CurrentLoggedOnUserRow)
        postcode.Value = WorkingData.CurrentLoggedOnUserRow.PostcodeOut & WorkingData.CurrentLoggedOnUserRow.PostcodeIn

        MyBase.OnLoad(e)
    End Sub

    Public Sub btnSubmit_OnClick(sender As Object, e As EventArgs)
        m_errortext = ""
        ValidateControl()

        If Me.Page.IsValid Then
            Dim tblWebUser As WebUserDataTable = WorkingData.WebUser
            Dim v As CCCDataViewDataSet = CCCDataViewDataSet.CreateDataView(tblWebUser)
            v.Columns.AddDBColumns(True, True)
            v.Filters.SetColumnFilter(tblWebUser.EmailColumn, WorkingData.CurrentLoggedOnUserRow.Email)
            tblWebUser.TableAdapter.Load(tblWebUser, v)

            If tblWebUser.Rows.Count = 1 Then
                Dim DataRow As WebUserRow = tblWebUser.Rows(0)

                DataRow.Surname = fldSurname.Value
                DataRow.FirstForename = fldFirstForename.Value
                DataRow.Title = fldTitle.Value
                DataRow.Sex = fldSex.Value
                If Not fldDateOfBirth.Value = "" Then DataRow.DateOfBirth = CDate(fldDateOfBirth.Value)
                DataRow.Address1 = fldAddress1.Value
                DataRow.Address2 = fldAddress2.Value
                DataRow.Address3 = fldAddress3.Value
                DataRow.Address4 = fldAddress4.Value
                Dim pcode As String = Request.Form("pre[postalcode]")
                'postcode stuff            
                If Len(pcode) > 0 Then
                    DataRow.PostcodeOut = pcode.Substring(0, pcode.Length - 3)
                    DataRow.PostcodeIn = Right(pcode, 3)
                End If
                DataRow.Email = fldEmail.Value

                If Len(Request.Form("password")) > 0 AndAlso Len(Request.Form("passwordnew")) > 0 AndAlso CCCAuthenticationLibrary.DoesSpecifiedPasswordMatchEncryptedPassword(Request.Form("password"), DataRow.Password) Then
                    DataRow.Password = CCCAuthenticationLibrary.EncryptPassword(Request.Form("passwordnew"))
                    m_errortext = "Password Changed"
                ElseIf Len(Request.Form("password")) > 0 AndAlso Len(Request.Form("passwordnew")) > 0 And Not CCCAuthenticationLibrary.DoesSpecifiedPasswordMatchEncryptedPassword(Request.Form("password"), DataRow.Password) Then
                    m_errortext = "Incorrect password"
                ElseIf Len(Request.Form("password")) > 0 AndAlso Len(Request.Form("passwordnew")) = 0 Then
                    m_errortext = "Please specify a new password"
                Else
                    m_errortext = ""
                End If

                tblWebUser.TableAdapter.Save(tblWebUser)
            End If

        End If

    End Sub

End Class
