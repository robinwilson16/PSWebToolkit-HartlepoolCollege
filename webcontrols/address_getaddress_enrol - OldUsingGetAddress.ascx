<%@ Control Language="VB" AutoEventWireup="false"  CodeFile="address_getaddress_enrol - OldUsingGetAddress.ascx.vb" Inherits="webcontrols_address_getaddress_enrolOld" EnableViewState="true" %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>


<div id="zone-pre-content-wrapper" class="zone-wrapper zone-pre-content-wrapper clearfix">  
	<div id="zone-pre-content" class="zone zone-pre-content clearfix container-12">
		<div class="grid-9 region region-pre-content" id="region-pre-content">
			Location: <div class="breadcrumb"><a href="https://www.hartlepoolfe.ac.uk">Home</a> &raquo; <a href="https://www.hartlepoolfe.ac.uk/courses/finder">Courses</a></div>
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

						<div id="Panel1" class="form" runat="server">
							<div id="lblEnterPostCode" runat="server" class="we-form-item" style="color:white;border-collapse: collapse; border: none;">
								Please enter your postcode below and click Search.
							</div>
							<div runat="server" id="rowInputCountry" class="we-form-item">
								<span style="color:white;">Country</span>
								<asp:DropDownList ID="cboCountry" runat="server" ClientIDMode="Static" />
							</div>
							<div runat="server" id="rowInputHouseNumber" class="we-form-item">
								<span id="lblHouseNo" style="text-align: left;color:white">House No</span>
								<asp:TextBox id="txtHouseNo" runat="server" style="width:230px;"/>
							</div>
							<div runat="server" id="rowInputPostalCode" class="we-form-item">
								<span id="lblPostalCode" style="color:white;">Postcode *</span>
								<asp:TextBox id="txtPostcode" runat="server" style="width:230px;"/>
							</div>
							<div runat="server" id="rowInputStreet" class="we-form-item">
								<span id="lblStreet" style="color:white;">Street *</span>
								<asp:TextBox id="txtStreet" runat="server" style="width:230px;"/>
							</div>
							<div runat="server" id="rowInputTown" class="we-form-item">
								<span id="lblTown2" style="color:white;">Town *</span>
								<asp:TextBox id="txtTown" runat="server" style="width:230px;"/>
							</div>
							<div runat="server" id="lblNoResults" class="we-form-item" visible="false">
								<br />
								<h3><u>No results found for the postcode you entered! Please enter your address manually.</u></h3>
							</div>
							<div runat="server" id="rowOutputAddress1" class="we-form-item">
								<span id="lblAddress1" style="color:white;">Address Line 1 *</span>
								<asp:TextBox id="txtAddress1" runat="server" style="width:230px;"/>
							</div>
							<div runat="server" id="rowOutputAddress2" class="we-form-item">
								<span id="lblAddress2" style="color:white;">Address Line 2</span>
								<asp:TextBox id="txtAddress2" runat="server" style="width:230px;"/>
							</div>
							<div runat="server" id="rowOutputAddress3" class="we-form-item">
								<span id="lblTown" style="color:white;">Town *</span>
								<asp:TextBox id="txtAddress3" runat="server" style="width:230px;"/>
							</div>
							<div runat="server" id="rowOutputAddress4" class="we-form-item">
								<span id="lblCounty" style="color:white;">County</span>
								<asp:TextBox id="txtAddress4" runat="server" style="width:230px;"/>
							</div>
							<div runat="server" id="rowOutputPostcode" class="we-form-item">
								<span id="lblPostcode" style="color:white;">Postcode *</span>
								<asp:TextBox id="txtOutputPostcode" runat="server" style="width:180px;"/>
							</div>
							<div runat="server" id="ButtonCol" class="form-actions">
								<Button class="btn btn-primary" ID="btnSearch" runat="server" type="button">Search</Button>
								<Button class="btn btn-info" ID="btnClear" runat="server" type="button" >Clear</Button>
							</div>
							<div runat="server" id="lblKnowPostcode" visible="false" class="we-form-item">
								<asp:LinkButton ID="lnkPostCode" runat="server" ForeColor="White" Font-Underline="true">I know the postcode</asp:LinkButton>
							</div>
							<div runat="server" id="lblManualAddress" class="we-form-item">
								<asp:LinkButton ID="lnkManualAddress" runat="server" ForeColor="White" Font-Underline="true">Enter address manually</asp:LinkButton>
							</div>
						</div>
						<br />
						
						<!--<div style="border-collapse: collapse; border: none;">
							<asp:Panel ID="pnlTermTimeAddress" runat="server" Width="100%">
							<p> Do you have a different term-time address:</p>
							<asp:RadioButtonList ID="optAnotherAddress" runat="server" ToolTip="Do you have a different term-time address:" ForeColor="White" BorderStyle="None">
								<asp:ListItem  Value="0" Selected="True">My term-time Address is the same as the main address</asp:ListItem>
								<asp:ListItem Value="1">I have a different term-time Address</asp:ListItem>
							</asp:RadioButtonList>
							</asp:Panel>
						</div>-->

					<div class="form-actions">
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