<%@ Control Language="VB" AutoEventWireup="false" CodeFile="checkout_enrolments.ascx.vb" Inherits="webcontrols_checkout_enrolments" %>

<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>

<div id="zone-pre-content-wrapper" class="zone-wrapper zone-pre-content-wrapper clearfix">  
	<div id="zone-pre-content" class="zone zone-pre-content clearfix container-12">
		<div class="grid-9 region region-pre-content" id="region-pre-content">
			<nav aria-label="breadcrumb">
				<ol class="breadcrumb">
					<li class="breadcrumb-item"><a href="https://www.hartlepoolfe.ac.uk">Home</a></li>
					<li class="breadcrumb-item"><a href="https://www.hartlepoolfe.ac.uk/courses/finder">Courses</a></li>
					<li class="breadcrumb-item active" aria-current="page">Enrolment Form</li>
				</ol>
			</nav>

			<h1 class="title" id="page-title">Course Enrolment</h1>	
		</div>
	</div>
</div>

<div id="zone-content-wrapper" class="zone-wrapper zone-content-wrapper clearfix">  
	<div id="zone-content" class="zone zone-content clearfix container-12">
		<div class="grid-12 region region-content" id="region-content">
			<a id="main-content"></a>
			<article>
				
				<ul id="steps">
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout.ascx">1. Your course(s)</a></li>
					<li class="current">2. Personal details</li>
					<li>3. Address & Nationality</li>
					<li>4. Other Details</li>
					<li>5. Employment Details</li>
					<li>6. Prior Attainment</li>
					<li>7. Medical Declaration</li>
					<li>8. Final Declaration</li>
				</ul>

				<div>
					<asp:Label ID="lblTest" runat="server"></asp:Label>
					<span>
						During the process of completing this form, you may be asked to upload the following items (this is not an exhaustive list, the page requesting the item will explain more):
					</span>
						<ul>
							<li>Personal Identification (e.g. Driving Licence, Passport, National ID Card etc)</li>
							<li>Evidence of any benefits you receive (e.g. Universal Credit, Job Seekers Allowance etc)</li>
						</ul>
					<span>
						Please have these items to hand before starting the form.
					</span>
					<p>
						Our student privacy policy can be viewed <a href="https://www.hartlepoolfe.ac.uk/college/privacy-policy/student-privacy-policy" target="_blank">here.</a>
					</p>
				</div>
				
				<div class="form">
					<h5>Personal Details</h5>
					<span style="color:white;">* indicates a mandatory field.</span>
					<div class="we-form-item">
						<span class="textfieldlabelrequired">Are you enrolled at another college/training provider currently? *</span>
						<asp:RadioButtonList runat="server" ID="fldEnrolledAtAnotherProvider" CssClass="form-input">
							<asp:ListItem Text="Yes" Value="True"></asp:ListItem>
							<asp:ListItem Text="No" Value="False"></asp:ListItem>
						</asp:RadioButtonList>
						<asp:CustomValidator ID="fldEnrolledAtAnotherProviderValidator" runat="server"></asp:CustomValidator>
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Title" CustomCaption="Title *" ID="fldTitle" runat="server" IsRequired="true" LabelWidth="200" ClientIDMode="Static" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="FirstForename" CustomCaption="Legal Firstname *" ID="StudentEnrolmentField1" runat="server" IsRequired="true" LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="KnownAs" CustomCaption="Preferred Firstname (e.g. If you prefer to be called Tom, where your legal firstname is Thomas)" ID="fldKnownAs" runat="server" IsRequired="false" LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="OtherForenames" CustomCaption="Other Forename(s) (e.g. Any middle names)" ID="StudentEnrolmentField15" runat="server" IsRequired="false" LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Surname" CustomCaption="Surname or Family Name *" ID="fldSurname" runat="server" IsRequired="true" LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="SurnameAtBirth" CustomCaption="Surname at Birth ₁" ID="StudentEnrolmentField10" runat="server" IsRequired="false" LabelWidth="200" />
						<span style="color:white">₁ <small>Surname at Birth is only required if your birth certificate shows different to your legal surname.</small></span>
					</div>
					<div class="we-form-item" id="divAnyPreviousNames" runat="server" ClientIDMode="Static">
						<span class="checkbox">
							<br />
							<span><strong>Have you ever had any previous names other than those entered above? (e.g. changed name by deed poll)</strong></span>
							<br />
							<asp:RadioButtonList ID="rblAnyPreviousNames" runat="server" ClientIDMode="Static" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="PaddedRadioButton">
								<asp:ListItem Value="0" Text=" No" />
								<asp:ListItem Value="1" Text=" Yes" />
							</asp:RadioButtonList>
						</span>
						<div id="pnlAnyPreviousNamesEntry" style="display: none;">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="StudentDetailUserDefined19" CustomCaption="Enter any previous names used" ID="StudentEnrolmentField11" runat="server" ClientIDMode="Static" IsRequired="false" LabelWidth="200" />
						</div>
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="UniqueLearnerNo" CustomCaption="Unique Learner Number ₂" CssClass="HideCaption" ID="fldULN" IsRequired="false" runat="server" LabelWidth="200" />
						<span style="color:white; font-weight:bold">₂ <small>Please note: Unique Learner Number is NOT your HCFE student number! Leave the box blank if you do not know your ULN.</small></span>
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField id="datepicker" runat="server" IsRequired="true" CustomCaption="Date Of Birth *" StudentEnrolmentFieldType="DateOfBirth"  LabelWidth="200" ClientIDMode="Static" CustomFieldType="Date" HTML5InputType="date" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Sex" CustomCaption="Gender *" ID="fldGender" runat="server" IsRequired="true" LabelWidth="200" ClientIDMode="Static" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Tel" CustomCaption="Home Telephone No." ID="StudentEnrolmentField5" IsRequired="false" runat="server" Title="Phone number must be 11 digits"  LabelWidth="200" Pattern="^((\(?0\d{4}\)?\s?\d{3}\s?\d{3})|(\(?0\d{3}\)?\s?\d{3}\s?\d{4})|(\(?0\d{2}\)?\s?\d{4}\s?\d{4}))(\s?\#(\d{4}|\d{3}))?$"/>
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="MobileTel" CustomCaption="Mobile No. *" ID="fldMobileTel" runat="server" title="Must be a valid mobile number" LabelWidth="200" Pattern="^(07[\d]{9,12}|447[\d]{7,11})$" MinLength="11" />
						<asp:CustomValidator ID="fldMobileTelValidator" runat="server"></asp:CustomValidator>
					</div>
					<div class="we-form-item">
						<cc1:StudentEmailField StudentEnrolmentFieldType="Email" CustomCaption="Email Address *" ID="StudentEnrolmentField3" runat="server" IsRequired="true" LabelWidth="200" HTML5InputType="email" Placeholder="e.g. name@domain.com" Pattern="^[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$" />
					</div>
					<div class="we-form-item">      
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="NI" CustomCaption="National Insurance No. ₃" ID="StudentEnrolmentField6" runat="server"  LabelWidth="200" />
						<span style="color:white">₃ <small>NI is mandatory for learners on Employer Responsive, Work Based, Employed or leaners on active benefits or who have been referred by Job Centre Plus.</small></span>
					</div>
					<div class="form-actions">
						<cc1:CCCButton id="btnBack" runat="server" Text="Back" LinkResource="checkout_aspx" ClientIDMode="Static" />
						<cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" LinkResource="address_getaddress_enrol_aspx" EnableEnterKey="true" CausesValidation="true" ClientIDMode="Static" />
					</div>
				</div>
				<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="red" />
			</article>
		</div>	
	</div>	
</div>

<script type="text/javascript">

	$(document).ready(function () {

			$("div[id$='pnlAnyPreviousNamesEntry']").hide()

        $('#rblAnyPreviousNames input').change(function () {

			if ($(this).val() == 1) {
				$("div[id$='pnlAnyPreviousNamesEntry']").show()
			}
			else {
                $("div[id$='pnlAnyPreviousNamesEntry']").hide()
            }

		});

    });

</script>

<script>
	document.addEventListener("DOMContentLoaded", function (event) {
		let fldTitle = document.getElementById(`cboTitle`);
		let fldTitleDatalist = addSearchableDropDown(fldTitle);

        let fldGender = document.getElementById(`cboSex`);
        let fldGenderDatalist = addSearchableDropDown(fldGender);
	});
</script>