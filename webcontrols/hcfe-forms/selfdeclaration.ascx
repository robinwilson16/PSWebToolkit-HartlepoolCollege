<%@ control Language="VB" AutoEventWireup="false" CodeFile="~/webcontrols/hcfe-forms/selfdeclaration.ascx.vb" Inherits="hcfe_forms_selfdeclaration" %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>
<%@ Register Src="~/webcontrols/StudentSignature.ascx" TagPrefix="uc1" TagName="StudentSignature" %>
<%@ Register Src="~/webcontrols/GooglereCAPTCHA.ascx" TagPrefix="uc2" TagName="GooglereCAPTCHA" %>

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

			<h2 class="title" id="page-title">Self Declaration Of Receipt Of Benefit And/Or Progression Into Employment</h2>	

			<ul id="steps">
				<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout.ascx">1. Your course(s)</a></li>
				<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments.ascx">2. Personal details</a></li>
				<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments2.ascx">3. Address & Nationality</a></li>
				<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments3.ascx">4. Other Details</a></li>
				<li class="current">5. Employment Details</li>
				<li>6. Prior Attainment</li>
				<li>7. Medical Declaration</li>
				<li>8. Final Declaration</li>
			</ul>

		</div>
	</div>
</div>

<div id="overlay">
	<div id="popupheader">
		<div><button class="btn" id="OverlayClose">Close</button></div>
		<h2>Proof Of Entitlement <%=AcademicYearID %></h2>
	</div>
	<div id="popup">
		<p>You must upload proof of your entitlement to benefits in order to complete this online form.</p>
		<p>Evidence can be uploaded as either a photocopy or a clear photo in and must be in one of the following formats: <strong>jpg, jpeg, png, gif, doc, docx, pdf</strong></p>
		<p><strong>You can upload a maximum of 5 files and each file must not be larger than 10MB in size.</strong></p>
		<p><strong>If the photo or photocopy of your document(s) is not clear enough, you will be asked to send it again.</strong></p>
		<h3>List of accepted documents:</h3>
		<ul>
			<li>Recent letter (all pages) from DWP or local Job Centre confirming receipt of Job Seekers Allowance (JSA), income-related Employment and Support Allowance (ESA)</li>
			<li><asp:label ID="benefitLabelUC1" runat="server">Universal Credit (UC) statement printout or screen print displaying the value of take home pay (&pound;0-&pound;892 individual claims, &pound;1,437 household claims), date of the evidence covers the day prior to course start date/enrolment date</asp:label></li>
			<li>Current/Valid Working Tax Credit Award Notice (all pages)</li>
			<li>Your application form stamped by the Job Centre</li>
			<li>Photocopy of current Housing Department letter (all pages) confirming Maximum Housing Benefit because of an Income-Based claim - this must be stated on the letter</li>
			<li>Unemployed learners who are a named dependant on an eligible benefit</li>
			<li><asp:label ID="benefitLabelOther" runat="server">Payslips for the last six months for those learners who are employed and earn 16 times less than the NMW a week or &pound;892 a month</asp:label></li>
			<li><asp:label ID="benefitLabelLW" runat="server">I am employed and/or self-employed and my annual gross salary is less than &pound;26,800 (for non-devolved areas), &pound;32,000 (North East Mayoral Strategic Authority resident), or you are self-referring and a TVCA Resident</asp:label></li>
		</ul>
		<p><strong>NO REMISSION FOR FULL COST COURSES, H.E. (Teesside University) COURSES or where the learner does not meet the residency criteria</strong></p>
		<h3>List of non-accepted documents</h3>
		<ul style="font-weight:bold">
			<li>Council Tax Benefit: single occupancy relief and student reduction are not eligible for fee remission</li>
			<li><asp:label ID="benefitLabelUC2" runat="server">Universal Credit statements that evidence take home pay greater than &pound;892 a month per individual/&pound;1,437 for household claims</asp:label></li>
			<li>BANK STATEMENTS WILL NOT BE ACCEPTED AS PROOF OF BENEFIT AS THIS DOCUMENT DOES NOT DETERMINE WHETHER THE CLAIMAINT IS WORKING OR NOT.</li>
		</ul>
	</div>
