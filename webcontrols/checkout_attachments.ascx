<%@ Control Language="VB" AutoEventWireup="false" CodeFile="checkout_attachments.ascx.vb" Inherits="webcontrols_checkout_attachments" %>

<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit" TagPrefix="cc1" %>

<style>
    .EvidenceDropDown {
        border-style: solid;
        border-width: 1px;
    }
</style>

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
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments2.ascx">3. Address & Nationality</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_enrolments3.ascx">4. Other Details</a></li>
					<li><a href="/courses/webenrolment.aspx?page=~/webcontrols/checkout_employment.ascx">5. Employment Details</a></li>
					<li class="current">6. Prior Attainment</li>
					<li>7. Declaration</li>
				</ul>

				<div class="panel-heading">Attachments</div>

                <p>
                    Please use this page to upload evidence to support your request.        
                </p>


                <div>        
                    <table class="table table-striped text-center">
                        <tbody>
                            <tr>
                                <td class="text=center" style="width: 20%">Type of Evidence</td>
                                <td style="width: 50%">Notes</td>
                                <td style="width: 20%">Upload File</td>
                                <td style="width: 10%"></td>
                            </tr>
                            <tr>
                                <td>
                                    <div>
                                        <asp:DropDownList ID="ddlTypeOfEvidence" runat="server" CssClass="EvidenceDropDown">
                                            <asp:ListItem Text="Select" Value="" />
                                            <asp:ListItem Text="GCSE Results Statement" Value="GCSE Results Statement" />
                                            <asp:ListItem Text="Passport" Value="Passport" />
                                            <asp:ListItem Text="Utility Bill/Proof of Address" Value="Utility Bill/Proof of Address" />
                                            <asp:ListItem Text="Proof of Benefits" Value="Proof of Benefits" />
                                            <asp:ListItem Text="Residence status" Value="Residence status" />
                                            <asp:ListItem Text="Other…" Value="Other…" />
                                        </asp:DropDownList>
                                    </div>
                                </td>
                                <td>
                                    <div>
                                        <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" Rows="8" Width="100%" BorderStyle="Solid" BorderWidth="1px" />
                                    </div>
                                </td>
                                <td>
                                    <div>
                                        <%--
                                            Following properties are there to use in the File Upload control
                                            - IsRequired (To set control mandatory)
                                            - RequiredErrorMessage (A message to display when user is not uploading file)
                                            - MaxAllowedFileSize (Maximum size allowed for a file upload in KB). Use this to override value set in System Setting of same name.
                                            - MaxAllowedFileSizeErrorMessage  (A message to display when user has uploaded larger file than allowed)
                                            - SupportedFileTypes (File Types supported by the control (.jpg, .png, .xlsx)). Use this to override value set in System Setting of same name.
                                            - SupportedFileTypesErrorMessage (A message to display when user has uploaded file of type which is not valid)
                                            - HideUserInfoOnTooltip (To prevent showing of information related to file upload requirements)
                                            - UserInfo (User Information related to file upload requirements - if need to display at any specific location manually)
                                            --%>
                                        <cc1:CCCFileUpload ID="fuAttachment" runat="server" data-html="true"  ClientIDMode="static"  IsRequired="true" />
                                    </div>
                                </td>
                                <td>
                                    <div>
                                        <asp:Button ID="btnUpload" runat="server" Text="Upload" CssClass="btn btn-success" CausesValidation="true" />
                                    </div>
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
                <br />
                <asp:ValidationSummary ID="vsAttachments" runat="server" CssClass="alert alert-danger" />
                <hr />
                <div>
                    <table id="tblUploadedInfo" class="table table-striped table-bordered text-center" style="border-style: None;">
                        <tbody>
                            <asp:Repeater ID="rptAttachments" runat="server" OnItemCommand="rptAttachments_ItemCommand">
                                <HeaderTemplate>
                                    <tr class="searchgridheader">
                                        <th scope="col" style="width: 20%">Type of Evidence</th>
                                        <th scope="col">Notes</th>
                                        <th scope="col" style="width: 15%">Attachment</th>
                                        <th scope="col" style="width: 10%">Remove</th>
                                    </tr>
                                </HeaderTemplate>
                                <ItemTemplate>
                                    <tr class="searchgridcell text-left">
                                        <td><%# Eval("TypeOfEvidence") %></td>
                                        <td><%# Eval("Notes") %></td>
                                        <td><%# Eval("FileName") %></td>
                                        <td class="text-center">
                                            <asp:Button ID="btnRemove" runat="server" Text="X" CssClass="btn btn-danger" CommandName="RemoveAttachment" CommandArgument='<%# Eval("AttachmentID") %>' OnClientClick="return confirmDeletion()" /></td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                            <tr id="trNoItems" runat="server" class="searchgridcell" visible="false">
                                <td colspan="4">No attachments uploaded yet
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
					
				<div class="form-actions">
						<cc1:CCCButton id="btnBack" runat="server" Text="Back" LinkResource="checkout_employment_aspx" />
						<cc1:CCCButton ID="btnContinue" runat="server" text="Continue" LinkResource="checkout_dataprotection" CausesValidation="true" />
				</div>
				<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" ForeColor="red" />
			</article>
		</div>
	</div>
</div>

<script type="text/javascript">
    $("#btnChooseFile").click(function () {
        $('#fuAttachment').click();
    });
    function confirmDeletion() {
        var result = confirm("Are you sure you want to delete this attachment? Press OK to continue deletion.");
        if (result) {
            return true;
        }
        return false;
    }    
</script>