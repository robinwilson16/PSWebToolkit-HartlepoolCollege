<%@ Control Language="VB" AutoEventWireup="false" CodeFile="checkout_employment.ascx.vb" Inherits="webcontrols_checkout_employment" %>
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
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments3.ascx">5. Other Details</a></li>
					<li class="current">6. Employment Details</li>
					<li>7. Prior Attainment</li>
					<li>8. Medical Declaration</li>
					<li>9. Final Declaration</li>
				</ul>

				<div class="form" id="panel1" runat="server">
					<span style="color:white;">* indicates a mandatory field.</span>
					<div class="we-form-item" style="color:white">
						<h4>Employment <%=AcademicYearID %></h4>
						<p>Please enter the details of your employment history (if applicable)</p>
					</div>
					<div class="we-form-item">
						<cc1:StudentEmploymentHistoryField StudentEmploymentHistoryFieldType="PreviouslyInFTEducation" CustomCaption="Immediately before you started your course, were you in full time education or training? (tick if yes)" StudentEmploymentHistoryRowNumber="0" ID="fldPreviouslyInFTEducation" runat="server" IsRequired="false" LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEmploymentHistoryField StudentEmploymentHistoryFieldType="EmploymentStatusID" CustomCaption="Current Employment Status *" StudentEmploymentHistoryRowNumber="0" ClientIDMode="Static" ID="fldEmploymentStatusID" runat="server" IsRequired="true" LabelWidth="200" ExcludedIDValues="98"/>
					</div>
					<div class="we-form-item" id="SelfEmployedDiv">
						<cc1:StudentEmploymentHistoryField StudentEmploymentHistoryFieldType="IsSelfEmployed" CustomCaption="Are you self employed? (tick if yes)" StudentEmploymentHistoryRowNumber="0" ID="fldIsSelfEmployed" runat="server" LabelWidth="200" />
					</div>
					<div class="we-form-item" id="EmploymentIntensityDiv">
						<cc1:StudentEmploymentHistoryField StudentEmploymentHistoryFieldType="EmploymentIntensityID" CustomCaption="Employment Intensity *" StudentEmploymentHistoryRowNumber="0"  ID="fldEmploymentIntensityID" runat="server"  LabelWidth="200" ClientIDMode="Static" />
					</div>
					<div class="we-form-item" id="LengthOfEmploymentDiv">
						<%--<cc1:StudentEmploymentHistoryField StudentEmploymentHistoryFieldType="LengthOfEmploymentID" CustomCaption="Length of Employment *" StudentEmploymentHistoryRowNumber="0"  ID="StudentEnrolmentField10" runat="server"  LabelWidth="200" />--%>
                        <asp:Label ID="lblLengthOfEmployment" runat="server" Font-Bold="true" ForeColor="White" Text="Length of Employment *" />
						<asp:DropDownList ID="drpLengthOfEmployment" runat="server" ClientIDMode="Static" />
					</div>
					<div class="we-form-item" id="LengthOfUnemploymentDiv">
						<%--<cc1:StudentEmploymentHistoryField StudentEmploymentHistoryFieldType="LengthOfUnemploymentID" CustomCaption="Length of Unemployment *" StudentEmploymentHistoryRowNumber="0"  ID="StudentEnrolmentField11" runat="server" LabelWidth="200"  />--%>
                        <asp:Label ID="lblUnemploymentOfEmployment" runat="server" Font-Bold="true" ForeColor="White" Text="Length of Unemployment *"/>
						<asp:DropDownList ID="drpLengthOfUnemployment" runat="server" ClientIDMode="Static" />
					</div>
					<div class="we-form-item" id="DateOfEmploymentDiv">
						<cc1:StudentEmploymentHistoryField StudentEmploymentHistoryFieldType="DateFrom" CustomCaption="Start Date of Employment *" StudentEmploymentHistoryRowNumber="0"  ID="StudentEnrolmentField13" runat="server"  LabelWidth="200" CustomFieldType="Date" HTML5InputType="date" />
					</div>
					<div class="we-form-item" id="BenefitStatusDiv">
						<cc1:StudentEmploymentHistoryField StudentEmploymentHistoryFieldType="BenefitStatusIndicatorID" CustomCaption="Are you in receipt of any benefits? (Leave blank if not)" StudentEmploymentHistoryRowNumber="0"  ID="fldBenefitStatusIndicatorID" runat="server"  LabelWidth="200" ClientIDMode="Static" />
					</div>
					<div class="we-form-item" id="LowWageDiv">
						<span class="checkbox">
							<asp:CheckBox ID="chkLowWage" runat="server" ClientIDMode="static"
								Text="Tick this box if you are employed and/or self-employed and your annual gross salary is less than &pound;26,800 (for non-devolved areas), &pound;32,000 (North East Mayoral Strategic Authority resident), or you are self-referring and a TVCA Resident" Font-Bold="True" 
								CausesValidation="True" />
						</span>	
						<br />
						<span style="color:white;">
							You may be eligible for fee remission if you earn less than the above amount and are enrolling to a Level 2 or Level 3 course.<br />
							<strong><u>THIS DOES NOT APPLY TO LEVEL 3 OR HIGHER EDUCATION COURSES.</u></strong>
							<strong><br />
								<br />The College must be satisfied that learners meet the eligibility criteria and a self declaration form is fully completed. If you have ticked the Low Wage box, you will be required to complete an additional form that will be displayed on the next page.
							</strong>
							<strong>
								<br /><u>If your employer is paying your fees, leave the box un-checked.</u>
							</strong>
						</span>
					</div>
				</div>
				<div class="form slidingDiv" id="pnlEmployer" runat="server">
					<div class="we-form-item" style="color:white">
						<h4>Employer Details</h4>
						<p>Please enter the details of your employer (if applicable)</p>
					</div>
				   <div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="EmployerName" ID="StudentEnrolmentField16" CustomCaption="Employer Name *"  runat="server" LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="EmployerAddress1" CustomCaption="Employer Address Line 1 *" ID="StudentEnrolmentField1" runat="server"  LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="EmployerAddress2" CustomCaption="Employer Address Line 2" ID="StudentEnrolmentField2" runat="server" LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="EmployerAddress3" CustomCaption="Employer Town" ID="StudentEnrolmentField3" runat="server"  LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="EmployerAddress4" CustomCaption="Employer County" ID="StudentEnrolmentField4" runat="server"  LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<label for="postcode">Employer Postcode *</label>
						<input runat="server" type="text" id="postcode" class="form-control" name="pre[postalcode]"  autocomplete="off" pattern="^([Gg][Ii][Rr] 0[Aa]{2})|((([A-Za-z][0-9]{1,2})|(([A-Za-z][A-Ha-hJ-Yj-y][0-9]{1,2})|(([A-Za-z][0-9][A-Za-z])|([A-Za-z][A-Ha-hJ-Yj-y][0-9][A-Za-z]?))))\s?[0-9][A-Za-z]{2})$" title="Please enter a valid postcode" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="EmployerTel" CustomCaption="Employer Telephone Number" ID="StudentEnrolmentField6" runat="server" LabelWidth="200" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="EmployerSizeTypeID" CustomCaption="Employer Size/Type" ID="fldEmployerSizeTypeID" runat="server" LabelWidth="200" ExcludedIDValues="12" ClientIDMode="Static" />
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="EmployerPaying" CustomCaption="Tick the box below if your employer is paying your College fees direct. (A letter or Purchase Order from your employer must be provided)" ID="StudentEnrolmentField5" runat="server"  LabelWidth="200" />
					</div>
				</div>

				<div class="alert alert-primary mt-3 hstack gap-3" role="alert">
					<div>
						<h1><i class="fa-solid fa-circle-info"></i></h1>
					</div>
					<div>
						<p>The information collected above is used to confirm if you are eligible to receive full funding for the course you have applied for. We use your employment details as part of our funding agreement with the Tees Valley Combined Authority (TVCA), and the North East Mayoral Strategic Authority.</p>
					</div>
				</div>
				
				<div class="form form-actions">
						<cc1:CCCButton ID="btnBack" runat="server" Text="Back" LinkResource="checkout_enrolments3_aspx" ClientIDMode="Static" />
						<cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" CausesValidation="true" EnableEnterKey="true" ClientIDMode="Static" />
				</div>
				<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="red" />
			</article>		
		</div>
	</div>	