</div>

<div id="zone-content-wrapper" class="zone-wrapper zone-content-wrapper clearfix">  
	<div id="zone-content" class="zone zone-content clearfix container-12">
		<div class="grid-12 region region-content" id="region-content">
			<a id="main-content"></a>
			<article>
				<h4>Proof Of Entitlement <%=AcademicYearID %></h4>
				<p><strong>By submitting this form, you confirm that you are eligible for funding by the Education & Skills Funding Agency as described in the Funding Rules 20<%=AcademicYearID %> and documented on your Hartlepool College of Further Education Enrolment Form/Learning Agreement.</strong></p>
				
				<p><strong>You must fill out this form carefully and provide correct information. You are also required to upload evidence of your benefits at the end of this form. Please have this available before completing the form.</strong></p>
				<div class="form" style="color:white;"><p><strong>To see the accepted forms of proof of entitlement and the format they should be uploaded in, click <button id="TriggerOverlay" class="btn">here</button></strong></p></div>
                <div class="form" id="panel1">

					<span style="color:white;">Please select the type of benefit you are in receipt of:</span>
                    <asp:RadioButtonList ID="radListBenefitType" runat="server" ClientIDMode="Static">
						<asp:ListItem Value="1" Text="I am in receipt of Jobseekers Allowance (JSA)"/>
						<asp:ListItem Value="2" Text="I am in receipt of Employment and Support Allowance (ESA)" />
						<asp:ListItem Value="3" Text="I/We receive Universal Credit (UC), and my/our take-home pay as recorded on my/our UC statement (disregarding UC payments and other benefits) is less than &pound;892 a month (individual) or &pound;1,437 a month (household claims)" />
						<asp:ListItem Value="4" Text="I am in receipt of another state benefit (not listed above) and earn less than 16 times the NMW a week or &pound;892 a month (individual) or &pound;1,437 (household claims) and want to be employed or progress into more sustainable employment." />
						<asp:ListItem Value="5" Text="I am employed and/or self-employed and my annual gross salary is less than &pound;26,800 (for non-devolved areas), &pound;32,000 (North East Mayoral Strategic Authority resident), or you are self-referring and a TVCA Resident" />
                    </asp:RadioButtonList>

					<div class="form" id="pnlOtherBenefit" runat="server" style="color:white">
						<span>As you have selected another state benefit above, please select the type of benefit you are receiving.</span>
						<asp:CheckboxList ID="chkListOtherBenefit" runat="server" ClientIDMode="Static">
							<asp:ListItem Value="IS" Text="Income Support" />
							<asp:ListItem Value="CT" Text="Council Tax Benefit" />
							<asp:ListItem Value="WT" Text="Working Tax Credit" />
							<asp:ListItem Value="OS" Text="Other State Benefit" />
						</asp:CheckboxList>
						<div class="we-form-item" id="pnlOtherStateBenefit" style="color:white">
                            <asp:Label ID="lblOtherStateBenefit" runat="server" Text="Please enter the type of 'Other State Benefit'"></asp:Label>
                            <asp:TextBox ID="txtOtherStateBenefit" runat="server" />
						</div>
					</div>
				</div>
				<div>
					<p>&nbsp;</p>
					<div class="we-form-item">
						<h4>Please read this declaration carefully before proceeding.</h4>
						<p>This declaration forms part of the enrolment process for eligible courses. Course fees at the appropriate rate will be charged where the declaration is not complete, or incomplete.</p>
						<p>I confirm that I intend to undertake my learning programme in order to gain employment and/or to progress with further study with the aim of employment. I confirm that all the information provided to HCFE on this form is correct and that I am currently in receipt of the benefit(s) ticked above and have provided evidence.</p>
						<p><strong>I understand that if I have declared false information, action may be taken to reclaim the course fees from me.</strong></p>
					</div>
				</div>
				<div class="form" style="color:white">
					<div class="we-form-item">
						<asp:Label ID="lblRefNo" runat="server" Text="Student Number (if known)" Font-Bold="true"/>
						<asp:TextBox ID="txtRefNo" runat="server" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="FirstForename" CustomCaption="Legal Firstname *" ID="txtFirstName" runat="server" IsRequired="true" LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="OtherForenames" CustomCaption="Other Forename(s)" ID="txtOtherForenames" runat="server" IsRequired="false" LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Surname" CustomCaption="Surname or Family Name *" ID="txtSurname" runat="server" IsRequired="true" LabelWidth="200" />
					</div>
					<div class="we-form-item">
                        <cc1:StudentEnrolmentField ID="datepicker" runat="server" ClientIDMode="Static" CustomCaption="Date of Birth (dd/MM/yyyy) *" StudentEnrolmentFieldType="DateOfBirth" CustomFieldType="Date" HTML5InputType="date" />
					</div>
					<div class="we-form-item">
						<asp:Label ID="lblUploadBenefitEvidence" runat="server" Text="Upload your benefit evidence *:	" Font-Bold="true"/>
						<asp:FileUpload ID="flupBenefitEvidence" runat="server" Multiple="Multiple" />
					</div>
					<div class="we-form-item">
                        <uc1:StudentSignature runat="server" ID="StudentSignature"/>
					</div>
					<br />
					<!-- <uc2:GooglereCAPTCHA runat="server" ID="Captcha" /> -->
					<div class="form-actions">
                        <asp:Button ID="btnContinue" runat="server" Text="Submit" CausesValidation="true" ClientIDMode="Static" />
				   		<!--<cc1:CCCButton id="btnBack" runat="server" Text="Back" LinkResource="checkout_aspx" ClientIDMode="Static" />
				   		<cc1:CCCButton ID="btnContinue1" runat="server" Text="Continue" LinkResource="checkout_applications2_aspx" CausesValidation="true" ClientIDMode="Static" />-->
					</div>
				</div>
				<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="red" />
			</article>
		</div>
	</div>
