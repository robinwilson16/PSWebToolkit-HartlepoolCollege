<%@ Control Language="VB"  AutoEventWireup="false" CodeFile="courseenrol.ascx.vb" Inherits="courseenrol"  %>

<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>

	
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
		<h2>Will I have to pay fees?</h2>
	</div>
	<div id="popup">
		<p>Although in most cases your course will be free, you may have to pay fees depending on your age, benefit status and type of course you are applying for.</p>
		<p>For further information about fees & funding, please click <a href="https://www.hartlepoolfe.ac.uk/courses/fees-and-funding" target="_blank">here.</a></p>
		<p>If you have any queries about course fees, please email <a href="mailto:enquiries@hartlepool.fe.ac.uk">enquiries@hartlepoolfe.ac.uk</a>, quoting the course title.</p>
	</div>
</div>

<div id="zone-content-wrapper" class="zone-wrapper zone-content-wrapper clearfix">  
	<div id="zone-content" class="zone zone-content clearfix container-12">
		<div class="grid-12 region region-content" id="region-content">
			<a id="main-content"></a>
			<article>
				<ul id="steps">
						<li>1. Your courses</li>
						<li>2. Personal details</li>
						<li>3. Address details</li>
						<li>4. Other details</li>
						<li>5. Declaration</li>
				</ul>
				
				<!--The CourseEnrolAction adds the offering to the basket as an Enrolment-->
				<cc1:CourseEnrolAction ID="CourseEnrolAction" runat="server" />
				<p>The following Enrolment has been added to your list of courses:</p>
                <h3 runat="server" id="OfferingTitle"></h3>
				<!--<cc1:OfferingFeesDisplayAll runat="server"  />-->
				<p>NOTE: This enrolment is subject to validation by the college.</p>
                <button id="TriggerOverlay" class="btn" runat="server" clientidmode="static">Will I have to pay fees?</button>
				<br />
				<!--<p><strong>Total courses selected: &nbsp;<span class="glyphicon glyphicon-shopping-cart"></span></strong></p>-->
				<cc1:ShoppingBasketTotals ID="ShoppingBasket1" runat="server" HideIcon="true" Visible="false" />
				<br />
				<a class="btn" href="/courses/webenrolment.aspx?page=~/webcontrols/checkout.ascx">Continue</a>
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