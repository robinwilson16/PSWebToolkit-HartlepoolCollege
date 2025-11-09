<%@ Control Language="VB"  AutoEventWireup="false" CodeFile="checkout_dataprotection_apponly.ascx.vb" Inherits="checkout_dataprotection_apponly"  %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>
    
<div id="zone-pre-content-wrapper" class="zone-wrapper zone-pre-content-wrapper clearfix">  
	<div id="zone-pre-content" class="zone zone-pre-content clearfix container-12">
		<div class="grid-9 region region-pre-content" id="region-pre-content">
			Location: <div class="breadcrumb"><a href="https://www.hartlepoolfe.ac.uk">Home</a> &raquo; <a href="https://www.hartlepoolfe.ac.uk/courses/finder">Courses</a></div>
			<h1 class="title" id="page-title">Course Application</h1>	
		</div>
	</div>
</div>
<div id="zone-content-wrapper" class="zone-wrapper zone-content-wrapper clearfix">  
	<div id="zone-content" class="zone zone-content clearfix container-12">
		<div class="grid-12 region region-content" id="region-content">
			<a id="main-content"></a>
			<article>

				<ul id="steps">
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout.ascx">1. Your courses</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_applications.ascx">2. Personal details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_applications2.ascx">3. Address details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_applications2.ascx">4. Other details</a></li>
					<li class="current">5. Declaration</li>
				</ul>
				
				<h3><kbd><asp:Label ID="AcademicYear" runat="server" /></kbd></h3>

				<div class="alert alert-secondary" role="alert">
					<h4 class="alert-heading"><asp:Label ID="CourseDetails" runat="server" /></h4>
				</div>

				<p><strong>Please take time to read through this declaration before proceeding.</strong></p>
				<h2>How We Use Your Personal Information.</h2>
				<p>For further information about use of and access of your personal data, details of organisations with whom we regularly share data, information about how long we retain your data, and how to change your consent to being contacted, please visit: </p>
				<p><a href="https://www.gov.uk/government/publications/esfa-privacy-notice">https://www.gov.uk/government/publications/esfa-privacy-notice</a> <br> <a href="https://www.hartlepoolfe.ac.uk/college/privacy-policy">https://www.hartlepoolfe.ac.uk/college/privacy-policy</a></p>

				<div class="form">
					<div class="we-form-item" style="color:white;font-weight:bold;">
						<span>Please select the methods we (HCFE) can contact you by.</span><br />
						<span>Please note this is for contacting you for educational purposes only.</span>
					</div>
					<div class="we-form-item">
						<span class="checkbox">
							<asp:CheckBox ID="chkConsentToSMS" runat="server" ClientIDMode="static" Text=" Text Message" Font-Bold="True" CausesValidation="True" />
						</span>	
					</div>
					<div class="we-form-item">
						<span class="checkbox">
							<asp:CheckBox ID="chkGDPRAllowContactPhone" runat="server" ClientIDMode="static" Text=" Telephone" Font-Bold="True" CausesValidation="True" />
						</span>	
					</div>
					<div class="we-form-item">
						<span class="checkbox">
							<asp:CheckBox ID="chkGDPRAllowContactEmail" runat="server" ClientIDMode="static" Text=" Email" Font-Bold="True" CausesValidation="True" />
						</span>	
					</div>
					<br />
					<hr />
					<div class="we-form-item">
						<span class="checkbox">
							<asp:CheckBox ID="chkAcceptMarketingConsent" runat="server" ClientIDMode="static" Text=" I would like to receieve marketing information" Font-Bold="True" CausesValidation="True" />
						</span>	
					</div>
				</div>
				<br />

				<div class="form">
					<span class="checkbox"><asp:CheckBox ID="chkConfirm" runat="server" Text="I confirm that I have read the declaration above" Font-Bold="True" /></span>
					<div class="form-actions">
				        <cc1:CCCButton id="btnBack" ClientIDMode="static" runat="server" Text="Back" LinkResource="checkout_applications3_aspx"/>
				        <cc1:CCCButton ID="btnContinue" ClientIDMode="static" runat="server" Text="Continue" CausesValidation="true" />
				    </div>
				    <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="" />
				</div>
				
			</article>
		</div>
	</div>
</div>