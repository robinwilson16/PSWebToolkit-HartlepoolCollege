<%@ Control Language="VB" AutoEventWireup="false" CodeFile="checkout_emergency_contacts.ascx.vb" Inherits="webcontrols_checkout_enrolments3" %>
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
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments.ascx">2. Personal details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments2.ascx">3. Address & Nationality</a></li>
					<li class="current">4. Emergency Contacts</li>
					<li>5. Employment Details</li>
					<li>6. Prior Attainment</li>
					<li>7. Medical Declaration</li>
					<li>8. Final Declaration</li>
				</ul>

				<div class="form">
					<h5>Parent/Guardian 1</h5>
					<span style="color:white;">* indicates a mandatory field.</span>
					
					<div class="alert alert-primary mt-3 hstack gap-3" role="alert">
						<div>
							<h1><i class="fa-solid fa-circle-info"></i></h1>
						</div>
						<div>
							<h5 class="alert-heading">Address and Contact Information for Students Under 18</h5>
							<p>When students enrol to the college, they must declare their correct home address and emergency contact information, this should be their parent, carer, or guardian.</p>

							<p><strong>It is the student’s responsibility to provide the college with any changes to this information throughout the academic year.</strong></p>
						</div>
					</div>

					<div class="we-form-item">
						<p><strong>If aged 18 or over</strong>, please provide details of a <strong>next of kin.</strong> The person must know they are your emergency contact.</p>
					</div>

					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentFirstName" ID="fldParentFirstName" runat="server" IsRequired="true" CustomCaption="First name"/>
					</div>

					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentSurname" ID="fldParentSurname" runat="server" IsRequired="true"  CustomCaption="Surname"/>
					</div>

					<div class="we-form-item">
						<p><strong>You must provide at least one Parent, Guardian or Carer phone number below:</strong></p>
					</div>

					<div class="we-form-item">
						<span class="textfieldlabelrequired">Mobile Number (eg 07)</span>
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentMobileTel" ID="fldParentMobileTel" runat="server" IsRequired="false" Placeholder="Mobile numbers beginning 07" CustomCaption="Mobile Number (eg 07)" LabelWidth="0" title="The format of the mobile must be beginning 07, with no spaces and 11 digits in length eg 07771900900" Pattern="^(07[\d]{8,12}|447[\d]{7,11})$" />
					</div>

					<div class="we-form-item">
						<span class="textfieldlabelrequired">Contact phone (inc. STD code)</span>
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentPhoneNumber" ID="fldParentPhoneNumber" runat="server" CustomCaption="Contact phone (inc. STD code)" LabelWidth="0" title="The format of the home telephone must be a UK standard number begining with 0, with no spaces eg 01273800900" Pattern="^((\(?0\d{4}\)?\s?\d{3}\s?\d{3})|(\(?0\d{3}\)?\s?\d{3}\s?\d{4})|(\(?0\d{2}\)?\s?\d{4}\s?\d{4}))(\s?\#(\d{4}|\d{3}))?$"/>
					</div>

					<div class="we-form-item">
						<asp:CustomValidator ID="fldMobileTelValidator" runat="server"></asp:CustomValidator>
					</div>

					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentEmailAddress" HTML5InputType="email" ID="fldEmail" runat="server" IsRequired="true" LabelWidth="200" CustomCaption="Email Address" />
					</div>

					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentRelationshipID" ID="fldParentRelationshipID" runat="server" IsRequired="true"  CustomCaption="Relationship" ClientIDMode="Static" />
						<asp:CustomValidator ID="fldParentRelationshipIDValidator" runat="server"></asp:CustomValidator>
					</div>
   
					<div id="divAddresslines" runat="server" visible="true">
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentAddress1" ID="txtAddress1" runat="server" IsRequired="true" CustomCaption="First Line of Address" ClientIDMode="Static" Placeholder="Start typing your address here..." />
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentAddress2" ID="txtAddress2" runat="server" IsRequired="false"  CustomCaption="Second Line of Address" ClientIDMode="Static" />
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentAddress3" ID="txtAddress3" runat="server" IsRequired="true"  CustomCaption="Town" ClientIDMode="Static" />
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="ParentAddress4" ID="txtAddress4" runat="server" IsRequired="true"  CustomCaption="County" ClientIDMode="Static" />
						</div>
						<div class="we-form-item">
							<label for="postcode" class="textfieldlabelrequired">Postcode</label>
							<input title="Postcode" runat="server" maxlength="9" type="text" id="postcode" class="form-control" name="pre[postalcode]" autocomplete="off" ClientIDMode="Static" />
							<asp:CustomValidator ID="postcodeValidator" runat="server"></asp:CustomValidator>
						</div>

					</div>

					<div class="we-form-item">
						<span class="checkbox">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="IsLivingWithParent" CustomCaption="Tick this box if you live with the above parent" ID="StudentEnrolmentField16" runat="server" IsRequired="false" LabelWidth="250" Width="320" />
						</span>
					</div>
				</div>

				<div class="form">
				<h5>Parent/Guardian 2</h5>
				<span style="color:white;">* indicates a mandatory field.</span>

				<div class="we-form-item">
					<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2FirstName" ID="StudentEnrolmentField1" runat="server" IsRequired="false" CustomCaption="First name"/>
				</div>

				<div class="we-form-item">
					<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2Surname" ID="StudentEnrolmentField2" runat="server" IsRequired="false"  CustomCaption="Surname"/>
				</div>

				<div class="we-form-item">
					<p><strong>You must provide at least one Parent, Guardian or Carer phone number below:</strong></p>
				</div>

				<div class="we-form-item">
					<span class="textfieldlabelrequired">Mobile Number (eg 07)</span>
					<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2MobileTel" ID="StudentEnrolmentField3" runat="server" IsRequired="false" Placeholder="Mobile numbers beginning 07" CustomCaption="Mobile Number (eg 07)" LabelWidth="0" title="The format of the mobile must be beginning 07, with no spaces and 11 digits in length eg 07771900900" Pattern="^(07[\d]{8,12}|447[\d]{7,11})$" />
				</div>

				<div class="we-form-item">
					<span class="textfieldlabelrequired">Contact phone (inc. STD code)</span>
					<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2PhoneNumber" ID="StudentEnrolmentField4" runat="server" CustomCaption="Contact phone (inc. STD code)" LabelWidth="0" title="The format of the home telephone must be a UK standard number begining with 0, with no spaces eg 01273800900" Pattern="^((\(?0\d{4}\)?\s?\d{3}\s?\d{3})|(\(?0\d{3}\)?\s?\d{3}\s?\d{4})|(\(?0\d{2}\)?\s?\d{4}\s?\d{4}))(\s?\#(\d{4}|\d{3}))?$"/>
				</div>

				<div class="we-form-item">
					<asp:CustomValidator ID="CustomValidator1" runat="server"></asp:CustomValidator>
				</div>

				<div class="we-form-item">
					<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2EmailAddress" HTML5InputType="email" ID="StudentEnrolmentField5" runat="server" IsRequired="false" LabelWidth="200" CustomCaption="Email Address" />
				</div>

				<div class="we-form-item">
					<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2RelationshipID" ID="StudentEnrolmentField6" runat="server" IsRequired="false"  CustomCaption="Relationship" ClientIDMode="Static" />
					<asp:CustomValidator ID="CustomValidator2" runat="server"></asp:CustomValidator>
				</div>
   
				<div id="div1" runat="server" visible="true">
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2Address1" ID="StudentEnrolmentField7" runat="server" IsRequired="false" CustomCaption="First Line of Address" ClientIDMode="Static" Placeholder="Start typing your address here..." />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2Address2" ID="StudentEnrolmentField8" runat="server" IsRequired="false"  CustomCaption="Second Line of Address" ClientIDMode="Static" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2Address3" ID="StudentEnrolmentField9" runat="server" IsRequired="false"  CustomCaption="Town" ClientIDMode="Static" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Parent2Address4" ID="StudentEnrolmentField10" runat="server" IsRequired="false"  CustomCaption="County" ClientIDMode="Static" />
					</div>
					<div class="we-form-item">
						<label for="postcode2" class="textfieldlabelrequired">Postcode</label>
						<input title="Postcode2" runat="server" maxlength="9" type="text" id="Text1" class="form-control" name="pre[postalcode]" autocomplete="off" ClientIDMode="Static" />
						<asp:CustomValidator ID="CustomValidator3" runat="server"></asp:CustomValidator>
					</div>

				</div>

				<div class="we-form-item">
					<span class="checkbox">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="IsLivingWithParent" CustomCaption="Tick this box if you live with the above parent" ID="StudentEnrolmentField11" runat="server" IsRequired="false" LabelWidth="250" Width="320" />
					</span>
				</div>
				</div>

				<div class="form">
					<div class="form-actions">
						<cc1:CCCButton id="btnBack" runat="server" Text="Back" LinkResource="checkout_enrolments2_aspx" ClientIDMode="Static" />
						<cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" CausesValidation="true" EnableEnterKey="true" ClientIDMode="Static" />
					</div>
				</div>
				<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="red" />
			</article>
		</div>
	</div>
</div>
<script type="text/javascript">
	$(document).ready(function () {

		if ($('#drpLearningDiffOrDis').val() == "1") {
			$("div[id$='DisabilityCategory1Div']").show()
			$("div[id$='DisabilityCategory2Div']").show()
		}
        else if ($('#drpLearningDiffOrDis').val() == "2") {
			$("div[id$='DisabilityCategory1Div']").hide()
			$("div[id$='DisabilityCategory2Div']").hide()
		}
        else if ($('#drpLearningDiffOrDis').val() == "9") {
			$("div[id$='DisabilityCategory1Div']").hide()
			$("div[id$='DisabilityCategory2Div']").hide()
		}
		else {
			$("div[id$='DisabilityCategory1Div']").hide()
			$("div[id$='DisabilityCategory2Div']").hide()
		}

       
        $('#drpLearningDiffOrDis').change(function (e) {
		
            if ($('#drpLearningDiffOrDis').val() == "1") {
				$("div[id$='DisabilityCategory1Div']").show()
                $("div[id$='DisabilityCategory2Div']").show()
			}
            else if ($('#drpLearningDiffOrDis').val() == "2") {
				$("div[id$='DisabilityCategory1Div']").hide()
                $("div[id$='DisabilityCategory2Div']").hide()
			}
            else if ($('#drpLearningDiffOrDis').val() == "9") {
				$("div[id$='DisabilityCategory1Div']").hide()
                $("div[id$='DisabilityCategory2Div']").hide()
			}
			else {
				$("div[id$='DisabilityCategory1Div']").hide()
                $("div[id$='DisabilityCategory2Div']").hide()
			}
		});

	});

    window.onload = function () {

        // scroll to validation error
		if (document.getElementById("<%=ValidationSummary1.ClientID %>").outerText.length > 2) {
			try {
				window.scrollTo(0, 100000);
			}
			catch (e) {

			}
		}

    };

</script>

<script>
    document.addEventListener("DOMContentLoaded", function (event) {
        let fldEthnicGroup = document.getElementById(`drpLearningDiffOrDis`);
        let fldEthnicGroupDatalist = addSearchableDropDown(fldEthnicGroup);

        let fldDisabilityCategory1ID = document.getElementById(`cboDisabilityCategory1ID`);
        let fldDisabilityCategory1IDDatalist = addSearchableDropDown(fldDisabilityCategory1ID);

        let fldDisabilityCategory2ID = document.getElementById(`cboDisabilityCategory2ID`);
        let fldDisabilityCategory2IDDatalist = addSearchableDropDown(fldDisabilityCategory2ID);

        let fldHeardAboutCollegeID = document.getElementById(`cboHeardAboutCollegeID`);
        let fldHeardAboutCollegeIDDatalist = addSearchableDropDown(fldHeardAboutCollegeID);

        let fldSchoolID = document.getElementById(`cboSchoolID`);
        let fldSchoolIDDatalist = addSearchableDropDown(fldSchoolID);
    });
</script>