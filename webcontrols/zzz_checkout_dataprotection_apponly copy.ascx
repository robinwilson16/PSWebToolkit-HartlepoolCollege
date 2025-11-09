<%@ Control Language="VB"  AutoEventWireup="false" CodeFile="checkout_dataprotection_apponly.ascx.vb" Inherits="checkout_dataprotection_apponly"  %>

<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit"
    TagPrefix="cc1" %>

<br /><br />
                <ol class="breadcrumb" id="breadcrumbapps" runat="server">
                  <li><a href="default.aspx">Home</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout.ascx">Checkout</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout_applications.ascx">Personal Details</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout_applications2.ascx">Further Details</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout_applications3.ascx">Other Details</a></li>                 
                  <li class="active">Declaration</li>
                </ol>

<h3>Declaration<small> Please take time to read through this declaration before proceeding</small></h3>
<br /><br />
    <h4>How We Use Your Personal Information.</h4>
<p>The personal information you provide is passed to the Chief Executive of Skills Funding and, when needed, the Department for Education, including the Education Funding Agency to meet legal responsibilities under the Apprenticeships, Skills, Children and Learning Act 2009, and for the Agency’s Learning Records (LRS) to create and maintain a unique learner number (ULN) and a Personal learning record (PLR).  The information you provide may be shared with other organisations for education, training and, employment and well-being-related purposes, including research.</p>
<br />
Further information about use of and access to your personal data, and details of organisations with whom we regulary share data are available at: <a href="https://www.gov.uk/government/publications/sfa-privacy-notice">https://www.gov.uk/government/publications/sfa-privacy-notice</a><br />
<br />
<p> <asp:CheckBox ID="chkConfirm" runat="server" 
            Text="I confirm that I have read the declaration above" Font-Bold="True" /></p>
   

        <cc1:CCCButton id="btnBack" runat="server" Text="Back" ImageResource="btnBack" LinkResource="checkout_applications3_aspx"/>
        <cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" ImageResource="btnContinue" CausesValidation="true" />


    <br />
    <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="" />


