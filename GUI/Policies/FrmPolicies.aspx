<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/GeneralMasterPage.master"
    Inherits="GUI_Policies_FrmPolicies" Culture="auto" meta:resourcekey="PageResource1"
    UICulture="auto" CodeBehind="FrmPolicies.aspx.cs" %>

<%@ Register Src="../../../Controls/Currency.ascx" TagName="Currency" TagPrefix="uc2" %>
<%@ Register Src="../../../Controls/Date.ascx" TagName="Date" TagPrefix="uc1" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="Eska" %>
<%@ Register Src="../../../Controls/LossRatio.ascx" TagName="LossRatio" TagPrefix="uc4" %>
<%@ Register Src="../../../Controls/BallonToolTip.ascx" TagName="BallonToolTip" TagPrefix="uc5" %>
<%@ Register Src="../../../Controls/AutomaticReinsurance.ascx" TagName="AutomaticReinsurance"
    TagPrefix="uc6" %>
<%@ Register Src="../../../Controls/NewInsured.ascx" TagName="NewInsured" TagPrefix="uc7" %>
<%@ Register Src="../../../Controls/NewBeneficiary.ascx" TagName="NewBeneficiary"
    TagPrefix="uc8" %>
<%@ Register Src="../../../Controls/LossRatio.ascx" TagName="LossRatio" TagPrefix="uc9" %>
<%@ Register Src="../../../Controls/Flex.ascx" TagName="Flex" TagPrefix="uc3" %>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">

    <script type="text/javascript">

        function AgentCommissionEvent() {
            var AgentCommissionEvent = document.getElementById('<%= txtAgentCommission.ClientID %>');
            var hfAgentCommission = document.getElementById('<%= hfAgentCommission.ClientID %>');
            if (AgentCommissionEvent) {
                hfAgentCommission.value = AgentCommissionEvent.value;
            }
            // alert(hfAgentCommission.value);
        }
        function DocumentDate(source, args) {
            var strFromDate = document.getElementById("<%=dpFromDate.ClientID%>").value;
            var strToDate = document.getElementById("<%=dpToDate.ClientID%>").value;
            ValidateCalendarDate(source, args, strFromDate, strToDate);
        }
        function DeleteFileConfimation(ConFirmMessage) {
            return confirm(ConFirmMessage);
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
                document.getElementById("<%=dpFinancialDate.ClientID%>").value = strIssueDate;
                var hfEffectiveDate = document.getElementById('<%= hfAllowCopyIssueDateToEffectiveDate.ClientID %>');
                if (hfEffectiveDate.value == "FALSE" || hfEffectiveDate.value == '') {
                    document.getElementById("<%=dpEffectiveDate.ClientID%>").value = strIssueDate;
                }
            }
        }
        function CalculateExpiryDate(DAYS_DIFF, MakeToEndOfMonth, PolicySetupPeriod) {
            var strEffectiveDate = document.getElementById("<%=dpEffectiveDate.ClientID%>").value;
            if (strEffectiveDate) {

                strEffectiveDate = strEffectiveDate.substr(3, 2) + "/" + strEffectiveDate.substr(0, 2) + "/" + strEffectiveDate.substr(6, 4);
                strEffectiveDate = new Date(strEffectiveDate);
                document.getElementById("<%=txtUWYear.ClientID%>").value = strEffectiveDate.getFullYear();

                var varSetupPeriod = 12;
                if (PolicySetupPeriod != undefined) {
                    varSetupPeriod = PolicySetupPeriod;
                }

                //this code added to consider February month as 28 days instead of 30 days
                var y = strEffectiveDate.getFullYear();
                var m = strEffectiveDate.getMonth();
                var d = strEffectiveDate.getDate();

                m = m + varSetupPeriod;
                strEffectiveDate = new Date(y, m, d);

                if (strEffectiveDate.getDate() != d)
                    strEffectiveDate = new Date(y, m + 1, 0);

                //strEffectiveDate.setMonth(strEffectiveDate.getMonth() + varSetupPeriod);

                var ExpiryDate = document.getElementById("<%=dpExpiryDate.ClientID%>");
                strEffectiveDate.setDate(strEffectiveDate.getDate() - 1);
                ExpiryDate.value = FormateNumber(strEffectiveDate.getDate()) + "/" + FormateNumber(strEffectiveDate.getMonth() + 1) + "/" + strEffectiveDate.getFullYear();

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

                if (MakeToEndOfMonth == '1') {
                    ExpiryDate.value = FormateNumber(32 - new Date(strExpiryDate.getFullYear(), strExpiryDate.getMonth(), 32).getDate()) + "-" + FormateNumber(strExpiryDate.getMonth() + 1) + "-" + strExpiryDate.getFullYear();
                }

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
        function IssueAndExpiry(source, args) {
            var strFromDate = args.Value;
            var strToDate = document.getElementById("<%=dpExpiryDate.ClientID%>").value;
            ValidateCalendarDate(source, args, strFromDate, strToDate);
        }
        function EffectiveAndExpiry(source, args) {
            var strFromDate = args.Value;
            var strToDate = document.getElementById("<%=dpExpiryDate.ClientID%>").value;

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

        function CustomConfirmMsg(elem) {
            if (elem != null) {
                var myValue = elem.options[elem.selectedIndex].value;
                var ErrMsg;
                if (myValue == "DeleteReinsurance") {
                    ErrMsg = "Are you sure you want to delete reinsruance(s) ?";
                }
                if (myValue == "CopyPolicy") {
                    ErrMsg = "Are you sure you want to copy policy ?";
                }
                if (myValue == "DeleteReinsurance" || myValue == "CopyPolicy") {
                    if (confirm(ErrMsg))
                        return true;
                    else {
                        elem.selectedIndex = -1;
                        return false;
                    }
                }
                else {
                    return true;
                }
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

        function Convert_12HRS_To_24HRS(time) {
            var hours = Number(time.match(/^(\d+)/)[1]);
            var minutes = Number(time.match(/:(\d+)/)[1]);
            var AMPM = time.match(/\s(.*)$/)[1].toLowerCase();
            if (AMPM == "pm" && hours < 12) hours = hours + 12;
            if (AMPM == "am" && hours == 12) hours = hours - 12;
            var sHours = hours.toString();
            var sMinutes = minutes.toString();
            if (hours < 10) sHours = "0" + sHours;
            if (minutes < 10) sMinutes = "0" + sMinutes;
            return (sHours + ':' + sMinutes);
        }

        function StartUpload(sender, args) {
            if (document.getElementById('<%=btnAttachmentSave.ClientID %>') != null) {
                document.getElementById('<%=btnAttachmentSave.ClientID %>').disabled = true;
            }
            if (document.getElementById('<%=btnAttachmentUpdate.ClientID %>') != null) {
                document.getElementById('<%=btnAttachmentUpdate.ClientID %>').disabled = true;
            }
            
            var filename = args.get_fileName();
            if (CheckExtension(filename)) {
                return true;
            }
            else {
                var err = new Error();
                err.name = 'Invalid File';
                err.message = "Invalid File. Valid extensions are:\n\n" + validFilesTypes.join(", ");
                throw (err);
            }
        }

        function uploadError(sender, args) {
            alert("Invalid File. Valid extensions are:\n\n" + validFilesTypes.join(", "));
            return false;
        }

            function UploadComplete(sender, args) {
                if (document.getElementById('<%=btnAttachmentSave.ClientID %>') != null) {
                    document.getElementById('<%=btnAttachmentSave.ClientID %>').disabled = false;
                }
                if (document.getElementById('<%=btnAttachmentUpdate.ClientID %>') != null) {
                    document.getElementById('<%=btnAttachmentUpdate.ClientID %>').disabled = false;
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
                                <h3 class="box-title"><span>
                                    <asp:Label ID="lblPolicySearch" runat="server" meta:resourcekey="lblPolicySearchResource1">Policy Search</asp:Label></span>
                                </h3>
                                <div class="box-tools pull-right">
                                </div>
                                <!-- /.box-tools -->
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCompany_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCompany_PolicySearchResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchCompany" TabIndex="-1" runat="server" CssClass="form-control"
                                                    ReadOnly="True" meta:resourcekey="txtSearchCompanyResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBranch_PolicySearchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchBranch" runat="server" CssClass="form-control form"
                                                    AddEmptyItem="true" meta:resourcekey="ddlSearchBranchResource1">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBusinessType_PolicySearchResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchBusinessType" runat="server" CssClass="form-control form"  
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlSearchBusinessType_SelectedIndexChanged"
                                                    meta:resourcekey="ddlSearchBusinessTypeResource1">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblProduct_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblProduct_PolicySearchResource1">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchPolicyProduct" runat="server" AutoPostBack="true"
                                                    OnSelectedIndexChanged="ddlSearchPolicyProduct_SelectedIndexChanged" CssClass="form-control form"
                                                    meta:resourcekey="ddlSearchPolicyProductResource1">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuranceClass_PolicySearchResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchInsuranceClass" runat="server" CssClass="form-control form" Enabled="false"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlSearchInsuranceClass_SelectedIndexChanged"
                                                    meta:resourcekey="ddlSearchInsuranceClassResource1">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyType_PolicySearchResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchPolicyType" runat="server" CssClass="form-control form"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlSearchPolicyType_SelectedIndexChanged"
                                                    meta:resourcekey="ddlSearchPolicyTypeResource1">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblUWYear_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblUWYear_PolicySearchResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtSearchUWYear" runat="server" CssClass="form-control form"
                                                    OnTextChanged="txtSearchUWYear_TextChanged" AutoPostBack="True" FieldType="Year"
                                                    meta:resourcekey="txtSearchUWYearResource1"></Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblFromIssueDate_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblFromIssueDate_PolicySearchResource1">From Issue Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpFromDate" runat="server" CssClass="form-control form"></uc1:Date>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblToIssueDate_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblToIssueDate_PolicySearchResource1">To Issue Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpToDate" runat="server" CssClass="form-control form"></uc1:Date>
                                                <asp:CustomValidator ID="cvToIssueDate" runat="server" ErrorMessage="Issue date To should be greater than or equal to Issue date From"
                                                    ControlToValidate="dpToDate" ValidationGroup="Search" ClientValidationFunction="DocumentDate" CssClass="error-control"></asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceToIssueDate" runat="server" CalloutPosition="Left"
                                                    TargetControlID="cvToIssueDate" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyNo_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyNo_PolicySearchResource1">Policy No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggSearchPolicyNo" runat="server" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" AutoPostBack="true" meta:resourcekey="sggSearchPolicyNoResource1"
                                                    OnTextChange="sggSearchPolicyNo_TextChange" FilterMode="AnyWhere" DataTable=""
                                                    DataTextField="" DataValueField="" FilterBy="" OnChange="" OrderBy="" SpName=""
                                                    SpParameters="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAccountNo_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountNo_PolicySearchResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggSearchInsured" runat="server" CssClass="form-control ajax-form"
                                                    DataTextField="SEGMENT_CODE, NAME,NAME2" DataValueField="ID" Source="StoredProcedure"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggSearchInsuredResource1"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInwardPolicyNo_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInwardPolicyNo_PolicySearchResource1">Inward Policy No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggSearchInwardPolicyNo" runat="server" CssClass="form-control ajax-form"
                                                    DataTextField="FCS_CST_INWCOM,INWARD_POLICY_NO" DataValueField="INWARD_POLICY_NO"
                                                    Source="StoredProcedure" DataTable="" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggSearchInwardPolicyNoResource1"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTenderNo_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblTenderNo_PolicySearchResource1">Tender No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggSearchTenderNo" runat="server" CssClass="form-control ajax-form"
                                                    DataTextField="SEGMENT_CODE,NAME" DataValueField="ID" Source="StoredProcedure"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggSearchTenderNoResource1"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAgent_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgent_PolicySearchResource1">Agent</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggSearchAgent" runat="server" CssClass="form-control ajax-form"
                                                    DataTextField="SEGMENT_CODE, NAME,NAME2" DataValueField="ID" Source="StoredProcedure"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggSearchAgentResource1"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBeneficiary_PolicySearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBeneficiary_PoliciesSearchResource1">Beneficiary</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggSearchBeneficiary" runat="server" CssClass="form-control ajax-form"
                                                    DataValueField="ID" DataTextField="SEGMENT_CODE,NAME,NAME2" Source="StoredProcedure"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchbookNo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSearchbookNoResource1">Page No/Book No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchBookNo" runat="server" CssClass="form-control form" MaxLength="80"
                                                    meta:resourcekey="txtSearchBookNoResource1">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblPolicyStatus" CssClass="control-label col-sm-5 col-xs-12" meta:resourceKey="lblPolicyStatusresource1">Posting Status</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList runat="server" ID="ddlPolicyStatus" CssClass="form-control form"
                                                    AddEmptyItem="true">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblReinsruancestatus" CssClass="control-label col-sm-5 col-xs-12" meta:resourceKey="lblReinsruanceStatusresource1">Reinsurance Status</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList runat="server" ID="ddlReinsuranceStatus" CssClass="form-control form">
                                                    <asp:ListItem Text="" Value="-1" />
                                                    <asp:ListItem Text="Reinsured" Value="1" meta:resourcekey="PolicyListItemResource1" />
                                                    <asp:ListItem Text="Not Reinsured" Value="0" meta:resourcekey="PolicyListItemResource2" />
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblLcNumber" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSearchLcNumberResource1">Letter Of Credit No.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtsearchLcNumber" runat="server" CssClass="form-control form" MaxLength="80"
                                                    meta:resourcekey="txtSearchLcNumberResource1">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="TDAccountManagerSearch" runat="server">

                                        <asp:Label ID="lblAccountManagerSearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountManagerResource1">Account Manager</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="TDAccountManagerSearch1" runat="server">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggAccountManagersearch" runat="server" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblRiskLocation" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblRiskLocationResource1">Risk Location</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="SggTxtRiskLocation" runat="server" Source="StoredProcedure"
                                                    DataTextField="NAME" DataValueField="ID" CssClass="form-control ajax-form">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" runat="server" id="creditFields">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblGrossMonthly" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSearchLcNumberResource1">From Gross monthly income</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                               <Eska:IntegerField ID="txtFromGrossMonthly" FieldType="Integer" runat="server"
                                                   CssClass="form-control" MaxLength="18">
                                               </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblToGrossMonthly" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountManagerResource1">To Gross Monthly Income</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="Ul1" runat="server">
                                            <li>
                                                <Eska:IntegerField ID="txtToGrossMonthly" FieldType="Integer" runat="server"
                                                   CssClass="form-control" MaxLength="18">
                                               </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblFromDBR" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblFromDBRResource1">From DBR</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtFromDBR"  runat="server"
                                                    AcceptDecimalPoint="True" DecimalMaxLength="18" IntegerMaxLength="3" FieldType="Currency"
                                                   CssClass="form-control" >
                                               </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" runat="server" id="trCredit2">
                                     <div class="form-group col-md-4">
                                        <asp:Label ID="lblToDbr" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblToDbrResource1">To DBR</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtToDbr"  runat="server"
                                                    AcceptDecimalPoint="True" DecimalMaxLength="18" IntegerMaxLength="3" FieldType="Currency"
                                                   CssClass="form-control" MaxLength="18">
                                               </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                     <div class="form-group col-md-4">
                                        <asp:Label ID="lblPartyType" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountManagerResource1">Party Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="Ul2" runat="server">
                                            <li>
                                                 <Eska:DropDownList runat="server" ID="ddlPartyType" CssClass="form-control form"
                                                    AddEmptyItem="true">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                     <div class="form-group col-md-4">
                                        <asp:Label ID="lblPartyName" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPartyNameResource1">Party Name</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggPartyName" runat="server" Source="StoredProcedure"  DataTextField="NAME" DataValueField="ID"
                                                    CssClass="form-control ajax-form">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <div class="box-footer">
                                <asp:CheckBox ID="chkIsFronting" CssClass="lst-check checkbox-inline" Checked="false" runat="server" Text="Fronting" resourcekey="chkIsFrontingResource1" />
                                <asp:Button ID="btnPolicySearch" OnClick="btnPolicySearch_Click" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                    Text="Search" meta:resourcekey="btnPolicySearchResource1" ValidationGroup="Search"></asp:Button>
                            </div>
                        </div>
                    </div>
                    <!-- /.box -->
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
                                        <asp:Label ID="lblPoliciesList" runat="server" meta:resourcekey="lblCountriesListResource1">Policies List</asp:Label>
                                    </span>
                                </h3>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgBtnPolicyDelete" OnClick="ImgBtnPolicyDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgBtnPolicyAdd" OnClick="ImgBtnPolicyAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnPolicyPrint" OnClick="ImgbtnPolicyPrint_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnPolicyFinancialPrint" OnClick="ImgbtnPolicyFinancialPrint_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-money"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgBtnExportPolicy" OnClick="ImgBtnExportPolicy_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicies,30);"><i class="fa fa-plus-square-o" ></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicies,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdPolicies">
                                                <div id="gridPolicies">

                                                    <div class="grid-container3">
                                                    <!-- Edit DataGrid -->
                                                    <Eska:GridView ID="gvPoliciesList" runat="server" CssClass="new-grid" OnPageIndexChanging="gvPoliciesList_PageIndexChanging"
                                                        AllowPaging="True" GridContainer="tdPolicies" ShowCheckBox="True" DataKeyNames="ID" AllowCustomPaging="true"
                                                        AutoGenerateColumns="False" OnSelectedIndexChanging="gvPoliciesList_SelectedIndexChanging"
                                                        RowHoverCssClass="HoverRow" RowHoverTitle="click policy to edit" OnRowDataBound="gvPoliciesList_RowDataBound"
                                                        meta:resourcekey="gvPoliciesListResource1">
                                                        <Columns>
                                                             <asp:BoundField>
                                                                    <HeaderStyle Width="2%" />
                                                                    <ItemStyle Width="2%" />  
                                                                </asp:BoundField>
                                                            <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Policy No." meta:resourcekey="BoundSEGMENT_CODEResource">
                                                                <ItemStyle Width="13%"></ItemStyle>
                                                                <HeaderStyle Width="13%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="INSURED" HeaderText="Insured" meta:resourcekey="BoundInsuredResource">
                                                                <ItemStyle Width="25%"></ItemStyle>
                                                                <HeaderStyle Width="25%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CLASS" HeaderText="Class" meta:resourcekey="BoundClassResource">
                                                                <ItemStyle Width="9%"></ItemStyle>
                                                                <HeaderStyle Width="9%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="POLICY_TYPE" HeaderText="Policy Type" meta:resourcekey="BoundPOLICY_TYPEResource">
                                                                <ItemStyle Width="15%"></ItemStyle>
                                                                <HeaderStyle Width="15%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EFFECTIVE_DATE"
                                                                HeaderText="Effective Date" meta:resourcekey="BoundEFFECTIVE_DATEResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EXPIRY_DATE"
                                                                HeaderText="Expiry Date" meta:resourcekey="BoundEXPIRY_DATEResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="CurrencyBoundFieldresource8">
                                                                <ItemStyle Width="6%"></ItemStyle>
                                                                <HeaderStyle Width="6%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SUMINSURED" HeaderText="Sum Insured" meta:resourcekey="BoundSUMINSUREDResource">
                                                                <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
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
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnExportPolicy" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upTransaction" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box-body">
                            <div class="row form-row">
                                <div class="form-group col-md-4">
                                    <asp:Label ID="lblTransactions" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblTransactionsResource1">Transactions</asp:Label>
                                    <ul class="input-group col-sm-7 col-xs-12">
                                        <li>
                                            <Eska:DropDownList ID="ddlPolicyTransaction" runat="server" CssClass="form-control form"
                                                AutoPostBack="True" OnSelectedIndexChanged="ddlPolicyTransaction_SelectedIndexChanged"
                                                meta:resourcekey="ddlPolicyTransactionResource1">
                                                <asp:ListItem meta:resourcekey="ListItemResource1">----Select Transaction----</asp:ListItem>
                                                <asp:ListItem Value="Endorsement" meta:resourcekey="ListItemResource2">Go to Endorsements</asp:ListItem>
                                                <asp:ListItem Value="Claim" meta:resourcekey="ListItemResource3">Go to Claims</asp:ListItem>
                                                <asp:ListItem Value="Reinsurance" meta:resourcekey="ListItemResource4">Go to Reinsurance</asp:ListItem>
                                                <asp:ListItem Value="Automatic" meta:resourcekey="ListItemResource6">Do Automatic Reinsurance</asp:ListItem>
                                                <asp:ListItem Value="DeleteReinsurance" meta:resourceKey="ListItemResource7">Delete Reinsurance</asp:ListItem>
                                                <asp:ListItem Value="Voucher" meta:resourcekey="ListItemResource5">Show Voucher</asp:ListItem>
                                                <asp:ListItem Value="CopyPolicy" meta:resourcekey="ListItemResource8">Copy Document</asp:ListItem>
                                                <asp:ListItem Value="DoRenewal" meta:resourcekey="ListItemResource10">Do Renewal</asp:ListItem>
                                                <asp:ListItem Value="ConvertToPolicy" meta:resourcekey="ConvertToPolicyResource9">Convert to policy</asp:ListItem>
                                                <asp:ListItem Value="FlagAsPrinted" meta:resourcekey="FlagAsPrintedResource">Flag As: Printed</asp:ListItem>
                                                <asp:ListItem Value="FlagAsNotPrinted" meta:resourcekey="FlagAsNotPrintedResource">Flag As: Not Printed</asp:ListItem>
                                                <asp:ListItem Value="FlagAsSigned" meta:resourcekey="FlagAsSignedResource">Flag As: Signed</asp:ListItem>
                                                <asp:ListItem Value="FlagAsNotSigned" meta:resourcekey="FlagAsNotSignedResource">Flag As: Not Signed</asp:ListItem>
                                                <asp:ListItem Value="CreateRelatedPolicy" Enabled="false" meta:resourcekey="CreateRelatedPolicyResource">Create Related Policy</asp:ListItem>
                                            </Eska:DropDownList>
                                            <asp:HiddenField runat="server" ID="ConfirmStatus" />
                                        </li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <uc6:AutomaticReinsurance ID="ucAutomaticReinsruanceOptions" runat="server" Visible="false" />
                <asp:Button runat="server" ID="btnRenewedPolicy" Style="display: none" Text="Policy Renewal" TabIndex="3" CausesValidation="False" />
                <div class="popup-wrapper">
                    <AJAX:ModalPopupExtender ID="mpeRenewedpolicy" runat="server" TargetControlID="btnRenewedPolicy"
                        PopupControlID="pnlRenewedPolicy" DropShadow="True" BackgroundCssClass="ModalPopupBackground"
                        CancelControlID="btnCancleRenewal" DynamicServicePath="" Enabled="True">
                    </AJAX:ModalPopupExtender>
                    <asp:Panel runat="server" ID="pnlRenewedPolicy" Style="display: none">
                        <div class="modal">
                            <div class="modal-dialog modal-sm">
                                <div class="modal-content">
                                    <div class="modal-header">
                                        <h5>
                                            <asp:Label ID="lblrenewedPolicy" runat="server" meta:resourcekey="lblrenewedPolicyResource1">Policy Renewal</asp:Label>
                                        </h5>
                                    </div>
                                    <div class="modal-body">
                                        <div class="row form-row">
                                            <div class="form-group col-md-12">
                                                <asp:Label CssClass="control-label col-sm-5 col-xs-12" runat="server" ID="lblRenewalIssueDate">Issue Date</asp:Label>
                                                <ul class="input-group col-sm-7 col-xs-12">
                                                    <li class="form-date-time">
                                                        <uc1:Date ID="dpRenewalIssueDate" runat="server" CssClass="form-control form-req time-date" TimeEmptyErrorMessage="Issue Time is required"
                                                            AcceptTime="true" TimeIsRequired="true" TimeValidationGroup="DoRenewal"></uc1:Date>
                                                        <asp:RequiredFieldValidator ID="rfvRenewalIssueDate" runat="server" ErrorMessage="Issue Date is required"
                                                            ControlToValidate="dpRenewalIssueDate" ValidationGroup="DoRenewal" meta:resourcekey="rfvRenewalIssueDateResource1" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                        <AJAX:ValidatorCalloutExtender ID="ValidatorCalloutExtender1" runat="server" TargetControlID="rfvRenewalIssueDate"
                                                            Enabled="True">
                                                        </AJAX:ValidatorCalloutExtender>
                                                    </li>
                                                </ul>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="modal-footer">
                                        <asp:Button ID="btnDoRenewal" runat="server" CssClass="btn btn-primary btn-xs" ValidationGroup="DoRenewal"
                                            Text="Do Renewal" OnClick="btnDoRenewal_Click" />
                                        <asp:Button ID="btnCancleRenewal" runat="server" CssClass="btn btn-default btn-xs" Text="Cancel"
                                            CausesValidation="False" meta:resourcekey="btnCancelResource1" />
                                    </div>
                                </div>
                            </div>
                        </div>
                    </asp:Panel>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upPoliciesEntry" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title"><span>
                                    <asp:Label ID="lblPoliciesEntry" runat="server" meta:resourcekey="lblPoliciesEntryResource1">Policies Entry</asp:Label>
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
                                        <asp:Label ID="lblCompany_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCompany_PoliciesEntryResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCompanyName" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtCompanyNameResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBranch_PoliciesEntryResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlBranch" runat="server" CssClass="form-control form-req"
                                                    OnSelectedIndexChanged="ddlBranch_SelectedIndexChanged" AutoPostBack="true" meta:resourcekey="ddlBranchResource1">
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender ID="vceBranch" runat="server" TargetControlID="rfvBranch" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvBranch" runat="server" ErrorMessage="Branch is required"
                                                    ControlToValidate="ddlBranch" ValidationGroup="save" CssClass="error-control" meta:resourcekey="rfvBranchResource1"></asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBusinessType_PoliciesEntryResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlBusinessType" runat="server" CssClass="form-control form-req"
                                                    OnSelectedIndexChanged="ddlBusinessType_SelectedIndexChanged" AutoPostBack="True"
                                                    meta:resourcekey="ddlBusinessTypeResource1">
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender ID="vceBusinessType" runat="server" TargetControlID="rfvBusinessType" CalloutPosition="Left" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvBusinessType" runat="server" ErrorMessage="Business Type is required"
                                                    ControlToValidate="ddlBusinessType" ValidationGroup="save" meta:resourcekey="rfvBusinessTypeResource1" CssClass="error-control error-left"></asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyProduc_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyProduc_PoliciesEntryResource1">Policy Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggPolicyProduct" runat="server" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" DataValueField="ID" AutoPostBack="True" DataTextField="NAME"
                                                    DataTable="" FilterBy="" OnTextChange="sggPolicyProduct_TextChange" FilterMode="AnyWhere"
                                                    meta:resourcekey="sggPolicyProductResource1" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuranceClass_PoliciesEntryResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlInsuranceClass" runat="server" CssClass="form-control form-req"
                                                    OnSelectedIndexChanged="ddlInsuranceClass_SelectedIndexChanged" AutoPostBack="True"
                                                    meta:resourcekey="ddlInsuranceClassResource1">
                                                </Eska:DropDownList>
                                                <asp:RequiredFieldValidator ID="rfvInsuranceClass" runat="server" ErrorMessage="Insurance Class is required"
                                                    ControlToValidate="ddlInsuranceClass" ValidationGroup="save" meta:resourcekey="rfvInsuranceClassResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceInsuranceClass" runat="server" TargetControlID="rfvInsuranceClass"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyType_PoliciesEntryResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList AutoPostBack="true" ID="ddlPolicyType" runat="server" CssClass="form-control form-req" meta:resourcekey="ddlPolicyTypeResource1" OnSelectedIndexChanged="ddlPolicyType_SelectedIndexChanged">
                                                </Eska:DropDownList>
                                                <asp:RequiredFieldValidator ID="rfvPolicyType" runat="server" ErrorMessage="Policy Type is required"
                                                    ControlToValidate="ddlPolicyType" ValidationGroup="save" meta:resourcekey="rfvPolicyTypeResource1" CssClass="error-control error-left">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcePolicyType" runat="server" TargetControlID="rfvPolicyType"
                                                    CalloutPosition="Left" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicySerial_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicySerial_PoliciesEntryResource1">Policy Serial</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyNo" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtPolicyNoResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTenderNo_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblTenderNo_PoliciesEntryResource1">Tender No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggTenderNo" runat="server" CssClass="form-control ajax-form"
                                                    DataTextField="SEGMENT_CODE,NAME" DataValueField="ID" Source="StoredProcedure"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggTenderNoResource1"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyNo_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyNo_PoliciesEntryResource1">Policy No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicySegment" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtPolicySegmentResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblIssueDatelbl_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblIssueDatelbl_PoliciesEntryResource1">Issue Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpIssueDate" TabIndex="0" runat="server" CssClass="form-control form-req time-date" TimeValidationGroup="save"
                                                    TimeEmptyErrorMessage="Issue Time is required" TimeIsRequired="true" AcceptTime="true"
                                                    AutoPostBack="true"></uc1:Date>
                                                <asp:RequiredFieldValidator ID="rfvIssueDate" runat="server" ErrorMessage="Issue Date is required"
                                                    ControlToValidate="dpIssueDate" ValidationGroup="save" meta:resourcekey="rfvIssueDateResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <asp:CustomValidator ID="cvIssueAndExpiry" runat="server" ErrorMessage="Issue Date can't Greater Than Expiry Date"
                                                    ControlToValidate="dpIssueDate" ValidationGroup="save" ClientValidationFunction="IssueAndExpiry"
                                                    meta:resourcekey="cvIssueAndExpiryResource1" CssClass="error-control">*</asp:CustomValidator>
                                                <asp:CustomValidator ID="cvIssuePrevDays" runat="server" ErrorMessage="Previous days exceeded"
                                                    ControlToValidate="dpIssueDate" ValidationGroup="save" ClientValidationFunction="CheckIssueDatePrevDays"
                                                    Enabled="true" meta:resourcekey="cvIssuePrevDays" CssClass="error-control">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceIssuePrevDays" runat="server" TargetControlID="cvIssuePrevDays"
                                                    Enabled="true">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vceIssueDate" runat="server" TargetControlID="rfvIssueDate"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vceIssueAndExpiry" runat="server" TargetControlID="cvIssueAndExpiry"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:HiddenField ID="hfNoOfPrevDays" runat="server" Value="0" />
                                                <asp:HiddenField ID="hfDateValue" runat="server" />
                                                <asp:HiddenField ID="hfAllowCopyIssueDateToEffectiveDate" runat="server" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEffectiveDatelbl_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblEffectiveDatelbl_PoliciesEntryResource1">Effective Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpEffectiveDate" TabIndex="0" runat="server" CssClass="form-control form-req time-date" TimeValidationGroup="save"
                                                    TimeEmptyErrorMessage="Effective Time is required" TimeIsRequired="true" AcceptTime="true"></uc1:Date>
                                                <asp:RequiredFieldValidator ID="rfvEffectiveDate" runat="server" ErrorMessage="Effective Date is required"
                                                    ControlToValidate="dpEffectiveDate" ValidationGroup="save" meta:resourcekey="rfvEffectiveDateResource1" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                <asp:CustomValidator ID="cvEffetiveAndExpiry" runat="server" ErrorMessage="Effective Date Greater Than Expiry Date"
                                                    ControlToValidate="dpEffectiveDate" ValidationGroup="save" ClientValidationFunction="EffectiveAndExpiry"
                                                    meta:resourcekey="cvEffetiveAndExpiryResource1" CssClass="error-control">* </asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffectiveDate" runat="server" TargetControlID="rfvEffectiveDate"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffetiveAndExpiry" runat="server" TargetControlID="cvEffetiveAndExpiry"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExpiryDate_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblExpiryDate_PoliciesEntryResource1">Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpExpiryDate" TabIndex="0" runat="server" CssClass="form-control form-req time-date" TimeValidationGroup="save"
                                                    TimeEmptyErrorMessage="Expiry Time is required" TimeIsRequired="true" AcceptTime="true"
                                                    TimeCalloutPosition="Left"></uc1:Date>
                                                <asp:RequiredFieldValidator ID="rfvExpiryDate" runat="server" ErrorMessage="Expiry Date is required"
                                                    ControlToValidate="dpExpiryDate" ValidationGroup="save" meta:resourcekey="rfvExpiryDateResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceExpiryDate" runat="server" TargetControlID="rfvExpiryDate"
                                                    CalloutPosition="Left" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" runat="server">
                                    <div class="form-group col-md-4" runat="server" id ="TstPeriod">
                                        <asp:Label runat="server" ID="lblTestingPeriodExpiryDate" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTestingPeriodExpiryDateResource">Testing Period Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpTestingPeriodExpiryDate" runat="server" TabIndex="0" AcceptTime="true"
                                                    CssClass="form-control form" TimeValidationGroup="save"></uc1:Date>
                                                <asp:CustomValidator ID="cstvTestingPeriodExpiryDate" runat="server" ValidationGroup="save"
                                                    ControlToValidate="dpTestingPeriodExpiryDate" ClientValidationFunction="CustomValidateTestingDateToExpiryDate"
                                                    ErrorMessage="Testing period Expiry Date must be larger than Expiry Date Of This Document"
                                                    Display="None" meta:resourcekey="dpTestingPeriodExpiryDateResource" CssClass="error-control"></asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceTestingPeriodExpiryDate" runat="server" CalloutPosition="Right"
                                                    TargetControlID="cstvTestingPeriodExpiryDate" Enabled="true">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>                 
                                    <div class="form-group col-md-4" runat="server" id="MaintenancePeriod">
                                        <asp:Label ID="lblMaintenanceExpiryDate" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblMaintenanceExpiryDateResource">Maintenance Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpMaintenanceExpiryDate" runat="server" TabIndex="0" AcceptTime="true"
                                                    CssClass="form-control form" TimeValidationGroup="save"></uc1:Date>
                                                <asp:CustomValidator ID="cstvMaintenanceExpiryDate" runat="server" ValidationGroup="save"
                                                    ControlToValidate="dpMaintenanceExpiryDate" ClientValidationFunction="CustomValidateMaintenanceDateToExpiryDate"
                                                    ErrorMessage="Maintenance Expiry Date must be larger than Expiry Date Of This Document"
                                                    Display="None" meta:resourcekey="dpMaintenanceExpiryDateResource" CssClass="error-control"></asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceMaintenanceExpiryDate" runat="server" CalloutPosition="Right"
                                                    TargetControlID="cstvMaintenanceExpiryDate" Enabled="true">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                  
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblPeriodNotes" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblPeriodNotesResource">Period Notes</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPeriodNotes" runat="server" CssClass="form-control form" TextMode="MultiLine" Rows="1"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvPeriodNotes" Enabled="false" runat="server" ErrorMessage="Period Notes is required"
                                                    ControlToValidate="txtPeriodNotes" ValidationGroup="save" meta:resourcekey="rfvPeriodNotesResource" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcePeriodNotes" runat="server" CalloutPosition="Right"
                                                    TargetControlID="rfvPeriodNotes" Enabled="true">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdAggregateLiabilityLimitText" visible="false">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblAggregateLiabilityLimit" meta:resourceKey="lblAggregateLiabilityLimitReasource1">  </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" runat="server" id="tdAggregateLiabilityLimitValue" visible="false">
                                            <li>
                                                <Eska:IntegerField ID="txtAggregateLiabilityLimit" FieldType="Currency" runat="server"
                                                    CssClass="form-control form" MaxLength="18">
                                                </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblUWYear_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblUWYear_PoliciesEntryResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtUWYear" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtUWYearResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblFiscalYear_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblFiscalYear_PoliciesEntryResource1">Fiscal Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtFiscalYear" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtFiscalYearResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblRenewal_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblRenewal_PoliciesEntryResource1">Renewal</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtRenewal" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtRenewalResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPaymentCycle_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPaymentCycle_PoliciesEntryResource1">Payment Cycle</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlPaymentMethod" runat="server" CssClass="form-control form-req"
                                                    AddEmptyItem="False" meta:resourcekey="ddlPaymentMethodResource1">
                                                </Eska:DropDownList>
                                                <asp:RequiredFieldValidator ID="rfvPaymentCycle" runat="server" ErrorMessage="Payment Cycle is required"
                                                    ControlToValidate="ddlPaymentMethod" ValidationGroup="save" meta:resourcekey="rfvPaymentCycleResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcePaymentCycle" runat="server" TargetControlID="rfvPaymentCycle"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExRate_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblExRate_PoliciesEntryResource1">Ex - Rate</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <uc2:Currency ID="cExrate" runat="server" CssClass="form-control form-req" ValidationGroup="save"
                                                    CurrencyErrorMessage="Currency is required" ExrateErrorMessage="Exchange Rate is required"
                                                    CurrencyRequired="true" ReadOnly="false" OnCurrency_SelectedIndexChanged="cExrate_CurrencyChanged"></uc2:Currency>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblFinancialDate_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblFinancialDate_PoliciesEntryResource1">Financial Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpFinancialDate" TabIndex="0" runat="server" CssClass="form-control form-req"></uc1:Date>
                                                <asp:RequiredFieldValidator ID="rfvFinancialDate" runat="server" ControlToValidate="dpFinancialDate"
                                                    ErrorMessage="Financial Date is required" ValidationGroup="save" meta:resourcekey="rfvFinancialDateResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceFinancialDate" runat="server" TargetControlID="rfvFinancialDate"
                                                    CalloutPosition="Left" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lbl_PoliciesEntry" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lbl_PoliciesEntryResource2">Insured</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggInsured" runat="server" CssClass="form-control ajax-form-req"
                                                    AutoPostBack="True" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2,NATIONAL_ID"
                                                    OnTextChange="sggInsured_TextChange" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                    meta:resourcekey="sggInsuredResource1" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <asp:HiddenField runat="server" ID="hfOldInsuredID" />
                                                <asp:RequiredFieldValidator ID="rfvInsured" runat="server" ErrorMessage="Insured is required"
                                                    ControlToValidate="sggInsured" ValidationGroup="save" Display="Dynamic"
                                                    meta:resourcekey="rfvInsuredResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceInsured" runat="server" TargetControlID="rfvInsured"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblOnHold" runat="server" CssClass="control-label col-sm-3 col-xs-12" Visible="False" meta:resourcekey="lblOnHoldResource1">On Hold</asp:Label>
                                        <asp:Label ID="lblBlackListed" runat="server" CssClass="control-label col-sm-3 col-xs-12" Visible="False" meta:resourcekey="lblBlackListedResource1">Black Listed</asp:Label>
                                        <ul class="input-group col-sm-6 col-xs-12">
                                            <li>
                                                <asp:Button ID="btnBindWithAgent" runat="server" CssClass="btn btn-primary btn-xs" CausesValidation="False"
                                                    Text="Bind with Agent" OnClick="btnBindWithAgent_Click" meta:resourcekey="btnBindWithAgentResource1"></asp:Button>
                                                <asp:Button ID="btnNewProfile" runat="server" CssClass="btn btn-primary btn-xs" CausesValidation="False"
                                                    Text="New Insured" OnClick="btnNewProfile_Click" meta:resourcekey="btnNewProfileResource1"></asp:Button>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblInsuredNationality" meta:resourcekey="lblInsuredNationalityResource1"> Insured Nationality </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtInsuredNationality" CssClass="form-control form-des"
                                                    ReadOnly="true" TabIndex="-1"> </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblCompanyType" meta:resourcekey="lblCustomerTypeResource1">Customer Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtCustomerType" CssClass="form-control form-des"
                                                    ReadOnly="true" TabIndex="-1"> </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdAccountManagerLabel" runat="server">
                                        <asp:Label ID="lblAccountManager" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountManagerResource1">Account Manager</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="tdAccountManagerLabelsgg" runat="server">
                                            <li>
                                                <asp:TextBox runat="server" CssClass="form-control form-des" ID="txtAccountManager"
                                                    ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblInsuredName_PoliciesEntry" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblInsuredName_PoliciesEntryResource1">Insured Name</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInsuredName" runat="server" CssClass="form-control form" TextMode="MultiLine"
                                                    meta:resourcekey="txtInsuredNameResource1" Rows="1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdoursharePercent">
                                        <asp:Label ID="lblOurShare_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblOurShare_PoliciesEntryResource1">Our Share %</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtOurShare" runat="server" CssClass="form-control form"
                                                    FieldType="Percent" meta:resourcekey="txtOurShareResource1"></Eska:IntegerField>
                                                <asp:CompareValidator runat="server" ID="CvOurShare" ValidationGroup="save" ControlToValidate="txtOurShare"
                                                    Display="Dynamic" ErrorMessage="Our Share% can't be greater than 100%" Operator="LessThanEqual"
                                                    Type="Double" ValueToCompare="100" meta:resourceKey="CvOurShareResource1" CssClass="error-control">*</asp:CompareValidator>
                                                <asp:CompareValidator runat="server" ID="CvOurShareGreaterThanZeero" ValidationGroup="save"
                                                    ControlToValidate="txtOurShare" Display="Dynamic" ErrorMessage="Our Share% shuold be greater 0%"
                                                    Operator="GreaterThan" Type="Double" ValueToCompare="0" meta:resourceKey="CvOurShareResource1" CssClass="error-control">*</asp:CompareValidator>
                                                <asp:RequiredFieldValidator ID="rfvOurShare" runat="server" ErrorMessage="Our Share is required"
                                                    ControlToValidate="txtOurShare" ValidationGroup="save" meta:resourcekey="rfvOurShareResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceOurShare" runat="server" CalloutPosition="Left"
                                                    TargetControlID="rfvOurShare" Enabled="True" />
                                                <AJAX:ValidatorCalloutExtender ID="vceourSharePercent" runat="server" CalloutPosition="Left"
                                                    TargetControlID="CvOurShare" Enabled="True" />
                                                <AJAX:ValidatorCalloutExtender ID="vceourSharePercentGreaterThanZeero" runat="server"
                                                    CalloutPosition="Left" TargetControlID="CvOurShareGreaterThanZeero" Enabled="True" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" id="trInward" runat="server">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceCompany_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuranceCompany_PoliciesEntryResource1">Leading Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" runat="server" id="tdInsuranceCompany">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggInsuranceCompany" runat="server" CssClass="form-control ajax-form-req"
                                                    Source="StoredProcedure" OnTextChange="sggInsuranceCompany_TextChange" DataValueField="ID"
                                                    DataTextField="SEGMENT_CODE,NAME" AutoPostBack="True" DataTable="" FilterBy=""
                                                    FilterMode="AnyWhere" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <asp:RequiredFieldValidator ID="rfvInsuranceCompany" runat="server" Display="Dynamic"
                                                    ErrorMessage="Leader Company is required" ControlToValidate="sggInsuranceCompany"
                                                    ValidationGroup="save" meta:resourcekey="rfvInsuranceCompanyResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceInsuranceCompany" runat="server" TargetControlID="rfvInsuranceCompany"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="td_lblCompanyShare">
                                        <asp:Label runat="server" ID="lblCompanyShare" CssClass="control-label col-sm-5 col-xs-12" Text="Leader Share %" meta:resourcekey="ResourcelblCompanyShare">Leading Share %</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="td_txtCompanyShare" runat="server">
                                            <li>
                                                <Eska:IntegerField ID="txt_CompanyShare" FieldType="Percent" ToolTip="Leading Company Share %"
                                                    meta:resourcekey="ResourcetxtCompanyShare" runat="server" AutoPostBack="true"
                                                    OnTextChanged="txt_CompanyShare_TextChanged" CssClass="form-control form"></Eska:IntegerField>
                                                <asp:CompareValidator runat="server" ID="cvcompanysharepercent" ValidationGroup="save"
                                                    ControlToValidate="txt_CompanyShare" Display="Dynamic" ErrorMessage="Leader share % should not be more than 100 %"
                                                    Operator="LessThanEqual" Type="Double" ValueToCompare="100" CssClass="error-control">*</asp:CompareValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcecompanyshare" runat="server" TargetControlID="cvcompanysharepercent"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdinwardpolicy">
                                        <asp:Label ID="lblInwardPolicyNo_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInwardPolicyNo_PoliciesEntryResource1">Inward Policy No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInwardPolicyNo" runat="server" CssClass="form-control form"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvInwardPolicyNo" runat="server" ControlToValidate="txtInwardPolicyNo"
                                                    ErrorMessage="Inward Policy Is Required" SetFocusOnError="true" ValidationGroup="save"
                                                    Enabled="false" meta:resourcekey="rfvInwardPolicyNo" CssClass="error-control">*
                                                </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceInwardPolicyNo" runat="server" Enabled="false"
                                                    CalloutPosition="Left" TargetControlID="rfvInwardPolicyNo">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblBeneficiary_PoliciesEntry" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblBeneficiary_PoliciesEntryResource1">Beneficiary</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggBeneficiary" runat="server" CssClass="form-control ajax-form-req"
                                                    AutoPostBack="True" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE,NAME,NAME2"
                                                    OnTextChange="sggBeneficiary_TextChange" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                    meta:resourcekey="sggBeneficiaryResource1" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <asp:HiddenField runat="server" ID="hfOldBeneficiaryID" />
                                                <asp:RequiredFieldValidator ID="rfvBeneficiary" runat="server" ErrorMessage="Beneficiary is required"
                                                    ControlToValidate="sggBeneficiary" ValidationGroup="save" meta:resourcekey="rfvBeneficiaryResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceBeneficiary" runat="server" TargetControlID="rfvBeneficiary"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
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
                                    <div class="form-group col-md-12">
                                        <asp:Label ID="lblAgent" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblAgentPolicyResource1">Agent</asp:Label>
                                        <asp:Label ID="lblSalesPerson" CssClass="control-label col-sm-2 col-xs-12" runat="server" Visible="false" meta:resourcekey="lblSalesPersonResource1">Sales Person</asp:Label>
                                        <asp:Label ID="lblBroker" CssClass="control-label col-sm-2 col-xs-12" runat="server" Visible="false" meta:resourcekey="lblBrokerResource1">Broker</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggAgent" runat="server" CssClass="form-control ajax-form"
                                                    AutoPostBack="True" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                    OnTextChange="sggAgent_TextChange" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <asp:HiddenField runat="server" ID="hfOldAgentID" />
                                                <asp:RequiredFieldValidator Enabled="true" ID="rfvsggAgen" runat="server" ControlToValidate="sggAgent"
                                                    ErrorMessage="Agent\Broker Name is Required" ValidationGroup="save" meta:resourcekey="rfvsggAgentresource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vcesggAgent" Enabled="true" TargetControlID="rfvsggAgen">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" id="trAgentCommType" runat="server">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAgentCommPer" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentCommPerResource1">Agent Comm %</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:HiddenField runat="server" ID="hfAgentCommission" />
                                                <Eska:IntegerField ID="txtAgentCommission" runat="server" CssClass="form-control form-req"
                                                    FieldType="Percent" AutoPostBack="True" OnTextChanged="txtAgentCommission_TextChanged" />
                                                <asp:RequiredFieldValidator runat="server" ID="rfvEntryAgentCommission" ControlToValidate="txtAgentCommission"
                                                    Display="None" Enabled="true" ValidationGroup="save" meta:resourcekey="rfvAgentCommissionResource1"
                                                    ErrorMessage="Agent Commission is Required" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <asp:CompareValidator ID="cvAgentCommPercentPLC" runat="server" ErrorMessage="Agent commission percent should be greater than 0%"
                                                    ValueToCompare="0" Operator="GreaterThan" Enabled="false" Display="Dynamic" ValidationGroup="save"
                                                    Type="Double" ControlToValidate="txtAgentCommission" meta:resourcekey="cvAgentCommPercentResource1" CssClass="error-control">*</asp:CompareValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceAgentCommPercentPLC" runat="server" TargetControlID="cvAgentCommPercentPLC"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender runat="server" CalloutPosition="Right" ID="vceAgentCommission"
                                                    TargetControlID="rfvEntryAgentCommission" Enabled="true">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAgentCommAmount" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentCommAmountResource1">Agent Comm. Amount</asp:Label>

                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtAgentCommissionAmount" runat="server" CssClass="form-control form-req"
                                                    AcceptDecimalPoint="True" DecimalMaxLength="18" IntegerMaxLength="3" FieldType="Currency"
                                                    AutoPostBack="True" OnTextChanged="txtAgentCommissionAmount_TextChanged" />
                                                <asp:RequiredFieldValidator runat="server" ID="rfvAgentCommAount" ControlToValidate="txtAgentCommissionAmount"
                                                    Enabled="true" ValidationGroup="save" meta:resourcekey="rfvAgentCommissionResource1"
                                                    ErrorMessage="Agent Commission Amount is Required" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" CalloutPosition="Right" ID="vceAgentCommAmount"
                                                    TargetControlID="rfvAgentCommAount" Enabled="true">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAgentCommAmountLC" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentCommAmountLCResource1">Agent Comm. Amount LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtAgentCommissionAmountLC" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="true" AcceptDecimalPoint="True" DecimalMaxLength="18" IntegerMaxLength="3"
                                                    FieldType="Currency" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblReferenceFileNo" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblReferenceFileNoResource1">Agent Ref. No</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtReferenceFileNo" MaxLength="80" runat="server" CssClass="form-control form"></asp:TextBox>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvAgentRefNo" ErrorMessage="Agent Ref. No is required"
                                                    ControlToValidate="txtReferenceFileNo" Enabled="false" SetFocusOnError="true"
                                                    ValidationGroup="save" meta:resourceKey="rfvAgentRefNoResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceReferenceFileNo" runat="server" TargetControlID="rfvAgentRefNo"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAgentType_PoliciesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentType_PoliciesEntryResource1">Agent Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlAgentType" runat="server" CssClass="form-control form-req"
                                                    AddEmptyItem="False" AutoPostBack="True" OnSelectedIndexChanged="ddlAgentType_SelectedIndexChanged"
                                                    meta:resourcekey="ddlAgentTypeResource1">
                                                </Eska:DropDownList>
                                                <asp:RequiredFieldValidator ID="rfvAgentType" runat="server" ErrorMessage="Agent Type is required"
                                                    ControlToValidate="ddlAgentType" ValidationGroup="save" meta:resourcekey="rfvAgentTypeResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceAgentType" runat="server" TargetControlID="rfvAgentType"
                                                    CalloutPosition="Left" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAccountedFor" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountedForResource1">Accounted For</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlAccountedFor" runat="server" CssClass="form-control form-req"
                                                    AddEmptyItem="False" AutoPostBack="True" OnSelectedIndexChanged="ddlAccountedFor_SelectedIndexChanged"
                                                    meta:resourcekey="ddlAccountedForResource1">
                                                </Eska:DropDownList>
                                                <asp:RequiredFieldValidator ID="rfvAccountedFor" runat="server" ErrorMessage="Accounted For is required"
                                                    ControlToValidate="ddlAccountedFor" ValidationGroup="save" meta:resourcekey="rfvAccountedForResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceAccountedFor" runat="server" TargetControlID="rfvAccountedFor"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblAccountedCustomer" meta:ResourceKey="lblAccountedCustomerResource1">Accounted Customer</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggAccountedCustomer" runat="server" CssClass="form-control ajax-form-req"
                                                    Source="StoredProcedure" Enabled="false" AutoPostBack="true" OnTextChange="sggAccountedCustomer_TextChange"
                                                    DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2">
                                                </Eska:SuggestTextBox>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvAccountedCustomer" ControlToValidate="sggAccountedCustomer"
                                                    ErrorMessage="Accounted Customer is required" meta:resourcekey="rfvAccountedCustomerResource1"
                                                    ValidationGroup="save" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceAccountedCustomer" TargetControlID="rfvAccountedCustomer">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblAccountedAccount" meta:ResourceKey="lblAccountedAccountResource1">Accounted Account</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggAccountedAccount" runat="server" CssClass="form-control ajax-form-req"
                                                    Source="StoredProcedure" Enabled="false" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2">
                                                </Eska:SuggestTextBox>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvAccountedAccount" ControlToValidate="sggAccountedAccount"
                                                    ErrorMessage="Accounted Account is required" meta:resourcekey="rfvAccountedAccountResource1"
                                                    ValidationGroup="save" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceAccountedAccount" CalloutPosition="Left"
                                                    TargetControlID="rfvAccountedAccount">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCalculationBase" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCalculationBaseResource1">Calculation Base</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlCalculationBase" runat="server" CssClass="form-control form-req"
                                                    AddEmptyItem="False" meta:resourcekey="ddlCalculationBaseResource1">
                                                </Eska:DropDownList>
                                                <asp:RequiredFieldValidator
                                                    ID="rfvCalculationBase" runat="server" ErrorMessage="Calculation Base is required"
                                                    ControlToValidate="ddlCalculationBase" ValidationGroup="save" meta:resourcekey="rfvCalculationBaseResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceCalculationBase" runat="server" TargetControlID="rfvCalculationBase"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdchkOpenCover" runat="server">
                                        <asp:CheckBox ID="chkOpenCover" runat="server" Text="Open Cover" meta:resourcekey="chkOpenCoverResource1"
                                            AutoPostBack="True" CssClass="lst-check checkbox-inline col-sm-5 col-xs-12" OnCheckedChanged="chkOpenCover_CheckedChanged"></asp:CheckBox>
                                        <ul class="input-group col-sm-7 col-xs-12" id="tdddlOpenCover" runat="server">
                                            <li>
                                                <Eska:DropDownList runat="server" ID="ddlOpenCover" CssClass="form-control form"
                                                    AddEmptyItem="true" AutoPostBack="true" OnSelectedIndexChanged="ddlOpenCover_SelectedIndexChanged"
                                                    meta:resourcekey="ddlOpenCoverResource1" Enabled="False">
                                                </Eska:DropDownList>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvopencover" ControlToValidate="ddlOpenCover"
                                                    meta:resourcekey="rfvOpenCoverResource1" Enabled="true" ValidationGroup="save"
                                                    ErrorMessage="Open cover is required" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender CalloutPosition="Left" ID="vceOpenCovers" runat="server"
                                                    TargetControlID="rfvopencover" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdDepositPercentLbl">
                                        <asp:Label ID="lblDepositPercent" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblDepositPercentResource1">Deposit %</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" runat="server" id="tdDepositPercentText">
                                            <li>
                                                <Eska:IntegerField ID="intDepositPercent" runat="server" CssClass="form-control form"
                                                    AutoFormat="True" FieldType="Percent"></Eska:IntegerField>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvDepositPercent" ErrorMessage="Deposit % is required"
                                                    ControlToValidate="intDepositPercent" Enabled="false" ValidationGroup="save"
                                                    SetFocusOnError="true" meta:resourceKey="rfvDepositPercentResource1" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceDepositPercent" runat="server" Enabled="false"
                                                    CalloutPosition="Left" TargetControlID="rfvDepositPercent">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:CompareValidator ID="cvDepositPercent" runat="server" ControlToValidate="intDepositPercent"
                                                    ValueToCompare="100" Type="Double" Operator="LessThanEqual" ValidationGroup="save"
                                                    ErrorMessage="Deposit % can't exceed 100%" meta:resourceKey="cvDepositPercentResource1" CssClass="error-control">*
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
                                        <asp:Label ID="lblPolicyNote" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblPolicyNoteResource1">Policy Note</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <Eska:MultiLineTextBox ID="txtPolicyNote" MaxLength="2048" runat="server"
                                                    CssClass="form-control form" meta:resourcekey="txtPolicyNoteResource1" Rows="2"></Eska:MultiLineTextBox>
                                                <asp:RequiredFieldValidator ID="rfvPolicyNote" Enabled="false" runat="server" ErrorMessage="Policy Note is required"
                                                    ControlToValidate="txtPolicyNote" ValidationGroup="save" meta:resourcekey="rfvPolicyNoteResource" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcePolicyNote" runat="server" CalloutPosition="Right"
                                                    TargetControlID="rfvPolicyNote" Enabled="true">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCollector" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCollectorResource1">Collector</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggCollector" runat="server" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblRenewalNote" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblRenewalNoteResource1">Renewal Note</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <Eska:MultiLineTextBox ID="txtRenewalNote" runat="server" CssClass="form-control form-des" Rows="2"
                                                    ReadOnly="true" TabIndex="-1" MaxLength="2048" meta:resourcekey="lblRenewalNoteResource1"></Eska:MultiLineTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdMinPremium">
                                        <asp:Label ID="lblMinPremium" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblMinPremiumResource1">Min. Premium</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtMinPremium" runat="server" CssClass="form-control form"
                                                    AutoFormat="True" FieldType="NegativeCurrency" meta:resourcekey="txtMotorSumInsuredResource1"></Eska:IntegerField>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvMinPremium" ErrorMessage="Min. Premium is requierd"
                                                    ControlToValidate="txtMinPremium" ValidationGroup="save" SetFocusOnError="true"
                                                    meta:resourceKey="rfvMinPremiumResource1" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceMinPremium" runat="server" CalloutPosition="Left"
                                                    TargetControlID="rfvMinPremium">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblAttachments" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblAttachmentsResource1">Attachments</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">

                                             <li class="input-group">
                                                <asp:FileUpload ID="fuAttachment" runat="server" CssClass="form-control form" onkeypress="return false;"
                                                    onkeydown="return false;" meta:resourcekey="fuAttachmentResource1"  accept=".pdf, .doc, .txt, .rtf, .xls, .xlsx, .jpg, .png, .docx, .msg" onchange="return CheckExtension(this);" ></asp:FileUpload>
                                                <label class="input-group-btn">
                                                     <asp:Button ID="btnAttachmentMore" OnClick="btnAttachmentMore_Click"
                                                    runat="server" CssClass="btn btn-primary btn-xs ctl-button" CausesValidation="False" Text="Attach More" meta:resourcekey="btnAttachmentMoreResource1"></asp:Button>
                                                   
                                                </label>
                                            </li>
                                           
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblParentPolicy" meta:resourcekey="lblParentPolicyresource1">Parent Policy</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggParentPolicy" runat="server" CssClass="form-control ajax-form"
                                                    DataTextField="SEGMENT_CODE" DataValueField="ID" Source="StoredProcedure" DataTable=""
                                                    FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggParentPolicyResource"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvParentPolicy" ControlToValidate="sggParentPolicy"
                                                    meta:resourcekey="rfvParentPolicyResource1" Enabled="false" ValidationGroup="save"
                                                    ErrorMessage="Parent Policy is required" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender CalloutPosition="Left" ID="vceParentPolicy" runat="server"
                                                    TargetControlID="rfvParentPolicy" Enabled="false">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblOfficeName" meta:resourcekey="lblOfficeNameResource1"> Office Name </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList runat="server" ID="ddlOfficeName" ReadOnly="true" TabIndex="-1"
                                                    CssClass="form-control form-req" AddEmptyItem="true">
                                                </Eska:DropDownList>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvOfficeName" ControlToValidate="ddlOfficeName"
                                                    ErrorMessage="Office Name is required" ValidationGroup="save" SetFocusOnError="true"
                                                    meta:Resourcekey="rfvOfficeNameResource1" CssClass="error-control">*
                                                </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceOfficeName" TargetControlID="rfvOfficeName"
                                                    CalloutPosition="Left">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblInsured_Business" meta:resourceKey="lblInsured_Business">Insured Business</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox MaxLength="100" runat="server" CssClass="form-control form" ID="txtInsuredBusiness"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessChannel" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBusinessChannelResource1">Business Channel</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggBusinessChannel" runat="server" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" meta:resourcekey="sggBusinessChannelResource1">
                                                </Eska:SuggestTextBox>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvBusinessChannel" ErrorMessage="Business channel is required"
                                                    ControlToValidate="sggBusinessChannel" ValidationGroup="save" Enabled="false"
                                                    SetFocusOnError="true" meta:resourceKey="rfvBusinessChannelResource1" CssClass="error-control">*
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
                                        <asp:Label ID="lblSumInsuredLC" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSumInsuredLCResource1">Sum Insured LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSumInsuredLC" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtSumInsuredLCResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblGrossPremiumLC" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblGrossPremiumLCResource1">Gross Premium LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtGrossPremiumLC" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtGrossPremiumLCResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTotalFeesLC" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblTotalFeesLCResource1">Total Fees LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtTotalFeesLC" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtTotalFeesLCResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCommissionLC" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCommissionLCResource1">Commission LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCommissionLC" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtCommissionLCResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblNetPremiumLC" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblNetPremiumLCResource1">Net Premium LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtNetPremiumLC" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtNetPremiumLCResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblOSPremium" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblOSPremiumResource1">OS Premium</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtOSPremium" runat="server" ReadOnly="true" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblOSPremiumLC" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblOSPremiumLCResource1">OS Premium LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtOSPremiumLC" runat="server" ReadOnly="true" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblOSCommission" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblOSCommissionResource1">OS Commission</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtOSCommission" runat="server" ReadOnly="true" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblOSCommissionLC" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblOSCommissionLCResource1">OS Commission LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtOSCommissionLC" runat="server" ReadOnly="true" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTopLocationInterest" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblTopLocationInterestResource1">Top Location</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtTopLocationSubject" TabIndex="-1" runat="server" ReadOnly="True" CssClass="form-control form-des" meta:resourcekey="txtTopLocationSubjectResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTopLocationSI" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblTopLocationSIResource1">Top Location SI</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtTopLocationSI" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtTopLocationSIResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblDescription" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblDescriptionResource1">Description</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtDescription" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtDescriptionResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInwardSI" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInwardSIResource1">Original SI</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInwardSI" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtInwardSIResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblQuotationNo" meta:resourcekey="lblQuotationNoResource1">Quotation No.</asp:Label>
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblConveredPolicyNo" meta:resourceKey="lblConveredPolicyNoResource1">Policy No.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtQuotationNo" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-control form-des" meta:resourcekey="txtQuotationNoResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblCreatedby" meta:resourceKey="lblCreatedbyResource1">Created by</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtcreatedby" TabIndex="-1" ReadOnly="true"
                                                    CssClass="form-control form-des"> </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblCreateddate" meta:resourceKey="lblCreateddateResource1">Creation Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" CssClass="form-control form-des" ID="txtCreateddate" ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblModifiedby" meta:resourceKey="lblModifiedbyResource1">Modified by</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtmodifiedby" TabIndex="-1" ReadOnly="true"
                                                    CssClass="form-control form-des"> </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblModificationDate" meta:resourceKey="lblModificationDateResource1">Modification Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" CssClass="form-control form-des" ID="txtModificationDate" ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" id="trInwardPrem" runat="server">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblInwardPrem" meta:resourceKey="lblInwardPremResource1"> Inward Premium </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtInwardPrem" CssClass="form-control form-des" ReadOnly="true" TabIndex="-1"> </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblInwardCom" meta:resourceKey="lblInwardComResource1"> Inward Commission </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField runat="server" ID="txtInwardCom" FieldType="Percent" CssClass="form-control form-des"
                                                    ReadOnly="true" TabIndex="-1">
                                                </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblcalculate" meta:resourcekey="lblcalculateResource">Number Of Days.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtCalculateExpiry" runat="server" CssClass="form-control form" MaxLength="4">
                                                </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdBranchCurrency">
                                        <asp:Label ID="lblBranchCurrency" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBranchCurrencyResource1">Branch Ex-Rate </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <uc2:Currency ID="curBranchExRate" runat="server" CssClass="form-control form-req"
                                                    ExrateErrorMessage="Exchange Rate is required" ValidationGroup="save" CalloutPosition="Left"
                                                    CurrencyRequired="true"></uc2:Currency>
                                                <asp:HiddenField runat="server" ID="hfExrateBranch" Value="0" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:CheckBox ID="cbFrontingPolicy" runat="server" Visible="false" Text="Fronting Policy" CssClass="lst-check checkbox-inline"
                                            meta:resourcekey="cbFrontingPolicyResource1" />
                                        <asp:CheckBox ID="chkIncludeInProd" runat="server" Text="Include In Production" meta:resourcekey="chkIncludeInProdResource1"
                                            CssClass="lst-check checkbox-inline" AutoPostBack="False" Visible="false"></asp:CheckBox>
                                        <asp:CheckBox ID="cbApplyDeclarationRI" runat="server" Text="Apply Declaration RI" meta:resourcekey="cbApplyDeclarationRIResource1"
                                                             CssClass="lst-check checkbox-inline"  AutoPostBack="False" Visible="false" ></asp:CheckBox>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblAppSource" meta:resourcekey="lblAppSourceResource1">Source
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtAppSource" runat="server" CssClass="form-control form-des" ReadOnly="true"> </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSalesType" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSalestypeResource">Sales Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSalesType" runat="server" CssClass="form-control form" AddEmptyItem="true">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPropertyLocation" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPropertyLocationResource1">Location</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlPropertyLocation" runat="server" CssClass="form-control form" AddEmptyItem="true">
                                                </Eska:DropDownList>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvPropertyLocation" ErrorMessage="Property Location is required"
                                                    ControlToValidate="ddlPropertyLocation" ValidationGroup="save" Enabled="false"
                                                    SetFocusOnError="true" meta:resourceKey="rfvPropertyLocationResource1" CssClass="error-control">*
                                                </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcePropertyLocation" runat="server" Enabled="false"
                                                    CalloutPosition="Left" TargetControlID="rfvPropertyLocation">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblIntrestCount" meta:resourceKey="lblIntrestCountReasource1"> Interests Count </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInterestCount" runat="server" CssClass="form-control form-des" ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdlbMarketingCost" runat="server">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblMarketingCost" meta:resourceKey="lblMarketingCostReasource1"> Marketing Cost </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="tdtxtMarketingCost" runat="server">
                                            <li>
                                                <Eska:IntegerField ID="txtMarketingCost" FieldType="Currency" runat="server" CssClass="form-control form"
                                                    MaxLength="18">
                                                </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdlbMarketingCostLC" runat="server">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblMarketingCostLC" meta:resourceKey="lblMarketingCostLCReasource1"> Marketing Cost LC </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="tdtxtMarketingCostLC" runat="server">
                                            <li>
                                                <Eska:IntegerField ID="txtMarketingCostLC" FieldType="Currency" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="true" MaxLength="18">
                                                </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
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
                                                    SetFocusOnError="true" meta:resourceKey="rfvPolicyDaysResource1"  CssClass="error-control" Display="Dynamic">*
                                                </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcePolicyDays" runat="server" Enabled="false"
                                                    CalloutPosition="Right" TargetControlID="rfvPolicyDays">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdPromotionCode">
                                              <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblPromotionCode" meta:resourcekey="lblPromotionCodeResource1">Promotion Code
                                        </asp:Label>
                                         <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                  <asp:TextBox ID="txtPromotionCode" runat="server" CssClass="form-control"
                                                    > </asp:TextBox>
                                                </li>
                                            </ul>
                                    </div>


                                      <asp:Panel runat="server" ID="pnlTrade">
                                     <div class="form-group col-md-4" runat="server" id="Div1">
                                        <asp:Label ID="lblMAX_BYR_SALES" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblMax_BYR_SALESResource1"> Max Buyers Sales</asp:Label>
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
                                        <asp:Label ID="lblMAX_BYR_FCL" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblMAX_BYR_FCLResource1"> Max Buyer Facility</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtMAX_BYR_FCL" runat="server" CssClass="form-control form-req"
                                                    AutoFormat="True" FieldType="NegativeCurrency" meta:resourcekey="txtMotorSumInsuredResource1"></Eska:IntegerField>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvMAX_BYR_FCL" ErrorMessage="Max Buyer Facility is requierd"
                                                    ControlToValidate="txtMAX_BYR_FCL" ValidationGroup="save" SetFocusOnError="true"
                                                    meta:resourceKey="rfvMinPremiumResource1" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcMAX_BYR_FCL" runat="server" CalloutPosition="Left"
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
                                                <AJAX:ValidatorCalloutExtender ID="vcMAX_TOT_FCL" runat="server" CalloutPosition="Right"
                                                    TargetControlID="rfvMAX_TOT_FCL">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>

                                     <div class="form-group col-md-4" runat="server" id="Div4">
                                        <asp:Label ID="lblCLM_STOP_LOSS" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCLM_STOP_LOSSResource1">Claim Stop Loss</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                               <%-- <Eska:IntegerField ID="txtCLM_STOP_LOSS" runat="server" CssClass="form-control form-req"
                                                    AutoFormat="True" FieldType="NegativeCurrency" meta:resourcekey="txtMotorSumInsuredResource1"></Eska:IntegerField>--%>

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
                                                <AJAX:ValidatorCalloutExtender ID="vcCLM_STOP_LOSS_VAL" runat="server" CalloutPosition="Left"
                                                    TargetControlID="rfvCLM_STOP_LOSS_VAL">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>

                                    </asp:Panel>
                                     
                                    <!-- .......... -->

                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4" id="tdRelatedpolicyNo" runat="server">
                                        <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblRelatedpolicyNo" meta:resourcekey="lblRelatedpolicyNoResource1">Related Policy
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

                                <uc3:Flex ID="ucFlex" runat="server" />

                                <div class="row form-row">
                                    <div class="form-group col-md-12">
                                        <asp:Label ID="lblPosted" runat="server" CssClass="Flag" meta:resourcekey="lblPostedResource1">POSTED</asp:Label>
                                        <asp:Label ID="lblPrinted" runat="server" CssClass="Flag" meta:resourcekey="lblPrintedResource1">PRINTED</asp:Label>
                                        <asp:Label ID="lblReinsured" runat="server" CssClass="Flag" meta:resourcekey="lblReinsuredResource1">REINSURED</asp:Label>
                                        <asp:Label ID="lblClaimed" runat="server" CssClass="Flag" meta:resourcekey="lblClaimedResource1">CLAIMED</asp:Label>
                                        <asp:Label ID="lblEndorsed" runat="server" CssClass="Flag" meta:resourcekey="lblEndorsedResource1">ENDORSED</asp:Label>
                                        <asp:Label ID="lblCancelled" runat="server" CssClass="Flag" meta:resourcekey="lblCancelledResource1">CANCELLED</asp:Label>
                                        <asp:Label ID="lblFreezed" runat="server" CssClass="Flag" Visible="False" meta:resourcekey="lblFreezedResource1">FREEZED</asp:Label>
                                        <asp:Label ID="lblRenewed" runat="server" CssClass="Flag" meta:resourcekey="lblRenewedResource1">RENEWED</asp:Label>
                                        <asp:Label ID="lblCalculated" runat="server" CssClass="Flag" meta:resourcekey="lblCalculatedResource1">CALCULATED</asp:Label>
                                        <asp:Label ID="lblConverted" runat="server" CssClass="Flag" meta:resourcekey="lblConvertedResource1">CONVERTED</asp:Label>
                                        <asp:Label ID="lblVIPCustomer" runat="server" CssClass="VipFlag" meta:resourcekey="lblVIPCustomerResource1">VIP</asp:Label>
                                    </div>
                                </div>
                                <div class="box-footer">                                    
                                    <asp:Button ID="btnShow" runat="server" CssClass="btn btn-primary btn-xs pull-right" Style="display: none"></asp:Button>
                                    <asp:Button ID="btnConfirmAttachments" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Confirm Attachments"
                                        ValidationGroup="EntryGroup" Visible="False" Enabled="False" OnClick="btnConfirmAttachments_Click"
                                        meta:resourcekey="btnConfirmAttachmentsResource1" />
                                    <asp:Button ID="btnPolicyUpdate" OnClick="btnPolicyUpdate_Click" runat="server"
                                        CssClass="btn btn-primary btn-xs pull-right" Text="Update" ValidationGroup="save" meta:resourcekey="btnPolicyUpdateResource1"></asp:Button>
                                    <asp:Button ID="btnPolicySave" OnClick="btnPolicySave_Click" runat="server"
                                        CssClass="btn btn-primary btn-xs pull-right" Text="Save" ValidationGroup="save" meta:resourcekey="btnPolicySaveResource1"></asp:Button>
                                    <Eska:BallonToolTip ID="BallonExt" runat="server" ShowToolTip="false" TargetControlID="btnPolicySave"
                                        ToolTipText="To save your changes  please click save " />
                                    <asp:Button ID="btnShowLR" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Loss Ratio"
                                        CausesValidation="false" meta:resourcekey="btnShowLRResource1" OnClick="btnShowLR_Click"></asp:Button>
                                </div>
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
                                    <h3 class="box-title"><span>
                                        <asp:Label ID="lblInsuredAndAgentBind" runat="server" meta:resourcekey="lblInsuredAndAgentBindResource1">Insured And Agent Bind</asp:Label>
                                    </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="row form-row">
                                        <div class="form-group col-md-12">
                                            <asp:Label ID="lblInsuredAccountNo" CssClass="control-label col-sm-4 col-xs-12" runat="server" meta:resourcekey="lblInsuredAccountNoResource1">Insured</asp:Label>
                                            <ul class="input-group col-sm-8 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtBindCustomerName" runat="server" CssClass="form-control form-des"
                                                        MaxLength="80" ReadOnly="True" meta:resourcekey="txtBindCustomerNameResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-12">
                                            <asp:Label ID="lblInsuredProffesion" CssClass="control-label col-sm-4 col-xs-12" runat="server" meta:resourcekey="lblInsuredProffesionResource1">Insured Proffesion</asp:Label>
                                            <ul class="input-group col-sm-8 col-xs-12">
                                                <li>
                                                    <Eska:SuggestTextBox ID="sggBindProffesion" runat="server" CssClass="form-control ajax-form"
                                                        DataTextField="NAME" DataValueField="ID" Source="StoredProcedure" DataTable=""
                                                        FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggBindProffesionResource1"
                                                        OnChange="" OrderBy="" SQLQuery="" />
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-12">
                                            <asp:Label ID="lblInsuredAddress" CssClass="control-label col-sm-4 col-xs-12" runat="server" meta:resourcekey="lblInsuredAddressResource1">Insured Address</asp:Label>
                                            <ul class="input-group col-sm-8 col-xs-12">
                                                <li>
                                                    <Eska:MultiLineTextBox ID="txtBindAddress" runat="server" CssClass="form-control form"
                                                        MaxLength="1024" meta:resourcekey="txtBindAddressResource1" Rows="1"></Eska:MultiLineTextBox>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-12">
                                            <asp:Label ID="lblBindAgentType" CssClass="control-label col-sm-4 col-xs-12" runat="server" meta:resourcekey="lblBindAgentTypeResource1">Agent Type</asp:Label>
                                            <ul class="input-group col-sm-8 col-xs-12">
                                                <li>
                                                    <Eska:DropDownList ID="ddlBindAgentType" runat="server" CssClass="form-control form"
                                                        AddEmptyItem="True" AutoPostBack="True" OnSelectedIndexChanged="ddlBindAgentType_SelectedIndexChanged"
                                                        meta:resourcekey="ddlBindAgentTypeResource1">
                                                    </Eska:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-12">
                                            <asp:Label ID="lblBindAgent" CssClass="control-label col-sm-4 col-xs-12" runat="server" meta:resourcekey="lblBindAgentResource1">Agent</asp:Label>
                                            <asp:Label ID="lblBindBroker" CssClass="control-label col-sm-4 col-xs-12" runat="server" Visible="false" meta:resourcekey="lblBindBrokerResource1">Broker</asp:Label>
                                            <asp:Label ID="lblBindSalesPerson" CssClass="control-label col-sm-4 col-xs-12" runat="server" Visible="false" meta:resourcekey="lblBindSalesPersonResource1">Sales Person</asp:Label>
                                            <ul class="input-group col-sm-8 col-xs-12">
                                                <li>
                                                    <Eska:SuggestTextBox ID="sggBindAgent" runat="server" CssClass="form-control ajax-form"
                                                        OnTextChange="sggBindAgent_TextChange" AutoPostBack="true" DataTextField="NAME,SEGMENT_CODE,NAME2"
                                                        DataValueField="ID" Source="StoredProcedure" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                        meta:resourcekey="sggBindAgentResource1" OnChange="" OrderBy="" SQLQuery="" />
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <div class="box-footer">
                                    <asp:Button ID="btnCancelBind" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Cancel"
                                        CausesValidation="False" meta:resourcekey="btnCancelBindResource1" />
                                    <asp:Button ID="btnBind" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Save" ValidationGroup="BindEntry"
                                        OnClick="btnBind_Click" meta:resourcekey="btnBindResource1" />
                                </div>
                            </div>
                            <!-- /.box -->
                        </div>
                    </div>
                </asp:Panel>
                <uc7:NewInsured ID="ucNewInsured" runat="server" />
                <uc8:NewBeneficiary ID="ucNewBeneficiary" runat="server" />
                <uc9:LossRatio ID="ucLossRatio" runat="server" />
            </ContentTemplate>
            <Triggers>
                <%--<asp:PostBackTrigger ControlID="btnPolicySave" />--%>
                <asp:PostBackTrigger ControlID="btnPolicyUpdate" />
                <asp:PostBackTrigger ControlID="btnAttachmentMore" />
            </Triggers>
        </asp:UpdatePanel>
        <div class="row">
            <div class="col-md-12">
                <div class="box-body">
                    <div class="row form-row">
                        <div class="form-group col-md-12">
                            <asp:UpdatePanel runat="server" ID="upPlcShares" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <AJAX:TabContainer runat="server" ID="tcPLCshares" ActiveTabIndex="0">
                                        <AJAX:TabPanel ID="tpPolicyInuredEntry" runat="server" HeaderText="Insureds" TabIndex="0"
                                            meta:resourcekey="tpPolicyInuredEntryResource">
                                            <HeaderTemplate>
                                                <asp:Label ID="lblInsureds" runat="server">Insureds</asp:Label>
                                            </HeaderTemplate>
                                            <ContentTemplate>
                                                <asp:UpdatePanel runat="server" ID="upPlcInsured" RenderMode="Inline" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <div class="box box-blue box-solid">
                                                            <div class="box-header with-border">
                                                                <h3 class="box-title">
                                                                    <span>
                                                                        <asp:Label ID="lblPolicyInsuredList" runat="server" meta:resourceKey="lblPolicyInsuredListResource1">Policy Insured List</asp:Label>
                                                                    </span>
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
                                                                                    <Eska:GridView ID="gvPolicyInsureds" runat="server" AllowPaging="True" AutoGenerateColumns="False"
                                                                                        CssClass="new-grid" DataKeyNames="ID,FCS_CST_ID" GridContainer="tdPolicyInsureds"
                                                                                        meta:resourceKey="gvPolicyInsuredsResource1" OnPageIndexChanging="gvPolicyInsureds_PageIndexChanging"
                                                                                        OnSelectedIndexChanging="gvPolicyInsureds_SelectedIndexChanging" RowHoverCssClass="HoverRow"
                                                                                        RowHoverTitle="click insured to edit" ShowCheckBox="True">
                                                                                        <Columns>
                                                                                              <asp:BoundField>
                                                                                                <HeaderStyle Width="2%" />
                                                                                                      <ItemStyle Width="2%" />  
                                                                                                         </asp:BoundField>
                                                                                                             
                                                                                            <asp:TemplateField HeaderText="Insured" meta:resourceKey="BoundCustomerNameResource">
                                                                                                <ItemTemplate>
                                                                                                    <%#Eval("Customer"+this.GetName)%>
                                                                                                </ItemTemplate>
                                                                                                <HeaderStyle Width="37%" />
                                                                                                <ItemStyle Width="37%" />
                                                                                            </asp:TemplateField>
                                                                                            <asp:BoundField DataField="SHARE_PER" HeaderText="Share %" meta:resourceKey="BoundSHARE_PERResource">
                                                                                                <HeaderStyle Width="15%" />
                                                                                                <ItemStyle Width="15%" HorizontalAlign="Right" />
                                                                                            </asp:BoundField>
                                                                                            <asp:BoundField DataField="NOTES" HeaderText="Note" meta:resourceKey="BoundNOTESResource">
                                                                                                <HeaderStyle Width="46%" />
                                                                                                <ItemStyle Width="46%" />
                                                                                            </asp:BoundField>
                                                                                        </Columns>
                                                                                        <SelectedRowStyle CssClass="SelectedRow" />
                                                                                    </Eska:GridView>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <asp:Panel ID="pnlPolicyInsuredsEntry" runat="server" meta:resourcekey="pnlPolicyInsuredsEntryResource1">

                                                            <div class="box box-blue box-solid">
                                                                <div class="box-header with-border">
                                                                    <h3 class="box-title"><span>
                                                                        <asp:Label ID="lblPolicyInsuredEntry" runat="server" meta:resourceKey="lblPolicyInsuredEntryResource1">Policy Insured  Entry</asp:Label>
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
                                                                            <asp:Label ID="lblInsured" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourceKey="lblInsuredResource1">Insured</asp:Label>
                                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                                <li>
                                                                                    <Eska:SuggestTextBox ID="sggEntryInsured" runat="server" AutoPostBack="True" CssClass="form-control ajax-form-req"
                                                                                        DataTable="" DataTextField="SEGMENT_CODE, NAME,NAME2" DataValueField="ID" FilterBy=""
                                                                                        FilterMode="AnyWhere" meta:resourceKey="sggEntryInsuredResource1" OnChange=""
                                                                                        OnTextChange="sggEntryInsured_TextChange" OrderBy="" Source="StoredProcedure"
                                                                                        SpName="" SpParameters="" SQLQuery="">
                                                                                    </Eska:SuggestTextBox>
                                                                                    <asp:RequiredFieldValidator ID="rfvEntryInsured" runat="server" ControlToValidate="sggEntryInsured"
                                                                                        ErrorMessage="Insured is required" meta:resourceKey="rfvEntryInsuredResource1"
                                                                                        ValidationGroup="insured" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                                    <AJAX:ValidatorCalloutExtender ID="vceEntryInsured" runat="server" Enabled="True"
                                                                                        TargetControlID="rfvEntryInsured">
                                                                                    </AJAX:ValidatorCalloutExtender>
                                                                                </li>
                                                                            </ul>
                                                                        </div>
                                                                        <div class="form-group col-md-4">
                                                                            <asp:Label ID="lblShare" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourceKey="lblShareResource1">Share %</asp:Label>

                                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                                <li>
                                                                                    <Eska:IntegerField ID="txtInsuredPercentage" runat="server" CssClass="form-control form-req" FieldType="Percent"
                                                                                        meta:resourceKey="txtInsuredPercentageResource1"></Eska:IntegerField>
                                                                                    <asp:RequiredFieldValidator ID="rfvInsuredPercentage" runat="server" ControlToValidate="txtInsuredPercentage"
                                                                                        ErrorMessage="Insured Share is required" meta:resourceKey="rfvInsuredPercentageResource1"
                                                                                        ValidationGroup="insured" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                                    <AJAX:ValidatorCalloutExtender ID="vceInsuredPercentage" runat="server" Enabled="True"
                                                                                        TargetControlID="rfvInsuredPercentage">
                                                                                    </AJAX:ValidatorCalloutExtender>
                                                                                </li>
                                                                            </ul>
                                                                        </div>
                                                                        <div class="form-group col-md-4">
                                                                            <asp:Label ID="lblAccountNo" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourceKey="lblAccountNoResource1">Account No.</asp:Label>
                                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                                <li>
                                                                                    <Eska:SuggestTextBox ID="sggChartOfAccount" runat="server" CssClass="form-control ajax-form-req"
                                                                                        DataTable="" DataTextField="ID, NAME,NAME2" DataValueField="ID" FilterBy="" FilterMode="AnyWhere"
                                                                                        meta:resourceKey="sggEntryInsuredResource1" OnChange="" OrderBy="" Source="StoredProcedure"
                                                                                        SpName="" SpParameters="" SQLQuery="" Visible="False">
                                                                                    </Eska:SuggestTextBox>
                                                                                    <asp:TextBox ID="txtInsuredAccountNo" runat="server" CssClass="form-control form-des" meta:resourceKey="txtInsuredAccountNoResource1"
                                                                                        TabIndex="-1"></asp:TextBox>
                                                                                    <asp:HiddenField ID="hfInsuredAccountNo" runat="server" />
                                                                                    <asp:RequiredFieldValidator ID="rfvInsuredCOA" runat="server" ControlToValidate="sggChartOfAccount"
                                                                                        Enabled="False" ErrorMessage="Account no. is required" meta:resourceKey="rfvInsuredCOAResource1"
                                                                                        ValidationGroup="insured" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                                                    <AJAX:ValidatorCalloutExtender ID="vceInsuredCOA" runat="server" CalloutPosition="Left"
                                                                                        Enabled="True" TargetControlID="rfvInsuredCOA">
                                                                                    </AJAX:ValidatorCalloutExtender>
                                                                                </li>
                                                                            </ul>
                                                                        </div>
                                                                    </div>
                                                                    <div class="row form-row">
                                                                        <div class="form-group col-md-12">
                                                                            <asp:Label ID="lblNote" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourceKey="lblNoteResource1">Note</asp:Label>
                                                                            <ul class="input-group col-sm-10 col-xs-12">
                                                                                <li>
                                                                                    <Eska:MultiLineTextBox ID="txtInsuredNote" MaxLength="500" runat="server" CssClass="form-control form"
                                                                                        meta:resourceKey="txtInsuredNoteResource1" Rows="1"></Eska:MultiLineTextBox>
                                                                                </li>
                                                                            </ul>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="box-footer">
                                                                    <asp:Button ID="btnInsuredSave" runat="server" CssClass="btn btn-primary btn-xs pull-right" meta:resourceKey="btnInsuredSaveResource1"
                                                                        OnClick="btnInsuredSave_Click" Text="Next" ValidationGroup="insured" />
                                                                    <asp:Button ID="btnInsuredUpdate" runat="server" CssClass="btn btn-primary btn-xs pull-right" meta:resourceKey="btnInsuredUpdateResource1"
                                                                        OnClick="btnInsuredUpdate_Click" Text="Next" ValidationGroup="insured" />
                                                                </div>
                                                            </div>
                                                            <!-- /.box -->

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
                                            <HeaderTemplate>
                                                <asp:Label ID="lblAgents" runat="server">Agents</asp:Label>
                                            </HeaderTemplate>
                                            <ContentTemplate>
                                                <asp:UpdatePanel runat="server" RenderMode="Inline" ID="upPlcAgent" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <div id="DivgvPolicyAgent" style="display: none" runat="server">

                                                            <div class="box box-blue box-solid">
                                                                <div class="box-header with-border">
                                                                    <h3 class="box-title">
                                                                        <span>
                                                                            <asp:Label ID="lblPolicyAgentsList" runat="server" meta:resourcekey="lblPolicyAgentsListResource1">Policy Agents List</asp:Label></h1>
                                                                        </span>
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
                                                                                        <Eska:GridView ID="gvPolicyAgents" runat="server" CssClass="new-grid" RowHoverTitle="click agent to edit"
                                                                                            RowHoverCssClass="HoverRow" OnSelectedIndexChanging="gvPolicyAgents_SelectedIndexChanging"
                                                                                            AutoGenerateColumns="False" DataKeyNames="ID,FCS_CST_ID" ShowCheckBox="True"
                                                                                            GridContainer="tdPolicyAgents" AllowPaging="True" OnPageIndexChanging="gvPolicyAgents_PageIndexChanging"
                                                                                            meta:resourcekey="gvPolicyAgentsResource1">
                                                                                            <Columns>
                                                                                                 <asp:BoundField>
                                                                                                   <HeaderStyle Width="2%" />
                                                                                                       <ItemStyle Width="2%" />  
                                                                                                              </asp:BoundField>
                                                                                                <asp:TemplateField HeaderText="Agent" meta:resourcekey="BoundCustomerNameResource1">
                                                                                                    <ItemTemplate>
                                                                                                        <%#Eval("Customer"+this.GetName)%>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle Width="38%"></ItemStyle>
                                                                                                    <HeaderStyle Width="38%"></HeaderStyle>
                                                                                                </asp:TemplateField>
                                                                                                <asp:BoundField DataField="SHARE_PER" HeaderText="Share %" meta:resourcekey="BoundSHARE_PERResource1">
                                                                                                    <ItemStyle Width="15%" HorizontalAlign="Right"></ItemStyle>
                                                                                                    <HeaderStyle Width="15%"></HeaderStyle>
                                                                                                </asp:BoundField>
                                                                                                <asp:BoundField DataField="COMM_PER" HeaderText="Agent Comm %" meta:resourcekey="BoundCOMM_PERResource">
                                                                                                    <ItemStyle Width="15%" HorizontalAlign="Right"></ItemStyle>
                                                                                                    <HeaderStyle Width="15%"></HeaderStyle>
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

                                                            <asp:Panel ID="pnlPolicyAgentsEntry" runat="server" meta:resourcekey="pnlPolicyAgentsEntryResource1">

                                                                <div class="box box-blue box-solid">
                                                                    <div class="box-header with-border">
                                                                        <h3 class="box-title"><span>
                                                                            <asp:Label ID="lblPolicyAgentsEntry" runat="server" meta:resourcekey="lblPolicyAgentsEntryResource1">Policy Agents  Entry</asp:Label></h1>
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
                                                                                <asp:Label ID="lblAgent_PolicyAgentsEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgent_PolicyAgentsEntryResource1">Agent</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <Eska:SuggestTextBox ID="sggEntryAgent" runat="server" CssClass="form-control ajax-form-req"
                                                                                            AutoPostBack="True" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                                                            OnTextChange="sggEntryAgent_TextChange" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                                                            meta:resourcekey="sggEntryAgentResource1" OnChange="" OrderBy="" SQLQuery="">
                                                                                        </Eska:SuggestTextBox>
                                                                                        <asp:RequiredFieldValidator ID="rfvEntryAgent" runat="server" ValidationGroup="agent" ControlToValidate="sggEntryAgent"
                                                                                            ErrorMessage="Agent is required" meta:resourcekey="rfvEntryAgentResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceEntryAgent" runat="server" TargetControlID="rfvEntryAgent"
                                                                                            Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblShare_PolicyAgentsEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblShare_PolicyAgentsEntryResource1">Share %</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <Eska:IntegerField ID="txtAgentShare" runat="server" CssClass="form-control form-req"
                                                                                            FieldType="Percent" meta:resourcekey="txtAgentShareResource1"></Eska:IntegerField>
                                                                                        <asp:RequiredFieldValidator
                                                                                            ID="rfvAgentShare" runat="server" ValidationGroup="agent" ControlToValidate="txtAgentShare"
                                                                                            ErrorMessage="Agent Share is required" meta:resourcekey="rfvAgentShareResource1" CssClass="error-control">*
                                                                                        </asp:RequiredFieldValidator><asp:CompareValidator ID="cvSharePercent" runat="server"
                                                                                            ControlToValidate="txtAgentShare" ValueToCompare="100" Type="Currency" Operator="LessThanEqual"
                                                                                            ValidationGroup="agent" ErrorMessage="Share % can't exceed 100%" CssClass="error-control">*
                                                                                        </asp:CompareValidator>
                                                                                        <AJAX:ValidatorCalloutExtender
                                                                                            ID="vceAgentShare" runat="server" TargetControlID="rfvAgentShare" Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceSharePercent" runat="server" TargetControlID="cvSharePercent"
                                                                                            Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblAccountNo_PolicyAgentsEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountNo_PolicyAgentsEntryResource1">Account No.</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <asp:TextBox ID="txtAgentAccountNo" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                                            meta:resourcekey="txtAgentAccountNoResource1"></asp:TextBox><asp:HiddenField ID="hfAgentAccountNo"
                                                                                                runat="server" />
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="row form-row">
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblAgentComm_PolicyAgentsEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentComm_PolicyAgentsEntryResource1">Agent Comm %</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <Eska:IntegerField ID="txtAgentCommPercent" runat="server" CssClass="form-control form-req"
                                                                                            FieldType="Percent" OnTextChanged="txtAgentCommPercent_TextChanged" meta:resourcekey="txtAgentCommPercentResource1"
                                                                                            AutoPostBack="True"></Eska:IntegerField>
                                                                                        <asp:RequiredFieldValidator ID="rfvAgentCommPercent" runat="server" ControlToValidate="txtAgentCommPercent"
                                                                                            ErrorMessage="Agent Commission Percent is required" Display="Dynamic" ValidationGroup="agent"
                                                                                            meta:resourcekey="rfvAgentCommPercentResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                                        <asp:CompareValidator ID="cvAgentCommPercent" runat="server" ErrorMessage="Agent commission percent should be greater than 0%"
                                                                                            ValueToCompare="0" Operator="GreaterThan" Enabled="true" Display="Dynamic" ValidationGroup="agent"
                                                                                            Type="Double" ControlToValidate="txtAgentCommPercent" meta:resourcekey="cvAgentCommPercentResource1" CssClass="error-control">*</asp:CompareValidator>
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceAgentCommPercent" runat="server" TargetControlID="rfvAgentCommPercent"
                                                                                            Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceAgentCommPercent2" runat="server" TargetControlID="cvAgentCommPercent"
                                                                                            Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblCommissionAmount_PolicyAgentsEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCommissionAmount_PolicyAgentsEntryResource1">Commission Amount</asp:Label>

                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <Eska:IntegerField ID="txtCommissionAmount" runat="server" CssClass="form-control form-req"
                                                                                            AcceptDecimalPoint="True" DecimalMaxLength="18" IntegerMaxLength="3" FieldType="Currency"
                                                                                            AutoPostBack="True" OnTextChanged="txtCommissionAmount_TextChanged" />
                                                                                        <asp:RequiredFieldValidator ID="rfvCommAmount" runat="server" ControlToValidate="txtCommissionAmount"
                                                                                            ErrorMessage="Agent Commission Amount is Required" Display="Dynamic" ValidationGroup="agent"
                                                                                            meta:resourcekey="rfvAgentCommPercentResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                                        <AJAX:ValidatorCalloutExtender runat="server" CalloutPosition="Right" ID="vceCommAmount"
                                                                                            TargetControlID="rfvCommAmount" Enabled="true">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblCommAmountLC" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCommAmountLCResource1">Comm. Amount LC</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <asp:TextBox ID="txtCommissionAmountLC" TabIndex="-1" runat="server"
                                                                                            ReadOnly="True" CssClass="form-control form-des" meta:resourcekey="txtCommissionAmountLCResource1"></asp:TextBox>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="row form-row">
                                                                            <div class="form-group col-md-12">
                                                                                <asp:Label ID="lblNote_PolicyAgentsEntry" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblNote_PolicyAgentsEntryResource1">Note</asp:Label>
                                                                                <ul class="input-group col-sm-10 col-xs-12">
                                                                                    <li>
                                                                                        <Eska:MultiLineTextBox ID="txtAgentNote" runat="server" CssClass="form-control form"
                                                                                            meta:resourcekey="txtAgentNoteResource1" MaxLength="500" Rows="1"></Eska:MultiLineTextBox>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                    <div class="box-footer">
                                                                        <asp:Button ID="btnAgentSave" OnClick="btnAgentSave_OnClick" runat="server" ValidationGroup="agent"
                                                                            CssClass="btn btn-primary btn-xs pull-right" Text="Next" meta:resourcekey="btnAgentSaveResource1"></asp:Button>
                                                                        <asp:Button ID="btnAgentUpdate" runat="server" OnClick="btnAgentUpdate_OnClick" ValidationGroup="agent"
                                                                            CssClass="btn btn-primary btn-xs pull-right" Text="Next" meta:resourcekey="btnAgentUpdateResource1" />
                                                                    </div>
                                                                    <!-- /.box -->
                                                                </div>

                                                            </asp:Panel>
                                                        </div>
                                                    </ContentTemplate>
                                                    <Triggers>
                                                        <asp:PostBackTrigger ControlID="ImgBtnExportAgent" />
                                                    </Triggers>
                                                </asp:UpdatePanel>
                                            </ContentTemplate>
                                        </AJAX:TabPanel>
                                        <AJAX:TabPanel ID="tpPolicyBeneficiary" runat="server" HeaderText="Beneficiaries"
                                            TabIndex="2" meta:resourcekey="tpPolicyBeneficiaryResource">
                                            <HeaderTemplate>
                                                <asp:Label ID="lblBeneficiaries" runat="server">Beneficiaries</asp:Label>
                                            </HeaderTemplate>
                                            <ContentTemplate>
                                                <asp:UpdatePanel runat="server" RenderMode="Inline" ID="upPlcBeneficiary" UpdateMode="Conditional">
                                                    <ContentTemplate>

                                                        <div class="box box-blue box-solid">
                                                            <div class="box-header with-border">
                                                                <h3 class="box-title">
                                                                    <span>
                                                                        <asp:Label ID="lblPolicyBeneficiariesList" runat="server" meta:resourcekey="lblPolicyBeneficiariesListResource1">Policy Beneficiaries List</asp:Label></h1>
                                                                    </span>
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
                                                                                    <Eska:GridView ID="gvPolicyBenefficiaies" runat="server" CssClass="new-grid" RowHoverTitle="click beneficiary to edit"
                                                                                        RowHoverCssClass="HoverRow" OnSelectedIndexChanging="gvPolicyBenefficiaies_SelectedIndexChanging"
                                                                                        AutoGenerateColumns="False" DataKeyNames="ID,FCS_CST_ID" ShowCheckBox="True"
                                                                                        GridContainer="tdPolicyBeneficiaries" AllowPaging="True" OnPageIndexChanging="gvPolicyBenefficiaies_PageIndexChanging"
                                                                                        meta:resourcekey="gvPolicyBenefficiaiesResource1">
                                                                                        <Columns>
                                                                                              <asp:BoundField>
                                                                                             <HeaderStyle Width="2%" />
                                                                                              <ItemStyle Width="2%" />  
                                                                                                 </asp:BoundField>
                                                                                            <asp:TemplateField HeaderText="Benefficiary" meta:resourcekey="BoundBenefficiaryResource">
                                                                                                <ItemTemplate>
                                                                                                    <%#Eval("Customer"+this.GetName)%>
                                                                                                </ItemTemplate>
                                                                                                <ItemStyle Width="37%"></ItemStyle>
                                                                                                <HeaderStyle Width="37%"></HeaderStyle>
                                                                                            </asp:TemplateField>
                                                                                            <asp:BoundField DataField="SHARE_PER" HeaderText="Share %" meta:resourcekey="BoundSHARE_PERResource2">
                                                                                                <ItemStyle Width="15%" HorizontalAlign="Right"></ItemStyle>
                                                                                                <HeaderStyle Width="15%"></HeaderStyle>
                                                                                            </asp:BoundField>
                                                                                            <asp:BoundField DataField="NOTES" HeaderText="Notes" meta:resourcekey="BoundNOTESResource2">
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


                                                        <asp:Panel ID="pnlPolicyBeneficiariesEntry" runat="server" meta:resourcekey="pnlPolicyBeneficiariesEntryResource1">

                                                            <div class="box box-blue box-solid">
                                                                <div class="box-header with-border">
                                                                    <h3 class="box-title"><span>
                                                                        <asp:Label ID="lblPolicyBeneficiariesEntry" runat="server" meta:resourcekey="lblPolicyBeneficiariesEntryResource1">Policy Beneficiaries Entry</asp:Label></h1>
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
                                                                            <asp:Label ID="lblBeneficiary" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBeneficiaryResource1">Beneficiary</asp:Label>
                                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                                <li>
                                                                                    <Eska:SuggestTextBox ID="sggEntryBeneficiary" runat="server" CssClass="form-control ajax-form-req"
                                                                                        AutoPostBack="True" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                                                        OnTextChange="sggEntryBeneficiary_TextChange" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                                                        meta:resourcekey="sggEntryBeneficiaryResource1" OnChange="" OrderBy="" SQLQuery="">
                                                                                    </Eska:SuggestTextBox>
                                                                                    <asp:RequiredFieldValidator ID="rfvEntryBeneficiary" runat="server" ValidationGroup="beneficiary" ControlToValidate="sggEntryBeneficiary"
                                                                                        ErrorMessage="Beneficiary is required" meta:resourcekey="rfvEntryBeneficiaryResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                                    <AJAX:ValidatorCalloutExtender ID="vceEntryBeneficiary" runat="server" TargetControlID="rfvEntryBeneficiary"
                                                                                        Enabled="True">
                                                                                    </AJAX:ValidatorCalloutExtender>
                                                                                </li>
                                                                            </ul>
                                                                        </div>
                                                                        <div class="form-group col-md-4">
                                                                            <asp:Label ID="lblShare_PolicyBeneficiariesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblShare_PolicyBeneficiariesEntryResource1">Share %</asp:Label>
                                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                                <li>
                                                                                    <Eska:IntegerField ID="txtBeneficaryPercentage" runat="server" CssClass="form-control form-req"
                                                                                        FieldType="Percent" meta:resourcekey="txtBeneficaryPercentageResource1"></Eska:IntegerField>
                                                                                    <AJAX:ValidatorCalloutExtender ID="vceBeneficaryPercentage" runat="server" TargetControlID="rfvBeneficaryPercentage"
                                                                                        Enabled="True">
                                                                                    </AJAX:ValidatorCalloutExtender>
                                                                                    <asp:RequiredFieldValidator ID="rfvBeneficaryPercentage" runat="server" ValidationGroup="beneficiary" ControlToValidate="txtBeneficaryPercentage"
                                                                                        ErrorMessage="Beneficary Share is required" meta:resourcekey="rfvBeneficaryPercentageResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                                </li>
                                                                            </ul>
                                                                        </div>
                                                                        <div class="form-group col-md-4">
                                                                            <asp:Label ID="lblAccountNo_PolicyBeneficiariesEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountNo_PolicyBeneficiariesEntryResource1">Account No.</asp:Label>
                                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                                <li>
                                                                                    <asp:TextBox ID="txtBeneficiaryAccountNo" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                                        meta:resourcekey="txtBeneficiaryAccountNoResource1"></asp:TextBox><asp:HiddenField
                                                                                            ID="hfBeneficiaryAccountNo" runat="server" />
                                                                                </li>
                                                                            </ul>
                                                                        </div>
                                                                    </div>
                                                                    <div class="row form-row">
                                                                        <div class="form-group col-md-12">
                                                                            <asp:Label ID="lblNotes_PolicyBeneficiariesEntry" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblNotes_PolicyBeneficiariesEntryResource1">Notes</asp:Label>
                                                                            <ul class="input-group col-sm-10 col-xs-12">
                                                                                <li>
                                                                                    <Eska:MultiLineTextBox ID="txtBeneficiaryNote" runat="server" CssClass="form-control form"
                                                                                        MaxLength="500" meta:resourcekey="txtBeneficiaryNoteResource1" Rows="1"></Eska:MultiLineTextBox>
                                                                                </li>
                                                                            </ul>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                                <div class="box-footer">
                                                                    <asp:Button ID="btnBeneficiarySave" OnClick="btnBeneficiarySave_Click" runat="server"
                                                                        ValidationGroup="beneficiary" CssClass="btn btn-primary btn-xs pull-right" Text="Next" meta:resourcekey="btnBeneficiarySaveResource1"></asp:Button>
                                                                    <asp:Button ID="btnBeneficiaryUpdate" OnClick="btnBeneficiaryUpdate_Click"
                                                                        runat="server" ValidationGroup="beneficiary" CssClass="btn btn-primary btn-xs pull-right" Text="Next"
                                                                        meta:resourcekey="btnBeneficiaryUpdateResource1"></asp:Button>
                                                                </div>
                                                                <!-- /.box -->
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
                                                <asp:Label ID="lblAttachmentsEntry" runat="server">Attachments</asp:Label>
                                            </HeaderTemplate>
                                            <ContentTemplate>
                                                <asp:UpdatePanel runat="server" ID="UpdatePanel1" RenderMode="Inline" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <asp:UpdatePanel runat="server" ID="upTransactionsList" RenderMode="Inline" UpdateMode="Conditional">
                                                            <ContentTemplate>
                                                                <asp:Panel ID="pnlTransactionsList" runat="server">
                                                                    <div class="box-body">
                                                                        <div class="row form-row">
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblTransaction" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourceKey="lblTransactionResource">Transaction</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <Eska:DropDownList ID="ddlTransactionsAttachments" runat="server" AddEmptyItem="true"
                                                                                            AutoPostBack="True" CssClass="form-control form" OnSelectedIndexChanged="ddlTransactionsAttachments_SelectedIndexChanged">
                                                                                            <asp:ListItem Text="" Value=""></asp:ListItem>
                                                                                            <asp:ListItem Text="Mark As Received" Value="1" meta:resourcekey="MarkAsRecievedResource"></asp:ListItem>
                                                                                        </Eska:DropDownList>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </asp:Panel>
                                                            </ContentTemplate>
                                                        </asp:UpdatePanel>
                                                        <asp:UpdatePanel ID="upPolicyAttachment" runat="server" UpdateMode="Conditional">
                                                            <ContentTemplate>

                                                                <div class="box box-blue box-solid">
                                                                    <div class="box-header with-border">
                                                                        <h3 class="box-title">
                                                                            <span>
                                                                                <asp:Label ID="Label79" runat="server" meta:resourcekey="Label79Resource1">Policy Attachments List</asp:Label></h1>
                                                                            </span>
                                                                        </h3>
                                                                        <div class="box-tools pull-right">
                                                                            <asp:LinkButton ID="ImgBtnAttachmentDelete" OnClick="ImgBtnAttachmentDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                                            <asp:LinkButton ID="ImgBtnAttachmentAdd" OnClick="ImgBtnAttachmentsAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                                            <asp:LinkButton ID="ImgBtnAttachmentPrint" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                                                            <asp:LinkButton ID="ImgBtnAttachmentsExport" OnClick="ImgBtnAttachmentsExport_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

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
                                                                                                    <asp:BoundField DataField="SERIAL" HeaderText="Serial" meta:resourcekey="SerialResource">
                                                                                                        <ItemStyle Width="4%"></ItemStyle>
                                                                                                        <HeaderStyle Width="4%"></HeaderStyle>
                                                                                                    </asp:BoundField>
                                                                                                    <asp:TemplateField HeaderText="Attachment" meta:resourcekey="AttachmentResource">
                                                                                                        <ItemStyle Width="24%"></ItemStyle>
                                                                                                        <HeaderStyle Width="24%"></HeaderStyle>
                                                                                                        <ItemTemplate>
                                                                                                            <a id="hlAttachedURL" class="Linkbtn" runat="server" visible="false" target="_blank"
                                                                                                                href='<%# AttachmentURL(Eval("ATTACHED_PATH"))%>'>View File</a>&nbsp;&nbsp;
                                                                                                <asp:LinkButton ID="lbDeleteFile" runat="server" CausesValidation="False" CommandName="DeleteFile"
                                                                                                    CssClass="Linkbtn" meta:resourcekey="lbDeleteFileResource1" TabIndex="-1" Text="Delete"
                                                                                                    Visible="False"></asp:LinkButton>
                                                                                                            <asp:Label ID="lblFileNotFound" runat="server" meta:resourcekey="lblFileNotFoundResource1"
                                                                                                                Text="File Not Found" Visible="False"></asp:Label>
                                                                                                        </ItemTemplate>
                                                                                                    </asp:TemplateField>
                                                                                                    <asp:TemplateField HeaderText="Received Date" meta:resourcekey="ReceivedDateResource">
                                                                                                        <ItemStyle Width="8%"></ItemStyle>
                                                                                                        <HeaderStyle Width="8%"></HeaderStyle>
                                                                                                        <ItemTemplate>
                                                                                                            <asp:Label ID="lblReceivedDate" runat="server" Text='<%# DocumentReceivedDate(Eval("RECEIVED_DATE")) %>'></asp:Label>
                                                                                                        </ItemTemplate>
                                                                                                    </asp:TemplateField>
                                                                                                    <asp:BoundField DataField="REMARKS" HeaderText="Remarks" meta:resourcekey="BoundRemarksResource20">
                                                                                                        <ItemStyle Width="27%" />
                                                                                                        <HeaderStyle Width="27%" />
                                                                                                    </asp:BoundField>
                                                                                                    <asp:TemplateField HeaderText="Document Type" meta:resourcekey="DocumentTypeResource">
                                                                                                        <ItemStyle Width="20%"></ItemStyle>
                                                                                                        <HeaderStyle Width="20%"></HeaderStyle>
                                                                                                        <ItemTemplate>
                                                                                                            <asp:Label ID="lblDocumentName" runat="server" Text='<%# DocumentName(Eval("GST_PDC_ID")) %>'></asp:Label>
                                                                                                        </ItemTemplate>
                                                                                                    </asp:TemplateField>
                                                                                                    <asp:TemplateField HeaderText="Required" meta:resourcekey="RequiredResource">
                                                                                                        <ItemStyle Width="7%"></ItemStyle>
                                                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                                                        <ItemTemplate>
                                                                                                            <asp:Label ID="lblDocumentRequired" runat="server" Text='<%# DocumentRequired(Eval("GST_PDC_ID")) %>'></asp:Label>
                                                                                                        </ItemTemplate>
                                                                                                    </asp:TemplateField>
                                                                                                    <asp:TemplateField HeaderText="Received" meta:resourcekey="ReceivedResource">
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

                                                                <asp:Panel ID="pnlPolicyAttachmentsEntry" runat="server" meta:resourcekey="pnlPolicyAttachmentsEntryResource1">

                                                                    <div class="box box-blue box-solid">
                                                                        <div class="box-header with-border">
                                                                            <h3 class="box-title"><span>
                                                                                <asp:Label ID="lblPolicyAttachmentsEntry" runat="server" meta:resourcekey="lblPolicyAttachmentsEntryResource1">Policy Attachments Entry</asp:Label></h1>
                                                                            </span>
                                                                            </h3>
                                                                            <div class="box-tools pull-right">
                                                                            </div>
                                                                            <!-- /.box-tools -->
                                                                        </div>
                                                                        <!-- /.box-header -->
                                                                        <div class="box-body">
                                                                            <div class="row form-row">
                                                                                <div class="form-group col-md-12">
                                                                                    <asp:Label ID="lblPath_PolicyAttachmentsEntry" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblPath_PolicyAttachmentsEntryResource1">Path</asp:Label>
                                                                                    <ul class="input-group col-sm-10 col-xs-12">
                                                                                        <li>
                                                                                            <AJAX:AsyncFileUpload ID="fuPolicyAttachment" runat="server" CssClass="form-control form"
                                                                                                OnClientUploadComplete="UploadComplete" OnClientUploadStarted="StartUpload" onkeypress="return false;"  OnClientUploadError="uploadError"
                                                                                                onkeydown="return false;" Height="20px" meta:resourcekey="FileUpload2Resource1"></AJAX:AsyncFileUpload>
                                                                                        </li>
                                                                                    </ul>
                                                                                </div>
                                                                            </div>
                                                                            <div class="row form-row">
                                                                                <div class="form-group col-md-4">
                                                                                    <asp:Label ID="lblDocType" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblDocTypeResource1">Document Type</asp:Label>
                                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                                        <li>
                                                                                            <Eska:SuggestTextBox ID="sggDocType" runat="server" AutoPostBack="true" CssClass="form-control ajax-form-req"
                                                                                                DataTable="" DataTextField="A.Name" DataValueField="A.ID" FilterBy="" FilterMode="AnyWhere"
                                                                                                Source="StoredProcedure" OnTextChange="sggDocType_TextChange">
                                                                                            </Eska:SuggestTextBox>
                                                                                            <asp:RequiredFieldValidator runat="server" ID="rfvDocType" ControlToValidate="sggDocType"
                                                                                                ValidationGroup="AttatchSave" ErrorMessage="Document type is required" meta:resourcekey="rfvDocTypeResource1" CssClass="error-control">*
                                                                                            </asp:RequiredFieldValidator>
                                                                                            <AJAX:ValidatorCalloutExtender runat="server" ID="vceDocType" TargetControlID="rfvDocType">
                                                                                            </AJAX:ValidatorCalloutExtender>
                                                                                        </li>
                                                                                    </ul>
                                                                                </div>
                                                                                <div class="form-group col-md-4">
                                                                                    <asp:Label ID="lblReciveDate" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblReciveDateResource1">Date Received</asp:Label>
                                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                                        <li class="form-date-time">
                                                                                            <uc1:Date ID="dpReciveDate" runat="server" AcceptTime="false" CssClass="form-control form-des" ReadOnly="true" />
                                                                                        </li>
                                                                                    </ul>
                                                                                </div>
                                                                                <div class="form-group col-md-4">
                                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                                        <li>
                                                                                            <asp:CheckBox runat="server" ID="chkReceived" CssClass="lst-check checkbox-inline" Text="Received" meta:resourcekey="chkReceivedResource" />
                                                                                        </li>
                                                                                    </ul>
                                                                                </div>
                                                                            </div>
                                                                            <asp:UpdatePanel ID="upCertificate" runat="server" UpdateMode="Conditional">
                                                                                <ContentTemplate>
                                                                                    <div class="row form-row" id="trCertificateAttachment" runat="server" visible="false">
                                                                                        <div class="form-group col-md-4">
                                                                                            <asp:Label ID="lblCertificateNo" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCertificateNoResource1">Certificate No</asp:Label>
                                                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                                                <li>
                                                                                                    <Eska:SuggestTextBox ID="sggCertificateNo" runat="server" AutoPostBack="true" CssClass="form-control ajax-form"
                                                                                                        DataTable="" DataTextField="NAME" DataValueField="ID" FilterBy="" FilterMode="AnyWhere"
                                                                                                        Source="StoredProcedure" OnTextChange="sggCertificateNo_TextChange">
                                                                                                    </Eska:SuggestTextBox>
                                                                                                </li>
                                                                                            </ul>
                                                                                        </div>
                                                                                        <div class="form-group col-md-4">
                                                                                            <asp:Label ID="lblCertificatesTypes" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCertificatesTypesResource">Certificate Type</asp:Label>
                                                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                                                <li>
                                                                                                    <Eska:DropDownList ID="ddlCertificatesTypes" Enabled="false" AddEmptyItem="True" runat="server" CssClass="form-control form">
                                                                                                    </Eska:DropDownList>
                                                                                                </li>
                                                                                            </ul>
                                                                                        </div>
                                                                                    </div>
                                                                                </ContentTemplate>
                                                                            </asp:UpdatePanel>
                                                                            <div class="row form-row">
                                                                                <div class="form-group col-md-12">
                                                                                    <asp:Label ID="lblRemarks" CssClass="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblRemarksResource1">Remarks</asp:Label>
                                                                                    <ul class="input-group col-sm-10 col-xs-12">
                                                                                        <li>
                                                                                            <asp:TextBox ID="txtRemark" runat="server" CssClass="form-control form" MaxLength="80" Rows="1"></asp:TextBox>
                                                                                        </li>
                                                                                    </ul>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                        <div class="box-footer">
                                                                            <asp:Button ID="btnAttachmentSave" runat="server" ValidationGroup="AttatchSave" CssClass="btn btn-primary btn-xs pull-right"
                                                                                Text="Save" meta:resourcekey="btnAttachmentSaveResource1" OnClick="btnAttachmentSave_Click"></asp:Button>
                                                                            <asp:Button ID="btnAttachmentUpdate" runat="server" ValidationGroup="AttatchSave"
                                                                                CssClass="btn btn-primary btn-xs pull-right" Text="Update" OnClick="btnAttachmentUpdate_Click"></asp:Button>
                                                                        </div>
                                                                    </div>

                                                                </asp:Panel>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="btnAttachmentSave" />
                                                                <asp:PostBackTrigger ControlID="btnAttachmentUpdate" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </ContentTemplate>
                                                    <Triggers>
                                                        <asp:PostBackTrigger ControlID="ImgBtnAttachmentsExport" />
                                                    </Triggers>
                                                </asp:UpdatePanel>
                                            </ContentTemplate>
                                        </AJAX:TabPanel>
                                        <AJAX:TabPanel ID="tpPolicyCoinsurance" Enabled="False" runat="server" HeaderText="Coinsurance Companies"
                                            TabIndex="4" meta:resourcekey="tpPolicyCoinsuranceResource">
                                            <HeaderTemplate>
                                                <asp:Label ID="lblCoinsurance" runat="server">Coinsurance Companies</asp:Label>
                                            </HeaderTemplate>
                                            <ContentTemplate>
                                                <asp:UpdatePanel ID="upPolicyCoinsurer" runat="server" RenderMode="Inline" UpdateMode="Conditional">
                                                    <ContentTemplate>
                                                        <asp:UpdatePanel ID="UpdatePanel2" runat="server" RenderMode="Inline" UpdateMode="Conditional">
                                                            <ContentTemplate>

                                                                <div class="box box-blue box-solid">
                                                                    <div class="box-header with-border">
                                                                        <h3 class="box-title">
                                                                            <span>
                                                                                <asp:Label ID="lblCoinsurer" runat="server" meta:resourcekey="lblCoinsurerResource1">Coinsurer Companies</asp:Label></h1>
                                                                            </span>
                                                                        </h3>
                                                                        <div class="box-tools pull-right">
                                                                            <asp:LinkButton ID="imgCoinsuranceDelete" OnClick="imgCoinsuranceDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                                            <asp:LinkButton ID="imgCoinsuranceAdd" OnClick="imgCoinsuranceAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                                            <asp:LinkButton ID="ImgbtnCoinsurersPrint" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                                                             <asp:LinkButton ID="imgCoinsuranceExport" OnClick="imgCoinsuranceExport_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                                                            <button type="button" class="btn btn-box-tool"><i class="fa fa-plus-square-o" onclick="IncreaseDecrease(dvCoinsurer,30);"></i></button>
                                                                            <button type="button" class="btn btn-box-tool"><i class="fa fa-minus-square-o" onclick="IncreaseDecrease(dvCoinsurer,-30);"></i></button>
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
                                                                                        <div id="dvCoinsurer" class="grid-container3">
                                                                                            <Eska:GridView ID="gvCoinsurer" runat="server" CssClass="new-grid" RowHoverTitle="click Coinsurer to view"
                                                                                                RowHoverCssClass="HoverRow" ShowFooter="true" OnPageIndexChanging="gvCoinsurer_PageIndexChanging"
                                                                                                OnSelectedIndexChanging="gvCoinsurer_SelectedIndexChanging" DataKeyNames="ID,FCS_CST_ID"
                                                                                                OnRowDataBound="gvCoinsurer_RowDataBound" ShowCheckBox="true" AutoGenerateColumns="False"
                                                                                                GridContainer="tdPolicyCoinsurer" AllowPaging="True" LinkableRows="true" meta:resourcekey="gvCoinsurerResource1">
                                                                                                <Columns>
                                                                                                     <asp:BoundField>
                                                                                                                <HeaderStyle Width="2%" />
                                                                                                                <ItemStyle Width="2%" />  
                                                                                                          <FooterStyle Width="2%" />
                                                                                                            </asp:BoundField>
                                                                                                    <asp:BoundField DataField="CoinsurerCompanyName" HeaderText="Coinsurance Company"
                                                                                                        meta:resourceKey="CoinsurerCompanyNameResource1">
                                                                                                        <ItemStyle Width="22%"></ItemStyle>
                                                                                                        <HeaderStyle Width="22%"></HeaderStyle>
                                                                                                        <FooterStyle Width="22%" />
                                                                                                    </asp:BoundField>
                                                                                                    <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourceKey="currencyResource1">
                                                                                                        <ItemStyle Width="8%"></ItemStyle>
                                                                                                        <HeaderStyle Width="8%"></HeaderStyle>
                                                                                                        <FooterStyle Width="8%" />
                                                                                                    </asp:BoundField>
                                                                                                    <asp:BoundField DataField="COMM_PER" HeaderText="servicing fees %" meta:resourceKey="CommPerResource1">
                                                                                                        <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                                                        <HeaderStyle Width="8%"></HeaderStyle>
                                                                                                        <FooterStyle Width="8%" HorizontalAlign="Right" />
                                                                                                    </asp:BoundField>
                                                                                                    <asp:TemplateField HeaderText="servicing fees Amount" meta:resourceKey="CommAmountResource1">
                                                                                                        <HeaderStyle Width="8%" />
                                                                                                        <ItemTemplate>
                                                                                                            <%# Convert.ToDecimal(Eval("COMM_AMOUNT")).ToString(CurrencyFormat)%>
                                                                                                        </ItemTemplate>
                                                                                                        <ItemStyle Width="8%" />
                                                                                                        <FooterStyle Width="8%" HorizontalAlign="Right" />
                                                                                                    </asp:TemplateField>
                                                                                                    <asp:BoundField DataField="SHARE_PER" HeaderText="Share%" meta:resourceKey="SharePerResource1">
                                                                                                        <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                                                        <HeaderStyle Width="8%"></HeaderStyle>
                                                                                                        <FooterStyle Width="8%" HorizontalAlign="Right" />
                                                                                                    </asp:BoundField>
                                                                                                    <asp:TemplateField HeaderText="Premium" meta:resourceKey="PremiumResource1">
                                                                                                        <HeaderStyle Width="10%" />
                                                                                                        <ItemTemplate>
                                                                                                            <%# Convert.ToDecimal(Eval("PREMIUM_AMOUNT")).ToString(CurrencyFormat)%>
                                                                                                        </ItemTemplate>
                                                                                                        <ItemStyle Width="10%" />
                                                                                                        <FooterStyle Width="10%" HorizontalAlign="Right" />
                                                                                                    </asp:TemplateField>
                                                                                                    <asp:TemplateField HeaderText="Sum insured" meta:resourceKey="SuminsuredResource1">
                                                                                                        <HeaderStyle Width="10%" />
                                                                                                        <ItemTemplate>
                                                                                                            <%# Convert.ToDecimal(Eval("SUMINSURED")).ToString(CurrencyFormat)%>
                                                                                                        </ItemTemplate>
                                                                                                        <ItemStyle Width="10%" />
                                                                                                        <FooterStyle Width="10%" HorizontalAlign="Right" />
                                                                                                    </asp:TemplateField>
                                                                                                    <asp:TemplateField HeaderText="Total Fees" meta:resourceKey="TotalFeesResource1">
                                                                                                        <HeaderStyle Width="10%" />
                                                                                                        <ItemTemplate>
                                                                                                            <%# Convert.ToDecimal(Eval("TOTAL_FEE")).ToString(CurrencyFormat)%>
                                                                                                        </ItemTemplate>
                                                                                                        <ItemStyle Width="10%" />
                                                                                                        <FooterStyle Width="10%" HorizontalAlign="Right" />
                                                                                                    </asp:TemplateField>
                                                                                                    <asp:TemplateField HeaderText="Net Premium" meta:resourceKey="NetPremiumResource1">
                                                                                                        <HeaderStyle Width="14%" />
                                                                                                        <ItemTemplate>
                                                                                                            <%# Convert.ToDecimal(Eval("NET_PREMIUM")).ToString(CurrencyFormat)%>
                                                                                                        </ItemTemplate>
                                                                                                        <ItemStyle Width="14%" />
                                                                                                        <FooterStyle Width="14%" HorizontalAlign="Right" />
                                                                                                    </asp:TemplateField>
                                                                                                </Columns>
                                                                                                <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                                            </Eska:GridView>
                                                                                        </div>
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

                                                                <asp:Panel ID="pnlCoinsureanceEntry" Visible="false" runat="server" meta:resourcekey="pnlCoinsureanceEntryResource1">

                                                                    <div class="box box-blue box-solid">
                                                                        <div class="box-header with-border">
                                                                            <h3 class="box-title"><span>
                                                                                <asp:Label ID="lblentryCoinsurer" runat="server" meta:resourceKey="lblentryCoinsurerResource1">Coinsurer Entry</asp:Label></h1>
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
                                                                                    <asp:Label ID="lblentryCompanyName" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblentryCompanyNameResource1">Company Name</asp:Label>
                                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                                        <li>
                                                                                            <Eska:SuggestTextBox ID="sggCoinsuranceCompanyName" runat="server"
                                                                                                CssClass="form-control ajax-form-req" AutoPostBack="True" Source="StoredProcedure" DataValueField="ID"
                                                                                                DataTextField="SEGMENT_CODE, NAME" OnTextChange="sggCoinsuranceCompanyName_TextChange"
                                                                                                DataTable="" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggCoinsuranceCompanyNameResource1"
                                                                                                OnChange="" OrderBy="" SQLQuery="">
                                                                                            </Eska:SuggestTextBox>
                                                                                            <asp:RequiredFieldValidator ID="rfvCoinsuranceCompanyName" runat="server" ValidationGroup="CoinsuranceSave"
                                                                                                ControlToValidate="sggCoinsuranceCompanyName" ErrorMessage="Company Name is required"
                                                                                                meta:resourcekey="rfvCoinsuranceCompanyNameResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                                            <AJAX:ValidatorCalloutExtender ID="vceCompanyName" runat="server" TargetControlID="rfvCoinsuranceCompanyName"
                                                                                                Enabled="True">
                                                                                            </AJAX:ValidatorCalloutExtender>
                                                                                        </li>
                                                                                    </ul>
                                                                                </div>
                                                                                <div class="form-group col-md-4">
                                                                                    <asp:Label ID="lblCoinsurerAccountNO" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCoinsurerAccountNOResource1">Account no.</asp:Label>
                                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                                        <li>
                                                                                            <asp:TextBox CssClass="form-control form-des" ReadOnly="true" TabIndex="-1" runat="server"
                                                                                                ID="txtConinsurerAccountNO" meta:resourcekey="txtEntryConinsurerAccountNOResource1"></asp:TextBox><asp:HiddenField
                                                                                                    ID="hfcoinsuranceNO" runat="server" />
                                                                                        </li>
                                                                                    </ul>
                                                                                </div>
                                                                            </div>
                                                                            <div class="row form-row">
                                                                                <div class="form-group col-md-4">
                                                                                    <asp:Label runat="server" CssClass="control-label col-sm-5 col-xs-12" ID="lblEntryCoinsirercommission" meta:resourcekey="lblEntryCoinsirercommissionResource1">Servicing fees %</asp:Label>
                                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                                        <li>
                                                                                            <Eska:IntegerField runat="server" ID="txtCoinsuranceCommission" CssClass="form-control form" FieldType="Percent"></Eska:IntegerField>
                                                                                        </li>
                                                                                    </ul>
                                                                                </div>
                                                                                <div class="form-group col-md-4">
                                                                                    <asp:Label runat="server" ID="lblCoinsurerShare" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCoinsurerShareResource1">Share %</asp:Label>
                                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                                        <li>
                                                                                            <Eska:IntegerField runat="server" ID="txtCoinsurerShare" FieldType="Percent" CssClass="form-control form-req"></Eska:IntegerField>
                                                                                            <asp:RequiredFieldValidator ID="rfvCoinsurerShare" SetFocusOnError="true" runat="server" ValidationGroup="CoinsuranceSave"
                                                                                                ControlToValidate="txtCoinsurerShare" ErrorMessage="Share % is required" meta:resourcekey="rfvCoinsurerShareResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                                            <AJAX:ValidatorCalloutExtender CalloutPosition="Left"
                                                                                                ID="vceCoinsurerShare" runat="server" TargetControlID="rfvCoinsurerShare" Enabled="True">
                                                                                            </AJAX:ValidatorCalloutExtender>
                                                                                        </li>
                                                                                    </ul>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                        <div class="box-footer">
                                                                            <asp:Button ID="btnCoinsurerSave" ValidationGroup="CoinsuranceSave" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Next"
                                                                                OnClick="btnCoinsurerSave_click" meta:resourcekey="btnCoinsurerSaveResource1"></asp:Button>
                                                                            <asp:Button ID="btnCoinsurerUpdate" ValidationGroup="CoinsuranceSave" Visible="false" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                                                                OnClick="btnCoinsurerUpdate_click" Text="Next" meta:resourcekey="btnCoinsurerUpdateResource1"></asp:Button>
                                                                        </div>
                                                                    </div>

                                                                </asp:Panel>
                                                            </ContentTemplate>
                                                            <Triggers>
                                                                <asp:PostBackTrigger ControlID="imgCoinsuranceExport" />
                                                            </Triggers>
                                                        </asp:UpdatePanel>
                                                    </ContentTemplate>
                                                </asp:UpdatePanel>
                                            </ContentTemplate>
                                        </AJAX:TabPanel>
                                    </AJAX:TabContainer>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </div>
                    </div>
                </div>
                <!-- /.box-body -->
            </div>
        </div>
    </div>
</asp:Content>
