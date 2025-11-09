<%@ Control Language="VB" AutoEventWireup="false" CodeFile="checkout_generic_enquiry.ascx.vb" Inherits="webcontrols_checkout_generic_enquiry" %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>
    
<div id="zone-pre-content-wrapper" class="zone-wrapper zone-pre-content-wrapper clearfix">  
	<div id="zone-pre-content" class="zone zone-pre-content clearfix container-12">
		<div class="grid-9 region region-pre-content" id="region-pre-content">
			Location: <div class="breadcrumb"><a href="https://www.hartlepoolfe.ac.uk">Home</a> &raquo; <a href="https://www.hartlepoolfe.ac.uk/courses/finder">Courses</a></div>
			<h1 class="title" id="page-title">Course Enquiry</h1>	
		</div>
	</div>
</div>
<div id="zone-content-wrapper" class="zone-wrapper zone-content-wrapper clearfix">  
	<div id="zone-content" class="zone zone-content clearfix container-12">
		<div class="grid-12 region region-content" id="region-content">
			<a id="main-content"></a>
			<article>
   
				<div class="form">
					<div class="we-form-item">
				        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Title" ID="fldTitle" CustomCaption="Title *" runat="server" IsRequired="true"  />
				    </div>
				    <div class="we-form-item">
				        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="FirstForename" ID="fldFirstForename" CustomCaption="Forename *" runat="server" IsRequired="true"  />
				    </div>
				    <div class="we-form-item">
				        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Surname" ID="fldSurname" CustomCaption="Surname *" runat="server" IsRequired="true"  />
				    </div>
				    <div class="we-form-item">
				        <cc1:StudentEnrolmentField id="datepicker" runat="server" IsRequired="true" StudentEnrolmentFieldType="DateOfBirth" CustomCaption="Date of Birth *" ClientIDMode="Static" CustomFieldType="Date"  />
				    </div>
				    <div class="we-form-item">
				        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Sex" ID="fldSex" CustomCaption="Gender" runat="server"  />
				    </div>
				    <div class="we-form-item">
				        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Tel1" ID="fldTel1" runat="server"   CustomCaption="Telephone"/>
				    </div>
				    <div class="we-form-item">
				        <cc1:StudentEmailField StudentEnrolmentFieldType="EmailAddress" CustomCaption="Email Address *" ID="fldEmailAddress" runat="server" IsRequired="true" HTML5InputType="email" Placeholder="e.g. name@domain.com" Pattern="^[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$"  />
				    </div>
				    <div class="we-form-item">
				        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Enquiry" ID="fldEnquiry" runat="server" CustomFieldType="Other" IsRequired="true"  CustomCaption="Please provide some details about your enquiry *"/>
				    </div>

				    <label>Are there any subjects that you are particularly interested in studying? (Pick up to 5)</label>
				    <div class="we-form-item">
				        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="SubjectID" ID="fldSubjectID" runat="server" IsRequired="false"  CustomCaption=" " />
				    </div>
				    <div class="we-form-item">
				        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Subject2ID" ID="fldSubject2ID" runat="server" IsRequired="false"  CustomCaption=" " />
				    </div>
				    <div class="we-form-item">
				        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Subject3ID" ID="fldSubject3ID" runat="server" IsRequired="false"  CustomCaption=" " />
				    </div>
				    <div class="we-form-item">
				        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Subject4ID" ID="fldSubject4ID" runat="server" IsRequired="false"  CustomCaption=" " />
				    </div>
				    <div class="we-form-item">
				        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Subject5ID" ID="fldSubject5ID" runat="server" IsRequired="false"  CustomCaption=" " />
				    </div>
				    <div class="form-actions">
						<cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" CausesValidation="true" />
					</div>
					<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="" />
				</div>

    		</article>
		</div>
	</div>
</div>