</div>

<script type="text/javascript">
	window.onload = function () {

		// Benefit Type
		var chkListBenefitType = document.getElementById("<%=radListBenefitType.ClientID %>");
		var chkBenefitTypeBoxes = chkListBenefitType.getElementsByTagName("INPUT");

		if (chkBenefitTypeBoxes[3].checked) {
			$("div[id$='pnlOtherBenefit']").show()
		}
		else {
            $("div[id$='pnlOtherBenefit']").hide()
        }

        for (var i = 0; i < chkBenefitTypeBoxes.length; i++) {
            chkBenefitTypeBoxes[i].onchange = function () {
                for (var i = 0; i < chkBenefitTypeBoxes.length; i++) {
                    if (chkBenefitTypeBoxes[3].checked) {
						$("div[id$='pnlOtherBenefit']").show()
					}
                    else if (chkBenefitTypeBoxes[3].checked == false) {
                        $("div[id$='pnlOtherBenefit']").hide()
                    }
				}
			};
		}

		// Other Benefit Text Box
        var chkListOtherBenefit = document.getElementById("<%=chkListOtherBenefit.ClientID %>");
		var chkOtherBenefitBoxes = chkListOtherBenefit.getElementsByTagName("INPUT");
		if (chkOtherBenefitBoxes[3].checked) {
			$("div[id$='pnlOtherStateBenefit']").show()
		}
		else {
            $("div[id$='pnlOtherStateBenefit']").hide()
        }
        for (var i = 0; i < chkOtherBenefitBoxes.length; i++) {
            chkOtherBenefitBoxes[i].onchange = function () {
                for (var i = 0; i < chkOtherBenefitBoxes.length; i++) {
                    if (chkOtherBenefitBoxes[3].checked) {
						$("div[id$='pnlOtherStateBenefit']").show()
                    }
                    else if (chkOtherBenefitBoxes[3].checked == false) {
                        $("div[id$='pnlOtherStateBenefit']").hide()
                    }
                }
            };
        }

	};

	// Handle 'overlay'
    $('#TriggerOverlay').bind('click', TriggerOverlay_click);

    function TriggerOverlay_click() {
		$('#overlay').fadeIn(300);
		return false
	}

    $(document).ready(function () {

        $('#OverlayClose').click(function () {
			$('#overlay').fadeOut(300);
			return false
        });
    });

</script>