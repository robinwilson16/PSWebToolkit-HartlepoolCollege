<%@ control Language="VB" AutoEventWireup="false" CodeFile="checkout_applications.ascx.vb" Inherits="checkout_applications" %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>
  
<div id="zone-pre-content-wrapper" class="zone-wrapper zone-pre-content-wrapper clearfix">  
	<div id="zone-pre-content" class="zone zone-pre-content clearfix container-12">
		<div class="grid-9 region region-pre-content" id="region-pre-content">
			Location: <div class="breadcrumb"><a href="https://www.hartlepoolfe.ac.uk">Home</a> &raquo; <a href="https://www.hartlepoolfe.ac.uk/courses/finder">Courses</a></div>
			<h1 class="title" id="page-title">Course Application</h1>	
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
					<li class="current">2. Personal details</li>
					<li>3. Address details</li>
					<li>4. Other details</li>
					<li>5. Declaration</li>
				</ul>
				
				<h3><kbd><asp:Label ID="AcademicYear" runat="server" /></kbd></h3>

				<div class="alert alert-secondary" role="alert">
					<h4 class="alert-heading"><asp:Label ID="CourseDetails" runat="server" /></h4>
				</div>

				<div class="form">
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Title" CustomCaption="Title *" ID="fldTitle" ClientIDMode="Static" runat="server" IsRequired="true"  />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="FirstForename" CustomCaption="Forename *" ID="StudentEnrolmentField1" runat="server" IsRequired="true"  />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="OtherForenames" CustomCaption="Other Forename(s)" ID="StudentEnrolmentField15" runat="server" IsRequired="false"  />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Surname" CustomCaption="Surname *" ID="fldSurname" runat="server" IsRequired="true"  />
					</div>
					<%--<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="surnameatbirth" ID="StudentEnrolmentField6" runat="server" IsRequired="false" />
					</div>--%>
					<%--<div class="we-form-item">
						<cc1:StudentEnrolmentField id="datepicker" runat="server" IsRequired="true" StudentEnrolmentFieldType="DateOfBirth" CustomCaption="Date of Birth *" ClientIDMode="Static" CustomFieldType="Date"  />
					</div>--%>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField ID="fldDateOfBirth" runat="server" IsRequired="true" StudentEnrolmentFieldType="DateOfBirth" LabelWidth="200" CustomCaption="Date of Birth *" ClientIDMode="Static" Placeholder="dd/mm/yyyy" HTML5InputType="date" CustomFieldType="Date" />
						<asp:CustomValidator ID="fldDateOfBirthValidator" runat="server"></asp:CustomValidator>
					</div>
					<div class="we-form-item">
						<div class="alert alert-secondary" role="alert" id="AgeInfo" style="width: 50%;">
						&nbsp;
						</div>
						<asp:Textbox runat="server" ID="Age31stAug" Placeholder="Age31stAug" type="number" ClientIDMode="Static" class="d-none" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Sex" CustomCaption="Gender *" ID="fldSex" ClientIDMode="Static" runat="server" IsRequired="true"  />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="MobileTel" CustomCaption="Mobile Number *" ID="fldMobileTel" IsRequired="true" runat="server" title="Must be a valid mobile number" Pattern="^(07[\d]{9,12}|447[\d]{7,11})$" MinLength="11" />
						<asp:CustomValidator ID="fldMobileTelValidator" runat="server"></asp:CustomValidator>
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Tel" CustomCaption="Home Telephone" ID="fldTel" IsRequired="false" runat="server" Title="Phone number must be 11 digits" Pattern="^((\(?0\d{4}\)?\s?\d{3}\s?\d{3})|(\(?0\d{3}\)?\s?\d{3}\s?\d{4})|(\(?0\d{2}\)?\s?\d{4}\s?\d{4}))(\s?\#(\d{4}|\d{3}))?$"  />
					</div>
					<div class="we-form-item">
						<cc1:StudentEmailField StudentEnrolmentFieldType="Email" CustomCaption="Email Address *" ID="StudentEnrolmentField3" runat="server" IsRequired="true" HTML5InputType="email" Placeholder="e.g. name@domain.com" Pattern="^[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$"  />
					</div>
					<div class="we-form-item">   
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="NI" CustomCaption="National Insurance No." ID="StudentEnrolmentField16" runat="server"  />
						<div style="color:white"><span class="note">NI number is mandatory for learners on Employer Responsive, Work Based, Employed or leaners on active benefits or who have been referred by Job Centre Plus.</span></div>
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Contact1" CustomCaption="Emergency Contact Name *" ID="StudentEnrolmentField6" runat="server" IsRequired="true"  />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="Contact1Tel" CustomCaption="Emergency Contact Tel *" ID="StudentEnrolmentField8" runat="server" IsRequired="true"  />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="SchoolID" CustomCaption="Previous School *" ID="StudentEnrolmentField9" runat="server" IsRequired="true"  />
						<div style="color:white"><span class="note">If your school is not listed above, please choose 'UNKNOWN SCHOOL'.</span></div>
					</div>
					<div class="form-actions">
				   		<cc1:CCCButton ID="btnBack" ClientIDMode="Static" runat="server" Text="Back" LinkResource="checkout_aspx"/>
				   		<cc1:CCCButton ID="btnContinue" ClientIDMode="Static" runat="server" Text="Continue" LinkResource="address_getaddress_apply_aspx" CausesValidation="true" />
					</div>
					<input id="AgeYear" runat="server" type="hidden" ClientIDMode="Static" />
					<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="" />
				</div>
				
			</article>
		</div>
	</div>
</div>

<script>
    document.addEventListener("DOMContentLoaded", function (event) {
		//Provide better descriptions for Sex fields
        let fldSex = document.getElementById("cboSex");
        fldSex.options[1].textContent = "Female";
        fldSex.options[2].textContent = "Male";

        //Re-order fields so most common values are moved to the top
        let titleDropdown = document.getElementById(`cboTitle`);
        sortSelectMoveToTop(titleDropdown, "Ms");
        sortSelectMoveToTop(titleDropdown, "Miss");
        sortSelectMoveToTop(titleDropdown, "Mrs");
        sortSelectMoveToTop(titleDropdown, "Mr");
        sortSelectMoveToTop(titleDropdown, "");

        //Calculate age and show under input box
        let dob = document.getElementById(`txtDateOfBirth`);
  //      let postcode = document.getElementById(`postcode`);
		//let postCodeKeyup = new Event('keyup');

		if (dob.value !== null) {
            //If DOB already has a value then attempt to show age from DOB
            //alert(`|` + dob.value + `|`);
            showAge(dob);
        }
        dob.addEventListener(`change`, function (event) {
            showAge(dob);
            //postcode.dispatchEvent(postCodeKeyup);
        });
	});

	function showAge(dob) {
		let ageYear = document.getElementById("AgeYear").value;
		
        let today = new Date();
		if (ageYear == null) {
			ageYear = today.getFullYear().toString();
		}

		let date31stAug = new Date(ageYear + `-08-31T00:00:00Z`);
		let dateOfBirth = new Date(dob.value);
        let age31stAug = calculateAge(dateOfBirth, date31stAug);
		let AgeInfo = document.getElementById(`AgeInfo`);
		let AgeField = document.getElementById(`Age31stAug`);

		if (isNaN(dateOfBirth) || (dateOfBirth === ` `)) {
			AgeInfo.innerHTML = `&nbsp;`;
			AgeField.value = ``;
		}
		else {
			AgeInfo.innerHTML = `<i class="fa-solid fa-calendar-day"></i> Age on ${date31stAug.getDate()}${nth(date31stAug.getDate())} ${date31stAug.toLocaleString(`default`, { month: `long` })} ${date31stAug.getFullYear()}: <kbd>${age31stAug}</kbd>`;
			AgeField.value = age31stAug;
		}
	}
</script>