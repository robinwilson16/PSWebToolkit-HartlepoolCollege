<%@ control Language="VB" AutoEventWireup="false" CodeFile="checkout_applications2.ascx.vb" Inherits="checkout_applications2"  %>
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
					<li class="current">3. Address details</li>
					<li>4. Other details</li>
					<li>5. Declaration</li>
				</ul>
				
				<h3><kbd><asp:Label ID="AcademicYear" runat="server" /></kbd></h3>

				<div class="alert alert-secondary" role="alert">
					<h4 class="alert-heading"><asp:Label ID="CourseDetails" runat="server" /></h4>
				</div>

				<div class="form">
					<div class="we-form-item">
						<cc1:StudentEnrolmentField runat="server" ID="fldAddress1" StudentEnrolmentFieldType="Address1" CustomCaption="Address 1 *" IsRequired="true" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField runat="server" ID="fldAddress2" StudentEnrolmentFieldType="Address2" CustomCaption="Address 2" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField runat="server" ID="fldAddress3" StudentEnrolmentFieldType="Address3" CustomCaption="Town *" IsRequired="true" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField runat="server" ID="fldAddress4" StudentEnrolmentFieldType="Address4" CustomCaption="County" />
					</div>
					<div class="we-form-item">
						<label for="postcode">Postcode *</label>
						<input runat="server" type="text" id="postcode" class="form-control" name="pre[postalcode]" placeholder="Your postcode here..." autocomplete="off" pattern="^([Gg][Ii][Rr] 0[Aa]{2})|((([A-Za-z][0-9]{1,2})|(([A-Za-z][A-Ha-hJ-Yj-y][0-9]{1,2})|(([A-Za-z][0-9][A-Za-z])|([A-Za-z][A-Ha-hJ-Yj-y][0-9][A-Za-z]?))))\s?[0-9][A-Za-z]{2})$" Title="Please enter a valid Postcode" />
						<%--pattern="^([Gg][Ii][Rr] 0[Aa]{2})|((([A-Za-z][0-9]{1,2})|(([A-Za-z][A-Ha-hJ-Yj-y][0-9]{1,2})|(([A-Za-z][0-9][A-Za-z])|([A-Za-z][A-Ha-hJ-Yj-y][0-9][A-Za-z]?))))\s?[0-9][A-Za-z]{2})$" Title="Please enter a valid Postcode"--%>
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="NumberOfYearsAtCurrentAddress" CustomCaption="No. of years at current address" ID="StudentEnrolmentField10" runat="server" LabelWidth="250" />
					</div>
					<div class="we-form-item">
                        <!--<cc1:StudentEnrolmentField StudentEnrolmentFieldType="EthnicGroupID" CustomCaption="Ethnic Origin *" ID="StudentEnrolmentField12" runat="server" IsRequired="true" LabelWidth="200" />-->
						<asp:Label ID="lblEthnicGroup" runat="server" Font-Bold="true" ForeColor="White" Text="Ethnic Origin *" />
						<asp:DropDownList ID="drpEthnicGroup" runat="server" />
					</div>
					<div class="form-actions">
						<cc1:CCCButton id="btnBack" ClientIDMode="static" runat="server" Text="Back" LinkResource="address_getaddress_apply_aspx"/>
						<cc1:CCCButton ID="btnContinue" ClientIDMode="static" runat="server" Text="Continue" LinkResource="checkout_applications3_aspx" CausesValidation="true" />
					</div>
					<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="" />
				</div>
				
			</article>
		</div>
	</div>
</div>