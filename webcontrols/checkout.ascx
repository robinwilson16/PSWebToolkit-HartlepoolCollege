<%@ Control Language="VB" AutoEventWireup="false" CodeFile="checkout.ascx.vb" Inherits="checkout"  %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>

<div id="zone-pre-content-wrapper" class="zone-wrapper zone-pre-content-wrapper clearfix">  
	<div id="zone-pre-content" class="zone zone-pre-content clearfix container-12">
		<div class="grid-9 region region-pre-content" id="region-pre-content">
			Location: <div class="breadcrumb"><a href="https://www.hartlepoolfe.ac.uk">Home</a> &raquo; <a href="https://www.hartlepoolfe.ac.uk/courses/finder">Courses</a></div>
			<h1 class="title" id="page-title">Course Checkout</h1>	
		</div>
	</div>
</div>
<div id="zone-content-wrapper" class="zone-wrapper zone-content-wrapper clearfix">  
	<div id="zone-content" class="zone zone-content clearfix container-12">
		<div class="grid-12 region region-content" id="region-content">
			<a id="main-content"></a>
			<article>
    
				<ul id="steps">
					<li class="current">1. Your courses</li>
					<li>2. Your details</li>
				</ul>
				
				<p>You have selected the following courses:</p>
				<asp:PlaceHolder runat="server" ID="BasketPlaceHolder"></asp:PlaceHolder>
				<p><strong>Interested in another course?</strong> Click <a href="https://www.hartlepoolfe.ac.uk/courses/finder"> here</a> to go back and add another course.</p>
				<p>While applying online you will not have to pay, any payment of fees will occur at the college when you enrol.</p>
				<p><strong>NOTE: We would like to remind you that applying to a course does not necessarily mean you will get a place.</strong></p>
				<cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" LinkURL="~/webenrolment.aspx?page=~/webcontrols/checkout_aspx" CausesValidation="True" />
				
			</article>
		</div>
	</div>
</div>