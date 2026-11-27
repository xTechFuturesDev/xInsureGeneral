<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/GeneralMasterPage.master"
    Inherits="GUI_Quotations_FrmQuotations" Culture="auto" meta:resourcekey="PageResource1"
    UICulture="auto" Async="true" CodeBehind="FrmQuotations.aspx.cs" %>

<%@ Register Src="../../../Controls/Currency.ascx" TagName="Currency" TagPrefix="uc2" %>
<%@ Register Src="../../../Controls/Date.ascx" TagName="Date" TagPrefix="uc1" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="Eska" %>
<%@ Register Src="../../../Controls/AutomaticReinsurance.ascx" TagName="AutomaticReinsurance"
    TagPrefix="uc6" %>
<%@ Register Src="../../../Controls/NewInsured.ascx" TagName="NewInsured" TagPrefix="uc7" %>
<%@ Register Src="../../../Controls/NewBeneficiary.ascx" TagName="NewBeneficiary" TagPrefix="uc8" %>
<%@ Register Src="../../../Controls/NewLead.ascx" TagName="NewLead" TagPrefix="uc9" %>
<%@ Register Src="../../../Controls/Flex.ascx" TagName="Flex" TagPrefix="uc3" %>

<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">


    <script language="javascript">
        var xNum = <%= getLenPref() %>;


        function checkBackSpace(evt) {
            var e = event || evt;
            var charCode = e.which || e.keyCode;

            if (charCode == 127 || charCode == 8) {
                xNum = parseInt(xNum) - 1;

            }
        }
    
        function onlyNumbers(evt) {
            var e = event || evt;
            var charCode = e.which || e.keyCode;

            if (xNum == 10) {
                return false;
            }
        
            if (charCode > 31 && (charCode < 48 || charCode > 57))
                return false;

            xNum = parseInt(xNum) + 1;
            return true;

        }
    
    </script>

    <script type="text/javascript">

        function QuotationDate(source, args) {
            var strFromDate = document.getElementById("<%=dpFromDate.ClientID%>").value;
            var strToDate = document.getElementById("<%=dpToDate.ClientID%>").value;
            ValidateCalendarDate(source, args, strFromDate, strToDate);

        }

        function DeleteFileConfimation(ConFirmMessage) {
            return confirm(ConFirmMessage);
        }
        function CalculateExpiryDateValidity() {

            var strQuotationDate = document.getElementById("<%=dpQuotationDate.ClientID%>").value;
            if (strQuotationDate) {
                strQuotationDate = strQuotationDate.substr(3, 2) + "/" + strQuotationDate.substr(0, 2) + "/" + strQuotationDate.substr(6, 4);
                strQuotationDate = new Date(strQuotationDate);
                var Days = document.getElementById("<%=txtQuotationValidity.ClientID%>").value;
                if (Days) {
                    strQuotationDate.setDate(strQuotationDate.getDate() + parseInt(document.getElementById("<%=txtQuotationValidity.ClientID%>").value));
                    var ExpiryDate = document.getElementById("<%=dpQuotationExpiry.ClientID%>");
                    ExpiryDate.value = FormateNumber(strQuotationDate.getDate()) + "-" + FormateNumber(strQuotationDate.getMonth() + 1) + "-" + strQuotationDate.getFullYear();
                }
            }
        }
        function CalculateTime() {
            var strEffectiveTime = document.getElementById("<%=dpEffectiveDate.TimeClientID %>").value;
            if (strEffectiveTime) {
                document.getElementById("<%=dpExpiryDate.TimeClientID%>").value = strEffectiveTime;
                SetDaysDifference();
            }
                
        }
        function CalculateEffectiveDate() {
            var strIssueDate = document.getElementById("<%=dpIssueDate.ClientID%>").value;
            if (strIssueDate) {
                var hfEffectiveDate = document.getElementById('<%= hfAllowCopyIssueDateToEffectiveDate.ClientID %>');
                if (hfEffectiveDate.value == "FALSE" || hfEffectiveDate.value == '') {
                    document.getElementById("<%=dpEffectiveDate.ClientID%>").value = strIssueDate;
                }
            }
        }
        function IssueAndExpiry(source, args) {
            var strFromDate = args.Value;
            var strToDate = document.getElementById("<%=dpExpiryDate.ClientID%>").value;
            ValidateCalendarDate(source, args, strFromDate, strToDate);
        }
        function CalculateExpiryDate(DAYS_DIFF, PolicySetupPeriod) {
            var strEffectiveDate = document.getElementById("<%=dpEffectiveDate.ClientID%>").value;
            if (strEffectiveDate) {
                strEffectiveDate = strEffectiveDate.substr(3, 2) + "/" + strEffectiveDate.substr(0, 2) + "/" + strEffectiveDate.substr(6, 4);
                strEffectiveDate = new Date(strEffectiveDate);
                document.getElementById("<%=txtUWYear.ClientID%>").value = strEffectiveDate.getFullYear();

                var varSetupPeriod = 12;
                if (PolicySetupPeriod != undefined) {
                    varSetupPeriod = PolicySetupPeriod;
                }

                strEffectiveDate.setMonth(strEffectiveDate.getMonth() + varSetupPeriod);
                var ExpiryDate = document.getElementById("<%=dpExpiryDate.ClientID%>");
                strEffectiveDate.setDate(strEffectiveDate.getDate() - 1);
                ExpiryDate.value = FormateNumber(strEffectiveDate.getDate()) + "-" + FormateNumber(strEffectiveDate.getMonth() + 1) + "-" + strEffectiveDate.getFullYear();

                var strExpiryDate = ExpiryDate.value;
                var ExpiryYear = strExpiryDate.substr(6, 4);
                strExpiryDate = strExpiryDate.substr(3, 2) + "/" + strExpiryDate.substr(0, 2) + "/" + strExpiryDate.substr(6, 4);
                strExpiryDate = new Date(strExpiryDate);

                var strEffectiveDate = document.getElementById("<%=dpEffectiveDate.ClientID%>").value;
                var EffectiveYear = strEffectiveDate.substr(6, 4);
                var strExpiryDate = ExpiryDate.value;
                strExpiryDate = strExpiryDate.substr(3, 2) + "/" + strExpiryDate.substr(0, 2) + "/" + strExpiryDate.substr(6, 4);
                strExpiryDate = new Date(strExpiryDate);
                strExpiryDate.setDate(strExpiryDate.getDate() + DAYS_DIFF);
                ExpiryDate.value = FormateNumber(strExpiryDate.getDate()) + "-" + FormateNumber(strExpiryDate.getMonth() + 1) + "-" + strExpiryDate.getFullYear();
                SetDaysDifference();

            }
        }
        function isLeapYear(year) {
            return (((year % 4) == 0) && ((year % 100) != 0) || ((year % 400) == 0));
        }
        function FormateNumber(Number) {
            if (parseInt(Number) <= 9) {
                return "0" + Number;
            }
            else {
                return Number;
            }
        }
        function IssueAndEffective(source, args) {
            var strFromDate = args.Value;
            var strToDate = document.getElementById(source.getAttribute("EffectiveDate")).value;
            ValidateCalendarDate(source, args, strFromDate, strToDate);
        }
        function EffectiveAndExpiry(source, args) {

            var strFromDate = args.Value;
            var strToDate = document.getElementById(source.getAttribute("ExpiryDate")).value;

            var EffectiveDate = new Date();
            var ExpiryDate = new Date();

            EffectiveDate = ConvertToDate(strFromDate);
            ExpiryDate = ConvertToDate(strToDate);

            var EffectiveTime = document.getElementById('ctl00_ContentPlaceHolder1_dpEffectiveDate_txtTime').value;
            var ExpiryTime = document.getElementById('ctl00_ContentPlaceHolder1_dpExpiryDate_txtTime').value;

            if (EffectiveTime && ExpiryTime) {

                EffectiveDate.setHours(parseInt(Convert_12HRS_To_24HRS(EffectiveTime).split(':')[0]));
                EffectiveDate.setMinutes(parseInt(Convert_12HRS_To_24HRS(EffectiveTime).split(':')[1]));
                EffectiveDate.setSeconds(59);

                ExpiryDate.setHours(parseInt(Convert_12HRS_To_24HRS(ExpiryTime).split(':')[0]));
                ExpiryDate.setMinutes(parseInt(Convert_12HRS_To_24HRS(ExpiryTime).split(':')[1]));
                ExpiryDate.setSeconds(59);
            }

            if (ExpiryDate < EffectiveDate) {
                args.IsValid = false;
            }
            else {
                args.IsValid = true;
            }       
        }
        function HandleTransaction(MSG) {
            var ddlTransaction = document.getElementById('<%=ddlQuotationTransaction.ClientID%>');
            var SelectedValue = ddlTransaction.options[ddlTransaction.selectedIndex].value;
            var Result = true;

            if (SelectedValue == 'CopyQuotation' || SelectedValue == 'NewVersion' || SelectedValue == 'ConvertToPolicy') {
                Result = confirm(MSG);
            }
            if (Result)
                __doPostBack('<%=ddlQuotationTransaction.ClientID%>', '');
            else {
                ddlTransaction.selectedIndex = 0;
                return false;
            }
        }
        function CalcCompanySharePerc(txtSharePercent, txtCompanyShare) {
            var SharePerc = document.getElementById(txtSharePercent).value;
            var CompanyPerc = document.getElementById(txtCompanyShare);
            var OutStanding = 100 - SharePerc;

            if (OutStanding >= 0) {
                CompanyPerc.value = OutStanding;
            }
            else {
                CompanyPerc.value = '';
            }
        }
        function CalcCompanyShare(txtSharePercent, txtCompanyShare) {
            var SharePerc = document.getElementById(txtSharePercent).value;
            var CompanyPerc = document.getElementById(txtCompanyShare);
            if (SharePerc <= 100) {
                CompanyPerc.value = SharePerc;
            }
            else {
                CompanyPerc.value = '';
            }
        }
        function CustomValidateMaintenanceDateToExpiryDate(val, args) {
            var strExpiryDate = document.getElementById("<%=this.dpExpiryDate.ClientID%>").value;
            strExpiryDate = strExpiryDate.substr(3, 2) + "/" + strExpiryDate.substr(0, 2) + "/" + strExpiryDate.substr(6, 4);
            var strMaintenanceDate = document.getElementById("<%=this.dpMaintenanceExpiryDate.ClientID%>").value;
            strMaintenanceDate = strMaintenanceDate.substr(3, 2) + "/" + strMaintenanceDate.substr(0, 2) + "/" + strMaintenanceDate.substr(6, 4);
            if (new Date(strMaintenanceDate) >= new Date(strExpiryDate)) {
                args.IsValid = true;
            }
            else {
                args.IsValid = false;
            }
        }

        function CustomValidateTestingDateToExpiryDate(val, args) {
            var strExpiryDate = document.getElementById("<%=this.dpExpiryDate.ClientID%>").value;
            strExpiryDate = strExpiryDate.substr(3, 2) + "/" + strExpiryDate.substr(0, 2) + "/" + strExpiryDate.substr(6, 4);
            var strTestingDate = document.getElementById("<%=this.dpTestingPeriodExpiryDate.ClientID%>").value;
            strTestingDate = strTestingDate.substr(3, 2) + "/" + strTestingDate.substr(0, 2) + "/" + strTestingDate.substr(6, 4);
            if (new Date(strTestingDate) >= new Date(strExpiryDate)) {
                args.IsValid = true;
            }
            else {
                args.IsValid = false;
            }
        }

        function CheckIssueDatePrevDays(source, args) {
            var NoOfPrevDays = document.getElementById("<%= hfNoOfPrevDays.ClientID%>").value;
            var strIssueDate = document.getElementById("<%= dpIssueDate.ClientID%>").value;
            strIssueDate = strIssueDate.substr(3, 2) + "/" + strIssueDate.substr(0, 2) + "/" + strIssueDate.substr(6, 4);
            var IssueDate = new Date(strIssueDate);
            var strtoday = document.getElementById("<%= hfDateValue.ClientID %>").value;
            strtoday = strtoday.replace(/-/g, '/');
            var today = new Date(strtoday);
            today.setHours(0);
            today.setMinutes(0);
            today.setSeconds(0);
            today.setMilliseconds(0);
            // Remove the time offset of the current date
            today.setHours(0);
            today.setMinutes(0);
            var Diff = today - IssueDate;
            Diff = Math.round(Diff / 1000 / 60 / 60 / 24);

            if (Diff > NoOfPrevDays)
                args.IsValid = false;
            else
                args.IsValid = true;
        }

        function GetBranchExrate() {
            var PolicyExrate = document.getElementById("<%=this.cExrate.ExrateTextBox.ClientID%>").value;
            if (PolicyExrate) {
                document.getElementById('<%=this.curBranchExRate.ExrateTextBox.ClientID %>').value = PolicyExrate;
                document.getElementById('<%=hfExrateBranch.ClientID %>').value = PolicyExrate;
            }
            else {
                document.getElementById('<%=this.curBranchExRate.ExrateTextBox.ClientID %>').value = "";
                document.getElementById('<%=hfExrateBranch.ClientID %>').value = "";
            }
        }

        function SetBranchExrate() {
            var BranchExrate = document.getElementById("<%=this.curBranchExRate.ExrateTextBox.ClientID%>").value;
            if (BranchExrate) {
                document.getElementById('<%=hfExrateBranch.ClientID %>').value = BranchExrate;
            }
            else {
                document.getElementById('<%=hfExrateBranch.ClientID %>').value = "";
            }
        }

        function FillDayesFromExpiryDate() {

            var NumberOfDaysToAdd = document.getElementById('<%=txtCalculateExpiry.ClientID %>').value;

            if (NumberOfDaysToAdd) {
                var strEffectiveDate = document.getElementById("<%=dpEffectiveDate.ClientID%>").value;
                var EffectiveDate = document.getElementById("<%=dpEffectiveDate.ClientID%>");

                //If days are entered then reset the time.
                document.getElementById('ctl00_ContentPlaceHolder1_dpEffectiveDate_txtTime').value = "12:00 AM";
                document.getElementById('ctl00_ContentPlaceHolder1_dpExpiryDate_txtTime').value = "11:59 PM";

                if (strEffectiveDate) {
                    strEffectiveDate = strEffectiveDate.substr(3, 2) + "/" + strEffectiveDate.substr(0, 2) + "/" + strEffectiveDate.substr(6, 4);
                    strEffectiveDate = new Date(strEffectiveDate);

                    strEffectiveDate.setHours(00);
                    strEffectiveDate.setMinutes(00);
                    strEffectiveDate.setSeconds(00);

                    strEffectiveDate.setDate(strEffectiveDate.getDate() + parseInt(NumberOfDaysToAdd - 1));
                    var ExpiryDate = document.getElementById("<%=dpExpiryDate.ClientID%>");
                    ExpiryDate.value = FormateNumber(strEffectiveDate.getDate()) + "-" + FormateNumber(strEffectiveDate.getMonth() + 1) + "-" + strEffectiveDate.getFullYear();
                    SetDaysDifference();
                }
            }
        }
        function CalculateMarketingCostLC() {
            var MarketingCost = document.getElementById("<%=txtMarketingCost.ClientID%>").value;
            var PolicyExrate = document.getElementById("<%=this.cExrate.ExrateTextBox.ClientID%>").value;
            if (MarketingCost && PolicyExrate) {
                document.getElementById("<%=txtMarketingCostLC.ClientID%>").value = FormatFloat(ESKA_parseFloat(MarketingCost) * ESKA_parseFloat(PolicyExrate));
            }
            else {
                document.getElementById("<%=txtMarketingCost.ClientID%>").value = "";
                document.getElementById("<%=txtMarketingCostLC.ClientID%>").value = "";
            }

        }
        function SetDaysDifference() {
            var one_day = 1000 * 60 * 60 * 24;
            var date1_ms = document.getElementById("<%=dpEffectiveDate.ClientID%>").value;
            var date2_ms = document.getElementById("<%=dpExpiryDate.ClientID%>").value;

            var date1 = date1_ms.substr(3, 2) + "/" + date1_ms.substr(0, 2) + "/" + date1_ms.substr(6, 4);
            var date2 = date2_ms.substr(3, 2) + "/" + date2_ms.substr(0, 2) + "/" + date2_ms.substr(6, 4);
            date1 = new Date(date1)
            date2 = new Date(date2);

            var strTime1 = document.getElementById('ctl00_ContentPlaceHolder1_dpEffectiveDate_txtTime').value;
            var strTime2 = document.getElementById('ctl00_ContentPlaceHolder1_dpExpiryDate_txtTime').value;

            if (strTime1 != '') {
                date1.setHours(parseInt(Convert_12HRS_To_24HRS(strTime1).split(':')[0]));
                date1.setMinutes(parseInt(Convert_12HRS_To_24HRS(strTime1).split(':')[1]));
                date1.setSeconds(00);
            }

            if (strTime2 != '') {
                date2.setHours(parseInt(Convert_12HRS_To_24HRS(strTime2).split(':')[0]));
                date2.setMinutes(parseInt(Convert_12HRS_To_24HRS(strTime2).split(':')[1]));
                date2.setSeconds(59);
            }

            if (date2_ms.substr(6, 4) != '') {
                var difference_ms = date2.getTime() - date1.getTime();
                document.getElementById('<%=txtCalculateExpiry.ClientID %>').value = (Math.round(difference_ms / one_day)).toString();
            }
            else {
                document.getElementById('<%=txtCalculateExpiry.ClientID %>').value = '';
            }
        }

        function QuotationDateAndToday(source, args) {
            var strQuotationDate = args.Value;
            var strTodayDate = "<%=DateTime.Now.ToString("dd-MM-yyyy") %>";
            
            var QuotationDate = new Date();
            var TodayDate = new Date();

            QuotationDate = ConvertToDate(strQuotationDate);
            TodayDate = ConvertToDate(strTodayDate);

            if (TodayDate < QuotationDate) {
                args.IsValid = false;
            }
            else {
                args.IsValid = true;
            }

        }
                
    </script>

    <div id="content">
        <asp:UpdatePanel runat="server" ID="upPolicySearch" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblQuotationSearch" runat="server" meta:resourcekey="lblQuotationSearchResource1">Quotation Search</asp:Label></span>
                                </h3>
                                <div class="box-tools pull-right">
                                </div>
                                <!-- /.box-tools -->
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCompany" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCompanyResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchCompany" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-des form-control" meta:resourcekey="txtSearchCompanyResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchBranch" runat="server" CssClass="form form-control"
                                                    AddEmptyItem="true" meta:resourcekey="ddlSearchBranchResource1">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchBusinessType" runat="server" CssClass="form form-control"
                                                    OnSelectedIndexChanged="ddlSearchBusinessType_SelectedIndexChanged" AutoPostBack="True"
                                                    meta:resourcekey="ddlSearchBusinessTypeResource1">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblProduct" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblProductResource1">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchPolicyProduct" runat="server" AutoPostBack="true"
                                                    OnSelectedIndexChanged="ddlSearchPolicyProduct_SelectedIndexChanged"
                                                    CssClass="form form-control" meta:resourcekey="ddlSearchPolicyProductResource1">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchInsuranceClass" runat="server" CssClass="form form-control" Enabled="false"
                                                    OnSelectedIndexChanged="ddlSearchInsuranceClass_SelectedIndexChanged" AutoPostBack="True"
                                                    meta:resourcekey="ddlSearchInsuranceClassResource1">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyTypeResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchPolicyType" runat="server" CssClass="form form-control"
                                                    meta:resourcekey="ddlSearchPolicyTypeResource1">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblFromQuotationDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblFromQuotationDateResource1">From Quotation Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpFromDate" runat="server" CssClass="form form-control"></uc1:Date>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblToQuotationDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblToQuotationDateResource1">To Quotation Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpToDate" runat="server" CssClass="form form-control"></uc1:Date>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblQuotationNo" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblQuotationNoResource1">Quotation No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggSearchPolicyNo" runat="server" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE,POLICY_NO"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" AutoPostBack="true" meta:resourcekey="sggSearchPolicyNoResource1"
                                                    OnChange="" OrderBy="" SQLQuery="" OnTextChange="sggSearchPolicyNo_TextChange">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsured1" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuredResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggSearchInsured" runat="server" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggSearchInsuredResource1"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAgent" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentResource1">Agent</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggSearchAgent" runat="server" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggSearchAgentResource1"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblProspectCustomer" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblProspectCustomer">Prospect Customer</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtProspectCustomer" runat="server" CssClass="form form-control" MaxLength="2048"
                                                    TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4" id="TDAccountManagerSearch" runat="server">
                                        <asp:Label ID="lblAccountManagerSearch" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountManagerResource1">Account Manager</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="TDAccountManagerSearch2" runat="server">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggAccountManagersearch" runat="server" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" DataValueField="AC.OWNER_NAME" DataTextField="AC.OWNER_NAME"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblRiskLocation" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblRiskLocationResource1">Risk Location</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="SggTxtRiskLocation" runat="server" Source="StoredProcedure"
                                                    DataTextField="NAME" DataValueField="ID" CssClass="ajax-form form-control">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="TDchkIsFronting" runat="server">
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:CheckBox ID="chkIsFronting" CssClass="lst-check checkbox-inline" Checked="false" runat="server" Text="Fronting" resourcekey="chkIsFrontingResource1" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <div class="box-footer">
                                <asp:Button ID="btnPolicySearch" OnClick="btnPolicySearch_Click" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                    ValidationGroup="Search" Text="Search" meta:resourcekey="btnPolicySearchResource1"></asp:Button>
                            </div>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upPoliciesList" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblQuotationsList" runat="server" meta:resourcekey="lblQuotationsListResource1">Quotations List</asp:Label>
                                    </span>
                                </h3>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgBtnPolicyDelete" OnClick="ImgBtnPolicyDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgBtnPolicyAdd" OnClick="ImgBtnPolicyAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnPolicyPrint" OnClick="ImgbtnPolicyPrint_Click" AccessKey="n" ToolTip="Print" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa fa-print"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgBtnExportQuot" OnClick="ImgBtnExportQuot_Click" AccessKey="p" ToolTip="Export to excel" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicies,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicies,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>
                                <!-- /.box-tools -->
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdPolicies">
                                                <div id="gridPolicies" class="grid-container3">
                                                    <Eska:GridView ID="gvPoliciesList" runat="server" CssClass="new-grid" RowHoverTitle="click quotation to edit"
                                                        RowHoverCssClass="HoverRow" OnSelectedIndexChanging="gvPoliciesList_SelectedIndexChanging"
                                                        AutoGenerateColumns="False" DataKeyNames="ID" ShowCheckBox="True" GridContainer="tdPolicies"
                                                        AllowPaging="True" OnPageIndexChanging="gvPoliciesList_PageIndexChanging" meta:resourcekey="gvPoliciesListResource1">
                                                        <Columns>
                                                            <asp:BoundField>
                                                                <HeaderStyle Width="2%" />
                                                                <ItemStyle Width="2%" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Quotation No." meta:resourcekey="BoundSEGMENT_CODEResource">
                                                                <ItemStyle Width="15%"></ItemStyle>
                                                                <HeaderStyle Width="15%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="VERSION_NO" HeaderText="Version" meta:resourcekey="BoundVERSION_NOResource">
                                                                <ItemStyle Width="7%"></ItemStyle>
                                                                <HeaderStyle Width="7%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="QUOTATION_DATE"
                                                                HeaderText="Quotation Date" meta:resourcekey="BoundQUOTATION_DATEResource">
                                                                <ItemStyle Width="9%"></ItemStyle>
                                                                <HeaderStyle Width="9%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="INSURED" HeaderText="Insured" meta:resourcekey="BoundINSUREDResource">
                                                                <ItemStyle Width="23%"></ItemStyle>
                                                                <HeaderStyle Width="23%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CLASS" HeaderText="Class" meta:resourcekey="BoundCLASSResource">
                                                                <ItemStyle Width="13%"></ItemStyle>
                                                                <HeaderStyle Width="13%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="POLICY_TYPE" HeaderText="Policy Type" meta:resourcekey="BoundPOLICY_TYPEResource">
                                                                <ItemStyle Width="13%"></ItemStyle>
                                                                <HeaderStyle Width="13%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="BoundCurrencyResource">
                                                                <ItemStyle Width="5%"></ItemStyle>
                                                                <HeaderStyle Width="5%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SUMINSURED" HeaderText="Sum Insured" meta:resourcekey="BoundSUMINSUREDResource">
                                                                <ItemStyle Width="13%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="13%"></HeaderStyle>
                                                            </asp:BoundField>

                                                        </Columns>
                                                        <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                        <PagerSettings FirstPageImageUrl="~/App_Themes/Images/First.gif" LastPageImageUrl="~/App_Themes/Images/last.gif"
                                                            Mode="NextPreviousFirstLast" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                            PreviousPageImageUrl="~/App_Themes/Images/prev.gif" />
                                                    </Eska:GridView>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnExportQuot" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upTransaction" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box-body">
                            <div class="form-group col-md-4">
                                <asp:Label ID="lblTransactions" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblTransactionsResource1">Transactions</asp:Label>
                                <ul class="input-group col-sm-7 col-xs-12">
                                    <li>
                                        <Eska:DropDownList ID="ddlQuotationTransaction" runat="server" CssClass="form form-control"
                                            AutoPostBack="True" OnSelectedIndexChanged="Transaction_SelectedIndexChanged"
                                            meta:resourcekey="ddlQuotationTransactionResource1">
                                            <asp:ListItem meta:resourcekey="ListItemResource1">----Select Transactions----</asp:ListItem>
                                            <asp:ListItem Value="Reinsurance" meta:resourcekey="ListItemReinsurance">Goto Reinsurance</asp:ListItem>
                                            <asp:ListItem Value="CopyQuotation" meta:resourcekey="ListItemResource2">Copy Quotation</asp:ListItem>
                                            <asp:ListItem Value="NewVersion" meta:resourcekey="ListItemResource3">New Version</asp:ListItem>
                                            <asp:ListItem Value="ConvertToPolicy" meta:resourcekey="ListItemResource4">Convert To Policy</asp:ListItem>
                                            <asp:ListItem Value="ViewPolicy" meta:resourcekey="ListItemResource5">View Policy</asp:ListItem>
                                            <asp:ListItem Value="SubjectSurvey" meta:resourcekey="ListItemResource6">Interest Survey</asp:ListItem>
                                            <asp:ListItem Value="Questionnaire" meta:resourcekey="ListItemResource7">Questionnaire</asp:ListItem>
                                            <asp:ListItem Value="VehicleOption" meta:resourcekey="ListItemResource8">Vehicle Option</asp:ListItem>
                                            <asp:ListItem Value="NTU" meta:resourcekey="NTUResource12">Flag As: Not Taken Up</asp:ListItem>
                                            <asp:ListItem Value="Automatic" meta:resourcekey="ListItemAutoReins">Do Automatic Reinsurance</asp:ListItem>
                                            <asp:ListItem Value="DeleteReinsurance" meta:resourceKey="ListItemDeleteReins">Delete Reinsurance</asp:ListItem>
                                            <asp:ListItem Value="FlagAsPrinted" meta:resourcekey="FlagAsPrintedResource">Flag As: Printed</asp:ListItem>
                                            <asp:ListItem Value="FlagAsNotPrinted" meta:resourcekey="FlagAsNotPrintedResource">Flag As: Not Printed</asp:ListItem>
                                            <asp:ListItem Value="FlagAsSigned" meta:resourcekey="FlagAsSignedResource">Flag As: Signed</asp:ListItem>
                                            <asp:ListItem Value="FlagAsNotSigned" meta:resourcekey="FlagAsNotSignedResource">Flag As: Not Signed</asp:ListItem>
                                            <asp:ListItem Value="CreateRelatedPolicy" Enabled="false" meta:resourcekey="CreateRelatedPolicyResource">Create Related Quotation</asp:ListItem>
                                            <asp:ListItem Value="Finalized" Enabled="false" meta:resourcekey="FlagAsFinalizedResource">.</asp:ListItem>
                                            <asp:ListItem Value="RequireReview" meta:resourcekey="FlagAsRequireReviewResource">.</asp:ListItem>
                                        </Eska:DropDownList>
                                    </li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
                <uc6:AutomaticReinsurance ID="ucAutomaticReinsruanceOptions" runat="server" Visible="false" />
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upPoliciesEntry" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblQuotationsEntry" runat="server" meta:resourcekey="lblQuotationsEntryResource1">Quotations Entry</asp:Label>
                                    </span>
                                </h3>
                                <div class="box-tools pull-right">
                                </div>
                                <!-- /.box-tools -->
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCompany_QuotationsEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCompany_QuotationsEntryResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCompanyName" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True" meta:resourcekey="txtCompanyNameResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch_QuotationsEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBranch_QuotationsEntryResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlBranch" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlBranch_OnSelectedIndexChanged"
                                                    CssClass="form-req form-control" meta:resourcekey="ddlBranchResource1">
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender ID="vceBranch" runat="server" TargetControlID="rfvBranch"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvBranch" CssClass="error-control" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Branch is required" ControlToValidate="ddlBranch" meta:resourcekey="rfvBranchResource1">*</asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType_QuotationsEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBusinessType_QuotationsEntryResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlBusinessType" runat="server" CssClass="form-req form-control"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlBusinessType_SelectedIndexChanged"
                                                    meta:resourcekey="ddlBusinessTypeResource1">
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender CalloutPosition="Left" ID="vceBusinessType" runat="server"
                                                    TargetControlID="rfvBusinessType" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator
                                                    ID="rfvBusinessType" runat="server" CssClass="error-control" ValidationGroup="save" ErrorMessage="Business Type is required"
                                                    ControlToValidate="ddlBusinessType" meta:resourcekey="rfvBusinessTypeResource1">*</asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyProduct_QuotationsEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyProduct_QuotationsEntryResource1">Policy Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggPolicyProduct" runat="server" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" DataValueField="ID" AutoPostBack="True" DataTextField="NAME"
                                                    DataTable="" FilterBy="" OnTextChange="sggPolicyProduct_TextChange" FilterMode="AnyWhere"
                                                    meta:resourcekey="sggPolicyProductResource1" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass_QuotationsEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuranceClass_QuotationsEntryResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlInsuranceClass" runat="server" CssClass="form-req form-control"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlInsuranceClass_SelectedIndexChanged"
                                                    meta:resourcekey="ddlInsuranceClassResource1">
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender ID="vceInsuranceClass" runat="server" TargetControlID="rfvInsuranceClass"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator CssClass="error-control"
                                                    ID="rfvInsuranceClass" runat="server" ValidationGroup="save" ErrorMessage="Insurance Class is required"
                                                    ControlToValidate="ddlInsuranceClass" meta:resourcekey="rfvInsuranceClassResource1">*</asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType_QuotationsEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyType_QuotationsEntryResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlPolicyType" AutoPostBack="true" runat="server" CssClass="form-req form-control"
                                                    meta:resourcekey="ddlPolicyTypeResource1" OnSelectedIndexChanged="ddlPolicyType_SelectedIndexChanged">
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender CalloutPosition="Left" ID="vcePolicyType" runat="server"
                                                    TargetControlID="rfvPolicyType" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator
                                                    ID="rfvPolicyType" runat="server" ValidationGroup="save" ErrorMessage="Policy Type is required" CssClass="error-control"
                                                    ControlToValidate="ddlPolicyType" meta:resourcekey="rfvPolicyTypeResource1">*</asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblQuotationNo_QuotationsEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblQuotationNo_QuotationsEntryResource1">Quotation No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicySegment" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True" meta:resourcekey="txtPolicySegmentResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTenderNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblTenderNoResource1">Tender No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggTenderNo" runat="server" CssClass="ajax-form form-control"
                                                    DataTextField="SEGMENT_CODE,NAME" DataValueField="ID" Source="StoredProcedure"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggTenderNoResource1"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblUWYear" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblUWYearResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtUWYear" TabIndex="-1" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                    meta:resourcekey="txtUWYearResource1"></asp:TextBox>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblQuotationDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblQuotationDateResource1">Quotation Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpQuotationDate" TabIndex="0" runat="server" AcceptTime="true" CssClass="form-req form-control time-date"
                                                    TimeValidationGroup="save" TimeEmptyErrorMessage="Issue Time is required"
                                                    TimeIsRequired="true"></uc1:Date>
                                                <AJAX:ValidatorCalloutExtender ID="vceQuotationDate" runat="server" TargetControlID="rfvQuotationDate"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator
                                                    ID="rfvQuotationDate" runat="server" CssClass="error-control" ValidationGroup="save" ErrorMessage="Quotation Date is required"
                                                    ControlToValidate="dpQuotationDate" meta:resourcekey="rfvQuotationDateResource1">*</asp:RequiredFieldValidator>

                                                <asp:CustomValidator ID="cvQuotationDate" Enabled="false" runat="server" ErrorMessage="Quotation date cannot be greater than today"
                                                    ControlToValidate="dpQuotationDate" ValidationGroup="save" ClientValidationFunction="QuotationDateAndToday"
                                                    meta:resourcekey="cvQuotationDateResource1" CssClass="error-control">* </asp:CustomValidator>

                                                <AJAX:ValidatorCalloutExtender ID="vceQuotationDateToday" runat="server" TargetControlID="cvQuotationDate"
                                                    Enabled="false">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblQuotationValidity" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblQuotationValidityResource1">Quotation Validity</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField runat="server" FieldType="Integer" ID="txtQuotationValidity" CssClass="form-req form-control"
                                                    MaxLength="3" meta:resourcekey="txtQuotationValidityResource1"
                                                    onchange="CalculateExpiryDateValidity()">
                                                </Eska:IntegerField>
                                                <AJAX:ValidatorCalloutExtender ID="vceQuotationValidity" runat="server" TargetControlID="rfvQuotationValidity"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator CssClass="error-control"
                                                    ID="rfvQuotationValidity" runat="server" ValidationGroup="save" ErrorMessage="Quotation Validity is required"
                                                    ControlToValidate="txtQuotationValidity" meta:resourcekey="rfvQuotationValidityResource1">*</asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblQuotationExpiry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblQuotationExpiryResource1">Quotation Expiry</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpQuotationExpiry" runat="server" CssClass="form-des form-control" ReadOnly="true"
                                                    TabIndex="-1" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblIssueDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblIssueDateResource1">Issue Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpIssueDate" TabIndex="0" runat="server" AcceptTime="true" CssClass="form-req form-control time-date"
                                                    TimeValidationGroup="save" TimeEmptyErrorMessage="Issue Time is required"
                                                    TimeIsRequired="true" AutoPostBack="true"></uc1:Date>
                                                <AJAX:ValidatorCalloutExtender ID="vceIssueDate" runat="server" TargetControlID="rfvIssueDate"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vceIssueAndExpiry" runat="server" TargetControlID="cvIssueAndExpiry"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvIssueDate" CssClass="error-control" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Issue Date is required" ControlToValidate="dpIssueDate" meta:resourcekey="rfvIssueDateResource1">*</asp:RequiredFieldValidator>
                                                <asp:CustomValidator ID="cvIssueAndExpiry" CssClass="error-control" runat="server" ErrorMessage="Issue Date can't Greater Than Expiry Date"
                                                    ControlToValidate="dpIssueDate" ValidationGroup="save" ClientValidationFunction="IssueAndExpiry"
                                                    meta:resourcekey="cvIssueAndExpiryResource1">*</asp:CustomValidator>
                                                <asp:CustomValidator ID="cvIssuePrevDays" CssClass="error-control" runat="server" ErrorMessage="Previous days exceeded"
                                                    ControlToValidate="dpIssueDate" ValidationGroup="save" ClientValidationFunction="CheckIssueDatePrevDays"
                                                    Enabled="true" meta:resourcekey="cvIssuePrevDays">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceIssuePrevDays" runat="server" TargetControlID="cvIssuePrevDays"
                                                    Enabled="true">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:HiddenField ID="hfNoOfPrevDays" runat="server" Value="0" />
                                                <asp:HiddenField ID="hfDateValue" runat="server" />
                                                <asp:HiddenField ID="hfAllowCopyIssueDateToEffectiveDate" runat="server" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEffectiveDate_QuotationsEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblEffectiveDate_QuotationsEntryResource1">Effective Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpEffectiveDate" TabIndex="0" runat="server" AcceptTime="true" CssClass="form-req form-control time-date"
                                                    Width="185px" TimeValidationGroup="save" TimeEmptyErrorMessage="Effective Time is required"
                                                    TimeIsRequired="true"></uc1:Date>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffectiveDate" runat="server" TargetControlID="rfvEffectiveDate"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffetiveAndExpiry" runat="server" TargetControlID="cvEffetiveAndExpiry"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvEffectiveDate" runat="server" CssClass="error-control" ValidationGroup="save"
                                                    ErrorMessage="Effective Date is required" ControlToValidate="dpEffectiveDate"
                                                    meta:resourcekey="rfvEffectiveDateResource1">*</asp:RequiredFieldValidator>
                                                <asp:CustomValidator CssClass="error-control"
                                                    ID="cvEffetiveAndExpiry" runat="server" ValidationGroup="save" ErrorMessage="Effective Date Greater Than Expiry Date"
                                                    ControlToValidate="dpEffectiveDate" ClientValidationFunction="EffectiveAndExpiry"
                                                    meta:resourcekey="cvEffetiveAndExpiryResource1">*</asp:CustomValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExpiryDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblExpiryDateResource1">Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpExpiryDate" TabIndex="0" runat="server" AcceptTime="true" CssClass="form-req form-control time-date"
                                                    TimeValidationGroup="save" TimeEmptyErrorMessage="Expiry Time is required"
                                                    TimeIsRequired="true"></uc1:Date>
                                                <AJAX:ValidatorCalloutExtender CalloutPosition="Left" ID="vceExpiryDate" runat="server"
                                                    TargetControlID="rfvExpiryDate" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>

                                                <asp:RequiredFieldValidator ID="rfvExpiryDate" CssClass="error-control" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Expiry Date is required" ControlToValidate="dpExpiryDate" meta:resourcekey="rfvExpiryDateResource1">*</asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" runat="server">
                                    <div class="form-group col-md-4" runat="server" id="TREngineering">
                                        <asp:Label runat="server" ID="lblTestingPeriodExpiryDate" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTestingPeriodExpiryDateResource">Testing Period Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpTestingPeriodExpiryDate" runat="server" TabIndex="0" AcceptTime="true"
                                                    CssClass="form form-control time-date" TimeValidationGroup="save"></uc1:Date>
                                                <asp:CustomValidator ID="cstvTestingPeriodExpiryDate" runat="server" ValidationGroup="save" CssClass="error-control"
                                                    ControlToValidate="dpTestingPeriodExpiryDate" ClientValidationFunction="CustomValidateTestingDateToExpiryDate"
                                                    ErrorMessage="Testing period Expiry Date must be larger than Expiry Date Of This Document"
                                                    Display="None" meta:resourcekey="dpTestingPeriodExpiryDateResource"></asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceTestingPeriodExpiryDate" runat="server" CalloutPosition="Right"
                                                    TargetControlID="cstvTestingPeriodExpiryDate" Enabled="true">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="MaintenanceExpiryDate">
                                        <asp:Label ID="lblMaintenanceExpiryDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblMaintenanceExpiryDateResource">Maintenance Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpMaintenanceExpiryDate" runat="server" TabIndex="0" AcceptTime="true"
                                                    CssClass="form form-control time-date " TimeValidationGroup="save"></uc1:Date>

                                                <asp:CustomValidator CssClass="error-content" ID="cstvMaintenanceExpiryDate" runat="server" ValidationGroup="save"
                                                    ControlToValidate="dpMaintenanceExpiryDate" ClientValidationFunction="CustomValidateMaintenanceDateToExpiryDate"
                                                    ErrorMessage="Maintenance Expiry Date must be larger than Expiry Date Of This Document"
                                                    Display="None" meta:resourcekey="dpMaintenanceExpiryDateResource" Enabled="false"></asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceMaintenanceExpiryDate" runat="server" CalloutPosition="Right"
                                                    TargetControlID="cstvMaintenanceExpiryDate" Enabled="false">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" id="trPeriodNotes" runat="server">
                                    <div class="form-group col-md-8" id="Td7" runat="server">
                                        <asp:Label ID="lblPeriodNotes" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblPeriodNotesResource">Period Notes</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <Eska:MultiLineTextBox ID="txtPeriodNotes" runat="server" CssClass="form form-control"
                                                    Rows="1" MaxLength="2048"></Eska:MultiLineTextBox>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranchCurrency" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBranchCurrencyResource1">Branch Ex-Rate </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <uc2:Currency ID="curBranchExRate" runat="server" CssClass="form-req form-control"
                                                    ExrateErrorMessage="Exchange Rate is rquired" ValidationGroup="save" CalloutPosition="Left"
                                                    CurrencyRequired="true"></uc2:Currency>
                                                <asp:HiddenField runat="server" ID="hfExrateBranch" Value="0" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPaymentCycle" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPaymentCycleResource1">Payment Cycle</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlPaymentMethod" runat="server" CssClass="form-req form-control"
                                                    AddEmptyItem="False" meta:resourcekey="ddlPaymentMethodResource1">
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender ID="vcePaymentMethod" runat="server" TargetControlID="rfvPaymentMethod"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator CssClass="error-control"
                                                    ID="rfvPaymentMethod" runat="server" ValidationGroup="save" ErrorMessage="Payment Cycle is required"
                                                    ControlToValidate="ddlPaymentMethod" meta:resourcekey="rfvPaymentMethodResource1">*</asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExRate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblExRateResource1">Ex - Rate</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <uc2:Currency ID="cExrate" runat="server" CssClass="form-req form-control" CurrencyErrorMessage="Select Exchange Rate"
                                                    CurrencyRequired="true" ValidationGroup="save" OnCurrency_SelectedIndexChanged="cExrate_CurrencyChanged"></uc2:Currency>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblQuotationType_QuotationsEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblQuotationType_QuotationsEntryResource1">Quotation Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlQuotationType" runat="server" CssClass="form-req form-control"
                                                    AddEmptyItem="False" OnSelectedIndexChanged="ddlQuotationType_SelectedIndexChanged"
                                                    AutoPostBack="True" meta:resourcekey="ddlQuotationTypeResource1">
                                                    <%--<asp:ListItem Value="1" meta:resourcekey="ListItemResource9">Prospect Customer</asp:ListItem>
                                                    <asp:ListItem Value="2" meta:resourcekey="ListItemResource10">Customer</asp:ListItem>
                                                    <asp:ListItem Value="3" meta:resourcekey="ListItemResource11">Lead Customer</asp:ListItem>--%>
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender ID="vceQuotationType" runat="server" TargetControlID="rfvQuotationType"
                                                    CalloutPosition="Left" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>

                                                <asp:RequiredFieldValidator CssClass="error-control"
                                                    ID="rfvQuotationType" runat="server" ValidationGroup="save" ErrorMessage="Quotation Type is required"
                                                    ControlToValidate="ddlQuotationType" meta:resourcekey="rfvQuotationTypeResource1">*</asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblInsured" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblInsuredResource2">Insured</asp:Label>
                                        <asp:Label ID="LblLead" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblLeadResource2">Lead</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12" id="tdCustomer" runat="server">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggInsured" runat="server" CssClass="ajax-form-req form-control"
                                                    AutoPostBack="True" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                    OnTextChange="sggInsured_TextChange" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                    meta:resourcekey="sggInsuredResource1" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <asp:HiddenField runat="server" ID="hfOldInsuredID" />
                                                <AJAX:ValidatorCalloutExtender ID="vceInsured" runat="server" TargetControlID="rfvInsured"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:Label ID="lblOnHold" runat="server" CssClass="form-req" Visible="False" meta:resourcekey="lblOnHoldResource1">On Hold</asp:Label>
                                                <asp:Label ID="lblBlackListed" runat="server" CssClass="form-req" Visible="False"
                                                    meta:resourcekey="lblBlackListedResource1">Black Listed</asp:Label>

                                                <asp:RequiredFieldValidator ID="rfvInsuredName" CssClass="error-control" runat="server" ControlToValidate="txtInsuredName"
                                                    ErrorMessage="Insured Name is required" ValidationGroup="save" meta:resourcekey="rfvInsuredNameResource1">*</asp:RequiredFieldValidator>
                                                <asp:RequiredFieldValidator ID="rfvInsured" CssClass="error-control" runat="server" ErrorMessage="Insured is required"
                                                    ControlToValidate="sggInsured" ValidationGroup="save" meta:resourcekey="rfvInsuredResource1">*</asp:RequiredFieldValidator>
                                                <asp:RequiredFieldValidator ID="rfvLead" CssClass="error-control" runat="server" ErrorMessage="Lead is required"
                                                    ControlToValidate="sggLead" ValidationGroup="save" meta:resourcekey="rfvLeadResource1">*</asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                        <ul class="input-group col-sm-10 col-xs-12" id="tdProspectCustomer" runat="server">
                                            <li>
                                                <asp:TextBox ID="txtInsuredName" runat="server" CssClass="form-req form-control"
                                                    meta:resourcekey="txtInsuredNameResource1"></asp:TextBox>
                                                <AJAX:ValidatorCalloutExtender ID="vceInsuredName" runat="server" TargetControlID="rfvInsuredName"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>

                                            </li>
                                        </ul>
                                        <ul class="input-group col-sm-10 col-xs-12" id="tdLead" runat="server">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggLead" runat="server" CssClass="ajax-form-req form-control"
                                                    Source="StoredProcedure" DataValueField="ID" DataTextField="ACCOUNT_NO, NAME,NAME2" AutoPostBack="true"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" SpName="GET_CRM_ACCOUNT" OnTextChange="sggLead_TextChange"
                                                    meta:resourcekey="sggLeadResource1" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <asp:HiddenField runat="server" ID="hfOldLeadID" />
                                                <AJAX:ValidatorCalloutExtender ID="vceLead" runat="server" TargetControlID="rfvLead"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Button ID="btnBindWithAgent" runat="server" CssClass="btn btn-primary btn-xs" CausesValidation="False"
                                            Text="Bind with Agent" OnClick="btnBindWithAgent_Click" meta:resourcekey="btnBindWithAgentResource1"></asp:Button>
                                        <asp:Button ID="btnNewProfile" runat="server" CssClass="btn btn-primary btn-xs" CausesValidation="False"
                                            Text="New Insured" OnClick="btnNewProfile_Click" meta:resourcekey="btnNewProfileResource1"></asp:Button>
                                        <asp:Button ID="btnNewLead" runat="server" CssClass="btn btn-primary btn-xs" CausesValidation="False"
                                            Text="New Lead" OnClick="btnNewLead_Click" meta:resourcekey="btnNewLeadResource1"></asp:Button>

                                    </div>


                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAgentType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentTypeResource1">Agent Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlAgentType" runat="server" AddEmptyItem="False" AutoPostBack="True"
                                                    CssClass="form-req form-control" OnSelectedIndexChanged="ddlAgentType_SelectedIndexChanged"
                                                    meta:resourcekey="ddlAgentTypeResource1">
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender ID="vceAgentType" runat="server" TargetControlID="rfvAgentType"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>

                                                <asp:RequiredFieldValidator ID="rfvAgentType" runat="server" ControlToValidate="ddlAgentType" CssClass="error-control"
                                                    ErrorMessage="Agent Type is required" ValidationGroup="save" meta:resourcekey="rfvAgentTypeResource1">*</asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblInsuredNationality" meta:resourcekey="lblInsuredNationalityResource1">
                                                    Insured Nationality
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtInsuredNationality" CssClass="form-des form-control"
                                                    ReadOnly="true" TabIndex="-1">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblCompanyType" meta:resourcekey="lblCustomerTypeResource">Customer Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtCustomerType" CssClass="form-des form-control"
                                                    ReadOnly="true" TabIndex="-1">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdoursharePercent">
                                        <asp:Label ID="lblOurShare_PoliciesEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblOurShare_PoliciesEntryResource">Our Share %</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtOurShare" runat="server" CssClass="form form-control"
                                                    FieldType="Percent" meta:resourcekey="txtOurShareResource1">
                                                </Eska:IntegerField>
                                                <asp:CompareValidator runat="server" ID="CvOurShare" CssClass="error-control" ValidationGroup="save" ControlToValidate="txtOurShare"
                                                    Display="Dynamic" ErrorMessage="Our share % should not be more than 100 %" Operator="LessThanEqual"
                                                    Type="Double" ValueToCompare="100">*
                                                </asp:CompareValidator>
                                                <asp:RequiredFieldValidator ID="rfvOurShare" runat="server" CssClass="error-control" ErrorMessage="Our Share is required"
                                                    ControlToValidate="txtOurShare" ValidationGroup="save" meta:resourcekey="rfvOurShareResource1">
                                                                            *
                                                </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceOurShare" runat="server" CalloutPosition="Left"
                                                    TargetControlID="rfvOurShare" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vceourSharePercent" runat="server" CalloutPosition="Left"
                                                    TargetControlID="CvOurShare" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" id="trInward" runat="server">
                                    <div class="form-group col-md-4" id="Td1" runat="server">
                                        <asp:Label ID="lblInsuranceCompany_PoliciesEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuranceCompany_PoliciesEntryResource1">
                                            Leading Company
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" runat="server" id="tdInsuranceCompany">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggInsuranceCompany" runat="server" CssClass="ajax-form-req form-control"
                                                    Source="StoredProcedure" OnTextChange="sggInsuranceCompany_TextChange" DataValueField="ID"
                                                    DataTextField="SEGMENT_CODE,NAME,name2" AutoPostBack="True" DataTable="" FilterBy=""
                                                    FilterMode="AnyWhere" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <AJAX:ValidatorCalloutExtender ID="vceInsuranceCompany" runat="server" TargetControlID="rfvInsuranceCompany"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvInsuranceCompany" runat="server" Display="Dynamic" CssClass="error-control"
                                                    ErrorMessage="Leader Company is required" ControlToValidate="sggInsuranceCompany"
                                                    ValidationGroup="save" meta:resourcekey="rfvInsuranceCompanyResource1">
                                                                            *
                                                </asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="td_lblCompanyShare">
                                        <asp:Label runat="server" ID="lblCompanyShare" Text="Leader Share %" class="control-label col-sm-5 col-xs-12" meta:resourcekey="ResourcelblCompanyShare">Leading Share %</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="td_txtCompanyShare" runat="server">
                                            <li>
                                                <Eska:IntegerField ID="txt_CompanyShare" FieldType="Percent" ToolTip="Leading Company Share %"
                                                    meta:resourcekey="ResourcetxtCompanyShare" runat="server" AutoPostBack="true"
                                                    OnTextChanged="txt_CompanyShare_TextChanged" CssClass="form form-control">
                                                </Eska:IntegerField>
                                                <AJAX:ValidatorCalloutExtender ID="vcecompanyshare" runat="server" TargetControlID="cvcompanysharepercent"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:CompareValidator runat="server" ID="cvcompanysharepercent" ValidationGroup="save" CssClass="error-control"
                                                    ControlToValidate="txt_CompanyShare" Display="Dynamic" ErrorMessage="Leader share % should not be more than 100 %"
                                                    Operator="LessThanEqual" Type="Double" ValueToCompare="100">
                                                                      *
                                                </asp:CompareValidator>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdinwardpolicy">
                                        <asp:Label ID="lblInwardPolicyNo_PoliciesEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInwardPolicyNo_PoliciesEntryResource1">Inward Policy No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="Td2" runat="server">
                                            <li>
                                                <asp:TextBox ID="txtInwardPolicyNo" runat="server" CssClass="form form-control"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvInwardPolicyNo" runat="server" ControlToValidate="txtInwardPolicyNo"
                                                    ErrorMessage="Inward Policy Is Required" SetFocusOnError="true" ValidationGroup="save" CssClass="error-control"
                                                    Enabled="false" meta:resourcekey="rfvInwardPolicyNo">*
                                                </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceInwardPolicyNo" runat="server" Enabled="false"
                                                    CalloutPosition="Left" TargetControlID="rfvInwardPolicyNo">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" id="trAddress" runat="server">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblNationalID" class="control-label col-sm-5 col-xs-12" runat="server">National ID</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="intCustomerNationalID" runat="server" CssClass="form-req form-control"
                                                    meta:resourcekey="txtCustomerNationalIDResource1"></Eska:IntegerField>
                                                <asp:TextBox ID="txtCustomerNationalID" runat="server" CssClass="form-req form-control"
                                                    meta:resourcekey="txtCustomerNationalIDResource1">
                                                </asp:TextBox>
                                                <asp:RegularExpressionValidator ID="reNationaID" runat="server" CssClass="error-control" ControlToValidate="intCustomerNationalID"
                                                    ValidationGroup="save"></asp:RegularExpressionValidator>
                                                <asp:RequiredFieldValidator ID="rfvCustomerNationalID" runat="server" CssClass="error-control" ErrorMessage="National ID is required"
                                                    ControlToValidate="txtCustomerNationalID" ValidationGroup="save" SetFocusOnError="True"
                                                    meta:resourcekey="rfvCustomerNationalIDResource1">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceCustomerNationalID" runat="server" TargetControlID="rfvCustomerNationalID"
                                                    CalloutPosition="right" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RangeValidator ID="rvCustomerNationalID" runat="server" CssClass="error-control" meta:resourceKey="rvCustomerNationalIDResource1"
                                                    ControlToValidate="intCustomerNationalID" Type="Double" ValidationGroup="save">*</asp:RangeValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceCustomerNationalIDRange" CalloutPosition="right"
                                                    runat="server" TargetControlID="rvCustomerNationalID" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vceNationaIDstratwith" CalloutPosition="right"
                                                    runat="server" TargetControlID="reNationaID" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblAddress" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblAddressResource1">Address</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <Eska:MultiLineTextBox ID="txtInsuredAddess" runat="server" CssClass="form-req form-control"
                                                    Height="48px" MaxLength="200"></Eska:MultiLineTextBox>
                                                <asp:RequiredFieldValidator ID="rfvAddress" CssClass="error-control" runat="server" ErrorMessage="Address is required"
                                                    ControlToValidate="txtInsuredAddess" ValidationGroup="save">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceAddress" runat="server" TargetControlID="rfvAddress"
                                                    CalloutPosition="Left" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" id="trBeneficiary" runat="server">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblBeneficiary" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblBeneficiaryResource1">Beneficiary</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggBeneficiary" runat="server" CssClass="ajax-form form-control"
                                                    AutoPostBack="True" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,name2"
                                                    OnTextChange="sggBeneficiary_TextChange" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                    meta:resourcekey="sggBeneficiaryResource1" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <asp:HiddenField runat="server" ID="hfOldBeneficiaryID" />
                                                <AJAX:ValidatorCalloutExtender ID="vceBeneficiary" runat="server" TargetControlID="rfvBeneficiary"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator CssClass="error-control" ID="rfvBeneficiary" runat="server" ControlToValidate="sggBeneficiary"
                                                    ErrorMessage="Beneficiary is required" ValidationGroup="save" meta:resourcekey="rfvBeneficiaryResource1">*</asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">

                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:Button ID="btnNewBeneficiary" runat="server" CssClass="btn btn-primary btn-xs" CausesValidation="False"
                                                    Text="New Beneficiary" OnClick="btnNewBeneficiary_Click" meta:resourcekey="btnNewBeneficiaryResource1"></asp:Button>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" id="trAgent1" runat="server">
                                    <div class="form-group col-md-4" id="Td3" runat="server">
                                        <asp:Label ID="lblQouAgent" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblQouAgentResource1">Agent</asp:Label>
                                        <asp:Label ID="lblQouBroker" class="control-label col-sm-5 col-xs-12" runat="server" Visible="false" meta:resourcekey="lblQouBrokerResource1">Broker</asp:Label>
                                        <asp:Label ID="lblQouSalesPerson" class="control-label col-sm-5 col-xs-12" runat="server" Visible="false" meta:resourcekey="lblQouSalesPersonResource1">Sales Person</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="Td4" runat="server">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggAgent" runat="server" CssClass="ajax-form form-control"
                                                    AutoPostBack="True" Enabled="true" Source="StoredProcedure" DataValueField="ID"
                                                    DataTextField="SEGMENT_CODE, NAME,name2" OnTextChange="sggAgent_TextChange" DataTable=""
                                                    FilterBy="" FilterMode="AnyWhere" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vcesggAgent" Enabled="true" TargetControlID="rfvsggAgen">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:HiddenField runat="server" ID="hfOldAgentID" />

                                                <asp:RequiredFieldValidator Enabled="true" CssClass="error-control" ID="rfvsggAgen" runat="server" ControlToValidate="sggAgent"
                                                    ErrorMessage="Agent Name is Required" ValidationGroup="save" meta:resourcekey="rfvsggAgentresource1">*</asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="Td5" runat="server">
                                        <asp:Label ID="lblAgentCommission" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentCommissionResource">Agent Comm %</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="Td6" runat="server">
                                            <li>
                                                <Eska:IntegerField ID="txtAgentCommission" CssClass="form-req form-control" runat="server"
                                                    FieldType="Percent"></Eska:IntegerField>

                                                <asp:RequiredFieldValidator CssClass="error-control" runat="server" ID="rfvEntryAgentCommission" ControlToValidate="txtAgentCommission"
                                                    Enabled="true" ValidationGroup="save" meta:resourcekey="rfvAgentCommissionResource1"
                                                    Display="None" ErrorMessage="Agent Commission is Required">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" CalloutPosition="Left" ID="vceAgentCommission"
                                                    TargetControlID="rfvEntryAgentCommission" Enabled="true">
                                                </AJAX:ValidatorCalloutExtender>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAccountedFor" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAccountedForResource1">Accounted For</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlAccountedFor" runat="server" CssClass="form-req form-control"
                                                    AddEmptyItem="False" AutoPostBack="True" OnSelectedIndexChanged="ddlAccountedFor_SelectedIndexChanged"
                                                    meta:resourcekey="ddlAccountedForResource1">
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender ID="vceAccountedFor" runat="server" TargetControlID="rfvAccountedFor"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator CssClass="error-control"
                                                    ID="rfvAccountedFor" runat="server" ErrorMessage="Accounted For is required"
                                                    ControlToValidate="ddlAccountedFor" ValidationGroup="save" meta:resourcekey="rfvAccountedForResource1">*</asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblAccountedCustomer" meta:ResourceKey="lblAccountedCustomerResource1">Accounted Customer</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggAccountedCustomer" runat="server" CssClass="ajax-form-req form-control"
                                                    Source="StoredProcedure" DataValueField="ID" AutoPostBack="True" DataTextField="SEGMENT_CODE, NAME"
                                                    DataTable="" FilterBy="" OnTextChange="sggAccountedCustomer_TextChange" FilterMode="AnyWhere"
                                                    meta:resourcekey="sggPolicyProductResource1" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <asp:RequiredFieldValidator runat="server" CssClass="error-control" ID="rfvAccoutnedCustomer" ControlToValidate="sggAccountedCustomer"
                                                    ErrorMessage="Accounted Customer is required" ValidationGroup="save">*
                                                </asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblAccountedAccount" class="control-label col-sm-5 col-xs-12" meta:ResourceKey="lblAccountedAccountResource">Accounted Account</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggAccountedAccount" runat="server" CssClass="ajax-form-req form-control"
                                                    Source="StoredProcedure" Enabled="false">
                                                </Eska:SuggestTextBox>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceAccountedAccount" TargetControlID="rfvAccountedAccount">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator CssClass="error-control" runat="server" ID="rfvAccountedAccount" ControlToValidate="sggAccountedAccount"
                                                    ErrorMessage="Accounted Account is required" ValidationGroup="save" meta:resourceKey="rfvAccountedAccountResource1">*
                                                </asp:RequiredFieldValidator>
                                                </td>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCalculationBase" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCalculationBaseResource1">Calculation Base</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlCalculationBase" runat="server" CssClass="form-req form-control"
                                                    AddEmptyItem="False" meta:resourcekey="ddlCalculationBaseResource1">
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender ID="vceCalculationBase" runat="server" TargetControlID="rfvCalculationBase"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator CssClass="error-control"
                                                    ID="rfvCalculationBase" runat="server" ErrorMessage="Calculation Base is required"
                                                    ControlToValidate="ddlCalculationBase" ValidationGroup="save" meta:resourcekey="rfvCalculationBaseResource1">*</asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdchkOpenCover" runat="server">
                                        <asp:CheckBox ID="chkOpenCover" runat="server" Text="Open Cover" ForeColor="Black" CssClass=" col-sm-5 lst-check checkbox-inline"
                                            meta:resourcekey="chkOpenCoverResource1" AutoPostBack="True" OnCheckedChanged="chkOpenCover_CheckedChanged"></asp:CheckBox>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList runat="server" ID="ddlOpenCover" CssClass="form form-control"
                                                    AddEmptyItem="true" AutoPostBack="true" OnSelectedIndexChanged="ddlOpenCover_SelectedIndexChanged"
                                                    meta:resourcekey="ddlOpenCoverResource1" Enabled="False">
                                                </Eska:DropDownList>
                                                <asp:RequiredFieldValidator runat="server" CssClass="error-control" ID="rfvopencover" ControlToValidate="ddlOpenCover"
                                                    meta:resourcekey="rfvOpenCoverResource1" Enabled="true" ValidationGroup="save"
                                                    ErrorMessage="Open cover is required">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender CalloutPosition="Left" ID="vceOpenCovers" runat="server"
                                                    TargetControlID="rfvopencover" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>

                                    <div class="form-group col-md-4" runat="server" id="tdDepositPercentLbl">
                                        <asp:Label ID="lblDepositPercent" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblDepositPercentResource1">Deposit %</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" runat="server" id="tdDepositPercentText">
                                            <li>
                                                <Eska:IntegerField ID="intDepositPercent" runat="server" CssClass="form form-control"
                                                    AutoFormat="True" FieldType="Percent"></Eska:IntegerField>
                                                <asp:RequiredFieldValidator runat="server" CssClass="error-control" ID="rfvDepositPercent" ErrorMessage="Deposit % is required"
                                                    ControlToValidate="intDepositPercent" Enabled="false" ValidationGroup="save"
                                                    SetFocusOnError="true" meta:resourceKey="rfvDepositPercentResource1">* </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceDepositPercent" runat="server" Enabled="false"
                                                    CalloutPosition="Left" TargetControlID="rfvDepositPercent">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:CompareValidator ID="cvDepositPercent" CssClass="error-control" runat="server" ControlToValidate="intDepositPercent"
                                                    ValueToCompare="100" Type="Double" Operator="LessThanEqual" ValidationGroup="save"
                                                    ErrorMessage="Deposit % can't exceed 100%" meta:resourceKey="cvDepositPercentResource1">*
                                                </asp:CompareValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceDepositPercentRange" runat="server" CalloutPosition="Left"
                                                    TargetControlID="cvDepositPercent">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblQuotationNote" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblQuotationNoteResource1">Quotation Note</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <Eska:MultiLineTextBox ID="txtPolicyNote" runat="server" CssClass="form form-control"
                                                    meta:resourcekey="txtPolicyNoteResource1" MaxLength="2048"></Eska:MultiLineTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdMinPremium">
                                        <asp:Label ID="lblMinPremium" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblMinPremiumResource">Min. Premium</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtMinPremium" runat="server" CssClass="form form-control"
                                                    AcceptDecimalPoint="True" AcceptNegative="True" AutoFormat="True" IntegerMaxLength="15"
                                                    DecimalMaxLength="3" FieldType="None" meta:resourcekey="txtMotorSumInsuredResource1"></Eska:IntegerField>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvMinPremium" CssClass="error-control" ErrorMessage="Min. Premium is requierd"
                                                    ControlToValidate="txtMinPremium" ValidationGroup="save" SetFocusOnError="true"
                                                    meta:resourceKey="rfvMinPremiumResource1">*
                                                </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceMinPremium" runat="server" CalloutPosition="Left"
                                                    TargetControlID="rfvMinPremium">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblAttachments" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblAttachmentsResource1">Attachments</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <div class="form-group col-md-10">
                                                    <asp:FileUpload ID="fuAttachment" runat="server" CssClass="form form-control" onkeypress="return false;" onchange="return CheckExtension(this);"
                                                        onkeydown="return false;" meta:resourcekey="fuAttachmentResource1"></asp:FileUpload>
                                                </div>
                                                <div class="form-group col-md-2">
                                                    <asp:Button ID="btnAttachmentMore" OnClick="btnAttachmentMore_Click"
                                                        runat="server" CssClass="btn btn-primary btn-xs ctl-button" Text="Attach" CausesValidation="False" meta:resourcekey="btnAttachmentMoreResource1"></asp:Button>
                                                </div>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdAggregateLiabilityLimitText" visible="false">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblAggregateLiabilityLimit" meta:resourceKey="lblAggregateLiabilityLimitReasource1">  </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" runat="server" id="tdAggregateLiabilityLimitValue" visible="false">
                                            <li>

                                                <Eska:IntegerField ID="txtAggregateLiabilityLimit" FieldType="Currency" runat="server"
                                                    CssClass="form form-control" MaxLength="18">
                                                </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label runat="server" ID="lblSpecialRemarks" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblSpecialRemarksResource1">Special Remarks</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <Eska:MultiLineTextBox ID="txtSpecialRemarks" Rows="2" runat="server" CssClass="form form-control"
                                                    MaxLength="2048"></Eska:MultiLineTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4" id="tdAccountManagerLabel" runat="server">
                                        <asp:Label ID="lblAccountManager" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAccountManagerResource1">Account Manager</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="tdAccountManagerLabelsgg" runat="server">
                                            <li>
                                                <asp:TextBox ID="txtAccountManager" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblInsured_Business" meta:resourceKey="lblInsured_Business">Insured Business</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox MaxLength="100" runat="server" CssClass="form form-control" ID="txtInsuredBusiness"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessChannel" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessChannelResource1">Business Channel</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggBusinessChannel" runat="server" CssClass="ajax-form form-control"
                                                    DataValueField="ID" Source="StoredProcedure" DataTable="" FilterBy=""
                                                    FilterMode="AnyWhere" meta:resourcekey="sggBusinessChannelResource1">
                                                </Eska:SuggestTextBox>
                                                <asp:RequiredFieldValidator runat="server" CssClass="error-control" ID="rfvBusinessChannel" ErrorMessage="Business channel is required"
                                                    ControlToValidate="sggBusinessChannel" ValidationGroup="save" Enabled="false"
                                                    SetFocusOnError="true" meta:resourceKey="rfvBusinessChannelResource1">*
                                                </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceBusinessChannel" runat="server" Enabled="false"
                                                    CalloutPosition="Left" TargetControlID="rfvBusinessChannel">
                                                </AJAX:ValidatorCalloutExtender>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSumInsuredLC" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSumInsuredLCResource1">Sum Insured LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSumInsuredLC" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True" meta:resourcekey="txtSumInsuredLCResource1"></asp:TextBox>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblGrossPremiumLC" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblGrossPremiumLCResource1">Gross Premium LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtGrossPremiumLC" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True" meta:resourcekey="txtGrossPremiumLCResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTotalFeesLC" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTotalFeesLCResource1">Total Fees LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtTotalFeesLC" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True" meta:resourcekey="txtTotalFeesLCResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCommissionLC" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCommissionLCResource1">Commission LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCommissionLC" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True" meta:resourcekey="txtCommissionLCResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblNetPremiumLC" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblNetPremiumLCResource1">Net Premium LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtNetPremiumLC" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True" meta:resourcekey="txtNetPremiumLCResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblPolicyNo" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyNoResource1">Policy No.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtPolicyNo" CssClass="form-des form-control" ReadOnly="true"
                                                    meta:resourcekey="txtPolicyNoResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblVersionNo" meta:resourcekey="lblVersionNoresource">Version no.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" CssClass="form-des form-control" ID="txtVersionNo" ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblCreatedby" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblCreatedbyResource">Created by</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtcreatedby" TabIndex="-1" ReadOnly="true"
                                                    CssClass="form-des form-control">
                                                </asp:TextBox>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblCreateddate" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblCreateddateResource">Creation Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" CssClass="form-des form-control" ID="txtCreateddate"
                                                    ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblModifiedby" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblModifiedbyResource">Modified by</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtmodifiedby" TabIndex="-1" ReadOnly="true"
                                                    CssClass="form-des form-control">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblModificationDate" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblModificationDateResource">Modification Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" CssClass="form-des form-control" ID="txtModificationDate"
                                                    ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdRelatedpolicyNo" runat="server">
                                        <asp:Label runat="server" Visible="false" class="control-label col-sm-5 col-xs-12" ID="lblRelatedpolicyNo" meta:resourcekey="lblRelatedpolicyNoResource1">Related Quotation
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:LinkButton runat="server" Font-Bold="true" Style="cursor: hand" ID="lnkbtnRelatedPolicy"
                                                    OnClick="lnkbtnRelatedPolicy_Click">
                                                </asp:LinkButton>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblCalculateExpiry" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblcalculateResource0">Number Of Days.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtCalculateExpiry" runat="server" CssClass="form form-control">
                                                </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdlbMarketingCost" runat="server">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblMarketingCost" meta:resourceKey="lblMarketingCostReasource1"> Marketing Cost </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="tdtxtMarketingCost" runat="server">
                                            <li>
                                                <Eska:IntegerField ID="txtMarketingCost" FieldType="Currency" runat="server"
                                                    CssClass="form form-control" MaxLength="18">
                                                </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdlbMarketingCostLC" runat="server">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblMarketingCostLC" meta:resourceKey="lblMarketingCostLCReasource1"> Marketing Cost LC </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="tdtxtMarketingCostLC" runat="server">
                                            <li>
                                                <Eska:IntegerField ID="txtMarketingCostLC" FieldType="Currency" runat="server"
                                                    CssClass="form-des form-control" ReadOnly="true" MaxLength="18">
                                                </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblOfficeName" meta:resourcekey="lblOfficeNameResource1"> Office Name </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList runat="server" ID="ddlOfficeName" ReadOnly="true" TabIndex="-1"
                                                    CssClass="form-req form-control" AddEmptyItem="true">
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceOfficeName" TargetControlID="rfvOfficeName"
                                                    CalloutPosition="Left">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvOfficeName" CssClass="error-control" ControlToValidate="ddlOfficeName"
                                                    ErrorMessage="Office Name is required" ValidationGroup="save" SetFocusOnError="true"
                                                    meta:Resourcekey="rfvOfficeNameResource1">*
                                                </asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPropertyLocation" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPropertyLocationResource1">Location</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlPropertyLocation" runat="server" CssClass="form form-control"
                                                    AddEmptyItem="true">
                                                </Eska:DropDownList>
                                                <asp:RequiredFieldValidator runat="server" CssClass="error-control" ID="rfvPropertyLocation" ErrorMessage="Property Location is required"
                                                    ControlToValidate="ddlPropertyLocation" ValidationGroup="save" Enabled="false"
                                                    SetFocusOnError="true" meta:resourceKey="rfvPropertyLocationResource1">*
                                                </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcePropertyLocation" runat="server" Enabled="false"
                                                    CalloutPosition="Left" TargetControlID="rfvPropertyLocation">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblAppSource" meta:resourcekey="lblAppSourceResource1">Source
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtAppSource" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="true"> </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div id="trProspectLeadLocation" runat="server">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblProspectLeadLocation" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblProspectLeadLocationResource1">Prospect/Lead Location
                                            </asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <Eska:DropDownList ID="ddlProspectLeadLocation" runat="server" CssClass="form form-control"
                                                        AddEmptyItem="true">
                                                    </Eska:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4" id="tdPolicyDays" runat="server" visible="false">
                                            <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblPolicyDays" meta:resourcekey="lblPolicyDaysResource1">Policy Days
                                            </asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <Eska:DropDownList ID="ddlPolicyDays" runat="server" CssClass="form-control form"
                                                        AddEmptyItem="True" AutoPostBack="True">
                                                    </Eska:DropDownList>
                                                    <asp:RequiredFieldValidator runat="server" ID="rfvPolicyDays" ErrorMessage="Policy Days is required"
                                                        ControlToValidate="ddlPolicyDays" ValidationGroup="save" Enabled="false"
                                                        SetFocusOnError="true" meta:resourceKey="rfvPolicyDaysResource1" CssClass="error-control" Display="Dynamic">*
                                                    </asp:RequiredFieldValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vcePolicyDays" runat="server" Enabled="false"
                                                        CalloutPosition="Right" TargetControlID="rfvPolicyDays">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div id="tdPromotionCode" runat="server">
                                        <div class="form-group col-md-4">
                                            <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblPromotionCode" meta:resourcekey="lblPromotionCodeResource1">Promotion Code
                                            </asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtPromotionCode" runat="server" CssClass="form-control"> </asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>

                                </div>

                                <!-- Fields for Trade -->
                                <div class="row form-row">
                                 
                                      <asp:Panel runat="server" ID="pnlTrade">
                                     <div class="form-group col-md-4" runat="server" id="Div1">
                                        <asp:Label ID="lblMAX_BYR_SALES" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblMax_BYR_SALESResource1">Max Buyers Sales</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtMAX_BYR_SALES" runat="server" CssClass="form-control form-req"
                                                    AutoFormat="True" FieldType="NegativeCurrency" meta:resourcekey="txtMotorSumInsuredResource1"></Eska:IntegerField>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvMAX_BYR_SALES" ErrorMessage="Max Buyers Sales is requierd"
                                                    ControlToValidate="txtMAX_BYR_SALES" ValidationGroup="save" SetFocusOnError="true"
                                                    meta:resourceKey="rfvMinPremiumResource1" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcMAX_BYR_SALES" runat="server" CalloutPosition="Right"
                                                    TargetControlID="rfvMAX_BYR_SALES">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>


                                     <div class="form-group col-md-4" runat="server" id="Div2">
                                        <asp:Label ID="lblMAX_BYR_FCL" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblMAX_BYR_FCLResource1">Max Buyer Facility</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtMAX_BYR_FCL" runat="server" CssClass="form-control form-req"
                                                    AutoFormat="True" FieldType="NegativeCurrency" meta:resourcekey="txtMotorSumInsuredResource1"></Eska:IntegerField>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvMAX_BYR_FCL" ErrorMessage="Max Buyer Facility is requierd"
                                                    ControlToValidate="txtMAX_BYR_FCL" ValidationGroup="save" SetFocusOnError="true"
                                                    meta:resourceKey="rfvMinPremiumResource1" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcMAX_BYR_FCL" runat="server" CalloutPosition="Right"
                                                    TargetControlID="rfvMAX_BYR_FCL">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>

                                     <div class="form-group col-md-4" runat="server" id="Div3">
                                        <asp:Label ID="lblMAX_TOT_FCL" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblMAX_TOT_FCLResource1">Total Facilities</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtMAX_TOT_FCL" runat="server" CssClass="form-control form-req"
                                                    AutoFormat="True" FieldType="NegativeCurrency" meta:resourcekey="txtMotorSumInsuredResource1"></Eska:IntegerField>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvMAX_TOT_FCL" ErrorMessage="Total Facilities is requierd"
                                                    ControlToValidate="txtMAX_TOT_FCL" ValidationGroup="save" SetFocusOnError="true"
                                                    meta:resourceKey="rfvMinPremiumResource1" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcMAX_TOT_FCL" runat="server" CalloutPosition="Left"
                                                    TargetControlID="rfvMAX_TOT_FCL">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>

                                     <div class="form-group col-md-4" runat="server" id="Div4">
                                        <asp:Label ID="lblCLM_STOP_LOSS" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCLM_STOP_LOSSResource1">Claim Stop Loss</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlCLM_STOP_LOSS" runat="server" CssClass="form-control form-req"
                                                     AddEmptyItem="true">
                                                </Eska:DropDownList>

                                                 <asp:RequiredFieldValidator runat="server" ID="rfvCLM_STOP_LOSS" ErrorMessage="Claim Stop Loss is requierd"
                                                    ControlToValidate="ddlCLM_STOP_LOSS" ValidationGroup="save" SetFocusOnError="true"
                                                    meta:resourceKey="rfvMinPremiumResource1" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcCLM_STOP_LOSS" runat="server" CalloutPosition="Right"
                                                    TargetControlID="rfvCLM_STOP_LOSS">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>


                                     <div class="form-group col-md-4" runat="server" id="Div5">
                                        <asp:Label ID="lblCLM_STOP_LOSS_VAL" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCLM_STOP_LOSS_VALResource1">Claim Stop Loss value</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtCLM_STOP_LOSS_VAL" runat="server" CssClass="form-control form-req"
                                                    AutoFormat="True" FieldType="NegativeCurrency" meta:resourcekey="txtMotorSumInsuredResource1"></Eska:IntegerField>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvCLM_STOP_LOSS_VAL" ErrorMessage="Claim Stop Loss value is requierd"
                                                    ControlToValidate="txtCLM_STOP_LOSS_VAL" ValidationGroup="save" SetFocusOnError="true"
                                                    meta:resourceKey="rfvMinPremiumResource1" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcCLM_STOP_LOSS_VAL" runat="server" CalloutPosition="Right"
                                                    TargetControlID="rfvCLM_STOP_LOSS_VAL">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>

                                    </asp:Panel>
                               

                                </div>


                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:CheckBox ID="cbFrontingPolicy" CssClass="lst-check checkbox-inline" runat="server" Visible="false" Text="Fronting Policy"
                                                    meta:resourcekey="cbFrontingPolicyResource1" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <uc3:Flex ID="ucFlex" runat="server" />
                                <div class="row form-row">
                                    <div class="form-group col-md-12">
                                        <asp:Label ID="lblNTU" runat="server" CssClass="Flag" meta:resourcekey="lblNTUResource1">NOT TAKEN UP</asp:Label>
                                        <asp:Label ID="lblPrinted" runat="server" CssClass="Flag" meta:resourcekey="lblPrintedResource1">PRINTED</asp:Label>
                                        <asp:Label ID="lblConverted" runat="server" CssClass="Flag" meta:resourcekey="lblConvertedResource1">CONVERTED</asp:Label>
                                        <asp:Label ID="lblCalculate" runat="server" CssClass="Flag" meta:resourcekey="lblCalculateddResource1">CALCULATED</asp:Label>
                                        <asp:Label ID="lblNewVersion" Width="150px" runat="server" CssClass="Flag" meta:resourcekey="lblNewVersionResource1">HAS A NEWER VERSION</asp:Label>
                                        <asp:Label ID="lblReinsured" runat="server" CssClass="Flag" meta:resourcekey="lblReinsuredResource1">REINSURED</asp:Label>
                                        <asp:Label ID="lblFinalized" runat="server" CssClass="Flag" meta:resourcekey="lblFinalizedResource1" Visible="false">FINALIZED</asp:Label>
                                        <asp:Label ID="lblRequireReview" runat="server" CssClass="Flag" meta:resourcekey="lblRequireReviewResource1" Visible="false">REQUIRE REVIEW</asp:Label>
                                        <asp:Label ID="lblSurveyResult" runat="server" CssClass="Flag" Visible="false"></asp:Label>
                                    </div>
                                </div>
                                <Eska:BallonToolTip ID="BallonExt" runat="server" ShowToolTip="false" TargetControlID="btnPolicySave"
                                    ToolTipText="To save your changes  please click save " />
                            </div>
                            <div class="box-footer">

                                <asp:Button ID="btnPolicyUpdate" OnClick="btnPolicyUpdate_Click" runat="server" ValidationGroup="save"
                                    CssClass="btn btn-primary btn-xs pull-right" Text="Update" meta:resourcekey="btnPolicyUpdateResource1"></asp:Button>
                                <asp:Button ID="btnPolicySave" OnClick="btnPolicySave_Click" runat="server" ValidationGroup="save"
                                    CssClass="btn btn-primary btn-xs pull-right" Text="Save" meta:resourcekey="btnPolicySaveResource1"></asp:Button>
                                <asp:Button ID="btnViewProposalReport" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="View Proposal Form"
                                    OnClick="btnViewProposalReport_Click" meta:resourcekey="btnViewProposalReportResource1"></asp:Button>
                            </div>
                        </div>
                    </div>
                </div>


                <asp:Button ID="btnshowModal" runat="server" Style="display: none" />
                <AJAX:ModalPopupExtender ID="mpeCustomerAgentBind" runat="server" TargetControlID="btnshowModal"
                    PopupControlID="pnlCustomerAgentBind" DropShadow="True" BackgroundCssClass="ModalPopupBackground"
                    CancelControlID="btnCancelBind" DynamicServicePath="" Enabled="True">
                </AJAX:ModalPopupExtender>
                <asp:Panel ID="pnlCustomerAgentBind" runat="server" Style="display: none" Width="420px"
                    meta:resourcekey="pnlCustomerAgentBindResource1">
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblInsuredAndAgentBind" runat="server" meta:resourcekey="lblInsuredAndAgentBindResource1">Insured And Agent Bind</asp:Label>
                                                        </span>
                                                    </h3>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="row form-row">
                                                        <div class="form-group col-md-12">
                                                            <asp:Label ID="lblInsuredAccountNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuredAccountNoResource1">Insured</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <asp:TextBox ID="txtBindCustomerName" runat="server" CssClass="form-des form-control"
                                                                        MaxLength="80" ReadOnly="True" meta:resourcekey="txtBindCustomerNameResource1"></asp:TextBox>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-12">
                                                            <asp:Label ID="lblInsuredProffesion" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuredProffesionResource1">Insured Proffesion</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <Eska:SuggestTextBox ID="sggBindProffesion" runat="server" CssClass="ajax-form form-control"
                                                                        DataTextField="NAME" DataValueField="ID" Source="StoredProcedure" DataTable=""
                                                                        FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggBindProffesionResource1"
                                                                        OnChange="" OrderBy="" SQLQuery="" />
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-12">
                                                            <asp:Label ID="lblInsuredAddress" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuredAddressResource1">Insured Address</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <Eska:MultiLineTextBox ID="txtBindAddress" runat="server" CssClass="form form-control"
                                                                        MaxLength="1024" meta:resourcekey="txtBindAddressResource1"></Eska:MultiLineTextBox>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-12">
                                                            <asp:Label ID="lblBindAgentType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBindAgentTypeResource1">Agent Type</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <Eska:DropDownList ID="ddlBindAgentType" runat="server" CssClass="form form-control"
                                                                        AddEmptyItem="True" AutoPostBack="True" OnSelectedIndexChanged="ddlBindAgentType_SelectedIndexChanged"
                                                                        meta:resourcekey="ddlBindAgentTypeResource1">
                                                                    </Eska:DropDownList>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-12">
                                                            <asp:Label ID="lblBindAgent" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBindAgentResource1">Agent</asp:Label>
                                                            <asp:Label ID="lblBindBroker" class="control-label col-sm-5 col-xs-12" runat="server" Visible="false" meta:resourcekey="lblBindBrokerResource1">Broker</asp:Label>
                                                            <asp:Label ID="lblBindSalesPerson" class="control-label col-sm-5 col-xs-12" runat="server" Visible="false" meta:resourcekey="lblBindSalesPersonResource1">Sales Person</asp:Label>

                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <Eska:SuggestTextBox ID="sggBindAgent" runat="server" CssClass="ajax-form form-control"
                                                                        OnTextChange="sggBindAgent_TextChange" AutoPostBack="true" DataTextField="NAME,SEGMENT_CODE,NAME2"
                                                                        DataValueField="ID" Source="StoredProcedure" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                                        meta:resourcekey="sggBindAgentResource1" OnChange="" OrderBy="" SQLQuery="" />
                                                                </li>
                                                            </ul>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="box-footer">
                                                    <asp:Button ID="btnBind" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Save" ValidationGroup="BindEntry"
                                                        OnClick="btnBind_Click" meta:resourcekey="btnBindResource1" />
                                                    <asp:Button ID="btnCancelBind" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Cancel"
                                                        CausesValidation="False" meta:resourcekey="btnCancelBindResource1" />
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                </asp:Panel>
                <uc7:NewInsured ID="ucNewInsured" runat="server" />
                <uc8:NewBeneficiary ID="ucNewBeneficiary" runat="server" />
                <uc9:NewLead ID="ucNewLead" runat="server" />
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="btnViewProposalReport" />
                <asp:PostBackTrigger ControlID="btnAttachmentMore" />
                <asp:PostBackTrigger ControlID="btnPolicySave" />
                <asp:PostBackTrigger ControlID="btnPolicyUpdate" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upPlcShares" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel runat="server" ID="pnlPLCShares" Style="display: none">
                    <AJAX:TabContainer runat="server" ID="tcPLCshares" ActiveTabIndex="3">
                        <AJAX:TabPanel ID="tpPolicyInuredEntry" runat="server" HeaderText="Insureds" TabIndex="0"
                            meta:resourcekey="tpPolicyInuredEntryResource">
                            <ContentTemplate>
                                <asp:UpdatePanel runat="server" ID="upPlcInsured" RenderMode="Inline" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblQuotationInsuredList" runat="server" meta:resourcekey="lblQuotationInsuredListResource1">Quotation Insured List</asp:Label></span>
                                                        </h3>
                                                        <div class="box-tools pull-right">
                                                            <asp:LinkButton ID="ImgBtnInsuredsDelete" OnClick="ImgBtnInsuredsDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="ImgBtnInsuredsAdd" OnClick="ImgBtnInsuredsAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="ImgbtnInsuredsPrint" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="ImgBtnExportInsured" OnClick="ImgBtnExportInsured_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                                            <button type="button" class="btn btn-box-tool"><i class="fa fa-plus-square-o" onclick="IncreaseDecrease(gridPolicyInsureds,30);"></i></button>
                                                            <button type="button" class="btn btn-box-tool"><i class="fa fa-minus-square-o" onclick="IncreaseDecrease(gridPolicyInsureds,-30);"></i></button>
                                                            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>


                                                        </div>
                                                        <!-- /.box-tools -->
                                                    </div>
                                                    <!-- /.box-header -->
                                                    <div class="box-body">
                                                        <div class="dataTables_wrapper">
                                                            <div class="row">
                                                                <div class="col-sm-12 table-responsive">
                                                                    <div id="tdPolicyInsureds">
                                                                        <div id="gridPolicyInsureds" class="grid-container3">
                                                                            <Eska:GridView ID="gvPolicyInsureds" runat="server" CssClass="new-grid" RowHoverTitle="click insured to edit"
                                                                                RowHoverCssClass="HoverRow" OnSelectedIndexChanging="gvPolicyInsureds_SelectedIndexChanging"
                                                                                AutoGenerateColumns="False" DataKeyNames="ID,FCS_CST_ID" ShowCheckBox="True"
                                                                                GridContainer="tdPolicyInsureds" AllowPaging="True" OnPageIndexChanging="gvPolicyInsureds_PageIndexChanging"
                                                                                meta:resourcekey="gvPolicyInsuredsResource1">
                                                                                <Columns>
                                                                                    <asp:BoundField>
                                                                                        <HeaderStyle Width="2%" />
                                                                                        <ItemStyle Width="2%" />
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="Insured" meta:resourcekey="BoundCustomerNameResource">
                                                                                        <ItemTemplate>
                                                                                            <%# Eval("Customer" + this.GetName)%>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle Width="36%"></ItemStyle>
                                                                                        <HeaderStyle Width="36%"></HeaderStyle>
                                                                                    </asp:TemplateField>
                                                                                    <asp:BoundField DataField="SHARE_PER" HeaderText="Share %" meta:resourcekey="BoundSHARE_PERResource">
                                                                                        <ItemStyle Width="16%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="16%"></HeaderStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="NOTES" HeaderText="Note" meta:resourcekey="BoundNOTESResource">
                                                                                        <ItemStyle Width="46%"></ItemStyle>
                                                                                        <HeaderStyle Width="46%"></HeaderStyle>
                                                                                    </asp:BoundField>
                                                                                </Columns>
                                                                                <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                            </Eska:GridView>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <asp:Panel ID="pnlPolicyInsuredsEntry" runat="server" meta:resourcekey="pnlPolicyInsuredsEntryResource1">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="box box-blue box-solid">
                                                        <div class="box-header with-border">
                                                            <h3 class="box-title">
                                                                <span>
                                                                    <asp:Label ID="lblQuotationInsuredEntry" runat="server" meta:resourcekey="lblQuotationInsuredEntryResource1">Quotation Insured  Entry</asp:Label></span>
                                                            </h3>
                                                            <div class="box-tools pull-right">
                                                            </div>
                                                            <!-- /.box-tools -->
                                                        </div>
                                                        <!-- /.box-header -->
                                                        <div class="box-body">
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="Insured_QuotationInsuredEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="Insured_QuotationInsuredEntryResource1">Insured</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:SuggestTextBox ID="sggEntryInsured" runat="server" CssClass="ajax-form-req form-control"
                                                                                AutoPostBack="True" DataTextField="SEGMENT_CODE, NAME,name2" DataValueField="ID"
                                                                                Source="StoredProcedure" OnTextChange="sggEntryInsured_TextChange" DataTable=""
                                                                                FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggEntryInsuredResource1"
                                                                                OnChange="" OrderBy="" SQLQuery="">
                                                                            </Eska:SuggestTextBox>
                                                                            <AJAX:ValidatorCalloutExtender ID="vceEntryInsured" runat="server" TargetControlID="rfvEntryInsured"
                                                                                Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                            <asp:RequiredFieldValidator
                                                                                ID="rfvEntryInsured" runat="server" CssClass="error-control" ValidationGroup="insured" ControlToValidate="sggEntryInsured"
                                                                                ErrorMessage="Insured is required" meta:resourcekey="rfvEntryInsuredResource1">*</asp:RequiredFieldValidator>

                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblShare" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblShareResource1">Share %</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:IntegerField ID="txtInsuredPercentage" runat="server" CssClass="form-req form-control"
                                                                                AcceptDecimalPoint="True" FieldType="None" meta:resourcekey="txtInsuredPercentageResource1"></Eska:IntegerField>
                                                                            <AJAX:ValidatorCalloutExtender ID="vceInsuredPercentage" runat="server" TargetControlID="rfvInsuredPercentage"
                                                                                Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                            <asp:RequiredFieldValidator CssClass="error-control"
                                                                                ID="rfvInsuredPercentage" runat="server" ValidationGroup="insured" ControlToValidate="txtInsuredPercentage"
                                                                                ErrorMessage="Insured Share is required" meta:resourcekey="rfvInsuredPercentageResource1">*</asp:RequiredFieldValidator>

                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblAccountNo_QuotationInsuredEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountNo_QuotationInsuredEntryResource1">Account No.</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:SuggestTextBox ID="sggChartOfAccount" runat="server" CssClass="ajax-form-req form-control"
                                                                                DataTable="" DataTextField="ID, NAME,name2" DataValueField="ID" FilterBy="" FilterMode="AnyWhere"
                                                                                meta:resourceKey="sggEntryInsuredResource1" OnChange="" OrderBy="" Source="StoredProcedure"
                                                                                SQLQuery="" Visible="false">
                                                                            </Eska:SuggestTextBox>
                                                                            <asp:TextBox ID="txtInsuredAccountNo" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                                                meta:resourcekey="txtInsuredAccountNoResource1"></asp:TextBox>
                                                                            <asp:HiddenField ID="hfInsuredAccountNo" runat="server" />
                                                                            <asp:RequiredFieldValidator runat="server" CssClass="error-control" ID="rfvInsuredCOA" ErrorMessage="Account no. is required"
                                                                                ControlToValidate="sggChartOfAccount" meta:resourceKey="rfvInsuredCOAResource1"
                                                                                Enabled="false" ValidationGroup="insured">*
                                                                            </asp:RequiredFieldValidator>
                                                                            <AJAX:ValidatorCalloutExtender runat="server" ID="vceInsuredCOA" CalloutPosition="Left"
                                                                                TargetControlID="rfvInsuredCOA">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-8">
                                                                    <asp:Label ID="lblNote" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblNoteResource1">Note</asp:Label>
                                                                    <ul class="input-group col-sm-10 col-xs-12">
                                                                        <li>
                                                                            <Eska:MultiLineTextBox ID="txtInsuredNote" runat="server" CssClass="form form-control"
                                                                                meta:resourcekey="txtInsuredNoteResource1" MaxLength="500"></Eska:MultiLineTextBox>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="box-footer">
                                                            <asp:Button ID="btnInsuredSave" OnClick="btnInsuredSave_Click" runat="server" ValidationGroup="insured"
                                                                CssClass="btn btn-primary btn-xs pull-right" Text="Next" meta:resourcekey="btnInsuredSaveResource1"></asp:Button>
                                                            <asp:Button ID="btnInsuredUpdate" OnClick="btnInsuredUpdate_Click" runat="server"
                                                                ValidationGroup="insured" CssClass="btn btn-primary btn-xs pull-right" Text="Update" meta:resourcekey="btnInsuredUpdateResource1"></asp:Button>

                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </asp:Panel>

                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:PostBackTrigger ControlID="ImgBtnExportInsured" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </ContentTemplate>
                        </AJAX:TabPanel>
                        <AJAX:TabPanel ID="tpPolicyAgentEntry" Enabled="False" runat="server" HeaderText="Agents"
                            TabIndex="1" meta:resourcekey="tpPolicyAgentEntryResource">
                            <ContentTemplate>
                                <asp:UpdatePanel runat="server" RenderMode="Inline" ID="upPlcAgent" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <div id="DivgvPolicyAgent" style="display: none" runat="server">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="box box-blue box-solid">
                                                        <div class="box-header with-border">
                                                            <h3 class="box-title">
                                                                <span>
                                                                    <asp:Label ID="Label97" runat="server" meta:resourcekey="Label97Resource1">Quotation Agents List</asp:Label></span>
                                                            </h3>
                                                            <div class="box-tools pull-right">
                                                                <asp:LinkButton ID="ImgBtnAgentsDelete" OnClick="ImgBtnAgentsDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                                <asp:LinkButton ID="ImgBtnAgentsAdd" OnClick="ImgBtnAgentsAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                                <asp:LinkButton ID="ImgBtnAgentsPrint" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                                                <asp:LinkButton ID="ImgBtnExportAgent" OnClick="ImgBtnExportAgent_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                                                <button type="button" class="btn btn-box-tool"><i class="fa fa-plus-square-o" onclick="IncreaseDecrease(gridPolicyAgents,30);"></i></button>
                                                                <button type="button" class="btn btn-box-tool"><i class="fa fa-minus-square-o" onclick="IncreaseDecrease(gridPolicyAgents,-30);"></i></button>
                                                                <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>

                                                            </div>
                                                            <!-- /.box-tools -->
                                                        </div>
                                                        <!-- /.box-header -->
                                                        <div class="box-body">
                                                            <div class="dataTables_wrapper">
                                                                <div class="row">
                                                                    <div class="col-sm-12 table-responsive">
                                                                        <div id="tdPolicyAgents">
                                                                            <div id="gridPolicyAgents" class="grid-container3">
                                                                                <Eska:GridView ID="gvPolicyAgents" runat="server" CssClass="new-grid" OnPageIndexChanging="gvPolicyAgents_PageIndexChanging"
                                                                                    AllowPaging="True" GridContainer="tdPolicyAgents" ShowCheckBox="True" DataKeyNames="ID,FCS_CST_ID"
                                                                                    AutoGenerateColumns="False" OnSelectedIndexChanging="gvPolicyAgents_SelectedIndexChanging"
                                                                                    RowHoverCssClass="HoverRow" RowHoverTitle="click agent to edit" meta:resourcekey="gvPolicyAgentsResource1">
                                                                                    <Columns>
                                                                                        <asp:BoundField>
                                                                                            <HeaderStyle Width="2%" />
                                                                                            <ItemStyle Width="2%" />
                                                                                        </asp:BoundField>
                                                                                        <asp:TemplateField HeaderText="Agent" meta:resourcekey="BoundCustomerNameResource1">
                                                                                            <ItemTemplate>
                                                                                                <%# Eval("Customer"+this.GetName) %>
                                                                                            </ItemTemplate>
                                                                                            <ItemStyle Width="36%"></ItemStyle>
                                                                                            <HeaderStyle Width="36%"></HeaderStyle>
                                                                                        </asp:TemplateField>
                                                                                        <asp:BoundField DataField="SHARE_PER" HeaderText="Share %" meta:resourcekey="BoundSHARE_PERResource1">
                                                                                            <ItemStyle Width="16%" HorizontalAlign="Right"></ItemStyle>
                                                                                            <HeaderStyle Width="16%"></HeaderStyle>
                                                                                        </asp:BoundField>
                                                                                        <asp:BoundField DataField="COMM_PER" HeaderText="Agent Comm %" meta:resourcekey="BoundCOMM_PERResource">
                                                                                            <ItemStyle Width="16%" HorizontalAlign="Right"></ItemStyle>
                                                                                            <HeaderStyle Width="16%"></HeaderStyle>
                                                                                        </asp:BoundField>
                                                                                        <asp:BoundField DataField="AmountFormated" HeaderText="Commission Amount" meta:resourcekey="BoundAmountFormatedResource">
                                                                                            <ItemStyle Width="15%" HorizontalAlign="Right"></ItemStyle>
                                                                                            <HeaderStyle Width="15%"></HeaderStyle>
                                                                                        </asp:BoundField>
                                                                                        <asp:BoundField DataField="AmountLCFormated" HeaderText="Commission Amount LC" meta:resourcekey="BoundAmountLCFormatedResource">
                                                                                            <ItemStyle Width="15%" HorizontalAlign="Right"></ItemStyle>
                                                                                            <HeaderStyle Width="15%"></HeaderStyle>
                                                                                        </asp:BoundField>

                                                                                    </Columns>
                                                                                    <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                                </Eska:GridView>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <asp:Panel ID="pnlPolicyAgentsEntry" runat="server" meta:resourcekey="pnlPolicyAgentsEntryResource1">

                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="box box-blue box-solid">
                                                        <div class="box-header with-border">
                                                            <h3 class="box-title">
                                                                <span>
                                                                    <asp:Label ID="lblQuotationAgentsEntry" runat="server" meta:resourcekey="lblQuotationAgentsEntryResource1">Quotation Agents Entry</asp:Label></span>
                                                            </h3>
                                                            <div class="box-tools pull-right">
                                                            </div>
                                                            <!-- /.box-tools -->
                                                        </div>
                                                        <!-- /.box-header -->
                                                        <div class="box-body">
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblAgent_QuotationAgentsEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgent_QuotationAgentsEntryResource1">Agent</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:SuggestTextBox ID="sggEntryAgent" runat="server" CssClass="ajax-form-req form-control"
                                                                                AutoPostBack="True" DataTextField="SEGMENT_CODE, NAME,name2" DataValueField="ID"
                                                                                Source="StoredProcedure" OnTextChange="sggEntryAgent_TextChange" DataTable=""
                                                                                FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggEntryAgentResource1" OnChange=""
                                                                                OrderBy="" SQLQuery="">
                                                                            </Eska:SuggestTextBox>
                                                                            <AJAX:ValidatorCalloutExtender ID="vceEntryAgent" runat="server" TargetControlID="rfvEntryAgent"
                                                                                Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                            <asp:RequiredFieldValidator ID="rfvEntryAgent" CssClass="error-control" runat="server" ValidationGroup="agent"
                                                                                ControlToValidate="sggEntryAgent" ErrorMessage="Agent is required" meta:resourcekey="rfvEntryAgentResource1">*</asp:RequiredFieldValidator>

                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblShare_QuotationAgentsEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblShare_QuotationAgentsEntryResource1">Share %</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:IntegerField ID="txtAgentShare" runat="server" CssClass="form-req form-control"
                                                                                AcceptDecimalPoint="True" AutoFormat="True" DecimalMaxLength="5" IntegerMaxLength="5"
                                                                                FieldType="Percent" meta:resourcekey="txtAgentShareResource1"></Eska:IntegerField>
                                                                            <AJAX:ValidatorCalloutExtender ID="vceAgentShare" runat="server" TargetControlID="rfvAgentShare"
                                                                                Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                            <asp:RequiredFieldValidator
                                                                                ID="rfvAgentShare" runat="server" CssClass="error-control" ValidationGroup="agent" ControlToValidate="txtAgentShare"
                                                                                ErrorMessage="Agent Share is required" meta:resourcekey="rfvAgentShareResource1">*</asp:RequiredFieldValidator>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblAccountNo_QuotationAgentsEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountNo_QuotationAgentsEntryResource1">Account No.</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <asp:TextBox ID="txtAgentAccountNo" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                                                meta:resourcekey="txtAgentAccountNoResource1"></asp:TextBox>
                                                                            <asp:HiddenField ID="hfAgentAccountNo" runat="server" />
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblAgentComm" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAgentCommResource1">Agent Comm. %</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:IntegerField ID="txtAgentCommPercent" runat="server" CssClass="form-req form-control"
                                                                                AutoFormat="True" FieldType="Percent" meta:resourcekey="txtAgentCommPercentResource1"></Eska:IntegerField>
                                                                            <AJAX:ValidatorCalloutExtender ID="vceAgentCommPercent" runat="server" TargetControlID="rfvAgentCommPercent"
                                                                                Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                            <asp:RequiredFieldValidator
                                                                                ID="rfvAgentCommPercent" CssClass="error-control" runat="server" ControlToValidate="txtAgentCommPercent"
                                                                                ErrorMessage="Agent Commission Percent is required" ValidationGroup="agent" meta:resourcekey="rfvAgentCommPercentResource1">*</asp:RequiredFieldValidator>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblCommissionAmount_QuotationAgentsEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCommissionAmount_QuotationAgentsEntryResource1">Commission Amount</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <asp:TextBox ID="txtCommissionAmount" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                                                ReadOnly="True" meta:resourcekey="txtCommissionAmountResource1"></asp:TextBox>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="Label73" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="Label73Resource1">Comm. Amount LC</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <asp:TextBox ID="txtCommissionAmountLC" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                                                ReadOnly="True" meta:resourcekey="txtCommissionAmountLCResource1"></asp:TextBox>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-8">
                                                                    <asp:Label ID="lblNote_QuotationAgentsEntry" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblNote_QuotationAgentsEntryResource1">Note</asp:Label>
                                                                    <ul class="input-group col-sm-10 col-xs-12">
                                                                        <li>
                                                                            <Eska:MultiLineTextBox ID="txtAgentNote" runat="server" CssClass="form form-control"
                                                                                meta:resourcekey="txtAgentNoteResource1" MaxLength="500"></Eska:MultiLineTextBox>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="box-footer">
                                                        <asp:Button ID="btnAgentSave" OnClick="btnAgentSave_Click" runat="server" ValidationGroup="agent"
                                                            CssClass="btn btn-primary btn-xs pull-right" Text="Save" meta:resourcekey="btnAgentSaveResource1"></asp:Button>
                                                        <asp:Button ID="btnAgentUpdate" OnClick="btnAgentUpdate_Click" runat="server" ValidationGroup="agent"
                                                            CssClass="btn btn-primary btn-xs pull-right" Text="Update" meta:resourcekey="btnAgentUpdateResource1"></asp:Button>
                                                    </div>
                                                </div>
                                            </div>

                                        </asp:Panel>
                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:PostBackTrigger ControlID="ImgBtnExportAgent" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </ContentTemplate>
                        </AJAX:TabPanel>
                        <AJAX:TabPanel ID="tpPolicyBeneficiary" runat="server" HeaderText="Beneficiaries"
                            TabIndex="2" meta:Resourcekey="tpPolicyBeneficiaryResource">
                            <ContentTemplate>
                                <asp:UpdatePanel runat="server" RenderMode="Inline" ID="upPlcBeneficiary" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblQuotationBeneficiariesList" runat="server" meta:resourcekey="lblQuotationBeneficiariesListResource1">Quotation Beneficiaries List</asp:Label></span>
                                                        </h3>
                                                        <div class="box-tools pull-right">
                                                            <asp:LinkButton ID="ImgBtnBeneficiariesDelete" OnClick="ImgBtnBeneficiariesDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="ImgBtnBeneficiariesAdd" OnClick="ImgBtnBeneficiariesAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="ImgBtnBeneficiariesPrint" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="ImgBtnBeneficiariesExport" OnClick="ImgBtnBeneficiariesExport_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                                            <button type="button" class="btn btn-box-tool"><i class="fa fa-plus-square-o" onclick="IncreaseDecrease(gridPolicyBeneficiaries,30);"></i></button>
                                                            <button type="button" class="btn btn-box-tool"><i class="fa fa-minus-square-o" onclick="IncreaseDecrease(gridPolicyBeneficiaries,-30);"></i></button>
                                                            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>

                                                        </div>
                                                        <!-- /.box-tools -->
                                                    </div>
                                                    <!-- /.box-header -->
                                                    <div class="box-body">
                                                        <div class="dataTables_wrapper">
                                                            <div class="row">
                                                                <div class="col-sm-12 table-responsive">
                                                                    <div id="tdPolicyBeneficiaries">
                                                                        <div id="gridPolicyBeneficiaries" class="grid-container3">
                                                                            <Eska:GridView ID="gvPolicyBenefficiaies" runat="server" CssClass="new-grid" OnPageIndexChanging="gvPolicyBenefficiaies_PageIndexChanging"
                                                                                AllowPaging="True" GridContainer="tdPolicyBeneficiaries" ShowCheckBox="True"
                                                                                DataKeyNames="ID,FCS_CST_ID" AutoGenerateColumns="False" OnSelectedIndexChanging="gvPolicyBenefficiaies_SelectedIndexChanging"
                                                                                RowHoverCssClass="HoverRow" RowHoverTitle="click beneficiary to edit" meta:resourcekey="gvPolicyBenefficiaiesResource1">
                                                                                <Columns>
                                                                                    <asp:BoundField>
                                                                                        <HeaderStyle Width="2%" />
                                                                                        <ItemStyle Width="2%" />
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="Beneficiary" meta:resourcekey="BoundBenefficiaryResource">
                                                                                        <ItemTemplate>
                                                                                            <%# Eval("Customer" + this.GetName)%>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle Width="36%"></ItemStyle>
                                                                                        <HeaderStyle Width="36%"></HeaderStyle>
                                                                                    </asp:TemplateField>
                                                                                    <asp:BoundField DataField="SHARE_PER" HeaderText="Share %" meta:resourcekey="BoundSharePercentageFormatedResource">
                                                                                        <ItemStyle Width="16%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="16%"></HeaderStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="NOTES" HeaderText="Notes" meta:resourcekey="BoundNOTESResource1">
                                                                                        <ItemStyle Width="46%"></ItemStyle>
                                                                                        <HeaderStyle Width="46%"></HeaderStyle>
                                                                                    </asp:BoundField>
                                                                                </Columns>
                                                                                <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                            </Eska:GridView>

                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <asp:Panel ID="pnlPolicyBeneficiariesEntry" runat="server" meta:resourcekey="pnlPolicyBeneficiariesEntryResource1">

                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="box box-blue box-solid">
                                                        <div class="box-header with-border">
                                                            <h3 class="box-title">
                                                                <span>
                                                                    <asp:Label ID="lblQuotationBeneficiariesEntry" runat="server" meta:resourcekey="lblQuotationBeneficiariesEntryResource1">Quotation Beneficiaries Entry</asp:Label></span>
                                                            </h3>
                                                            <div class="box-tools pull-right">
                                                            </div>
                                                            <!-- /.box-tools -->
                                                        </div>
                                                        <!-- /.box-header -->
                                                        <div class="box-body">
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblBeneficiary_QuotationBeneficiariesEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBeneficiary_QuotationBeneficiariesEntryResource1">Beneficiary</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:SuggestTextBox ID="sggEntryBeneficiary" runat="server" CssClass="ajax-form-req form-control"
                                                                                AutoPostBack="True" DataTextField="SEGMENT_CODE, NAME,name2" DataValueField="ID"
                                                                                Source="StoredProcedure" OnTextChange="sggEntryBeneficiary_TextChange" DataTable=""
                                                                                FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggEntryBeneficiaryResource1"
                                                                                OnChange="" OrderBy="" SQLQuery="">
                                                                            </Eska:SuggestTextBox>
                                                                            <AJAX:ValidatorCalloutExtender ID="vceEntryBeneficiary" runat="server" TargetControlID="rfvEntryBeneficiary"
                                                                                Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                            <asp:RequiredFieldValidator ID="rfvEntryBeneficiary" CssClass="error-control" runat="server" ValidationGroup="beneficiary"
                                                                                ControlToValidate="sggEntryBeneficiary" ErrorMessage="Beneficiary is required"
                                                                                meta:resourcekey="rfvEntryBeneficiaryResource1">*</asp:RequiredFieldValidator></li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblShare_QuotationBeneficiariesEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblShare_QuotationBeneficiariesEntryResource1">Share %</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:IntegerField ID="txtBeneficaryPercentage" runat="server" CssClass="form-req form-control"
                                                                                AcceptDecimalPoint="True" AutoFormat="True" DecimalMaxLength="5"
                                                                                IntegerMaxLength="5" FieldType="Percent" meta:resourcekey="txtBeneficaryPercentageResource1"></Eska:IntegerField>
                                                                            <AJAX:ValidatorCalloutExtender ID="vceBeneficaryPercentage" runat="server" TargetControlID="rfvBeneficaryPercentage"
                                                                                Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                            <asp:RequiredFieldValidator
                                                                                ID="rfvBeneficaryPercentage" CssClass="error-control" runat="server" ValidationGroup="beneficiary" ControlToValidate="txtBeneficaryPercentage"
                                                                                ErrorMessage="Beneficiary Share is required" meta:resourcekey="rfvBeneficaryPercentageResource1">*</asp:RequiredFieldValidator>

                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblAccountNo_QuotationBeneficiariesEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountNo_QuotationBeneficiariesEntryResource1">Account No.</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <asp:TextBox ID="txtBeneficiaryAccountNo" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                                                meta:resourcekey="txtBeneficiaryAccountNoResource1"></asp:TextBox>
                                                                            <asp:HiddenField ID="hfBeneficiaryAccountNo" runat="server" />
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-8">
                                                                    <asp:Label ID="lblNotes_QuotationBeneficiariesEntry" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblNotes_QuotationBeneficiariesEntryResource1">Notes</asp:Label>
                                                                    <ul class="input-group col-sm-10 col-xs-12">
                                                                        <li>
                                                                            <Eska:MultiLineTextBox ID="txtBeneficiaryNote" runat="server" CssClass="form form-control"
                                                                                TextMode="MultiLine" meta:resourcekey="txtBeneficiaryNoteResource1" MaxLength="500"></Eska:MultiLineTextBox>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="box-footer">
                                                            <asp:Button ID="btnBeneficiarySave" OnClick="btnBeneficiarySave_Click" runat="server"
                                                                ValidationGroup="beneficiary" CssClass="btn btn-primary btn-xs pull-right" Text="Save" meta:resourcekey="btnBeneficiarySaveResource1"></asp:Button>
                                                            <asp:Button ID="btnBeneficiaryUpdate" OnClick="btnBeneficiaryUpdate_Click" runat="server"
                                                                ValidationGroup="beneficiary" CssClass="btn btn-primary btn-xs pull-right" Text="Update" meta:resourcekey="btnBeneficiaryUpdateResource1"></asp:Button>

                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                        </asp:Panel>
                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:PostBackTrigger ControlID="ImgBtnBeneficiariesExport" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </ContentTemplate>
                        </AJAX:TabPanel>
                        <AJAX:TabPanel ID="tpPolicyattachment" runat="server" HeaderText="Attachments" TabIndex="3"
                            meta:resourcekey="tpPolicyattachmentResource">
                            <HeaderTemplate>
                                Attachments
                            </HeaderTemplate>
                            <ContentTemplate>
                                <asp:UpdatePanel runat="server" ID="upTransactionsList" RenderMode="Inline" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <asp:Panel ID="pnlTransactionsList" runat="server">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="row form-row">
                                                        <div class="col-md-4">
                                                            <asp:Label ID="lblTransaction" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblTransactionResource">Transaction</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <Eska:DropDownList ID="ddlTransactionsAttachments" runat="server" AddEmptyItem="true"
                                                                        AutoPostBack="True" CssClass="form form-control" OnSelectedIndexChanged="ddlTransactionsAttachments_SelectedIndexChanged">
                                                                        <asp:ListItem Text="" Value=""></asp:ListItem>
                                                                        <asp:ListItem Text="Mark as recieved" meta:resourcekey="MarkasrecievedResource" Value="1"></asp:ListItem>
                                                                    </Eska:DropDownList>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                        </asp:Panel>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                                <asp:UpdatePanel ID="upPolicyAttachment" runat="server" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="Label79" runat="server" meta:resourcekey="Label79Resource">Quotation Attachments List</asp:Label></span>
                                                        </h3>
                                                        <div class="box-tools pull-right">
                                                            <asp:LinkButton ID="ImgBtnAttachmentDelete" OnClick="ImgBtnAttachmentDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="ImgBtnAttachmentAdd" OnClick="ImgBtnAttachmentsAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="ImgBtnAttachmentPrint" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="ImgBtnAttachmentsExport" OnClick="ImgBtnAttachmentsExport_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                                            <button type="button" onclick="IncreaseDecrease(gridPolicyAttachments,30);" class="btn btn-box-tool"><i class="fa fa-plus-square-o"></i></button>
                                                            <button type="button" onclick="IncreaseDecrease(gridPolicyAttachments,-30);" class="btn btn-box-tool"><i class="fa fa-minus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>

                                                        </div>
                                                        <!-- /.box-tools -->
                                                    </div>
                                                    <!-- /.box-header -->
                                                    <div class="box-body">
                                                        <div class="dataTables_wrapper">
                                                            <div class="row">
                                                                <div class="col-sm-12 table-responsive">
                                                                    <div id="tdPolicyAttachments">
                                                                        <div id="gridPolicyAttachments" class="grid-container3">
                                                                            <Eska:GridView ID="gvPolicyAttachments" runat="server" CssClass="new-grid" RowHoverTitle="click attachment to view"
                                                                                RowHoverCssClass="HoverRow" AutoGenerateColumns="False" DataKeyNames="ID,ATTACHED_PATH"
                                                                                ShowCheckBox="True" GridContainer="tdPolicyAttachments" AllowPaging="True" OnPageIndexChanging="gvPolicyAttachments_PageIndexChanging"
                                                                                OnSelectedIndexChanging="gvPolicyAttachments_SelectedIndexChanging" OnRowCommand="gvPolicyAttachments_RowCommand"
                                                                                OnRowDataBound="gvPolicyAttachments_RowDataBound" meta:resourcekey="gvPolicyAttachmentsResource1">
                                                                                <Columns>
                                                                                    <asp:BoundField>
                                                                                        <HeaderStyle Width="2%" />
                                                                                        <ItemStyle Width="2%" />
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="SERIAL" HeaderText="Serial" meta:resourceKey="SERIALAttResource">
                                                                                        <ItemStyle Width="4%"></ItemStyle>
                                                                                        <HeaderStyle Width="4%"></HeaderStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="Attachment" meta:resourceKey="AttachmentResource">
                                                                                        <ItemStyle Width="25%"></ItemStyle>
                                                                                        <HeaderStyle Width="25%"></HeaderStyle>
                                                                                        <ItemTemplate>
                                                                                            <a id="hlAttachedURL" class="Linkbtn" runat="server" visible="false" target="_blank"
                                                                                                href='<%# AttachmentURL(Eval("ATTACHED_PATH"))%>'>View File</a>
                                                                                            <asp:LinkButton ID="lbDeleteFile" runat="server" CausesValidation="False" CommandName="DeleteFile"
                                                                                                CssClass="Linkbtn" meta:resourcekey="lbDeleteFileResource1" TabIndex="-1" Text="Delete"
                                                                                                Visible="False"></asp:LinkButton>
                                                                                            <asp:Label ID="lblFileNotFound" runat="server" meta:resourcekey="lblFileNotFoundResource1"
                                                                                                Text="File Not Found" Visible="False"></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Received Date" meta:resourceKey="AttReceivedDateResource">
                                                                                        <ItemStyle Width="9%"></ItemStyle>
                                                                                        <HeaderStyle Width="9%"></HeaderStyle>
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="lblReceivedDate" runat="server" Text='<%# DocumentReceivedDate(Eval("RECEIVED_DATE")) %>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:BoundField DataField="REMARKS" HeaderText="Remarks" meta:resourcekey="BoundRemarksResource20">
                                                                                        <ItemStyle Width="25%" />
                                                                                        <HeaderStyle Width="25%" />
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="Document Type" meta:resourceKey="AttDocumentTypeResource">
                                                                                        <ItemStyle Width="20%"></ItemStyle>
                                                                                        <HeaderStyle Width="20%"></HeaderStyle>
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="lblDocumentName" runat="server" Text='<%# DocumentName(Eval("GST_PDC_ID")) %>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Required" meta:resourceKey="AttRequiredResource">
                                                                                        <ItemStyle Width="7%"></ItemStyle>
                                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                                        <ItemTemplate>
                                                                                            <asp:Label ID="lblDocumentRequired" runat="server" Text='<%# DocumentRequired(Eval("GST_PDC_ID")) %>'></asp:Label>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Received" meta:resourceKey="AttReceivedResource">
                                                                                        <ItemStyle Width="8%" VerticalAlign="Middle" />
                                                                                        <HeaderStyle Width="8%" />
                                                                                        <ItemTemplate>
                                                                                            <%# Convert.ToInt32(Eval("IS_RECEIVED")) == 1 ? GetGlobalString("YES") : GetGlobalString("NO")%>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                </Columns>
                                                                                <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                            </Eska:GridView>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                        <asp:Panel ID="pnlPolicyAttachmentsEntry" runat="server" meta:resourcekey="pnlPolicyAttachmentsEntryResource1">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="box box-blue box-solid">
                                                        <div class="box-header with-border">
                                                            <h3 class="box-title">
                                                                <span>
                                                                    <asp:Label ID="lblPolicyAttachmentsEntry" runat="server" meta:resourcekey="lblPolicyAttachmentsEntryResource">Quotation Attachments Entry</asp:Label></span>
                                                            </h3>
                                                            <div class="box-tools pull-right">
                                                            </div>
                                                            <!-- /.box-tools -->
                                                        </div>
                                                        <!-- /.box-header -->
                                                        <div class="box-body">
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-12">
                                                                    <asp:Label ID="lblPath_PolicyAttachmentsEntry" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblPath_PolicyAttachmentsEntryResource1">Path</asp:Label>
                                                                    <ul class="input-group col-sm-10 col-xs-12">
                                                                        <li>
                                                                            <asp:FileUpload ID="fuPolicyAttachment" runat="server" CssClass="form form-control" onchange="return CheckExtension(this);"
                                                                                onkeypress="return false;" onkeydown="return false;" meta:resourcekey="FileUpload2Resource1"></asp:FileUpload>

                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblDocType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblDocTypeResource1">Document Type</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:SuggestTextBox ID="sggDocType" runat="server" AutoPostBack="false" CssClass="ajax-form form-control"
                                                                                DataTable="" DataTextField="A.Name" DataValueField="A.ID" FilterBy="" FilterMode="AnyWhere"
                                                                                Source="StoredProcedure">
                                                                            </Eska:SuggestTextBox>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblReciveDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblReciveDateResource1">Receive Date</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li class="form-date-time">
                                                                            <uc1:Date ID="dpReciveDate" runat="server" AcceptTime="false" CssClass="form-des form-control"
                                                                                ReadOnly="true" />
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <asp:CheckBox runat="server" ID="chkReceived" Text="Received" CssClass="lst-check checkbox-inline" meta:resourcekey="chkReceivedResource" />
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblRemarks" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblRemarksResource1">Remarks</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <asp:TextBox ID="txtRemark" runat="server" CssClass="form form-control" MaxLength="80"></asp:TextBox>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="box-footer">
                                                            <asp:Button ID="btnAttachmentSave" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Save" meta:resourcekey="btnAttachmentSaveResource1"
                                                                OnClick="btnAttachmentSave_Click"></asp:Button>
                                                            <asp:Button ID="btnAttachmentUpdate" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Update"
                                                                meta:resourcekey="btnAttachmentUpdateResource" OnClick="btnAttachmentUpdate_Click"></asp:Button>

                                                        </div>
                                                    </div>
                                                </div>
                                            </div>

                                        </asp:Panel>
                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:PostBackTrigger ControlID="btnAttachmentSave" />
                                        <asp:PostBackTrigger ControlID="btnAttachmentUpdate" />
                                        <asp:PostBackTrigger ControlID="ImgBtnAttachmentsExport" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </ContentTemplate>
                        </AJAX:TabPanel>
                        <AJAX:TabPanel ID="tpPolicyCoinsurance" Enabled="false" runat="server" HeaderText="Coinsurance Companies"
                            TabIndex="4">
                            <ContentTemplate>
                                <asp:UpdatePanel ID="upPolicyCoinsurer" runat="server" RenderMode="Inline" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblCoinsurer" runat="server" meta:resourcekey="lblCoinsurerResource1">Coinsurer Companies</asp:Label></span>
                                                        </h3>
                                                        <div class="box-tools pull-right">
                                                            <asp:LinkButton ID="imgCoinsuranceDelete" OnClick="imgCoinsuranceDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="imgCoinsuranceAdd" OnClick="imgCoinsuranceAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="ImgbtnCoinsurersPrint" OnClick="ImgbtnCoinsurersPrint_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="imgCoinsuranceExport" OnClick="imgCoinsuranceExport_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                                            <button type="button" class="btn btn-box-tool"><i class="fa fa-plus-square-o" onclick="IncreaseDecrease(gridPolicyAttachments,30);"></i></button>
                                                            <button type="button" class="btn btn-box-tool"><i class="fa fa-minus-square-o" onclick="IncreaseDecrease(gridPolicyAttachments,-30);"></i></button>
                                                            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>

                                                        </div>
                                                        <!-- /.box-tools -->
                                                    </div>
                                                    <!-- /.box-header -->
                                                    <div class="box-body">
                                                        <div class="dataTables_wrapper">
                                                            <div class="row">
                                                                <div class="col-sm-12 table-responsive">
                                                                    <div id="tdPolicyCoinsurer">
                                                                        <div id="gridPolicyCoinsurer" class="grid-container3">
                                                                            <Eska:GridView ID="gvCoinsurer" runat="server" CssClass="new-grid" RowHoverTitle="click Coinsurer to view"
                                                                                RowHoverCssClass="HoverRow" ShowFooter="true" OnPageIndexChanging="gvCoinsurer_PageIndexChanging"
                                                                                OnSelectedIndexChanging="gvCoinsurer_SelectedIndexChanging" DataKeyNames="ID,FCS_CST_ID"
                                                                                OnRowDataBound="gvCoinsurer_RowDataBound" ShowCheckBox="true" AutoGenerateColumns="False"
                                                                                GridContainer="tdPolicyCoinsurer" AllowPaging="True" LinkableRows="true" meta:resourcekey="gvCoinsurerResource1">
                                                                                <Columns>
                                                                                    <asp:BoundField>
                                                                                        <HeaderStyle Width="2%" />
                                                                                        <ItemStyle Width="2%" />
                                                                                        <FooterStyle Width="2%"></FooterStyle>
                                                                                    </asp:BoundField>

                                                                                    <asp:BoundField DataField="CoinsurerCompanyName" HeaderText="Coinsurance Company"
                                                                                        meta:resourceKey="CoinsurerCompanyNameResource1">
                                                                                        <ItemStyle Width="20%"></ItemStyle>
                                                                                        <HeaderStyle Width="20%"></HeaderStyle>
                                                                                        <FooterStyle Width="20%" HorizontalAlign="Left" />
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourceKey="currencyResource1">
                                                                                        <ItemStyle Width="9%" HorizontalAlign="left"></ItemStyle>
                                                                                        <HeaderStyle Width="9%"></HeaderStyle>
                                                                                        <FooterStyle Width="9%" HorizontalAlign="left" />
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="COMM_PER" HeaderText="servicing fees %" meta:resourceKey="CommPerResource1">
                                                                                        <ItemStyle Width="7.5%" HorizontalAlign="right"></ItemStyle>
                                                                                        <HeaderStyle Width="7.5%"></HeaderStyle>
                                                                                        <FooterStyle Width="7.5%" HorizontalAlign="right" />
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="servicing fees Amount" meta:resourceKey="CommAmountResource1">
                                                                                        <ItemStyle HorizontalAlign="Right" Width="9.5%" />
                                                                                        <HeaderStyle Width="9.5%" />
                                                                                        <ItemTemplate>
                                                                                            <%# Convert.ToDecimal(Eval("COMM_AMOUNT")).ToString(CurrencyFormat)%>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle Width="9.5%" HorizontalAlign="Right" />
                                                                                        <FooterStyle Width="9.5%" HorizontalAlign="right" />
                                                                                    </asp:TemplateField>
                                                                                    <asp:BoundField DataField="SHARE_PER" HeaderText="Share%" meta:resourceKey="SharePerResource1">
                                                                                        <ItemStyle Width="7%" HorizontalAlign="right"></ItemStyle>
                                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                                        <FooterStyle Width="7%" HorizontalAlign="right" />
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="Premium" meta:resourceKey="PremiumResource1">
                                                                                        <ItemStyle HorizontalAlign="Right" Width="12%" />
                                                                                        <HeaderStyle Width="12%" />
                                                                                        <ItemTemplate>
                                                                                            <%# Convert.ToDecimal(Eval("PREMIUM_AMOUNT")).ToString(CurrencyFormat)%>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle Width="12%" HorizontalAlign="Right" />
                                                                                        <FooterStyle Width="12%" HorizontalAlign="right" />
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Sum insured" meta:resourceKey="SuminsuredResource1">
                                                                                        <ItemStyle HorizontalAlign="Right" Width="12%" />
                                                                                        <HeaderStyle Width="12%" />
                                                                                        <ItemTemplate>
                                                                                            <%# Convert.ToDecimal(Eval("SUMINSURED")).ToString(CurrencyFormat)%>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle Width="12%" HorizontalAlign="Right" />
                                                                                        <FooterStyle Width="12%" HorizontalAlign="right" />
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Total Fees" meta:resourceKey="TotalFeesResource1">
                                                                                        <ItemStyle HorizontalAlign="Right" Width="10" />
                                                                                        <HeaderStyle Width="11%" />
                                                                                        <ItemTemplate>
                                                                                            <%# Convert.ToDecimal(Eval("TOTAL_FEE")).ToString(CurrencyFormat)%>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle Width="11%" HorizontalAlign="Right" />
                                                                                        <FooterStyle Width="11%" HorizontalAlign="right" />
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Net Premium" meta:resourceKey="NetPremiumResource1">
                                                                                        <ItemStyle HorizontalAlign="Right" Width="10%" />
                                                                                        <HeaderStyle Width="10%" />
                                                                                        <ItemTemplate>
                                                                                            <%# Convert.ToDecimal(Eval("NET_PREMIUM")).ToString(CurrencyFormat)%>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle Width="10%" HorizontalAlign="Right" />
                                                                                        <FooterStyle Width="10%" HorizontalAlign="right" />
                                                                                    </asp:TemplateField>

                                                                                </Columns>
                                                                                <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                            </Eska:GridView>
                                                                            <asp:HiddenField ID="hfCommissionAmount" runat="server"></asp:HiddenField>
                                                                            <asp:HiddenField ID="hfShare" runat="server"></asp:HiddenField>
                                                                            <asp:HiddenField ID="hfPremium" runat="server"></asp:HiddenField>
                                                                            <asp:HiddenField ID="hfSuminsured" runat="server"></asp:HiddenField>
                                                                            <asp:HiddenField ID="hfTotalFees" runat="server"></asp:HiddenField>
                                                                            <asp:HiddenField ID="hfNetPremium" runat="server"></asp:HiddenField>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>

                                        <asp:Panel ID="pnlCoinsureanceEntry" Visible="false" runat="server" meta:resourcekey="pnlCoinsureanceEntryResource1">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="box box-blue box-solid">
                                                        <div class="box-header with-border">
                                                            <h3 class="box-title">
                                                                <span>
                                                                    <asp:Label ID="lblentryCoinsurer" runat="server" meta:resourceKey="lblentryCoinsurerResource1">Coinsurer Entry</asp:Label>

                                                                </span>
                                                            </h3>
                                                            <div class="box-tools pull-right">
                                                            </div>
                                                            <!-- /.box-tools -->
                                                        </div>
                                                        <!-- /.box-header -->
                                                        <div class="box-body">
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblentryCompanyName" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblentryCompanyNameResource1">Company Name</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:SuggestTextBox ID="sggCoinsuranceCompanyName" runat="server"
                                                                                CssClass="ajax-form-req form-control" AutoPostBack="True" Source="StoredProcedure" DataValueField="ID"
                                                                                DataTextField="SEGMENT_CODE, NAME,name2" OnTextChange="sggCoinsuranceCompanyName_TextChange"
                                                                                DataTable="" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggCoinsuranceCompanyNameResource1"
                                                                                OnChange="" OrderBy="" SQLQuery="">
                                                                            </Eska:SuggestTextBox>
                                                                            <AJAX:ValidatorCalloutExtender ID="vceCompanyName" runat="server" TargetControlID="rfvCoinsuranceCompanyName"
                                                                                Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                            <asp:RequiredFieldValidator ID="rfvCoinsuranceCompanyName" CssClass="error-control" runat="server" ValidationGroup="CoinsuranceSave"
                                                                                ControlToValidate="sggCoinsuranceCompanyName" ErrorMessage="Company Name is required"
                                                                                meta:resourcekey="rfvCoinsuranceCompanyNameResource1">*</asp:RequiredFieldValidator>

                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-8">
                                                                    <asp:Label ID="lblCoinsurerAccountNO" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblCoinsurerAccountNOResource1">Account no.</asp:Label>
                                                                    <ul class="input-group col-sm-10 col-xs-12">
                                                                        <li>
                                                                            <asp:TextBox CssClass="form-des form-control" ReadOnly="true" TabIndex="-1" runat="server"
                                                                                ID="txtConinsurerAccountNO" meta:resourcekey="txtEntryConinsurerAccountNOResource1"></asp:TextBox>
                                                                            <asp:HiddenField ID="hfcoinsuranceNO" runat="server" />
                                                                            <asp:RequiredFieldValidator ID="rfvConinsurerAccountNO" CssClass="error-control" runat="server" ValidationGroup="CoinsuranceSave"
                                                                                ControlToValidate="txtConinsurerAccountNO" ErrorMessage="Reinsurer Account is required">*</asp:RequiredFieldValidator>
                                                                            <AJAX:ValidatorCalloutExtender ID="vceConinsurerAccountNO" runat="server" TargetControlID="rfvConinsurerAccountNO"
                                                                                Enabled="True" CalloutPosition="Left">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblEntryCoinsirercommission" meta:resourcekey="lblEntryCoinsirercommissionResource1">Servicing fees %</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:IntegerField runat="server" ID="txtCoinsuranceCommission" CssClass="form form-control"
                                                                                FieldType="Percent"></Eska:IntegerField>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblCoinsurerShare" meta:resourcekey="lblCoinsurerShareResource1">Share %</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:IntegerField runat="server" ID="txtCoinsurerShare" FieldType="Percent" CssClass="form-req form-control"></Eska:IntegerField>
                                                                            <AJAX:ValidatorCalloutExtender CalloutPosition="Left" ID="vceCoinsurerShare" runat="server"
                                                                                TargetControlID="rfvCoinsurerShare" Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                            <asp:RequiredFieldValidator ID="rfvCoinsurerShare" CssClass="error-control" SetFocusOnError="true" runat="server"
                                                                                ValidationGroup="CoinsuranceSave" ControlToValidate="txtCoinsurerShare" ErrorMessage="Share % is required"
                                                                                meta:resourcekey="rfvCoinsurerShareResource1">*</asp:RequiredFieldValidator>

                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="box-footer">
                                                            <asp:Button ID="btnCoinsurerSave" ValidationGroup="CoinsuranceSave"
                                                                runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Next" OnClick="btnCoinsurerSave_click" meta:resourcekey="btnCoinsurerSaveResource1"></asp:Button>
                                                            <asp:Button ID="btnCoinsurerUpdate" ValidationGroup="CoinsuranceSave"
                                                                Visible="false" runat="server" CssClass="btn btn-primary btn-xs pull-right" OnClick="btnCoinsurerUpdate_click"
                                                                Text="Next" meta:resourcekey="btnCoinsurerUpdateResource1"></asp:Button>

                                                        </div>
                                                    </div>
                                                </div>
                                            </div>


                                        </asp:Panel>
                                    </ContentTemplate>
                                    <Triggers>
                                        <asp:PostBackTrigger ControlID="imgCoinsuranceExport" />
                                    </Triggers>
                                </asp:UpdatePanel>
                            </ContentTemplate>
                        </AJAX:TabPanel>
                    </AJAX:TabContainer>
                </asp:Panel>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
