<%@ control Language="VB" AutoEventWireup="false" CodeFile="~/webcontrols/hcfe-forms/lic_2021.ascx.vb" Inherits="hcfe_forms_LearnerInformationContactForm_2021" %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>
<%@ Register Src="~/webcontrols/StudentSignature.ascx" TagPrefix="uc1" TagName="StudentSignature" %>
<%@ Register Src="~/webcontrols/GooglereCAPTCHA.ascx" TagPrefix="uc2" TagName="GooglereCAPTCHA" %>

<style>
	.DisabilityChkLst td {
		width:50% !important;
	}
	.DisabilityChkLst label {
		display:inline-block;
		padding-left: 3px;
	}

	.LicChkItem label {
		display:inline-block;
		padding-left: 3px;
	}

	.LicChkItem tbody tr td {
		border-style: none !important;
	}
</style>

<div id="zone-pre-content-wrapper" class="zone-wrapper zone-pre-content-wrapper clearfix">  
	<div id="zone-pre-content" class="zone zone-pre-content clearfix container-12">
		<div class="grid-9 region region-pre-content" id="region-pre-content">
			Location: <div class="breadcrumb"><a href="https://www.hartlepoolfe.ac.uk">Home</a> &raquo; <a href="https://www.hartlepoolfe.ac.uk/courses/finder">Courses</a></div>
			<h2 class="title" id="page-title">LEARNER INFORMATION & CONTACT</h2>

			<ul id="steps" class="steps" runat="server">
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout.ascx">1. Your courses</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments.ascx">2. Personal details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments2.ascx">3. Address & Nationality</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments3.ascx">4. Other Details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_employment_2021.ascx">5. Employment Details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments4.ascx">6. Prior Attainment</a></li>
					<li class="current">7. Medical Declaration</li>
					<li>8. Final Declaration</li>
			</ul>

		</div>
	</div>
</div>


