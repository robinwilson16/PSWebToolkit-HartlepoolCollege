<%@ Control Language="VB" AutoEventWireup="false" CodeFile="coursedisplay.ascx.vb" Inherits="coursedisplay" Strict="false"  %>
<%@ Register Assembly="PSWebEnrolmentKit" Namespace="CompassCC.ProSolution.PSWebEnrolmentKit"
    TagPrefix="cc1" %>
    <%@ Import Namespace="CompassCC.CCCSystem.CCCCommon"%>
	
<div id="zone-pre-content-wrapper" class="zone-wrapper zone-pre-content-wrapper clearfix">  
	<div id="zone-pre-content" class="zone zone-pre-content clearfix container-12">
		<div class="grid-9 region region-pre-content" id="region-pre-content">
			Location: <div class="breadcrumb"><a href="default.aspx">Home</a> &raquo; Course Details
		</div>
	</div>
</div>
<div id="zone-content-wrapper" class="zone-wrapper zone-content-wrapper clearfix">  
	<div id="zone-content" class="zone zone-content clearfix container-12">
		<div class="grid-12 region region-content" id="region-content">
			<a id="main-content"></a>
			<article>
				<section>
					<h3>
						<asp:Label ID="lblCourseInfoTitle" runat="server"></asp:Label>

					</h3>
				</section>
					
					<p>
						If you would like to Apply, Enrol or Enquire, please add the Course to your basket by 
						clicking on the appropriate icon. (If there is more than one course, 
						select the Course with the start date that suits you):
				 </p>
					<p>
						<asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="courselistgrid"
							DataKeyNames="OfferingID" CellPadding="3">
							<Columns>
								<asp:BoundField DataField="Name" HeaderText="Course Name">
									<ControlStyle CssClass="searchgridfield" />
								</asp:BoundField>
								<asp:BoundField DataField="StartDate" DataFormatString="{0:dd/MM/yyyy}" HeaderText="Start Date"
									HtmlEncode="False">
									<ControlStyle CssClass="searchgridfield" />
								</asp:BoundField>
								<asp:BoundField DataField="EndDate" DataFormatString="{0:dd/MM/yyyy}" HeaderText="End Date"
									HtmlEncode="False">
									<ControlStyle CssClass="searchgridfield" />
								</asp:BoundField>
							 <%--   <asp:BoundField DataField="Site" HeaderText="Site" />--%>
								<asp:BoundField DataField="TotalFeeAmount" HeaderText="Total Fees" DataFormatString="{0:c}">
									<ControlStyle CssClass="searchgridfield" />
								</asp:BoundField>
							</Columns>
							<RowStyle CssClass="searchgridcell" />
							<HeaderStyle CssClass="searchgridheader" />
							<EmptyDataTemplate>
								<p>No Actual Courses Found for you to Enrol on / Apply for, please try searching for 
									another course.</p>
							</EmptyDataTemplate>
						</asp:GridView>
						&nbsp;</p>


					<h4>
						<strong>Application & Enrolment:</strong>  You are able to apply online for all courses, however to complete your course enrolment fully, you will need to have an interview and then be accepted onto a course. The only courses available to enrol online are Full Cost courses, if you wish to enrol on any other course please call into Student Services or call 01429 295000.<br/ >
						<br/ >
						<i>* Full Cost course fees are inclusive of VAT</i>
					</h4>
					

					<a href="#" class="show_hide btn btn-primary">Will I have to pay fees?</a>
				<div class="slidingDiv">
					<p>
					Your tuition fees maybe waived if you qualify for one or more of the following criteria: </p>

					<i>Student under 19 on 31st August 2015</i><br /><br />
					<i>Studying your first Level 2 or 3 qualification:</i>
					<br />
					<ul>
					<li>Student under 24 studying an entry/level 1 programme in order to progress to a full Level 2 programme</li>
					<li>Student under 24 studying their first Level 2 funded qualification</li>
					<li>Student aged 19-23 studying their first full Level 3 funded qualification</li>
					</ul>
					<p>You will be asked to sign a declaration at enrolment.</p>

				<i>Recipients receiving 'active' benefits (under age 24 for courses level 3 or higher):</i>
				<ul>
				<li>Jobseekers Allowance (JSA) </li>
				<li>Work Tax Credit is eligible for an unemployed learner (usually on a joint claim), full award letter is required and the total income should not exceed £22,000 </li>
				<li>Employment Support Allowance (ESA) who are in the work-related activity group (WRAG) </li>
				<li>Employment Support Allowance (ESA) who are unemployed and sign a self-declaration </li>
				<li>Income support if you are unemployed </li>
				<li>Univeral credit if you are unemployed and mandated to training to gain employment </li>
				<li>Housing benefit for unemployed learners</li>
				</ul>
				<p>
				Please ensure that you are able to provide, in person, documentary evidence of your entitlement at the time of enrolment e.g. full award letter.
				</p>
				<i>24+ Adult Learning Loans</i>
					<p>24+ Advanced Learning Loans will be available for learners aged 24 and over and studying at level 3 or above</p>
				<i>Commercial Courses</i>
				<p>There is no fee remission for full cost commercial courses</p>
				<i>Higher Education (HE)</i>
				<p>There is no fee remission for HE courses</p>
				<p>
				It is essential that you inform us if your entitlement changes at any time during your course.

						</p>

				</div>

				<div>
						<h3>More information about this Course</h3>

					<cc1:KISWidget ID="KISWidget1" runat="server" Orientation="Horizontal" UKPRN="10003035" />

					<br />
					

				<div id="ImageList" class="text-center">
					<asp:ListView ID="marketingimages" runat="server">
								<LayoutTemplate>
									<ul class="MarketingFieldListView">
										
										<asp:PlaceHolder ID="itemPlaceHolder" runat="server"></asp:PlaceHolder>
									</ul>
								</LayoutTemplate>
								<ItemTemplate>
									<li>
										<div style="position: relative; display: inline-block;">
											 <asp:Imagebutton CssClass="MarketingField1Image" ID="btnMarketingGraphic" ImageUrl="#"  width="120px" Height="120px" runat="server" /><br >
											<figcaption style="text-align: center; -ms-text-overflow: ellipsis; -o-text-overflow: ellipsis; text-overflow: ellipsis; overflow:hidden; width:130px">
												<asp:Label ID="lblImage" runat="server"></asp:Label>
											</figcaption>
										</div>
									</li>
								</ItemTemplate>
							</asp:ListView>
				</div>

					<asp:DataList ID="CourseInfoTextList" runat="server" Width="100%" ClientIDMode="static">
						<ItemTemplate>
						<section>
							<asp:Label ID="lblCourseInfoTypeText" runat="server" Font-Bold="True" Text='<%# Eval("CourseInformationType") %>'></asp:Label>
							<br>
							<asp:Label ID="lblCourseInfoText" runat="server" Text='<%# Eval("InformationText") %>'></asp:Label>
							<br><br>    
						</section>
						</ItemTemplate>
					</asp:DataList>

				</div>

				<asp:ValidationSummary ID="ValidationSummary1" runat="server"  CssClass ="error"/>
				&nbsp;&nbsp;<br />
				<a class="btn" href="/courses/webenrolment.aspx?page=~/webcontrols/search.ascx">Back (Search for other courses)</a>
			</article>
		</div>
	</div>
</div>


<script type="text/javascript">
    
    $(document).ready(function () {
        // Hide & show details on fees (without popping the browser window to the top on each click!)
        $(".slidingDiv").hide();
        $(".show_hide").show();

        $('.show_hide').click(function (e) {
            $(".slidingDiv").slideToggle();
            e.preventDefault(); 
        });
        // End hide & show
    });

</script>