</div>

<br />

<script type="text/javascript">

    $(document).ready(function () {

        if ($('#cboEmploymentStatusID').val() == "10") {

            // In Paid Employment
			$("div[id$='pnlEmployer']").show()
            $("div[id$='SelfEmployedDiv'").show()
            $("div[id$='EmploymentIntensityDiv']").show()
            $("div[id$='LengthOfEmploymentDiv']").show()
            $("div[id$='BenefitStatusDiv']").show()
            $("div[id$='LengthOfUnemploymentDiv']").hide()
			$("div[id$='DateOfEmploymentDiv']").show()
            $("div[id$='LowWageDiv']").show()

        }
        else if ($('#cboEmploymentStatusID').val() == "11") {

            // Unemployed looking for work
			$("div[id$='pnlEmployer']").hide()
            $("div[id$='SelfEmployedDiv'").hide()
            $("div[id$='EmploymentIntensityDiv']").hide()
            $("div[id$='LengthOfEmploymentDiv']").hide()
            $("div[id$='LengthOfUnemploymentDiv']").show()
			$("div[id$='BenefitStatusDiv']").show()
			$("div[id$='DateOfEmploymentDiv']").hide()
            $("div[id$='LowWageDiv']").hide()

        }
        else if ($('#cboEmploymentStatusID').val() == "12") {

            // Unemployed not looking for work
			$("div[id$='pnlEmployer']").hide()
            $("div[id$='SelfEmployedDiv'").hide()
            $("div[id$='EmploymentIntensityDiv']").hide()
            $("div[id$='LengthOfEmploymentDiv']").hide()
            $("div[id$='LengthOfUnemploymentDiv']").show()
            $("div[id$='BenefitStatusDiv']").show()
			$("div[id$='DateOfEmploymentDiv']").hide()
            $("div[id$='LowWageDiv']").hide()

        }
        else {

			$("div[id$='pnlEmployer']").hide()
            $("div[id$='SelfEmployedDiv'").hide()
            $("div[id$='EmploymentIntensityDiv']").hide()
            $("div[id$='LengthOfEmploymentDiv']").hide()
            $("div[id$='BenefitStatusDiv']").hide()
            $("div[id$='LengthOfUnemploymentDiv']").hide()
			$("div[id$='DateOfEmploymentDiv']").hide()
            $("div[id$='LowWageDiv']").hide()

        }

       
        $('#cboEmploymentStatusID').change(function (e) {
		
			if ($('#cboEmploymentStatusID').val() == "10") {

				// In Paid Employment
				$("div[id$='pnlEmployer']").show()
                $("div[id$='SelfEmployedDiv'").show()
				$("div[id$='EmploymentIntensityDiv']").show()
				$("div[id$='LengthOfEmploymentDiv']").show() 
				$("div[id$='BenefitStatusDiv']").show()
				$("div[id$='LengthOfUnemploymentDiv']").hide()
				$("div[id$='DateOfEmploymentDiv']").show()
                $("div[id$='LowWageDiv']").show()
			}
			else if ($('#cboEmploymentStatusID').val() == "11") {

				// Unemployed looking for work
				$("div[id$='pnlEmployer']").hide()
                $("div[id$='SelfEmployedDiv'").hide()
				$("div[id$='EmploymentIntensityDiv']").hide()
				$("div[id$='LengthOfEmploymentDiv']").hide() 
				$("div[id$='LengthOfUnemploymentDiv']").show()
				$("div[id$='BenefitStatusDiv']").show()
				$("div[id$='DateOfEmploymentDiv']").hide()
                $("div[id$='LowWageDiv']").hide()
				
			}
            else if ($('#cboEmploymentStatusID').val() == "12") {

                // Unemployed not looking for work
				$("div[id$='pnlEmployer']").hide()
                $("div[id$='SelfEmployedDiv'").hide()
                $("div[id$='EmploymentIntensityDiv']").hide()
                $("div[id$='LengthOfEmploymentDiv']").hide()
                $("div[id$='LengthOfUnemploymentDiv']").show()
				$("div[id$='BenefitStatusDiv']").show()
				$("div[id$='DateOfEmploymentDiv']").hide()
                $("div[id$='LowWageDiv']").hide()

            }
			else {
			
				$("div[id$='pnlEmployer']").hide()
                $("div[id$='SelfEmployedDiv'").hide()
				$("div[id$='EmploymentIntensityDiv']").hide()
				$("div[id$='LengthOfEmploymentDiv']").hide() 
				$("div[id$='BenefitStatusDiv']").hide()
				$("div[id$='LengthOfUnemploymentDiv']").hide()
				$("div[id$='DateOfEmploymentDiv']").hide()
                $("div[id$='LowWageDiv']").hide()

			}
        });

	});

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
</script>