<div id="zone-content-wrapper" class="zone-wrapper zone-content-wrapper clearfix">  
	<div id="zone-content" class="zone zone-content clearfix container-12">
		<div class="grid-12 region region-content" id="region-content">
			<a id="main-content"></a>
			<article>
				<div class="form" style="color:white">
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="FirstForename" ID="fldFirstForename" runat="server" IsRequired="true" CustomCaption="First Forename *" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Surname" ID="fldSurname" runat="server" IsRequired="true" CustomCaption="Surname *" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="DateOfBirth" ID="fldDateOfBirth" runat="server" CustomFieldType="Date" ClientIDMode="Static" IsRequired="true" CustomCaption="Date of Birth *" />
					</div>
					<div class="we-form-item">
						<asp:Label ID="lblRefNo" runat="server" Text="Student Number (if known)" Font-Bold="true"/>
						<asp:TextBox ID="txtRefNo" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Are you registered disabled? *</strong></span>
						<asp:RadioButtonList ID="radIsRegisteredDisabled" runat="server" CssClass="LicChkItem" BorderStyle="None">
							<asp:ListItem Value="0" Text="No" />
							<asp:ListItem Value="1" Text="Yes" />
						</asp:RadioButtonList>
					</div>
					<div class="we-form-item">
						<span><strong>Do you have an Education Health Care Plan (EHC)? *</strong></span>
						<asp:RadioButtonList ID="radHasEHCPlan" runat="server" CssClass="LicChkItem" BorderStyle="None">
							<asp:ListItem Value="0" Text="No" />
							<asp:ListItem Value="1" Text="Yes" />
						</asp:RadioButtonList>
					</div>
					<div class="we-form-item">
						<span><strong>Do you consider yourself to have any of the following health problems? (Tick all that apply)</strong></span>
						<asp:CheckBoxList ID="chklstDisabilityCategory" runat="server" RepeatLayout="table"
										  RepeatColumns="2" RepeatDirection="Vertical" ClientIDMode="Static" CssClass="DisabilityChkLst" TextAlign="Right" />
					</div>
					<div class="we-form-item">
						<span><strong>Do you have any other pre-existing medical conditions/futher information?</strong></span>
						<asp:TextBox ID="txtOtherMedicalInfo" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Have you been diagnosed with Anaphylaxis and carry an EpiPen? *</strong></span>
						<asp:RadioButtonList ID="radHasEpiPen" runat="server" CssClass="LicChkItem" BorderStyle="None">
							<asp:ListItem Value="0" Text="No" />
							<asp:ListItem Value="1" Text="Yes" />
						</asp:RadioButtonList>
					</div>
					<div class="we-form-item">
						<span><strong>Are you currently receiving medical attention, or taking medication? *</strong></span>
						<asp:RadioButtonList ID="radMedicalAttentionMedication" runat="server" CssClass="LicChkItem" BorderStyle="None">
							<asp:ListItem Value="0" Text="No" />
							<asp:ListItem Value="1" Text="Yes" />
						</asp:RadioButtonList>
					</div>
					<div class="we-form-item">
						<span><strong>Are you pregnant? *</strong></span>
						<asp:RadioButtonList ID="radIsPregnant" runat="server" CssClass="LicChkItem" BorderStyle="None"> 
							<asp:ListItem Value="0" Text="No" />
							<asp:ListItem Value="1" Text="Yes" />
						</asp:RadioButtonList>
						
					</div>
				</div>

				<div class="form" style="color:white;">
					<h3>Emergency Contacts</h3>

					<div class="we-form-item">
						<span><strong>How many emergency contacts do you want to specify? (You must specify at least one)</strong></span>
						<asp:DropDownList ID="drpNoOfContacts" runat="server" ClientIDMode="Static" />
					</div>
				</div>

				<div id="Contact1" class="form" style="color:white;">
					<h4>Primary Emergency Contact</h4>
					<div class="we-form-item">
						<span><strong>Is this contact a: *</strong></span>
						<asp:RadioButtonList ID="radContact1Type" runat="server">
							<asp:ListItem Text="Parent or Guardian" Value="1" />
							<asp:ListItem Text="Next of Kin" Value ="2" />
						</asp:RadioButtonList>
					</div>
					<div class="we-form-item">
						<span><strong>Title *</strong></span>
						<asp:DropDownList ID="drpContact1Title" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>First Name *</strong></span>
						<asp:TextBox ID="txtContact1FirstName" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Surname *</strong></span>
						<asp:TextBox ID="txtContact1Surname" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Address 1 *</strong></span>
						<asp:TextBox ID="txtContact1AddressLine1" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Address 2</strong></span>
						<asp:TextBox ID="txtContact1AddressLine2" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Town *</strong></span>
						<asp:TextBox ID="txtContact1AddressLine3" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>County</strong></span>
						<asp:TextBox ID="txtContact1AddressLine4" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Postcode *</strong></span>
						<asp:TextBox ID="txtContact1PostCode" runat="server" />
					</div>
					<div class="we-form-item">
						<br />
						<span><strong>Note: you must specify at least one contact telephone number for this contact (either home phone or mobile phone).</strong></span>
					</div>
					<div class="we-form-item">
						<span><strong>Home Tel No.</strong></span>
						<asp:TextBox ID="txtContact1Tel" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Mobile Tel No.</strong></span>
						<asp:TextBox ID="txtContact1MobileTel" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Email address</strong></span>
						<asp:TextBox ID="txtContact1Email" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>What is the contact's relationship to you? *</strong></span>
						<asp:DropDownList ID="drpContact1Relationship" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Do you live with the contact? *</strong></span>
						<asp:RadioButtonList ID="radContact1LivingWith" runat="server" CssClass="LicChkItem" BorderStyle="None">
							<asp:ListItem Text="Yes" Value="1" />
							<asp:ListItem Text="No" Value="0" />
						</asp:RadioButtonList>
					</div>
					<div id="divContact1PGDeclaration">
						<h5>This is for your parent or guardian to agree to:</h5>
						<p>SMS messages will be used to notify you if your son/daughter/dependant misses a lesson or lessons which they should be attending. If they are missing for a lesson (or lessons) and the tutor has not been notified prior to the absence; when the tutor marks the register, this will automate an SMS message directly to your mobile phone. You will then be able to contact the college and inform us as to why your son/daughter/dependant has been absent.</p>
					
						<div class="we-form-item">
							<span><strong>I (parent/guardian) agree to you contacting me by SMS    </strong></span>
							<asp:CheckBox ID="chkContact1AgreeToPGSMS" runat="server" ClientIDMode="Static" Width="250px" />
						</div>
						<div class="we-form-item" id="Contact1SigDiv">
							<span><strong>Parent/Guardian Signature</strong></span>
							<div id="sigContact1" class="signaturebox"></div>
							<button class="btn btn-danger btn-sm" id="clearSig1">Clear Signature</button>
							<asp:HiddenField runat="server" ID="hidSigContact1" ClientIDMode="Static" />
							<!--[if lt IE 9]>
								<script type="text/javascript" src="scripts/jSignature/flashcanvas.js"></script>
							<![endif]-->
							<script src="scripts/jSignature/jSignature.min.js"></script>
							<script>
								$(document).ready(function () {
									$("#sigContact1").jSignature()

									$("#sigContact1").bind('change', function (e) {
										var datapair = $("#sigContact1").jSignature("getData", "base30")
										$("#hidSigContact1").val(datapair);
									})

									$("#clearSig1").bind('click', function (e) {
										var $sigdiv = $("#sigContact1");
										$sigdiv.jSignature("reset");
										return false
									})

								});

							</script>
						</div>
					</div>
				</div>

				<div id="Contact2" class="form" style="color:white;">
					<h4>Secondary Emergency Contact</h4>
					<div class="we-form-item">
						<span><strong>Is this contact a: *</strong></span>
						<asp:RadioButtonList ID="radContact2Type" runat="server">
							<asp:ListItem Text="Parent or Guardian" Value="1" />
							<asp:ListItem Text="Next of Kin" Value ="2" />
						</asp:RadioButtonList>
					</div>
					<div class="we-form-item">
						<span><strong>Title *</strong></span>
						<asp:DropDownList ID="drpContact2Title" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>First Name *</strong></span>
						<asp:TextBox ID="txtContact2FirstName" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Surname *</strong></span>
						<asp:TextBox ID="txtContact2Surname" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Address 1 *</strong></span>
						<asp:TextBox ID="txtContact2AddressLine1" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Address 2</strong></span>
						<asp:TextBox ID="txtContact2AddressLine2" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Town *</strong></span>
						<asp:TextBox ID="txtContact2AddressLine3" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>County</strong></span>
						<asp:TextBox ID="txtContact2AddressLine4" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Postcode *</strong></span>
						<asp:TextBox ID="txtContact2PostCode" runat="server" />
					</div>
					<div class="we-form-item">
						<br />
						<span><strong>Note: you must specify at least one contact telephone number for this contact (either home phone or mobile phone).</strong></span>
					</div>
					<div class="we-form-item">
						<span><strong>Home Tel No.</strong></span>
						<asp:TextBox ID="txtContact2Tel" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Mobile Tel No.</strong></span>
						<asp:TextBox ID="txtContact2MobileTel" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Email address</strong></span>
						<asp:TextBox ID="txtContact2Email" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>What is the contact's relationship to you? *</strong></span>
						<asp:DropDownList ID="drpContact2Relationship" runat="server" />
					</div>
					<div class="we-form-item">
						<span><strong>Do you live with the contact? *</strong></span>
						<asp:RadioButtonList ID="radContact2LivingWith" runat="server" CssClass="LicChkItem" BorderStyle="None">
							<asp:ListItem Text="Yes" Value="1" />
							<asp:ListItem Text="No" Value="0" />
						</asp:RadioButtonList>
					</div>
					<div id="divContact2PGDeclaration">
						<h5>This is for your parent or guardian to agree to:</h5>
						<p>SMS messages will be used to notify you if your son/daughter/dependant misses a lesson or lessons which they should be attending. If they are missing for a lesson (or lessons) and the tutor has not been notified prior to the absence; when the tutor marks the register, this will automate an SMS message directly to your mobile phone. You will then be able to contact the college and inform us as to why your son/daughter/dependant has been absent.</p>
					
						<div class="we-form-item">
							<span><strong>I (parent/guardian) agree to you contacting me by SMS    </strong></span>
							<asp:CheckBox ID="chkContact2AgreeToPGSMS" runat="server" ClientIDMode="Static" Width="250px" />
						</div>
						<div class="we-form-item" id="Contact2SigDiv">
							<span><strong>Parent/Guardian Signature</strong></span>
							<div id="sigContact2" class="signaturebox"></div>
							<button class="btn btn-danger btn-sm" id="clearSig2">Clear Signature</button>
							<asp:HiddenField runat="server" ID="hidSigContact2" ClientIDMode="Static" />
							<!--[if lt IE 9]>
								<script type="text/javascript" src="scripts/jSignature/flashcanvas.js"></script>
							<![endif]-->
							<script src="scripts/jSignature/jSignature.min.js"></script>
							<script>
                                $(document).ready(function () {
                                    $("#sigContact2").jSignature()

                                    $("#sigContact2").bind('change', function (e) {
                                        var datapair = $("#sigContact2").jSignature("getData", "base30")
                                        $("#hidSigContact2").val(datapair);
                                    })

                                    $("#clearSig2").bind('click', function (e) {
                                        var $sigdiv = $("#sigContact2");
                                        $sigdiv.jSignature("reset");
                                        return false
                                    })

                                });

                            </script>
						</div>
					</div>
				</div>

				<div>
					<h2>Statement of the College’s policy on Educational Visits and photography</h2>
					<p>“The College’s insurance arrangements do not provide any compensation to students or teachers who sustain personal injury during a visit or placement which cannot be attributed to the negligence of either the College or its servants or the owners of the industrial premises etc., or their servants. Participating staff and students are advised to consider taking personal accident insurance cover.”</p>
					<p>Every student who is likely to take part in a visit or placement is given a copy of this form in order to bring to his/her attention (and that of parents/guardians for students under 18) the conditions above. It must be appreciated that certain activities, e.g. fell walking, canoeing, etc. do have a certain inherent element of danger which if removed would take a great deal of pleasure from that activity. Organisers of such visits will guard against unnecessary risks whilst still allowing the activity to proceed in the normal way, with the highest regard for the safety of the participants.</p>
					<p><u><strong>AN ORGANISER OF A VISIT OR PLACEMENT WILL NOT ALLOW ANY STUDENT TO JOIN THE PARTY IF HE/SHE HAS NOT COMPLETED THIS FORM.</strong></u></p>
					<p><strong>Photographs:</strong> Photographs/videos of students may be used for the purposes of their education and training. Their uses may include student identity cards, student records, evidence for portfolios, educational visits and promoting student achievement.</p>
				</div>

				<div>
					<h2>Declaration</h2>
					<p>I declare that to the best of my knowledge, the answers to the questions on this form are correct and that I am not suffering from any disease at present of which I have not revealed. I have no objection to the College’s Medical Advisor seeking further information either directly from me or my general practitioner or other appropriate doctor. I agree to inform the College of any changes to my health, which should be declared on this form. I agree to follow the College’s policy on educational visits and photography</p>
				</div>

				<div class="form" style="color:white;">
					<div class="we-form-item">
						<span><strong>I am 18 years old and give consent for you to share information with my parent/guardian (if specified above):</strong></span>
						<asp:RadioButtonList ID="rad18PlusConsentToContactPG" runat="server" CssClass="LicChkItem" BorderStyle="None">
							<asp:ListItem Value="0" Text="No" />
							<asp:ListItem Value="1" Text="Yes" />
						</asp:RadioButtonList>
					</div>
					<div class="we-form-item">
                        <uc1:StudentSignature runat="server" ID="StudentSignature" />
						
					</div>
					<br />
					<uc2:GooglereCAPTCHA runat="server" ID="Captcha" />
					<div class="form-actions">
						<asp:Button ID="btnBack" runat="server" Text="Back" />
                        <asp:Button ID="btnSubmit" runat="server" Text="Continue" CausesValidation="true" />
					</div>
				</div>
				<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="red" />
			</article>
		</div>
	</div>
