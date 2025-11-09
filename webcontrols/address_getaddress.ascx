<%@ Control Language="VB" AutoEventWireup="false"  CodeFile="address_getaddress.ascx.vb" Inherits="webcontrols_address_matchcode360" EnableViewState="true" %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit"
    TagPrefix="cc1" %>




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
                <ol class="breadcrumb" runat="server" id="breadcrumbapps">
                  <li><a href="default.aspx">Home</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout.ascx">Checkout</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout_applications.ascx">Personal Details</a></li>
                  <li class="active">Address</li>
                </ol>
				<ul class="breadcrumb" runat="server" id="breadcrumbenrols">
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout.ascx">1. Your courses</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments.ascx">2. Personal details</a></li>
					<li class="current">3. Address & Nationality</li>
					<li>4. Other Details</li>
					<li>5. Prior Attainment</li>
					<li>6. Declaration</li>
				</ul>
				<div class="form">
					<table border="0" style="border-collapse: collapse; border: none;">
					<tr style="border-collapse: collapse; border: none;">
					<td style="width: 400px;border-collapse: collapse; border: none;">
						<div class="alert alert-info" id="alert1" runat="server">
							<h4 style="color:white">
								Confirm Your Address (<cc1:currentaddresstypetext id="CurrentAddressTypeText1" runat="server"></cc1:currentaddresstypetext>)
							</h4>
						   
							<div id="noCapture" runat="server" visible="false" style="color:white">
								Automatic address capture not available.
							</div>
							<div id="pnlAmb" runat="server" Visible="false" style="color:white" >
								<strong>Please select from the list below:</strong>
								<br />
								<div>
									<asp:Table ID="AmbTable" runat="server" BackColor="White" />
								</div>
													
							</div>
						</div>

						<div id="Panel1" class="form" runat="server">
							<div class="we-form-item" style="color:white;border-collapse: collapse; border: none;">
								Please enter your postcode below and click Search.
							</div>
							<table style="border-collapse: collapse; border: none;">
								<tbody>

									<tr runat="server" id="rowInputCountry" style="border-collapse: collapse; border: none;">
										<th class="form" style="text-align:left;color:white;border-collapse: collapse; border: none;">Country</th>
										<td style="border-collapse: collapse; border: none;">
											<asp:DropDownList ID="cboCountry" runat="server" />
										</td>
									</tr>

									<tr runat="server" id="rowInputHouseNumber" style="border-collapse: collapse; border: none;">
										<th class="form" style="text-align:left;border-collapse: collapse; border: none;">
											<span id="lblHouseNo" style="text-align: left;color:white">House No</span>
										</th>
										<td>
											<asp:TextBox id="txtHouseNo" runat="server" style="width:230px;"/>
											
										</td>
									</tr>
									
									<tr runat="server" id="rowInputPostalCode" style="border-collapse: collapse; border: none;">
										<th class="form" style="text-align:left;color:white;border-collapse: collapse; border: none;">
											<span id="lblPostalCode">Postcode *</span>
										</th>
										<td style="border-collapse: collapse; border: none;">
											<asp:TextBox id="txtPostcode" runat="server" style="width:230px;"/>
										</td>
									</tr>

									<tr runat="server" id="rowInputStreet" style="border-collapse: collapse; border: none;">
										<th class="form" style="text-align:left;color:white;border-collapse: collapse; border: none;">
											<span id="lblStreet">Street *</span>
										</th>
										<td style="border-collapse: collapse; border: none;">
											<asp:TextBox id="txtStreet" runat="server" style="width:230px;"/>
										</td>
									</tr>

									<tr runat="server" id="rowInputTown" style="border-collapse: collapse; border: none;">
										<th class="form" style="text-align:left;color:white;border-collapse: collapse; border: none;">
											<span id="lblTown2" class="we-form-item">Town *</span>
										</th>
										<td style="border-collapse: collapse; border: none;">
											<asp:TextBox id="txtTown" runat="server" style="width:230px;"/>
										</td>
									</tr>

									<tr runat="server" id="rowOutputAddress1" style="border-collapse: collapse; border: none;">
										<th class="form" style="text-align:left;color:white;border-collapse: collapse; border: none;">
											<span id="lblAddress1">Address *</span>
										</th>
										<td style="border-collapse: collapse; border: none;">
											<asp:TextBox id="txtAddress1" runat="server" style="width:230px;"/>
										</td>
									</tr>

									<tr runat="server" id="rowOutputAddress2" style="border-collapse: collapse; border: none;">
										<th class="form" style="text-align:left;color:white;border-collapse: collapse; border: none;">
											<span id="lblAddress2"></span>
										</th>
										<td style="border-collapse: collapse; border: none;">
											<asp:TextBox id="txtAddress2" runat="server" style="width:230px;"/>
										</td>
									</tr>

									<tr runat="server" id="rowOutputAddress3" style="border-collapse: collapse; border: none;">
										<th class="form" style="text-align:left;color:white;border-collapse: collapse; border: none;">
											<span id="lblTown" class="we-form-item">Town *</span>
										</th>
										<td style="border-collapse: collapse; border: none;">
											<asp:TextBox id="txtAddress3" runat="server" style="width:230px;"/>
										</td>
									</tr>

									<tr runat="server" id="rowOutputAddress4" style="border-collapse: collapse; border: none;">
										<th class="form" style="text-align:left;color:white;border-collapse: collapse; border: none;">
											<span id="lblCounty">County</span>
										</th>
										<td style="border-collapse: collapse; border: none;">
											<asp:TextBox id="txtAddress4" runat="server" style="width:230px;"/>
										</td>
									</tr>

									<tr runat="server" id="rowOutputPostcode" style="border-collapse: collapse; border: none;">
										<th class="form" style="text-align:left;color:white;border-collapse: collapse; border: none;">
											<span id="lblPostcode">Postcode *</span>
										</th>
										<td style="border-collapse: collapse; border: none;">
											<asp:TextBox id="txtOutputPostcode" runat="server" style="width:180px;"/>
										</td>
									</tr>

									<tr style="border-collapse: collapse; border: none;">
										<th class="form" id="ButtonCol" style="border-collapse: collapse; border: none;">
											&nbsp;
										</th>
										<td style="padding-top:8px;border-collapse: collapse; border: none;">
											<Button class="btn btn-primary" ID="btnSearch" runat="server" type="button">Search</Button>
											<Button class="btn btn-info" ID="btnClear" runat="server" type="button" >Clear</Button>
											<br />
											<br />
										</td>
									</tr>
									
									<tr id="lblNoResults" runat="server" visible="false" style="border-collapse: collapse; border: none;">
										<td style="border-collapse: collapse; border: none;">
										</td>
										<td class="alert alert-danger">
											No results found
										</td>
									</tr>
									
									<!--<tr id="lblNoPostcode" runat="server"><td></td>
									<td ><asp:LinkButton ID="lnkNoPostCode"
										runat="server" ForeColor="DarkBlue">I don't know the postcode</asp:LinkButton></td></tr> -->
										
									<tr id="lblKnowPostcode" runat="server" visible="False" style="border-collapse: collapse; border: none;">
										<td style="border-collapse: collapse; border: none;">
										</td>
										<td style="border-collapse: collapse; border: none;">
											<asp:LinkButton ID="lnkPostCode" runat="server" ForeColor="DarkBlue">I know the postcode</asp:LinkButton>
										</td>
									</tr>
									
									<tr id="lblManualAddress" runat="server" visible="true" style="border-collapse: collapse; border: none;">
										<td style="border-collapse: collapse; border: none;">
										</td>
										<td style="border-collapse: collapse; border: none;">
											<asp:LinkButton ID="lnkManualAddress" runat="server" ForeColor="DarkBlue">Enter address manually / My address is not listed</asp:LinkButton>
										</td>
									</tr>

								</tbody>
							</table>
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
					  
					</td>
					</tr>
					</table>
					<div class="form-actions">
						<cc1:CCCButton ID="btnBack" runat="server" Text="Back" LinkResource="checkout_enrolments_aspx"/>
						<cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" LinkResource="checkout_enrolments2_aspx" CausesValidation="true" />
					</div>
				</div>
				<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" />
			</article>
		</div>
	</div>	
 </div>          
         
    <br />
    


