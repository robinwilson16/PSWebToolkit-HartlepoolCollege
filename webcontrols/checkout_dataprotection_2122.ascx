<%@ Control Language="VB"  AutoEventWireup="false" CodeFile="checkout_dataprotection_2122.ascx.vb" Inherits="checkout_dataprotection2122"  %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>
<%@ Register Src="~/webcontrols/StudentSignature.ascx" TagPrefix="uc1" TagName="StudentSignature" %>
<%@ Register Src="~/webcontrols/GooglereCAPTCHA.ascx" TagPrefix="uc2" TagName="GooglereCAPTCHA" %>

<style>
    #chkConfirm {
        margin-right: 5px;
    }
	.PaddedRadioButton {
		margin-right: 5px;
	}
</style>

<div id="zone-pre-content-wrapper" class="zone-wrapper zone-pre-content-wrapper clearfix">  
	<div id="zone-pre-content" class="zone zone-pre-content clearfix container-12">
		<div class="grid-9 region region-pre-content" id="region-pre-content">
			Location: <div class="breadcrumb"><a href="https://www.hartlepoolfe.ac.uk">Home</a> &raquo; <a href="https://www.hartlepoolfe.ac.uk/courses/finder">Courses</a></div>
			<h1 class="title" id="page-title">Course Enrolment</h1>	
		</div>
	</div>
</div>

