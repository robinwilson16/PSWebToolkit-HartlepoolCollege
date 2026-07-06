<%@ Control Language="VB" AutoEventWireup="false"  CodeFile="address_getaddress_enrol.ascx.vb" Inherits="webcontrols_address_getaddress_enrol" EnableViewState="true" %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>
<%@ Register Assembly="QASProOnDemand" Namespace="Experian" TagPrefix="q"  %>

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
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout.ascx">1. Your courses</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments.ascx">2. Personal details</a></li>
					<li class="current">3. Address & Nationality</li>
					<li>4. Other Details</li>
					<li>5. Employment Details</li>
					<li>6. Prior Attainment</li>
					<li>7. Medical Declaration</li>
					<li>8. Final Declaration</li>
				</ul>
				<div class="form">
					<!-- QAS Pro On Demand Start -->
					<script type="text/javascript" src="/Courses/js/ondemand/jquery/jquery.tmpl.min.js"></script>
					<script type="text/javascript" src="/Courses/js/ondemand/jquery/jquery.cookie.js"></script>
					<script type="text/javascript" src="/Courses/js/ondemand/jquery/jquery.showLoading.min.js"></script>
					<script type="text/javascript" src="/Courses/js/ondemand/qas-ic.js"></script>
					<script type ="text/javascript" src="/Courses/js/ondemand/qas-ic.addresscapture.js"></script>
					<script type="text/javascript">
						$(function () {
							qas.addresscapture.Initialize("div#QAS_Container");
						});
					</script>
					<!-- QAS Pro On Demand End -->

						<div class="alert alert-info" id="alert1" runat="server">
							<h4 style="color:white">
								Confirm Your Address (<cc1:currentaddresstypetext id="CurrentAddressTypeText1" runat="server"></cc1:currentaddresstypetext>)
							</h4>
						   
							<div id="noCapture" runat="server" visible="false" style="color:white">
								Automatic address capture not available.
							</div>
							<div id="pnlAmb" runat="server" Visible="false" style="color:white" >
								<strong>Please select your address from the list below:</strong>
								<br />
								<div>
									<asp:Table ID="AmbTable" runat="server" BackColor="White" />
								</div>
													
							</div>
						</div>

						<!-- QAS Pro On Demand Start -->
						<div id="Panel1" class="form" runat="server">
							<div class="panel panel-info" id="Div1" runat="server">
								<div id="QAS_Container" class="qas-container qas-content">
									<div style="clear:both;"></div>
								</div>
							</div>
						</div>
						<br />
						<!-- QAS Pro On Demand End -->
						
						<!--<div style="border-collapse: collapse; border: none;">
							<asp:Panel ID="pnlTermTimeAddress" runat="server" Width="100%">
							<p> Do you have a different term-time address:</p>
							<asp:RadioButtonList ID="optAnotherAddress" runat="server" ToolTip="Do you have a different term-time address:" ForeColor="White" BorderStyle="None">
								<asp:ListItem  Value="0" Selected="True">My term-time Address is the same as the main address</asp:ListItem>
								<asp:ListItem Value="1">I have a different term-time Address</asp:ListItem>
							</asp:RadioButtonList>
							</asp:Panel>
						</div>-->

					<div class="form-actions d-none">
						<cc1:CCCButton ID="btnBack" runat="server" Text="Back" LinkResource="checkout_enrolments_aspx" ClientIDMode="Static" />
						<cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" LinkResource="checkout_enrolments2_aspx" EnableEnterKey="true" CausesValidation="true" ClientIDMode="Static" />
					</div>
				</div>
				<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" />
			</article>
		</div>
	</div>	
 </div>          
         
    <br />
    


<script>
	document.addEventListener("DOMContentLoaded", function (event) {
		let fldCountry = document.getElementById(`cboCountry`);
		let fldCountryDatalist = addSearchableDropDown(fldCountry);
	});
</script>