<%@ Control Language="VB" AutoEventWireup="false" CodeFile="checkout_enrolments2.ascx.vb" Inherits="webcontrols_checkout_enrolments2" %>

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
					<li class="current">3. Address & Nationality</li>
					<li>4. Other Details</li>
					<li>5. Employment Details</li>
					<li>6. Prior Attainment</li>
					<li>7. Medical Declaration</li>
					<li>8. Final Declaration</li>
				</ul>
				<div class="form"> 
					<h5>Address &amp; Nationality</h5>
					<span style="color:white;">* indicates a mandatory field.</span>
					<div class="we-form-item">
						 <cc1:StudentEnrolmentField runat="server" ID="fldAddress1" StudentEnrolmentFieldType="Address1" CustomCaption="Address Line 1 *" IsRequired="true" />
					 </div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField runat="server" ID="fldAddress2" StudentEnrolmentFieldType="Address2" CustomCaption="Address Line 2"/>
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField runat="server" ID="fldAddress3" StudentEnrolmentFieldType="Address3" CustomCaption="Town *" IsRequired="true"/>
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField runat="server" ID="fldAddress4" StudentEnrolmentFieldType="Address4" CustomCaption="County" />
					</div>
					<div class="we-form-item">
						<label for="postcode">Postcode *</label>
						<input runat="server" type="text" id="postcode" class="form-control" name="pre[postalcode]" placeholder="Your postcode here..." autocomplete="off" pattern="^([Gg][Ii][Rr] 0[Aa]{2})|((([A-Za-z][0-9]{1,2})|(([A-Za-z][A-Ha-hJ-Yj-y][0-9]{1,2})|(([A-Za-z][0-9][A-Za-z])|([A-Za-z][A-Ha-hJ-Yj-y][0-9][A-Za-z]?))))\s?[0-9][A-Za-z]{2})$" Title="Please enter a valid Postcode" />
						<%--pattern="^([Gg][Ii][Rr] 0[Aa]{2})|((([A-Za-z][0-9]{1,2})|(([A-Za-z][A-Ha-hJ-Yj-y][0-9]{1,2})|(([A-Za-z][0-9][A-Za-z])|([A-Za-z][A-Ha-hJ-Yj-y][0-9][A-Za-z]?))))\s?[0-9][A-Za-z]{2})$" Title="Please enter a valid Postcode"--%>
					</div>
					 <div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="NumberOfYearsAtCurrentAddress" ID="StudentEnrolmentField11" runat="server" LabelWidth="500" />
					</div>
					 <div class="we-form-item">
                        <!--<cc1:StudentEnrolmentField StudentEnrolmentFieldType="EthnicGroupID" CustomCaption="Ethnic Origin *" ID="StudentEnrolmentField12" runat="server" IsRequired="true" LabelWidth="200" />-->
						 <asp:Label ID="lblEthnicGroup" runat="server" Font-Bold="true" ForeColor="White" Text="Ethnic Origin *" />
						 <asp:DropDownList ID="drpEthnicGroup" runat="server" ClientIDMode="Static" />
					 </div>
					<div class="we-form-item">
						<!--<cc1:StudentEnrolmentField StudentEnrolmentFieldType="CountryID" CustomCaption="Country of Residence *" ID="StudentEnrolmentField10" runat="server" IsRequired="true" LabelWidth="200" />-->
						<asp:Label ID="lblCountryOfResidence" runat="server" Font-Bold="true" ForeColor="White" Text="Country of Residence *" />
						<asp:DropDownList ID="drpCountryOfResidence" runat="server" ClientIDMode="Static" />
					</div>
					<div class="we-form-item">
						<!--<cc1:StudentEnrolmentField StudentEnrolmentFieldType="NationalityID" CustomCaption="Nationality *" ID="fldNationalityID" runat="server" IsRequired="true" LabelWidth="200" />-->
						<asp:Label ID="lblNationality" runat="server" Font-Bold="true" ForeColor="White" Text="Nationality (Registered Country of Birth) *" />
						<asp:DropDownList ID="drpNationality" runat="server" ClientIDMode="Static" />
					</div>
					<div class="we-form-item">
						<asp:Label ID="lblEuroResident" runat="server" Font-Bold="true" ForeColor="White" Text="Have you lived in the UK/EEA for the past 3 years *" />
						<asp:DropDownList ID="drpEuroResidentID" runat="server" ClientIDMode="Static">
							<asp:ListItem Text="" Selected="True" />
							<asp:ListItem Text="Yes" Value="0" />
							<asp:ListItem Text="No" Value="1" />
						</asp:DropDownList>
					</div>
					<div class="we-form-item" id="SettledStatusDiv" runat="server" ClientIDMode="static">
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="StudentDetailUserDefined23" CustomCaption="What is your settled/pre-settled status? *" ID="fldPreSettledStatus" runat="server" LabelWidth="200" CustomFieldType="Lookup" ClientIDMode="Static"  />
							<span id="spanSettledStatusWarning"><strong>NOTE: </strong>As you have selected no settled status, your enrolment will still be processed but you will be invited into the College for an interview to determine your eligibility for funding.</span>
						</div>
						<div class="we-form-item">
							<cc1:StudentEnrolmentField StudentEnrolmentFieldType="StudentDetailUserDefined24" CustomCaption="Pre-Settled or Settled Status Date *" ID="fldPreSettledDate" runat="server" LabelWidth="200" HTML5InputType="date" />
						</div>
						<div class="we-form-item">
							<asp:Label ID="lblUploadSettledStatusEvidence" runat="server" Text="Upload a picture, photocopy or screenshot of your settled status evidence:&nbsp;" Font-Bold="true"/>
							<cc1:CCCFileUpload ID="CCCflupSettledStatus" runat="server" data-html="true" ClientIDMode="static"  IsRequired="false" />
							<asp:Label ID="lblAlreadyUplodadedSettledStatusEvidence" runat="server" Text="You have already uploaded settled status evidence!" Visible="false" Font-Bold="true" />
							<p>Please note: uploading evidence at this point is not mandatory, however if you do not upload any you will be invited into the College to provide your evidence.</p>
						</div>
					</div>

					<div class="alert alert-primary mt-3 hstack gap-3" role="alert">
						<div>
							<h1><i class="fa-solid fa-circle-info"></i></h1>
						</div>
						<div>
							<p>We use the information collected above for identification purposes and to meet the requirements detailed in the privacy notice (visible later in this form) to meet our funding agreement with the Department for Education (DfE), Tees Valley Combined Authority (TVCA), and the North East Mayoral Strategic Authority.</p>
						</div>
					</div>

					<div class="form-actions">
						<cc1:CCCButton id="btnBack" runat="server" Text="Back" LinkResource="address_getaddress_enrol_aspx" ClientIDMode="Static" />
						<cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" LinkResource="checkout_emergency_contacts_aspx" CausesValidation="true" EnableEnterKey="true" ClientIDMode="Static" />
					</div>
				</div>
				<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="red" />
			</article>
		</div>
    </div>