<div id="overlay">
	<div id="popupheader">
		<div><button id="OverlayClose" class="btn">Close</button></div>
		<h2>What is an unspent conviction?</h2>
	</div>
	<div id="popup">
		<p>A conviction becomes spent after a certain period of time has passed, the length of time it takes for a conviction to become spent depends on the sentence.</p>
		<p>Some convictions can never become spent and will remain unspent. An example of an unspent conviction would be a sentence of more than 30 months in prison for a single offence, this can never become spent.</p>
		<p><strong>To ensure the safeguarding of all College stakeholders, any person with an unspent conviction must declare it.</strong></p>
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
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments3.ascx">4. Other Details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_employment_2021.ascx">5. Employment Details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments4.ascx">6. Prior Attainment</a></li>
					<li><a href="javascript:noReturnToMedDec();">7. Medical Declaration</a></li>
					<li class="current">8. Final Declaration</li>
				</ul>

				<h2>Declaration</h2>
				<h3><strong>Please take the time to carefully read through the declaration(s) below and check any boxes where required.</strong></h3>
				<br />
				<h3><b>Criminal Convictions</b></h3>
				<p>In order to ensure that the College can provide an appropriate, safe environment for its learners, staff and all visitors, it requires all learners enrolling for a place at the College to disclose any unspent convictions. Please note that any convictions which are considered spent under the Rehabilitation of Offenders Act 1974 should not be disclosed. Disclosing an unspent conviction will not automatically exclude you from the enrolment process, however the information may be used by the College when considering your application and/or the College may require further information from you in order to assist with the decision making process. The College reserves the right in its sole discretion to reject an enrolment as a result of a learner’s unspent conviction when taken into consideration with the College’s responsibilities and rights in the circumstances.</p>
				<div class="form">
					<div class="we-form-item">
						<asp:Label ID="lblCriminalConviction" runat="server" Text="Do you have an unspent criminal conviction or one that can never become spent? *" ForeColor="White" Font-Bold="true"/>
						<button id="TriggerOverlay">What is an unspent conviction?</button>
					</div>
					<span class="checkbox">
						<asp:RadioButtonList ID="rblCriminalConviction" runat="server" ClientIDMode="Static" RepeatLayout="Flow" RepeatDirection="Horizontal" CssClass="PaddedRadioButton">
							<asp:ListItem Value="0" Text="No" />
							<asp:ListItem Value="1" Text="Yes" />
						</asp:RadioButtonList>
					</span>
				</div>
				<br />
				<!-- ESFA Privacy Notice -->
				<h3><b>ESFA Privacy Notice 2021/2022</b></h3>
				<p>This privacy notice is issued by the Education and Skills Funding Agency (ESFA) on behalf of the Secretary of State for the Department of Education (DfE) to inform learners about the Individualised Learner Record (ILR) and how their personal information is used in the ILR. Your personal information is used by the DfE to exercise our functions under article 6(1)(e) of the UK GDPR and to meet our statutory responsibilities, including under the Apprenticeships, Skills, Children and Learning Act 2009.
					The ILR collects data about learners and learning undertaken. Publicly funded colleges, training organisations, local authorities, and employers (FE providers) must collect and return the data to the ESFA each year under the terms of a funding agreement, contract or grant agreement. It helps ensure that public money distributed through the ESFA is being spent in line with government targets. It is also used for education, training, employment, and well being purposes, including research. We retain ILR learner data for 3 years for operational purposes and 66 years for research purposes. For more information about the ILR and the data collected, please see the ILR specification at <a href="https://www.gov.uk/government/collections/individualised-learner-record-ilr" target="_blank">https://www.gov.uk/government/collections/individualised-learner-record-ilr</a>.<br/ >
				<p>ILR data is shared with third parties where it complies with DfE data sharing procedures and where the law allows it. The DfE and the English European Social Fund (ESF) Managing Authority (or agents acting on their behalf) may contact learners to carry out research and evaluation to inform the effectiveness of training. In these cases, it is part of our statutory duties and we do not need your consent.</p>	
				<div class="form" style="color:white">
					<p><strong>Where sharing is not part of our statutory duties, you can give your consent to be contacted by other <u>third parties</u>: </strong></p>
					<!-- Begin check boxes -->
					<cc1:StudentEnrolmentField runat="server" ID="StudentEnrolmentField1" CustomCaption="About courses or learning opportunities" StudentEnrolmentFieldType="RestrictedUseAllowLearningOpportunities" LabelWidth="300" />
					<cc1:StudentEnrolmentField runat="server" ID="StudentEnrolmentField2" CustomCaption="For surveys and research" StudentEnrolmentFieldType="RestrictedUseAllowResearch" LabelWidth="200"/>
					<cc1:StudentEnrolmentField runat="server" ID="fldRestrictedUseAllowContactByPost" CustomCaption="By post" StudentEnrolmentFieldType="RestrictedUseAllowContactByPost" />
					<cc1:StudentEnrolmentField runat="server" ID="fldRestrictedUseAllowContactByTelephone" CustomCaption="By phone" StudentEnrolmentFieldType="RestrictedUseAllowContactByTelephone" />
					<cc1:StudentEnrolmentField runat="server" ID="fldRestrictedUseAllowContactByEmail" CustomCaption="By email" StudentEnrolmentFieldType="RestrictedUseAllowContactByEmail" />
					<!-- End check boxes -->
				</div>
				<br />
				For more information about how your personal data is used and your individual rights, please see the <a href="https://www.gov.uk/government/organisations/department-for-education/about/personal-information-charter" target="_blank">DfE Personal Information Charter</a> and the <a href="https://www.gov.uk/government/publications/esfa-privacy-notice" target="_blank">ESFA Privacy Notice</a>.<br />
				<p>If you would like to get in touch with the DfE, you can contact the us in the following ways:</p>
				<ul>
					<li>Using our online contact form at <a href="https://form.education.gov.uk/service/Contact_the_Department_for_Education" target="_blank">https://form.education.gov.uk/service/Contact_the_Department_for_Education</a></li>
					<li>By telephoning the DfE Helpline on 0370 000 2288</li>
					<li>Or in writing to — Data Protection Officer, Ministerial and Public Communications Division, Department for Education, Piccadilly Gate, Store Street, Manchester, M1 2WD</li>
				</ul>
				<p>If you are unhappy with how we have used your personal data, you can complain to the Information Commissioner’s Office (ICO) at — Wycliffe House, Water Lane, Wilmslow, Cheshire, SK9 5AF. You can also call their helpline on 0303 123 1113 or visit <a href="https://www.ico.org.uk" target="_blank">https://www.ico.org.uk</a></p>
				<br />
				<!-- End ESFA Privacy Notice -->
				<!-- Start HCFE Declaration -->
				<h3><b>Hartlepool College of Further Education Student Declaration</b></h3>
				<p><strong>I will abide by College regulations.</strong> To the best of my knowledge, everything I have declared on this form is both true and complete. I will inform the College if anything changes. If I am currently in receipt of a qualifying benefit I agree to inform the College immediately if my benefits status changes. I understand that I may be asked to provide evidence of continued eligibility to fee remission. I also confirm that any photographs or video footage taken may be used for marketing purposes. Further information can be found at: <a href="https://www.hartlepoolfe.ac.uk/privacy-policy/student-privacy-policy">https://www.hartlepoolfe.ac.uk/privacy-policy/student-privacy-policy</a></p>
				<p>I agree that the College may contact my parents or guardians (for learners aged under 18 at the start of the programme) or employer (if the employer is paying your fees or you are released from work) relating to my academic performance, attendance, punctuality or behaviour.</p>
				<p><strong>Please ensure that all of the required information has been entered correctly before confirming and signing below. You also confim that you have recieved initial guidance prior to enrolment and induction</strong></p>
				<p>I have read the information regarding the course I wish to enrol onto. I understand that I meet the entry requirements. In order to successfully complete the learning programme, I understand that I am required to attend all timetabled sessions, undertake private study and complete all coursework, homework and assignments. Whilst the agreed course may have been externally advertised as full-time, we may have tailored the programme to part-time to suit particular unemployed learning needs. The learner acknowledges that should employment be offered to them they will have to leave their College course. I understand that the College can provide Additional Learning Support and other types of support, if required.</p>
				<p>All fees must be arranged and agreed.</p>
				<div class="form">
					<span class="checkbox">
						<asp:CheckBox ID="chkConfirm" runat="server" ClientIDMode="static"
							Text=" I confirm that I have read the declaration above and that all my information is correct." Font-Bold="True" 
							CausesValidation="True" />
					</span>	
				</div>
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
					<div class="we-form-item" style="color:white">
						<uc1:StudentSignature runat="server" ID="StudentSignature" IsRequired="True"/>
					</div>
					<br />
					<div class="we-form-item">
						<uc2:GooglereCAPTCHA runat="server" ID="Captcha" />
					</div>
					<br />
					<div class="form-actions">	
						<cc1:CCCButton ID="btnBack" runat="server" Text="Back" LinkResource="checkout_enrolments4_aspx"/>
						<cc1:CCCButton ID="btnContinue" runat="server" Text="Finish Enrolment" CausesValidation="true" EnableEnterKey="true" />
					</div>
				</div>
				<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="red" />
			</article>
		</div>
	</div>
</div>

<script type="text/javascript">

    window.onload = function () {

        // re-popup if validation error occurs on popup
        if (document.getElementById("<%=ValidationSummary1.ClientID %>").outerText.length > 2) {
			try {
				window.scrollTo(0, 100000);
			}
			catch (e) {
				
            }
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

	function noReturnToMedDec() {
		alert("Once medical declaration has been completed, it cannot be returned to.")
    }


</script>