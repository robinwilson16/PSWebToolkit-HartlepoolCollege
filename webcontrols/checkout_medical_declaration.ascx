<%@ Control Language="VB" AutoEventWireup="false" CodeFile="checkout_medical_declaration.ascx.vb" Inherits="webcontrols_checkout_enrolments4" %>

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

			<h1 class="title" id="page-title">Learner Contact &amp; Consent</h1>	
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
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments.ascx">2. Personal details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments2.ascx">3. Address & Nationality</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_emergency_contacts.ascx">4. Emergency Contacts</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments3.ascx">5. Other Details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_employment.ascx">6. Employment Details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments4.ascx">7. Prior Attainment</a></li>
					<li class="current">8. Medical Declaration</li>
					<li>9. Final Declaration</li>
				</ul>

				<div class="form">
					<h5>Medical Declaration</h5>
					<span style="color:white;">* indicates a mandatory field.</span>

					<p>
						A medical declaration form must be completed by all students during enrolment.  Students are asked to disclose relevant health information to the college. This declaration helps the college to understand the student’s needs ensuring that appropriate support and adjustments are made in college, the work placement or when joining an educational visit.
					</p>

					<div class="alert alert-primary" role="alert">
						It is the student’s responsibility to provide the college with any changes to their medical status throughout the academic year.
					</div>

					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="RefNo" CustomCaption="Student Number (if known)" ID="fldRefNo" runat="server" IsRequired="false" LabelWidth="200" ClientIDMode="Static" HTML5InputType="number" />
					</div>
					<div class="we-form-item">
						<span><strong>Are you registered disabled? *</strong></span>
						<asp:RadioButtonList ID="radIsRegisteredDisabled" runat="server" CssClass="LicChkItem" BorderStyle="None">
							<asp:ListItem Value="Y" Text="Yes" />
							<asp:ListItem Value="N" Text="No" />
						</asp:RadioButtonList>
						<asp:CustomValidator ID="radIsRegisteredDisabledValidator" runat="server"></asp:CustomValidator>
					</div>

					<div class="we-form-item">
						<span><strong>Do you have an Education Health Care Plan (EHCP)? *</strong></span>
						<asp:RadioButtonList ID="radHasEHCPlan" runat="server" CssClass="LicChkItem" BorderStyle="None">
							<asp:ListItem Value="Y" Text="Yes" />
							<asp:ListItem Value="N" Text="No" />
						</asp:RadioButtonList>
						<asp:CustomValidator ID="radHasEHCPlanValidator" runat="server"></asp:CustomValidator>
					</div>
					<asp:Label ID="NumDisabilitiesSelected" runat="server" />

					<div class="we-form-item">
						<span><strong>Do you have any health problems</strong></span>
						<asp:RadioButtonList ID="HasHealthProblems" runat="server" CssClass="LicChkItem" BorderStyle="None" AutoPostback="true">
							<asp:ListItem Value="Y" Text="Yes" />
							<asp:ListItem Value="N" Text="No" />
						</asp:RadioButtonList>
						<asp:CustomValidator ID="HasHealthProblemsValidator" runat="server"></asp:CustomValidator>
					</div>

					<%If HasHealthProblems.SelectedValue = "Y" %>
						<div class="we-form-item ChecklistGrid">
							<span><strong>Please tick all the health problems that apply to you</strong></span>
							<asp:CheckBoxList ID="chklstDisabilityCategory" runat="server" RepeatLayout="table"
								RepeatColumns="2" RepeatDirection="Vertical" ClientIDMode="Static" CssClass="DisabilityChkLst" TextAlign="Right" CausesValidation="true" />
							<asp:CustomValidator ID="chklstDisabilityCategoryValidator" runat="server"></asp:CustomValidator>
						</div>
						<div class="we-form-item FormSubElement">
							<span><strong>Please enter any further information we should be aware of in relation to your health problem/s</strong></span>
							<textarea runat="server" id="fldDisabilityNotes" class="form-control"></textarea>
						</div>
					<%End If %>

					<div class="we-form-item">
						<span><strong>Do you have any medical conditions</strong></span>
						<asp:RadioButtonList ID="HasMedicalConditions" runat="server" CssClass="LicChkItem" BorderStyle="None" AutoPostback="true">
							<asp:ListItem Value="Y" Text="Yes" />
							<asp:ListItem Value="N" Text="No" />
						</asp:RadioButtonList>
						<asp:CustomValidator ID="HasMedicalConditionsValidator" runat="server"></asp:CustomValidator>
					</div>

					<%If HasMedicalConditions.SelectedValue = "Y" Then %>
						<div class="we-form-item ChecklistGrid">
							<span><strong>Please tick all the medical conditions that apply to you</strong></span>
							<asp:CheckBoxList ID="chklstMedicalCondition" runat="server" RepeatLayout="table"
								RepeatColumns="2" RepeatDirection="Vertical" ClientIDMode="Static" CssClass="DisabilityChkLst" TextAlign="Right" CausesValidation="true" OnSelectedIndexChanged="chklstMedicalCondition_SelectedIndexChanged" AutoPostBack="false" />
							<asp:CustomValidator ID="chklstMedicalConditionValidator" runat="server"></asp:CustomValidator>
						</div>
						<div class="we-form-item FormSubElement">
							<span><strong>Please enter any further information we should be aware of in relation to your medical condition/s</strong></span>
							<textarea runat="server" id="fldMedicalConditionNotes" class="form-control"></textarea>
						</div>
					<%End If %>

					<%--<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="StudentDetailUserDefinedHealth2" CustomCaption="Medical Conditions" ID="StudentEnrolmentField1" runat="server" IsRequired="false" LabelWidth="200" ClientIDMode="Static" />
					</div>--%>

					<div class="alert alert-primary mt-3 hstack gap-3" role="alert">
						<div>
							<h1><i class="fa-solid fa-circle-info"></i></h1>
						</div>
						<div>
							<p>We use the information collected above for to meet our funding agreement requirements with the Department for Education (DfE), Tees Valley Combined Authority (TVCA), and the North East Mayoral Strategic Authority and our Health and Safety requirements and any learning support you require.</p>
						</div>
					</div>
				</div>

				<div>
					<h2>Statement of the College's policy on Educational Visits and photography</h2>
					<p>The College's insurance arrangements do not provide any compensation to students or teachers who sustain personal injury during a visit or placement which cannot be attributed to the negligence of either the College or its servants or the owners of the industrial premises etc., or their servants. Participating staff and students are advised to consider taking personal accident insurance cover."</p>
					<p>Every student who is likely to take part in a visit or placement is given a copy of this form in order to bring to his/her attention (and that of parents/guardians for students under 18) the conditions above.  It must be appreciated that certain activities, e.g., fell walking, canoeing, etc. do have a certain inherent element of danger which if removed would take a great deal of pleasure from that activity. Organisers of such visits will guard against unnecessary risks whilst still allowing the activity to proceed in the normal way, with the highest regard for the safety of the participants.</p>
					<p><strong>Photographs:</strong> Photographs: Photographs/videos of students may be used for the purposes of their education and training.  Their uses may include student identity cards, student records, evidence for portfolios, educational visits and promoting student achievement.</p>
				</div>

				<div>
					<h2>Declaration</h2>
					<p>I declare that to the best of my knowledge, the answers to the questions on this form are correct and that I am not suffering from any disease at present of which I have not revealed. I have no objection to the College's Health and Safety Officer seeking further information either directly from me or my general practitioner or other appropriate doctor.  I agree to inform the College of any changes to my health, which should be declared on this form. I agree to follow the College's policy on educational visits and photography.</p>
					<p>By signing this form, I also consent to sharing my medical information with Hartlepool College of Further Education.  I understand that my medical information may be shared with Hartlepool College of Further Education First Aiders and my course tutors if it is deemed necessary for my health and safety.</p>
				</div>

				<div id="ContactConsent" runat="server" class="form" style="color:white;">
					<h3>Contact Consent</h3>
					<div class="we-form-item">
						<span><strong>I am 18 years old and give consent for you to share information with my parent/guardian (if under 18 please select Yes) *</strong></span>
						<asp:RadioButtonList ID="rad18ConsentContactNOK" runat="server" BorderStyle="None">
							<asp:ListItem Value="Y" Text="Yes" />
							<asp:ListItem Value="N" Text="No" />
						</asp:RadioButtonList>
						<asp:CustomValidator ID="rad18ConsentContactNOKValidator" runat="server"></asp:CustomValidator>
					</div>
				</div>
					
				<div class="form-actions">
						<cc1:CCCButton id="btnBack" runat="server" Text="Back" ClientIDMode="Static" />
						<cc1:CCCButton ID="btnContinue" runat="server" text="Continue" LinkResource="checkout_dataprotection" EnableEnterKey="true" CausesValidation="true" ClientIDMode="Static" />
				</div>
				<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="red" />
			</article>
		</div>
	</div>
</div>

<script type="text/javascript">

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

    window.onload = function () {

        if ($('#chkPreviousStudent').checked) {
            $("div[id$='GCSEUpload']").hide()
        }
        else {
            $("div[id$='GCSEUpload']").show()
        }

    };

    $('#chkPreviousStudent').change(function () {

        if (this.checked) {
            $("div[id$='GCSEUpload']").hide()
        }
        else {
            $("div[id$='GCSEUpload']").show()
        }

    });

</script>

<script>
    document.addEventListener("DOMContentLoaded", function (event) {

    });
</script>