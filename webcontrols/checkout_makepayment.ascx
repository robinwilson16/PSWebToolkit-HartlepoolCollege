<%@ control Language="VB"  AutoEventWireup="false" CodeFile="checkout_makepayment.ascx.vb" Inherits="checkout_makepayment"  %>

<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit"
    TagPrefix="cc1" %>

<br /><br />
              <cc1:PaymentSubmitter runat="server" ID="PaymentSubmitter1"/>
    &nbsp;
    
    <asp:Panel ID="Panel1" runat="server" Height="50px" Width="100%" ForeColor="Red">
    <p style="color:red">
        NOTE: Scripts do not appear to be allowed to run in your browser, this will most
        likely prevent submission to World Pay.</p>
    </asp:Panel>
    


