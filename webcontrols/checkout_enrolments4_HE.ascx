<%@ Control Language="VB" AutoEventWireup="false" CodeFile="checkout_enrolments4_HE.ascx.vb" Inherits="webcontrols_checkout_enrolments4_HE" %>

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
			Location: <div class="breadcrumb"><a href="https://www.hartlepoolfe.ac.uk">Home</a> &raquo; <a href="https://www.hartlepoolfe.ac.uk/courses/finder">Courses</a></div>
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
				
				<ul id="breadcrumb" class="steps">
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout.ascx">1. Your courses</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments.ascx">2. Personal details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments2.ascx">3. Address & Nationality</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments3.ascx">4. Other Details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_employment.ascx">5. Employment Details</a></li>
					<li class="current">6. Prior Attainment</li>
					<li>7. Declaration</li>
				</ul>
				<div class="form">
					<span style="color:white;">* indicates a mandatory field.</span>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="PriorAttainmentLevelID" customcaption="What is your highest level of Qualification? * (Use the qualification table to help you)" ID="StudentEnrolmentField19" runat="server" IsRequired="true" LabelWidth="200" />
						<button id="TriggerOverlay">Show qualification table</button>
					</div>
					<div class="we-form-item">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="StudentDetailUserDefined22" customcaption="What is the title of your highest qualification? *" ID="StudentEnrolmentField20" runat="server" IsRequired="true" LabelWidth="200" />
					</div>

				</div>
					
				<div class="form-actions">
						<cc1:CCCButton id="btnBack" runat="server" Text="Back" LinkResource="checkout_employment_aspx" />
						<cc1:CCCButton ID="btnContinue" runat="server" text="Continue" LinkResource="checkout_dataprotection" EnableEnterKey="true" CausesValidation="true" />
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

</script>