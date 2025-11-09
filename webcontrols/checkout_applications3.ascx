<%@ control Language="VB" AutoEventWireup="false" CodeFile="checkout_applications3.ascx.vb" Inherits="checkout_applications3"  %>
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
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_applications.ascx">2. Personal details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_applications2.ascx">3. Address details</a></li>
					<li class="current">4. Other details</li>
					<li>5. Declaration</li>
				</ul>
				
				<h3><kbd><asp:Label ID="AcademicYear" runat="server" /></kbd></h3>

				<div class="alert alert-secondary" role="alert">
					<h4 class="alert-heading"><asp:Label ID="CourseDetails" runat="server" /></h4>
				</div>

				<div class="form">
					<div class="we-form-item">
						<asp:Label id="lblLearningDiffOrDis" runat="server" ForeColor="White" Font-Bold="true" Text="Do you have a learning difficulty or disability? *" />
						<asp:DropDownList ID="drpLearningDiffOrDis" runat="server" ClientIDMode="Static">
							<asp:ListItem Value="" Text="" />
							<asp:ListItem Value="1" Text="Yes" />
							<asp:ListItem Value="2" Text="No" />
							<asp:ListItem Value="9" Text="I'd prefer not to say" />
						</asp:DropDownList>
					</div>
				    <div class="we-form-item" id="DisabilityCategory1Div">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="DisabilityCategory1ID" CustomCaption="Please select your primary learning difficulty or disability *" ExcludedIDValues="99" ID="fldDisabilityCategory1ID" runat="server" IsRequired="false" LabelWidth="200" />
					</div>
					<div class="we-form-item" id="DisabilityCategory2Div">
						<cc1:StudentEnrolmentField StudentEnrolmentFieldType="DisabilityCategory2ID" CustomCaption="Please select a secondary learning difficulty or disability (if applicable)" ClientIDMode="Static" ExcludedIDValues="99" ID="StudentEnrolmentField17" runat="server" IsRequired="false" LabelWidth="200" />
							<span style="color:white;">If you have more than 2 learning difficulties/disabilities to declare, please inform the College after completing the form.</span>
					</div>
				    <div class="we-form-item">
				        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="HeardAboutCollegeID"  CustomCaption="How did you hear about us?"  ID="StudentEnrolmentField18" runat="server" IsRequired="false"  />
				    </div>
				    <div class="form-actions">
				    	<cc1:CCCButton id="btnBack" ClientIDMode="static" runat="server" Text="Back" LinkResource="checkout_applications2_aspx"/>
				        <cc1:CCCButton ID="btnContinue" ClientIDMode="static" runat="server" Text="Continue" LinkResource="checkout_dataprotection_apponly_aspx" CausesValidation="true" />
				    </div>
				    <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="" />
				</div>
				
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