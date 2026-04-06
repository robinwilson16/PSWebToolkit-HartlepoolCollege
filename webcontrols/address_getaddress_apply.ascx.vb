Imports CompassCC.ProSolution.PSWebEnrolmentKit
Imports Newtonsoft.Json
Imports System.Collections.Generic
Imports System.Linq
Imports System.Data
Imports CompassCC.CCCSystem.CCCCommon
Imports com.qas.prowebintegration
Imports System.Net


Partial Class webcontrols_address_getaddress_apply
    Inherits CheckoutBaseControl

    Public OfferingID1 As Integer?
    Public AcademicYearID As String

    Private canUseGetAddress As Boolean = SystemSettings.UseGetAddress
    Public Property SearchResults() As List(Of SimpleAddress)
        Get
            If ViewState("_SearchResults") IsNot Nothing Then
                Return ViewState("_SearchResults")
            Else
                ViewState("_SearchResults") = New List(Of SimpleAddress)
                Return ViewState("_SearchResults")
            End If
        End Get
        Set(ByVal value As List(Of SimpleAddress))
            ViewState("_SearchResults") = value
        End Set
    End Property

    Protected Overrides Sub OnInit(e As System.EventArgs)
        MyBase.OnInit(e)
    End Sub

    Protected Sub Page_PreRender(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.PreRender
        Dim HasEnrolments As Boolean = WorkingData.ShoppingCart IsNot Nothing AndAlso WorkingData.ShoppingCart.ContainsItemsOfType("Enrolment")
        pnlTermTimeAddress.Visible = HasEnrolments And Not PSWebEnrolmentProperties.IsCurrentlyTakingAltAddress

    End Sub


    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        Page.Title = "Address & Nationality | Hartlepool College of Further Education"

        If WorkingData.ShoppingCart.Items.Count = 0 Then
            Response.Redirect("https://www.hartlepoolfe.ac.uk/")
        End If

        OfferingID1 = WorkingData.ShoppingCart.Items(0).OfferingID

        Dim offeringRow As OfferingRow = OfferingHelper.GetOfferingDetails(OfferingID1)

        AcademicYearID = offeringRow.AcademicYearID
        AcademicYear.Text = "20" + offeringRow.AcademicYearID
        CourseDetails.Text = offeringRow.Code & " - " & offeringRow.Name

        Me.Page.MaintainScrollPositionOnPostBack = True

        'Clear class attributes first
        Me.Panel1.Attributes("class") = ""
        Me.alert1.Attributes("class") = ""

    End Sub

    Public Overrides Sub ValidateControl()

    End Sub



    Protected Sub btnContinue_Click(ByVal sender As Object, ByVal e As System.EventArgs) Handles btnContinue.Click
        Me.Page.Validate()

        If Me.Page.IsValid Then
            Dim blnApplicationsOnly As Boolean = WorkingData.ShoppingCart IsNot Nothing AndAlso Not WorkingData.ShoppingCart.ContainsItemsOfType("Enrolment")

            If blnApplicationsOnly Then
                Response.Redirect(GetResourceValue("checkout_applications2_aspx"))

            ElseIf optAnotherAddress.SelectedValue = "0" OrElse PSWebEnrolmentProperties.IsCurrentlyTakingAltAddress Then
                Response.Redirect(GetResourceValue("checkout_enrolments2_aspx"))
            Else
                'Need to capture another address
                PSWebEnrolmentProperties.IsCurrentlyTakingAltAddress = True
                Response.Redirect(GetResourceValue("address_0_aspx"))
            End If
        End If
    End Sub

    Private Function GetPostcodeOut(ByVal postcode As String) As String
        Dim strPostcodeOut As String = ""
        postcode = postcode.Replace(" ", "").Trim

        strPostcodeOut = postcode.Substring(0, Len(postcode) - 3)

        Return strPostcodeOut
    End Function
    Private Function GetPostcodeIn(ByVal postcode As String) As String
        Dim strPostcodeIn As String = ""
        postcode = postcode.Replace(" ", "").Trim

        strPostcodeIn = postcode.Substring(Len(postcode) - 3)

        Return strPostcodeIn
    End Function

    Protected Sub btnBack_Click(sender As Object, e As EventArgs) Handles btnBack.Click

        If WorkingData.ShoppingCart.ContainsItemsOfType("Application") Then
            Response.Redirect(GetResourceValue("checkout_applications_aspx"))
        ElseIf WorkingData.ShoppingCart.ContainsItemsOfType("Enrolment") Then
            Response.Redirect(GetResourceValue("checkout_enrolments_aspx"))
        ElseIf WorkingData.ShoppingCart.ContainsItemsOfType("Enquiry") Then
            Response.Redirect(GetResourceValue("checkout_enquiries_aspx"))
        End If

    End Sub


    Private Class AddressMatches
        Public matches As List(Of String)
    End Class
End Class

Public Class AddressIOAddresses
    Property Latitude As String
    Property Longitude As String
    Property Addresses As DataTable
End Class

<Serializable()>
Public Class SimpleAddress
    Property Address1 As String
    Property Address2 As String
    Property Address3 As String
    Property Address4 As String
    Property PostcodeOut As String
    Property PostcodeIn As String

    Public Overrides Function ToString() As String
        Return Address1 + ", " + Address2 + ", " + Address3 + ", " + Address4 & ", " + PostcodeOut & " " & PostcodeIn
        Return MyBase.ToString()
    End Function
End Class



