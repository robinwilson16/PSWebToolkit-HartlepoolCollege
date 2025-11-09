<%@ Control Language="VB" AutoEventWireup="false" CodeFile="address_0.ascx.vb" Inherits="address_0"  %>

<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit"
    TagPrefix="cc1" %>
<asp:PlaceHolder ID="PlaceHolder1" runat="server">
		<script type="text/javascript">
			/* Reload the country selection and set the focus to the country dropdown */
			function init()
			{
				var sDataID = "<%= GetDataID() %>";
				if (sDataID != "")
				{
					document.FlatCountry.<%= com.qas.prowebintegration.Constants.FIELD_DATA_ID %>.value = sDataID;
				}
				document.FlatCountry.<%= com.qas.prowebintegration.Constants.FIELD_DATA_ID %>.focus();
			}

			/* Store the text of the DataID select control in the CountryName field */
			function setCountryValue()  
			{   
			    var theForm = document.forms(0); 
				var iSelected = theForm.<%= com.qas.prowebintegration.Constants.FIELD_DATA_ID %>.selectedIndex;
				theForm.<%= com.qas.prowebintegration.Constants.FIELD_COUNTRY_NAME %>.value = theForm.<%= com.qas.prowebintegration.Constants.FIELD_DATA_ID %>.options[iSelected].text;
			}
		</script>

           <br /><br />
                <ol class="breadcrumb" runat="server" id="breadcrumbapps">
                  <li><a href="default.aspx">Home</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout.ascx">Checkout</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout_applications.ascx">Personal Details</a></li>
                  <li class="active">Address</li>
                </ol>
                <ol class="breadcrumb" runat="server" id="breadcrumbenrols">
                  <li><a href="default.aspx">Home</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout.ascx">Checkout</a></li>
                    <li><a href="webenrolment.aspx?page=~/webcontrols/checkout_enrolments.ascx">Personal Details</a></li>
                  <li class="active">Address</li>
                </ol>


    <h1>Enter your address (<cc1:currentaddresstypetext id="CurrentAddressTypeText1" runat="server"></cc1:currentaddresstypetext>
        )
    </h1>
    <p>Please select your country from the list below.</p>
    <table>
        <tr>
            <td>
                <p>
                    <strong>
                    Country</strong></p>
            </td>
            <td width="10">
            </td>
            <td>
                <%-- The SELECT block should contain:  <!-- #include virtual="countries.all.inc" -- >
									(without a space before the closing >) but the Design Editor often removes it! 
									The include file contains countries as a series of HTML <option> tags --%>
                <select name="<%= com.qas.prowebintegration.Constants.FIELD_DATA_ID %>" onchange="setCountryValue();">
                    <!-- #include virtual="countries.all.inc" -->
                </select>
            </td>
        </tr>
    </table>
    <input name="<%= com.qas.prowebintegration.Constants.FIELD_COUNTRY_NAME %>" type="hidden"  /><p>
        <cc1:CCCButton id="btnBack" runat="server" Text="Back" ImageResource="btnBack" LinkResource="checkout_enrolments_aspx"/>
        <cc1:CCCButton ID="btnContinue" runat="server" Text="Continue" ImageResource="btnContinue" />
            &nbsp;</p>
    </asp:PlaceHolder>

