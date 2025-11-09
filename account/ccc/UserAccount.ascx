<%@ Control Language="VB" AutoEventWireup="false" CodeFile="UserAccount.ascx.vb" Inherits="account_ccc_UserAccount" %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>


<br /><br />
                <ol class="breadcrumb">
                  <li><a href="default.aspx">Home</a></li>
                  <li class="active">User Account</li>
                </ol>


    
      <!-- Sidebar -->
   
        



          <h3>User Account</h3>
            <p>Here you can see the status of any previous applications you have made, along with the details on interviews that have been arranged.</p>
           
            <p>Your college reference number: <span runat="server" id="strRefNo" style="font-weight:700"></span></p>
            <br />
     
           <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="MarketingFieldListView"
            DataKeyNames="ApplicationRequestID" CellPadding="3">
            <Columns>
                <asp:BoundField DataField="RequestStatus" HeaderText="Status">
                    <ControlStyle CssClass="searchgridfield" />
                </asp:BoundField>
               <asp:BoundField DataField="InterestedCourseNames" HeaderText="Course(s)">
                    <ControlStyle CssClass="searchgridfield" />
                </asp:BoundField>
                <asp:BoundField DataField="Choice" HeaderText="Choice">
                    <ControlStyle CssClass="searchgridfield" />
                </asp:BoundField>
                <asp:BoundField DataField="DateTime" HeaderText="Interview Date/Time">
                    <ControlStyle CssClass="searchgridfield" />
                </asp:BoundField>
                <asp:BoundField DataField="Duration" HeaderText="Duration (mins)">
                    <ControlStyle CssClass="searchgridfield" />
                </asp:BoundField>
                <asp:BoundField DataField="InterviewType" HeaderText="Interview Type">
                    <ControlStyle CssClass="searchgridfield" />
                </asp:BoundField>
                <asp:BoundField DataField="StaffName" HeaderText="Interview Staff">
                    <ControlStyle CssClass="searchgridfield" />
                </asp:BoundField>
                <asp:BoundField DataField="Site" HeaderText="Site">
                    <ControlStyle CssClass="searchgridfield" />
                </asp:BoundField>
                <asp:BoundField DataField="RoomName" HeaderText="Room">
                    <ControlStyle CssClass="searchgridfield" />
                </asp:BoundField>
                <asp:BoundField DataField="Attendance" HeaderText="Attended?">
                    <ControlStyle CssClass="searchgridfield" />
                </asp:BoundField>
            </Columns>
            <RowStyle CssClass="searchgridcell" />
            <HeaderStyle CssClass="searchgridheaderAccount" />
            <EmptyDataTemplate>
                <p>No outstanding applications found.</p>
            </EmptyDataTemplate>
        </asp:GridView>

       <br /><br />
<div class="panel panel-info">
    <div class="panel-heading">Update Details</div>
        <div class="container">         
            
                <%--<form  id="registerform">--%>
                
                    <div class=" form-group">
                        <cc1:StudentEnrolmentField runat="server" ID="fldSurname" StudentEnrolmentFieldType="Surname" />
                    </div>
                    <div class=" form-group">
                       <cc1:StudentEnrolmentField runat="server" ID="fldFirstForename" StudentEnrolmentFieldType="FirstForename" />
                    </div>
                    <div class=" form-group">
                        <cc1:StudentEnrolmentField runat="server" ID="fldTitle" StudentEnrolmentFieldType="title" />           
                    </div>
                    <div class=" form-group">
                        <cc1:StudentEnrolmentField runat="server" ID="fldSex" StudentEnrolmentFieldType="Sex" />                 
                    </div>
                    <div class=" form-group">
                       <cc1:StudentEnrolmentField runat="server" ID="fldDateOfBirth" StudentEnrolmentFieldType="DateOfBirth" />
                    </div>
                    <div class=" form-group">
                        <cc1:StudentEnrolmentField runat="server" ID="fldAddress1" StudentEnrolmentFieldType="Address1" />
                    </div>
                    <div class=" form-group">
                        <cc1:StudentEnrolmentField runat="server" ID="fldAddress2" StudentEnrolmentFieldType="Address2" />
                    </div>
                    <div class=" form-group">
                        <cc1:StudentEnrolmentField runat="server" ID="fldAddress3" StudentEnrolmentFieldType="Address3" />
                    </div>
                     <div class=" form-group">
                         <cc1:StudentEnrolmentField runat="server" ID="fldAddress4" StudentEnrolmentFieldType="Address4" />
                    </div>
                    <div class=" form-group">
                         <label for="postcode" class="label2">Postcode</label>
                        <input runat="server" type="text" id="postcode" class="form-control" name="pre[postalcode]" placeholder="Your postcode here..." autocomplete="off" />
                    </div>
                    <div class=" form-group">
                         <cc1:StudentEnrolmentField runat="server" ID="fldEmail" StudentEnrolmentFieldType="Email" />
                    </div>
                    <div class="panel panel-info">
                        <div class="panel-heading">To change your password, enter your existing password and then your new password below</div>
                     <div class=" form-group">
                        <label for="password" class="label2 ">Current Password</label>
                        <input type="password" id="password" name="password" class="form-control" placeholder="Your password here..." autocomplete="off"  />
                    </div>                   
                    <div class=" form-group">
                        <label for="passwordnew" class="label2 ">Change Password</label>
                        <input type="password" id="passwordnew" name="passwordnew" class="form-control" placeholder="New password here..." autocomplete="off"  />
                    </div>
                    <div class=" form-group">
                        <label for="password_mirror" class="label2 ">Retype New Password</label>
                        <input type="password" id="password_mirror" name="password_mirror" class="form-control"  placeholder="Retype your new password..." autocomplete="off"   oninput="check(this)"/>
                    </div>
                   </div>
                    <div class=" form-group">
                        <p runat="server" id="errtext" style="color:red"></p>
                    </div>
                    <div class=" form-group">
                        
                       <asp:Button runat="server" ID="btnUpdate" Text="Update" CssClass="btn btn-primary" OnClick="btnSubmit_OnClick"/>
                        
                    </div>
            <div class=" form-group" style="text-align:center;">
            <label id="lblError" runat="server" visible="false" class="text-center text-danger"></label>
               </div>
                <%--</form>--%>
            </div>

      
    </div>
<br /><br />


<script>
    function check(input) {
        if (input.value !== $("#passwordnew").val()) {
            input.setCustomValidity('Password does not match.');
        } else {
            // input is fine -- reset the error message
            input.setCustomValidity('');
        }
    }

</script>
