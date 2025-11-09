<%@ control Language="VB" AutoEventWireup="false" CodeFile="checkout_applications3.ascx.vb" Inherits="checkout_applications3"  %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit"
    TagPrefix="cc1" %>


<br /><br />
                <ol class="breadcrumb">
                  <li><a href="default.aspx">Home</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout.ascx">Checkout</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout_applications.ascx">Personal Details</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout_applications.ascx">Further Details</a></li>
                  <li class="active">Other Details</li>
                </ol>

<div class="panel panel-success">
    <div class="panel-heading">Other Details</div>
    
    <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="DisabilityID" CustomCaption="Disability" ID="StudentEnrolmentField16" runat="server" IsRequired="true" LabelWidth="200" />
    </div>
    <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="LearningDifficultyID" CustomCaption="Learning Difficulty" ID="StudentEnrolmentField17" runat="server" IsRequired="true" LabelWidth="200" />
    </div>
    <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="HeardAboutCollegeID"  CustomCaption="How did you hear about us?"  ID="StudentEnrolmentField18" runat="server" IsRequired="false" LabelWidth="200" />
    </div>


</div>



        <cc1:CCCButton id="btnBack" runat="server" Text="Back" ImageResource="btnBack" LinkResource="checkout_applications2_aspx"/>
        <cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" ImageResource="btnContinue" LinkResource="checkout_dataprotection_apponly_aspx" CausesValidation="true" />
    <br />
    <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="" />

