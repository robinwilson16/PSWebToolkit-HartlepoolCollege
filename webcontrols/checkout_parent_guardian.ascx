<%@ Control Language="VB" AutoEventWireup="false" CodeFile="checkout_parent_guardian.ascx.vb" Inherits="webcontrols_checkout_parent_guardian" %>

<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit"
    TagPrefix="cc1" %>

<div id="zone-pre-content-wrapper" class="zone-wrapper zone-pre-content-wrapper clearfix">  
	<div id="zone-pre-content" class="zone zone-pre-content clearfix container-12">
		<div class="grid-9 region region-pre-content" id="region-pre-content">
			Location: <div class="breadcrumb"><a href="https://www.hartlepoolfe.ac.uk">Home</a> &raquo; <a href="https://www.hartlepoolfe.ac.uk/courses/finder">Courses</a></div>
			<h1 class="title" id="page-title">Course Enrolment</h1>	
		</div>
	</div>
</div>

<br /><br />
                <ol class="breadcrumb" id="breadcrumbapps" runat="server">
                  <li><a href="default.aspx">Home</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout.ascx">Checkout</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout_applications.ascx">Personal Details</a></li>
                   
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout_applications2.ascx">Further Details</a></li>
                  <li class="active">Parent / Guardian</li>
                </ol>
                   <ol class="breadcrumb" id="breadcrumbenrols" runat="server">
                  <li><a href="default.aspx">Home</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout.ascx">Checkout</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout_enrolments.ascx">Personal Details</a></li>
                   
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout_enrolments2.ascx">Further Details</a></li>
                  <li class="active">Parent / Guardian</li>
                </ol>

<div id="zone-content-wrapper" class="zone-wrapper zone-content-wrapper clearfix">  
	<div id="zone-content" class="zone zone-content clearfix container-12">
		<div class="grid-12 region region-content" id="region-content">
			<a id="main-content"></a>
			<article>
				<div class="form">
					<div id="parent1panel" runat="server">
						<div style="color:white">
							<h4>Contact Details - Parent/Guardian 1</h4>
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentFirstName" ID="StudentEnrolmentField2" runat="server" IsRequired="false" LabelWidth="200" />
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentSurname" ID="StudentEnrolmentField6" runat="server" IsRequired="false" LabelWidth="200" />
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentTitle" ID="StudentEnrolmentField8" runat="server" IsRequired="false" LabelWidth="200" />
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentPhoneNumber" ID="StudentEnrolmentField10" runat="server" LabelWidth="200" />
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentEmailAddress" ID="StudentEnrolmentField11" runat="server"  LabelWidth="200"/>
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentMobileTel" ID="StudentEmailField1" runat="server" IsRequired="false" LabelWidth="200" />
						</div>
						<div class="we-form-item">
							<span class="checkbox">
								<cc1:StudentEnrolmentField StudentEnrolmentFieldType="IsLivingWithParent" CustomCaption="Tick this box if you live with the above parent" ID="StudentEnrolmentField16" runat="server" IsRequired="false" LabelWidth="250" Width="320" />
							</span>
						</div>
					</div>

					<div id="parent2panel" runat="server">
						<div style="color:white">
							<h4>Contact Details - Parent/Guardian 2</h4>
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2FirstName" ID="StudentEnrolmentField9" runat="server" IsRequired="false" LabelWidth="200" />
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2Surname" ID="StudentEnrolmentField12" runat="server" IsRequired="false" LabelWidth="200" />
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2Title" ID="StudentEnrolmentField13" runat="server" IsRequired="false" LabelWidth="200" />
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2PhoneNumber" ID="StudentEnrolmentField14" runat="server" LabelWidth="200" />
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2EmailAddress" ID="StudentEnrolmentField15" runat="server"  LabelWidth="200"/>
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2MobileTel" ID="StudentEmailField2" runat="server" IsRequired="false" LabelWidth="200" />
						</div>
						<div class="we-form-item">
							<span class="checkbox">
								<cc1:StudentEnrolmentField StudentEnrolmentFieldType="IsLivingWithParent2" CustomCaption="Tick this box if you live with the above parent" ID="StudentEnrolmentField17" runat="server" IsRequired="false" LabelWidth="250" Width="320" />
							</span>
						</div>
					</div>
				
					<div class="form-actions">
						<cc1:CCCButton id="btnBack" runat="server" Text="Back" />
						<cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" CausesValidation="true" />
						<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="" />
					</div>
				</div>
			</article>
		</div>
	</div>
</div>

        
    <br />
    

