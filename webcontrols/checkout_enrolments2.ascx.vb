Option Explicit On
Option Strict On

Imports System.Linq
Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports HartlepoolCollege.HCFEPSWebEnrolmentLibrary

Partial Class webcontrols_checkout_enrolments2
    Inherits CheckoutBaseControl

    Private Property _lastAttachmentID() As Integer
        Get
            Return CInt(HttpContext.Current.Session("LastAttachmentID"))
        End Get
        Set(ByVal value As Integer)
            HttpContext.Current.Session("LastAttachmentID") = value
        End Set
    End Property

    Protected Overrides Sub OnLoad(e As EventArgs)
        MyBase.OnLoad(e)

        Page.Title = "Address & Nationality | Hartlepool College of Further Education"

        If Not IsPostBack Then
            postcode.Value = WorkingData.EnrolmentRequestRow.PostcodeOut & " " & WorkingData.EnrolmentRequestRow.PostcodeIn
            'WorkingData.EnrolmentRequestRow.EuroResidentID = False

            PopulateEthnicOriginDropDown()
            PopulateCountryOfResidenceDropDown()
            PopulateNationalityDropDown()

            If Not String.IsNullOrEmpty(WorkingData.EnrolmentRequestRow.EthnicGroupID) Then
                drpEthnicGroup.SelectedIndex = drpEthnicGroup.Items.IndexOf(drpEthnicGroup.Items.FindByValue(WorkingData.EnrolmentRequestRow.EthnicGroupID))
            End If
            If Not String.IsNullOrEmpty(WorkingData.EnrolmentRequestRow.NationalityID) Then
                drpNationality.SelectedIndex = drpNationality.Items.IndexOf(drpNationality.Items.FindByValue(WorkingData.EnrolmentRequestRow.NationalityID))
            End If
            If Not String.IsNullOrEmpty(WorkingData.EnrolmentRequestRow.CountryID) Then
                drpCountryOfResidence.SelectedIndex = drpCountryOfResidence.Items.IndexOf(drpCountryOfResidence.Items.FindByValue(WorkingData.EnrolmentRequestRow.CountryID))
            End If

            If WorkingData.EnrolmentRequestRow.EuroResidentID Then
                drpEuroResidentID.SelectedIndex = drpEuroResidentID.Items.IndexOf(drpEuroResidentID.Items.FindByValue("0"))
            ElseIf WorkingData.EnrolmentRequestRow.StudentDetailUserDefined23 IsNot Nothing Then
                drpEuroResidentID.SelectedIndex = drpEuroResidentID.Items.IndexOf(drpEuroResidentID.Items.FindByValue("1"))
            End If
            If HartlepoolCollege.HCFESessionHandler.UploadedSettledStatusEvidence Then
                lblAlreadyUplodadedSettledStatusEvidence.Visible = True
                CCCflupSettledStatus.Visible = False
            End If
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

    Private Sub PopulateCountryOfResidenceDropDown()

        drpCountryOfResidence.DataSource = GetCountryDataTable()
        drpCountryOfResidence.DataTextField = "Description"
        drpCountryOfResidence.DataValueField = "CountryID"
        drpCountryOfResidence.DataBind()

        drpCountryOfResidence.Items.Insert(0, New ListItem(String.Empty, String.Empty))

        'Find England, Scotland, Wales and Northern Ireland and move them to the top of the list
        Dim CountriesToPutAtTop() As String = {"XF", "XH", "XI", "XG"}

        For Each Country As String In CountriesToPutAtTop

            Dim NewItemPosition As Integer = (Array.IndexOf(CountriesToPutAtTop, Country)) + 1
            Dim ItemToMove As ListItem = drpCountryOfResidence.Items.FindByValue(Country)
            Dim ItemToMoveIndex As Integer = drpCountryOfResidence.Items.IndexOf(ItemToMove)

            drpCountryOfResidence.Items.RemoveAt(ItemToMoveIndex)
            drpCountryOfResidence.Items.Insert(NewItemPosition, ItemToMove)

            'If at the end of the array, add a split in the list and make it non-selectable
            If NewItemPosition = CountriesToPutAtTop.Length Then
                Dim SplitListItem As ListItem = New ListItem("--------", "ListSplit")
                drpCountryOfResidence.Items.Insert(NewItemPosition + 1, SplitListItem)
                drpCountryOfResidence.Items.FindByValue(SplitListItem.Value).Attributes.Add("disabled", "true")
            End If

        Next

    End Sub

    Private Sub PopulateNationalityDropDown()

        drpNationality.DataSource = GetNationalityDataTable()
        drpNationality.DataTextField = "Description"
        drpNationality.DataValueField = "NationalityID"
        drpNationality.DataBind()

        drpNationality.Items.Insert(0, New ListItem(String.Empty, String.Empty))

        'Find England, Scotland, Wales and Northern Ireland and move them to the top of the list
        Dim NationalitiesToPutAtTop() As String = {"XF", "XH", "XI", "XG"}

        For Each Nationality As String In NationalitiesToPutAtTop

            Dim NewItemPosition As Integer = (Array.IndexOf(NationalitiesToPutAtTop, Nationality)) + 1
            Dim ItemToMove As ListItem = drpNationality.Items.FindByValue(Nationality)
            Dim ItemToMoveIndex As Integer = drpNationality.Items.IndexOf(ItemToMove)

            drpNationality.Items.RemoveAt(ItemToMoveIndex)
            drpNationality.Items.Insert(NewItemPosition, ItemToMove)

            'If at the end of the array, add a split in the list and make it non-selectable
            If NewItemPosition = NationalitiesToPutAtTop.Length Then
                Dim SplitListItem As ListItem = New ListItem("--------", "ListSplit")
                drpNationality.Items.Insert(NewItemPosition + 1, SplitListItem)
                drpNationality.Items.FindByValue(SplitListItem.Value).Attributes.Add("disabled", "true")
            End If

        Next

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

        If Len(postcode.Value) = 0 Then
            Dim c As New CustomValidator With {
                .IsValid = False,
                .ErrorMessage = "Postcode must not be blank"
            }
            Me.Page.Validators.Add(c)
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

        If Len(drpCountryOfResidence.SelectedItem.Value) = 0 Then
            Dim c As New CustomValidator With {
                .IsValid = False,
                .ErrorMessage = "You must select your country of residence"
            }
            Me.Page.Validators.Add(c)
            ValidationSummary1.ShowSummary = True
        End If

        If Len(drpCountryOfResidence.SelectedItem.Value) = 0 Then
            Dim c As New CustomValidator With {
                .IsValid = False,
                .ErrorMessage = "You must select your nationality"
            }
            Me.Page.Validators.Add(c)
            ValidationSummary1.ShowSummary = True
        End If

        If Len(drpEuroResidentID.SelectedItem.Value) = 0 Then

            Dim c As New CustomValidator With {
                .IsValid = False,
                .ErrorMessage = "You must specify whether or not you have lived in the UK/EEA for the past 3 years"
            }
            Me.Page.Validators.Add(c)
            ValidationSummary1.ShowSummary = True
        ElseIf drpEuroResidentID.SelectedItem.Value = "1" Then

            If Len(fldPreSettledStatus.Value.ToString()) = 0 Then
                Dim c As New CustomValidator With {
                    .IsValid = False,
                    .ErrorMessage = "You must select a settled status. If you are not sure, choose 'No settled status'"
                }
                Me.Page.Validators.Add(c)
                ValidationSummary1.ShowSummary = True
            Else
                If Not fldPreSettledStatus.Value.ToString = "NONE" AndAlso Len(fldPreSettledDate.Value.ToString()) = 0 Then
                    Dim c As New CustomValidator With {
                        .IsValid = False,
                        .ErrorMessage = "You must enter your pre-settled or settled status date."
                    }
                End If
            End If

        End If

    End Sub

    Private Sub btnContinue_Click(ByVal sender As System.Object, ByVal e As System.EventArgs) Handles btnContinue.Click

        Me.Page.Validate()
        If Page.Validators.Cast(Of BaseValidator)().Count(Function(v) Not v.IsValid) > 0 Then
            ScrollToBottom()
        End If

        If Me.Page.IsValid Then

            Dim strTrimmedPostCode As String = postcode.Value.Replace(" ", "")
            WorkingData.EnrolmentRequestRow.PostcodeOut = GetPostcodeOut(strTrimmedPostCode)
            WorkingData.EnrolmentRequestRow.PostcodeIn = GetPostcodeIn(strTrimmedPostCode)

            WorkingData.EnrolmentRequestRow.EthnicGroupID = drpEthnicGroup.SelectedItem.Value
            WorkingData.EnrolmentRequestRow.CountryID = drpCountryOfResidence.SelectedItem.Value
            WorkingData.EnrolmentRequestRow.NationalityID = drpCountryOfResidence.SelectedItem.Value
            WorkingData.EnrolmentRequestRow.EuroResidentID = CBool(IIf(drpEuroResidentID.SelectedItem.Value = "0", True, False))

            If WorkingData.EnrolmentRequestRow.EuroResidentID Then
                WorkingData.EnrolmentRequestRow.DateOfEntryUK = Nothing
                WorkingData.EnrolmentRequestRow.StudentDetailUserDefined23 = Nothing 'Pre-settled Status UDF
                WorkingData.EnrolmentRequestRow.StudentDetailUserDefined24 = Nothing 'Pre-settled Status Date UDF
            End If

            If CCCflupSettledStatus.HasFile() Then
                Dim rowAttachment = WorkingData.EnrolmentRequestAttachments.NewRow
                _lastAttachmentID -= 1
                With rowAttachment
                    .AttachmentID = _lastAttachmentID
                    .TypeOfEvidence = "Uploaded Settled Status Evidence"
                    .Attachment = CCCflupSettledStatus.FileBytes
                    .FileName = CCCflupSettledStatus.FileName
                    .Size = CCCflupSettledStatus.FileBytes.Length
                    .Notes = "Settled Status Evidence"
                    If CCCAttachmentThumbnailGenerator.FilenameIndicatesFileIsCompatibleImage(CCCflupSettledStatus.FileName) Then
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
                HartlepoolCollege.HCFESessionHandler.UploadedSettledStatusEvidence = True
                WorkingData.EnrolmentRequestRow.StudentDetailUserDefined25 = "YES" 'Pre-settled Status Evidence Receieved UDF
            Else
                WorkingData.EnrolmentRequestRow.StudentDetailUserDefined25 = "NO"
            End If


        End If

    End Sub

End Class
