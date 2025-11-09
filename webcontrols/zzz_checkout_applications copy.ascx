<%@ control Language="VB" AutoEventWireup="false" CodeFile="checkout_applications.ascx.vb" Inherits="checkout_applications"  %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit"
    TagPrefix="cc1" %>


<br /><br />
                <ol class="breadcrumb">
                  <li><a href="default.aspx">Home</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout.ascx">Checkout</a></li>
                  <li class="active">Personal Details</li>
                </ol>

  
<div class="panel panel-success">
    <div class="panel-heading">Personal Details</div>
    <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Title" ID="StudentEnrolmentField7" runat="server" IsRequired="true" LabelWidth="200"   />
    </div>
     <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="FirstForename" CustomCaption="Forename" ID="StudentEnrolmentField1" runat="server" IsRequired="true" LabelWidth="200" />
    </div>
     <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="OtherForenames" CustomCaption="Other Forename(s)" ID="StudentEnrolmentField15" runat="server" IsRequired="false" LabelWidth="200" />
    </div>
    <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Surname" ID="fldSurname" runat="server" IsRequired="true" LabelWidth="200"/>
    </div>
    <%--<div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="surnameatbirth" ID="StudentEnrolmentField6" runat="server" IsRequired="false" LabelWidth="200" />
    </div>--%>
    
    <div class=" form-group">
        <cc1:StudentEnrolmentField id="datepicker" runat="server" IsRequired="true" StudentEnrolmentFieldType="DateOfBirth"  LabelWidth="200" ClientIDMode="Static" CustomFieldType="Date"/>
    </div>
    <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Sex" CustomCaption="Gender" ID="StudentEnrolmentField4" runat="server" IsRequired="true" LabelWidth="200" />
    </div>
    <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Tel" CustomCaption="Home Tel No." ID="StudentEnrolmentField5" IsRequired="true" runat="server" Title="Phone number must be 11 digits"  LabelWidth="200" Pattern="^((\(?0\d{4}\)?\s?\d{3}\s?\d{3})|(\(?0\d{3}\)?\s?\d{3}\s?\d{4})|(\(?0\d{2}\)?\s?\d{4}\s?\d{4}))(\s?\#(\d{4}|\d{3}))?$"/>
    </div>
    <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="MobileTel" ID="StudentEnrolmentField2" runat="server" title="Must be a valid mobile number" LabelWidth="200" Pattern="^(07[\d]{8,12}|447[\d]{7,11})$"/>
    </div>
    <div class=" form-group">
        <cc1:StudentEmailField StudentEnrolmentFieldType="Email" CustomCaption="Email Address" ID="StudentEnrolmentField3" runat="server" IsRequired="true" LabelWidth="200" HTML5InputType="email" Placeholder="e.g. name@domain.com" Pattern="^[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?$" />
    </div>
    <div class=" form-group">      
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="NI" CustomCaption="National Insurance No." ID="StudentEnrolmentField16" runat="server"  LabelWidth="200" />
         <span>NI is mandatory for learners on Employer Responsive, Work Based, Employed or leaners on active benefits or who have been referred by Job Centre Plus.</span>
    </div>
     <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Contact1" CustomCaption="Emergency Contact Name" ID="StudentEnrolmentField6" runat="server" IsRequired="false" LabelWidth="200" />
    </div>
     <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="Contact1Tel" CustomCaption="Emergency Contact Tel" ID="StudentEnrolmentField8" runat="server" IsRequired="false" LabelWidth="200" />
    </div>
     <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="SchoolID" CustomCaption="Previous School" ID="StudentEnrolmentField9" runat="server" IsRequired="true" LabelWidth="200" />
    </div>
    <%--<div class=" form-group">
         <cc1:StudentEnrolmentField runat="server" ID="fldAddress1" StudentEnrolmentFieldType="Address1" IsRequired="true" />
     </div>
    <div class=" form-group">
        <cc1:StudentEnrolmentField runat="server" ID="fldAddress2" StudentEnrolmentFieldType="Address2" />
    </div>
    <div class=" form-group">
        <cc1:StudentEnrolmentField runat="server" ID="fldAddress3" StudentEnrolmentFieldType="Address3" CustomCaption="Town" IsRequired="true" />
    </div>
    <div class=" form-group">
        <cc1:StudentEnrolmentField runat="server" ID="fldAddress4" StudentEnrolmentFieldType="Address4" CustomCaption="County" />
    </div>--%>
    <%--<div class=" form-group">
        <label for="postcode" style="font-weight:normal ">Postcode</label>
        <input runat="server" type="text" id="postcode" class="form-control" name="pre[postalcode]" placeholder="Your postcode here..." autocomplete="off" pattern="^(([gG][iI][rR] {0,}0[aA]{2})|((([a-pr-uwyzA-PR-UWYZ][a-hk-yA-HK-Y]?[0-9][0-9]?)|(([a-pr-uwyzA-PR-UWYZ][0-9][a-hjkstuwA-HJKSTUW])|([a-pr-uwyzA-PR-UWYZ][a-hk-yA-HK-Y][0-9][abehmnprv-yABEHMNPRV-Y]))) {0,}[0-9][abd-hjlnp-uw-zABD-HJLNP-UW-Z]{2}))$" title="Please enter a valid postcode"  />
    </div>--%>
     <%--<div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="NumberOfYearsAtCurrentAddress" ID="StudentEnrolmentField10" runat="server" LabelWidth="200" />
    </div>
     <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="EthnicGroupID" CustomCaption="Ethnic Origin" ID="StudentEnrolmentField11" runat="server" IsRequired="true" LabelWidth="200" />
    </div>
     <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="DisabilityID" CustomCaption="Disability" ID="StudentEnrolmentField12" runat="server" IsRequired="true" LabelWidth="200" />
    </div>
     <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="LearningDifficultyID" CustomCaption="Learning Difficulty" ID="StudentEnrolmentField13" runat="server" IsRequired="true" LabelWidth="200" />
    </div>
     <div class=" form-group">
        <cc1:StudentEnrolmentField StudentEnrolmentFieldType="HeardAboutCollegeID" CustomCaption="How did you hear about us?" ID="StudentEnrolmentField14" runat="server"  LabelWidth="200" />
    </div>--%>
</div>



        <cc1:CCCButton id="btnBack" runat="server" Text="Back" ImageResource="btnBack" LinkResource="checkout_aspx"/>
        <cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" ImageResource="btnContinue" LinkResource="checkout_applications2_aspx" CausesValidation="true" />
    <br />
    <asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="" />