<script>
    document.addEventListener("DOMContentLoaded", function (event) {
        let fldEmploymentStatusID = document.getElementById(`cboEmploymentStatusID`);
        let fldEmploymentStatusIDDatalist = addSearchableDropDown(fldEmploymentStatusID);

        let fldEmploymentIntensityID = document.getElementById(`cboEmploymentIntensityID`);
        let fldEmploymentIntensityIDDatalist = addSearchableDropDown(fldEmploymentIntensityID);

        let drpLengthOfEmployment = document.getElementById(`drpLengthOfEmployment`);
        let drpLengthOfEmploymentDatalist = addSearchableDropDown(drpLengthOfEmployment);

        let drpLengthOfUnemployment = document.getElementById(`drpLengthOfUnemployment`);
        let drpLengthOfUnemploymentDatalist = addSearchableDropDown(drpLengthOfUnemployment);

        let fldBenefitStatusIndicatorID = document.getElementById(`cboBenefitStatusIndicatorID`);
		let fldBenefitStatusIndicatorIDDatalist = addSearchableDropDown(fldBenefitStatusIndicatorID);

        let fldEmployerSizeTypeID = document.getElementById(`cboEmployerSizeTypeID`);
        let fldEmployerSizeTypeIDDatalist = addSearchableDropDown(fldEmployerSizeTypeID);
    });
</script>