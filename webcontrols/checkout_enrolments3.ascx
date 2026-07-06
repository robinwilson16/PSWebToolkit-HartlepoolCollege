<%@ Control Language="VB" AutoEventWireup="false" CodeFile="checkout_enrolments3.ascx.vb" Inherits="webcontrols_checkout_enrolments3" %>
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
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_emergency_contacts.ascx">4. Emergency Contacts</a></li>
					<li class="current">5. Other Details</li>
					<li>6. Employment Details</li>
					<li>7. Prior Attainment</li>
					<li>8. Medical Declaration</li>
					<li>9. Final Declaration</li>
				</ul>
				<div class="form">
					<h5>Other Details</h5>
					<span style="color:white;">* indicates a mandatory field.</span>
					<%--<div class="we-form-item">
						<asp:Label id="lblLearningDiffOrDis" runat="server" ForeColor="White" Font-Bold="true" Text="Do you have a learning difficulty or disability? *" />
						<asp:DropDownList ID="drpLearningDiffOrDis" runat="server" ClientIDMode="Static">
							<asp:ListItem Value="" Text="" />
							<asp:ListItem Value="1" Text="Yes" />
							<asp:ListItem Value="2" Text="No" />
							<asp:ListItem Value="9" Text="I'd prefer not to say" />
						</asp:DropDownList>
					</div>
					<div class="we-form-item" id="DisabilityCategory1Div">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="DisabilityCategory1ID" CustomCaption="Please select your primary learning difficulty or disability *" ExcludedIDValues="99" ID="fldDisabilityCategory1ID" runat="server" IsRequired="false" LabelWidth="200" ClientIDMode="Static" />
					</div>
					<div class="we-form-item" id="DisabilityCategory2Div">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="DisabilityCategory2ID" CustomCaption="Please select a secondary learning difficulty or disability (if applicable)" ClientIDMode="Static" ExcludedIDValues="99" ID="fldDisabilityCategory2ID" runat="server" IsRequired="false" LabelWidth="200" />
							<span style="color:white;">If you have more than 2 learning difficulties/disabilities to declare, please include these on the Medical Declaration form shown later on.</span>
					</div>--%>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="HeardAboutCollegeID"  CustomCaption="How did you hear about us?"  ID="fldHeardAboutCollegeID" runat="server" IsRequired="false" LabelWidth="200" ClientIDMode="Static" />
					</div>
					<div class="we-form-item" style="color:white">
						<cc1:StudentEnrolmentField runat="server" StudentEnrolmentFieldType="SchoolID" CustomCaption="Previous School (Aged 16-18 Only)" ID="fldSchoolID" ClientIDMode="Static" />
						<p>If your school is not listed above, please choose 'UNKNOWN SCHOOL'.</p>
					</div>
					<!-- <div id="HHSDiv" class="we-form-item" style="color:white" runat="server">
						<cc1:StudentEnrolmentField runat="server" StudentEnrolmentFieldType="HouseholdSituation1ID" CustomCaption="Household Situation" ID="StudentEnrolmentField19"/>
						<p>If no option for Household Situation applies to you, choose option 99.</p>
					</div> -->
					<%--<div id="StudentPhoto" class="we-form-item" style="color:white;">
						<h3>Upload your Student ID Badge photo (<u>Optional</u>)</h3>
						<p>You can choose to upload a photo for your student ID badge to speed things up when in College. However, if you decide not to upload one, your photo will be taken upon collecting your ID badge.</p>
						<p><strong>Please ensure your photo is:</strong></p>
						<ul>
							<li>A true likeness of yourself</li>
							<li>Does not have any filters</li>
							<li>Blank/clear background</li>
							<li>Face clearly visible</li>
						</ul>
						<p><strong>If the uploaded photo is not suitable for your badge, you will be requested to have a new one taken upon collecting your ID badge.</strong></p>
						<asp:Label ID="lblUploadStudentPhoto" runat="server" Font-Bold="true" Text="Upload a photo &nbsp;" /><asp:FileUpload ID="flupStudentPhoto" runat="server" /><br />
						<p><strong>If you do not want to upload a photo, just click continue without choosing a file.</strong></p>
					</div>--%>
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