</div>

<script type="text/javascript">

    $(document).ready(function () {

        if ($('#drpEuroResidentID').val() == "1") {
			$("div[id$='SettledStatusDiv']").show()
            if ($('#cboStudentDetailUserDefined23').val() == "NONE") {
                $('#spanSettledStatusWarning').show()
            }
            else {
                $('#spanSettledStatusWarning').hide()
            }
        }
        else {
            $("div[id$='SettledStatusDiv']").hide()
        }


		$('#drpEuroResidentID').change(function (e) {

			if ($('#drpEuroResidentID').val() == "1") {
				$("div[id$='SettledStatusDiv']").show()
			}
			else {
				$("div[id$='SettledStatusDiv']").hide()
			}

		})

		$('#cboStudentDetailUserDefined23').change(function (e) {

			if ($('#cboStudentDetailUserDefined23').val() == "NONE") {
				$('#spanSettledStatusWarning').show()
			}
			else {
                $('#spanSettledStatusWarning').hide()
			}


		});

    });

</script>

<script>
    document.addEventListener("DOMContentLoaded", function (event) {
        let fldEthnicGroup = document.getElementById(`drpEthnicGroup`);
		let fldEthnicGroupDatalist = addSearchableDropDown(fldEthnicGroup);

        let fldCountryOfResidence = document.getElementById(`drpCountryOfResidence`);
        let fldCountryOfResidenceDatalist = addSearchableDropDown(fldCountryOfResidence);

        let fldNationality = document.getElementById(`drpNationality`);
        let fldNationalityDatalist = addSearchableDropDown(fldNationality);

        let fldEuroResidentID = document.getElementById(`drpEuroResidentID`);
        let fldEuroResidentIDDatalist = addSearchableDropDown(fldEuroResidentID);

        let fldPreSettledStatus = document.getElementById(`cboStudentDetailUserDefined23`);
        let fldPreSettledStatusDatalist = addSearchableDropDown(fldPreSettledStatus);
    });
</script>