</div>

<script type="text/javascript">

    $(document).ready(function () {

		// Number of contacts
		if ($('#drpNoOfContacts').val() == "1") {

			$("div[id$='Contact1']").show()
			$("div[id$='Contact2']").hide()

		}
		else if ($('#drpNoOfContacts').val() == "2") {

			$("div[id$='Contact1']").show()
			$("div[id$='Contact2']").show()

		}
		else {

            $("div[id$='Contact1']").hide()
			$("div[id$='Contact2']").hide()

		}

        $('#drpNoOfContacts').change(function (e) {

            if ($('#drpNoOfContacts').val() == "1") {

                $("div[id$='Contact1']").show()
                $("div[id$='Contact2']").hide()

            }
            else if ($('#drpNoOfContacts').val() == "2") {

                $("div[id$='Contact1']").show()
                $("div[id$='Contact2']").show()

            }
            else {

                $("div[id$='Contact1']").hide()
                $("div[id$='Contact2']").hide()

            }
        });

	});

    window.onload = function () {

        // Parent/Guardian Contact 1
        var chkContact1Type = document.getElementById("<%=radContact1Type.ClientID %>");
        var chkContact1TypeBoxes = chkContact1Type.getElementsByTagName("INPUT");

        if (chkContact1TypeBoxes[0].checked) {
            $("div[id$='divContact1PGDeclaration']").show()
		}
		else {
            $("div[id$='divContact1PGDeclaration']").hide()
        }

        for (var i = 0; i < chkContact1TypeBoxes.length; i++) {
            chkContact1TypeBoxes[i].onchange = function () {
                for (var i = 0; i < chkContact1TypeBoxes.length; i++) {
                    if (chkContact1TypeBoxes[0].checked) {
                        $("div[id$='divContact1PGDeclaration']").show()
					}
                    else if (chkContact1TypeBoxes[0].checked == false) {
                        $("div[id$='divContact1PGDeclaration']").hide()
                    }
				}
			};
		}

        // Parent/Guardian Contact 2
        var chkContact2Type = document.getElementById("<%=radContact2Type.ClientID %>");
        var chkContact2TypeBoxes = chkContact2Type.getElementsByTagName("INPUT");

        if (chkContact2TypeBoxes[0].checked) {
            $("div[id$='divContact2PGDeclaration']").show()
        }
        else {
            $("div[id$='divContact2PGDeclaration']").hide()
        }

        for (var i = 0; i < chkContact2TypeBoxes.length; i++) {
            chkContact2TypeBoxes[i].onchange = function () {
                for (var i = 0; i < chkContact2TypeBoxes.length; i++) {
                    if (chkContact2TypeBoxes[0].checked) {
                        $("div[id$='divContact2PGDeclaration']").show()
                    }
                    else if (chkContact2TypeBoxes[0].checked == false) {
                        $("div[id$='divContact2PGDeclaration']").hide()
                    }
                }
            };
        }

    };


</script>
