<%@ Control Language="VB" AutoEventWireup="false" CodeFile="checkout_enrolments4.ascx.vb" Inherits="webcontrols_checkout_enrolments4" %>

<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>

<style>

	#QualTable {
		border:1px solid;
	}
		
	#QualTable th {
		border:1px solid;
	}

	#QualTable tr {
		border:1px solid;
	}

	#QualTable td {
		border:1px solid;
	}

	.NoBullets {
		list-style: none;
	}
</style>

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

<div id="overlay">
	<div id="popupheader">
		<div><button id="OverlayClose" class="btn">Close</button></div>
		<h2>Qualification Table</h2>
		<span>Use the table below to help you find your highest qualification level.</span>
	</div>
	<div id="popup">
		<table id="QualTable">
			<tr>
				<th>Level</th>
				<th>Academic Qualification Equivalent</th>
				<th>Vocational Qualification Equivalent</th>
			</tr>
			<tr>
				<td>Entry Level</td>
				<td>Word Power / Number Power</td><td>&nbsp;</td>
			</tr>
			<tr>
				<td>Level 1</td>
				<td>
					<ul class="NoBullets">
						<li>GCSE/O Level Grades D-G (or fewer than 5 at grades A-C)</li>
						<li>CSE below Grade 1</li>
						<li>1 AS Level</li>
					</ul>
				</td>
				<td>
					<ul class="NoBullets">
						<li>BEC General Certificate</li>
						<li>BEC Diploma BTEC First Certificate</li>
						<li>City &amp; Guilds Operative Awards</li>
						<li>CPVE Year 1 (Technician)</li>
						<li>GNVQ Foundation</li>
						<li>LCCI Elementary/First Level</li>
						<li>NVQ Level 1</li>
						<li>PEI Elementary/First Level</li>
						<li>RSA Elementary/First Level</li>
						<li>RSA Vocational Certificate</li>
					</ul>
				</td>
			</tr>
			<tr>
				<td>Level 2</td>
				<td>
					<ul class="NoBullets">
						<li>GCSE/O Level (5 or more at Grades A-C)</li>
						<li>CSE Grade 1 (5 or more)</li>
						<li>1 A Level</li>
						<li>2/3 AS Levels</li>
					</ul>
				</td>
				<td>
					<ul class="NoBullets">
						<li>BEC General Certificate with Credit</li>
						<li>BEC Diploma with Credit</li>
						<li>BTEC First Diploma</li>
						<li>City &amp; Guilds Higher Operative/Craft</li>
						<li>GNVQ Intermediate</li>
						<li>LCCI Certificate (Second Level)</li>
						<li>NVQ Level 2</li>
						<li>PEI Stage 2</li>
						<li>Pitmans Intermediate Level 2 Diploma Certificate</li>
						<li>RSA Diploma</li>
					</ul>
				</td>
			</tr>
			<tr>
				<td>Level 3</td>
				<td>
					<ul class="NoBullets"> 
						<li>2 or more A Levels</li>
						<li>4 or more AS Levels</li>
					</ul>
				</td>
				<td>
					<ul class="NoBullets">
						<li>BEC National ONC/OND</li>
						<li>BTEC National ONC/OND</li>
						<li>City &amp; Guilds Advanced Craft</li>
						<li>GNVQ Advanced</li>
						<li>LCCI Diploma (Third Level)</li>
						<li>NVQ Level 3</li>
						<li>Pitmans Level 3 Advanced Higher Certificate</li>
						<li>RSA Stage 3 Advanced Diploma</li>
						<li>TEC Certificate/Diploma</li>
						<li>Access to Higher Education Courses</li>
						<li>ESOL &amp; Foreign Language Advanced Awards</li>
					</ul>
				</td>
			</tr>
			<tr>
				<td>Level 4</td>
				<td>
					<ul class="NoBullets">
						<li>Teaching Qualifications (Including PGCE)</li>
						<li>First Degree</li>
					</ul>
				</td>
				<td>
					<ul class="NoBullets">
						<li>BEC National HNC/HND</li>
						<li>BTEC National HNC/HND</li>
						<li>Higher Education Certificate</li>
						<li>Higher Education Diploma</li>
						<li>LCCI Advanced Level</li>
						<li>NVQ Level 4</li>
						<li>Nursing (SRN)</li>
						<li>RSA Advanced Certificate</li>
						<li>RSA Higher Diploma</li>
					</ul>
				</td>
			</tr>
			<tr>
				<td>Level 5</td>
				<td>
					<ul class="NoBullets">
						<li>Master&#8217;s degree</li>
						<li>Ph.D. or other doctorates</li>
					</ul>
				</td>
				<td>
					<ul class="NoBullets">
						<li>Continuing Education Diploma</li>
						<li>NVQ Level 5</li>
						<li>Other high level professional qualifications</li>
					</ul>
				</td>
			</tr>
		</table>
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
					<li class="current">7. Prior Attainment</li>
					<li>8. Medical Declaration</li>
					<li>9. Final Declaration</li>
				</ul>
				<h5>Your prior attainment will be checked against the information held in your personal learning record (PLR).</h5>
				<h5>If the PLR contradicts the prior attainment provided course fees may apply.</h5>
				<div class="form">
					<h5>Prior Attainment</h5>
					<span style="color:white;">* indicates a mandatory field.</span>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="PriorAttainmentLevelID" customcaption="What is your highest level of Qualification? * (Use the qualification table to help you)" ID="fldPriorAttainmentLevelID" runat="server" IsRequired="true" ExcludedIDValues="07" LabelWidth="200" ClientIDMode="Static" />
						<button id="TriggerOverlay">Show qualification table</button>
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="StudentDetailUserDefined22" customcaption="What is the title of your highest qualification? *" ID="StudentEnrolmentField20" runat="server" IsRequired="true" LabelWidth="200" />
					</div>
					<div class="we-form-item" style="color:white;">
						<asp:Label ID="lblLRSVerification" runat="server" Font-Bold="true" ForeColor="White" Text="LRS Verification *" />
						<br />
						<span>Please select the type of identification you wish to upload for us to verify your Unique Learner Number.</span>
						<span>This will allow us to automatically assess your Qualifications on Entry.</span>
						<span>Any identification you upload will be securely removed once it has been viewed by enrolment staff.</span>
                        <asp:DropDownList ID="drpLRSVerificationType" runat="server" ClientIDMode="Static"></asp:DropDownList>
					</div>
					<div class="we-form-item" style="color:white;">
						<asp:Label ID="lblUploadLRSID" runat="server" Text="Upload a picture or photocopy of your chosen identification:&nbsp;" Font-Bold="true"/>
						<cc1:CCCFileUpload ID="CCCflupLRSID" runat="server" data-html="true"  ClientIDMode="static"  IsRequired="false" />
					</div>
					<div class="we-form-item" style="color:white;">
						<asp:Label ID="lblAlreadyUploadedLRS" runat="server" Text="You have already uploaded your identification, thank you!" Visible="false" Font-Bold="true" Font-Size="Medium" />
						<asp:Button ID="btnUploadLRSIDAgain" runat="server" Text="Upload ID Again" Visible="false" />
					</div>

				</div>

				<div id="StatementOfGCSEResults" runat="server" class="form" style="color:white;">
					<h3>Statement of GCSE Results</h3>
					<p><strong>In order to enrol, you must upload a copy of your statement of GCSE results from your school or tick the box below if you have studied with Hartlepool College previously.</strong></p>
					<p>This can be a photocopy, screenshot or photograph. Please note that your GCSE results will determine if you are eligible to enrol on your course.</p>
					<span class="checkbox">
						<asp:CheckBox ID="chkPreviousStudent" runat="server" ClientIDMode="static" Font-Bold="True" Text="I have previously studied at Hartlepool College, I don't need to upload my qualifications"
							CausesValidation="True" />
					</span>	
					<br />
					<br />
					<div id="GCSEUpload">
						<span>Please upload your GCSE Results here:</span>
						<cc1:CCCFileUpload ID="CCCflupGCSEResults" runat="server" data-html="true"  ClientIDMode="static"  IsRequired="false" />
						<asp:Label ID="lblAlreadyUploadedGCSE" runat="server" Text="You have already uploaded your GCSE Results, thank you!" Visible="false" Font-Bold="true" Font-Size="Medium" />
						<asp:Button ID="btnUploadGCSEAgain" runat="server" Text="Upload GCSE Results Again" Visible="false" />
					</div>
				</div>
					
				<div class="form-actions">
						<cc1:CCCButton id="btnBack" runat="server" Text="Back" ClientIDMode="Static" />
						<cc1:CCCButton ID="btnContinue" runat="server" text="Continue" LinkResource="checkout_medical_declaration_aspx" EnableEnterKey="true" CausesValidation="true" ClientIDMode="Static" />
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
        let fldPriorAttainmentLevelID = document.getElementById(`cboPriorAttainmentLevelID`);
        let fldPriorAttainmentLevelIDDatalist = addSearchableDropDown(fldPriorAttainmentLevelID);

        let drpLRSVerificationType = document.getElementById(`drpLRSVerificationType`);
        let drpLRSVerificationTypeDatalist = addSearchableDropDown(drpLRSVerificationType);
    });
</script>