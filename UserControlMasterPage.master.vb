Option Explicit On
Option Strict On

Imports CompassCC.CCCSystem.CCCCommon
Imports CompassCC.ProSolution.PSWebEnrolmentKit

Partial Class UserControlMasterPage
    Inherits System.Web.UI.MasterPage

    Protected Overrides Sub OnLoad(e As EventArgs)
        MyBase.OnLoad(e)

        LoadLinks()


       
        If WorkingData.Provider.GetType Is GetType(SessionWorkingDataProvider) Then
            If Not WorkingData.CurrentLoggedOnUserRow Is Nothing Then
                regLinks.Visible = False
                regLoggedIn.Visible = True
                username.InnerText = "Logged in as: " & 
                WorkingData.CurrentLoggedOnUserRow.Email
                ''CCCPS-83300: Restricting simultaneous session with same user.
                If Request.Url.AbsoluteUri.IndexOf("logout.ascx", StringComparison.OrdinalIgnoreCase) = -1 AndAlso Not WebUserDataTableAdapter.IsSessionValid(WorkingData.WebUserID, Session.SessionID) Then

                    Response.Redirect("~/webenrolment.aspx?page=~/account/ccc/Logout.ascx")
                Else
                    ''CCCPS-83300: Display last login info for user.
                    'lnkLastLoginInfo.Title = WorkingData.LastSessionInfo
                    'If CCCBlankLibrary.IsBlank(lnkLastLoginInfo.Title) Then
                        'lnkLastLoginInfo.Visible = False
                    'End If
                End If
            Else
                username.Visible = False
                regLinks.Visible = True
                regLoggedIn.Visible = False
            End If
        Else
            If System.Web.HttpContext.Current.User.Identity.IsAuthenticated Then
                username.InnerText = "Logged in as: " & HttpContext.Current.User.Identity.Name
                regLinks.Visible = False
                regLoggedIn.Visible = True
                lnkLogout.Visible = True
            Else
                username.Visible = False
                regLinks.Visible = True
                regLoggedIn.Visible = False
            End If
        End If


    End Sub
    'Protected Overrides Sub OnPreRender(e As EventArgs)
    '    MyBase.OnPreRender(e)

    '    If WorkingData.Provider.GetType Is GetType(SessionWorkingDataProvider) Then
    '        lnkRegister.NavigateUrl = "webenrolment.aspx?page=~/account/ccc/Register.ascx"
    '        lnkLogin.NavigateUrl = "webenrolment.aspx?page=~/account/ccc/Login.ascx"
    '        lnkLogout.NavigateUrl = "webenrolment.aspx?page=~/account/ccc/Logout.ascx"
    '        lnkAccount.Visible = True
    '    Else
    '        lnkRegister.NavigateUrl = "account/aspnetdb/Register.aspx"
    '        lnkLogin.NavigateUrl = "account/aspnetdb/Login.aspx"
    '        lnkLogout.NavigateUrl = "account/aspnetdb/Logout.aspx"
    '        lnkAccount.Visible = False
    '    End If


    'End Sub


    Private Sub LoadLinks()

        Dim htmlHeader As HtmlHead = CType(Page.Master.FindControl("header"), HtmlHead)
        
        Dim css4 As New HtmlGenericControl()
        css4.TagName = "link"
        css4.Attributes.Add("rel", "stylesheet")
        css4.Attributes.Add("type", "text/css")
        'css4.Attributes("href") = ResolveUrl("~/_css/jquery-ui.min.css")
        css4.Attributes("href") = ResolveUrl("~/Scripts/jquery-ui/themes/base/jquery-ui.min.css")
        htmlHeader.Controls.Add(css4)

        Dim js1 As New HtmlGenericControl("script")
        js1.Attributes("type") = "text/javascript"
        'js1.Attributes("src") = ResolveUrl("~/js/jquery.js")
        js1.Attributes("src") = ResolveUrl("~/Scripts/jquery/dist/jquery.min.js")
        htmlHeader.Controls.Add(js1)

        Dim js1Migrate As New HtmlGenericControl("script")
        js1Migrate.Attributes("type") = "text/javascript"
        js1Migrate.Attributes("src") = ResolveUrl("~/Scripts/jquery-migrate/dist/jquery-migrate.min.js")
        htmlHeader.Controls.Add(js1Migrate)

        Dim js2 As New HtmlGenericControl("script")
        js2.Attributes("type") = "text/javascript"
        js2.Attributes("src") = ResolveUrl("~/js/respond.min.js")
        htmlHeader.Controls.Add(js2)

        Dim js3 As New HtmlGenericControl("script")
        js3.Attributes("type") = "text/javascript"
        js3.Attributes("src") = ResolveUrl("~/js/html5shiv.js")
        htmlHeader.Controls.Add(js3)

      

        Dim js5 As New HtmlGenericControl("script")
        js5.Attributes("type") = "text/javascript"
        'js5.Attributes("src") = ResolveUrl("~/js/bootstrap.min.js")
        js5.Attributes("src") = ResolveUrl("~/Scripts/bootstrap/js/bootstrap.bundle.min.js")
        htmlHeader.Controls.Add(js5)

        Dim js6 As New HtmlGenericControl("script")
        js6.Attributes("type") = "text/javascript"
        'js6.Attributes("src") = ResolveUrl("~/js/jquery-ui.min.js")
        js6.Attributes("src") = ResolveUrl("~/Scripts/jquery-ui/jquery-ui.min.js")
        htmlHeader.Controls.Add(js6)

        Dim js4 As New HtmlGenericControl("script")
        js4.Attributes("type") = "text/javascript"
        js4.Attributes("src") = ResolveUrl("~/js/custom.js")
        htmlHeader.Controls.Add(js4)

        Dim css2 As New HtmlGenericSelfClosing()
        css2.TagName = "link"
        css2.Attributes.Add("rel", "stylesheet")
        css2.Attributes.Add("type", "text/css")
        'css2.Attributes("href") = ResolveUrl("~/content/bootstrap.min.css")
        css2.Attributes("href") = ResolveUrl("~/Scripts/bootstrap/css/bootstrap.min.css")
        htmlHeader.Controls.Add(css2)

        Dim cssFA As New HtmlGenericSelfClosing()
        cssFA.TagName = "link"
        cssFA.Attributes.Add("rel", "stylesheet")
        cssFA.Attributes.Add("type", "text/css")
        cssFA.Attributes("href") = ResolveUrl("~/Scripts/font-awesome/css/all.min.css")
        htmlHeader.Controls.Add(cssFA)

        Dim cssHCFE As New HtmlGenericSelfClosing()
        cssHCFE.TagName = "link"
        cssHCFE.Attributes.Add("rel", "stylesheet")
        cssHCFE.Attributes.Add("type", "text/css")
        cssHCFE.Attributes("href") = ResolveUrl("~/content/HCFE.css")
        htmlHeader.Controls.Add(cssHCFE)

        Dim jsHCFE As New HtmlGenericControl("script")
        jsHCFE.Attributes("type") = "text/javascript"
        jsHCFE.Attributes("src") = ResolveUrl("~/Scripts/HCFE.js")
        htmlHeader.Controls.Add(jsHCFE)

    End Sub
End Class

