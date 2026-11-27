<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" AutoEventWireup="true"
    Inherits="Production_GUI_Endorsements_FrmEndorsements" Culture="auto" meta:resourcekey="PageResource1"
    UICulture="auto" CodeBehind="FrmEndorsements.aspx.cs" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="eska" %>
<%@ Register Src="../../../Controls/Date.ascx" TagName="Date" TagPrefix="uc1" %>
<%@ Register Src="../../../Controls/Currency.ascx" TagName="Currency" TagPrefix="uc2" %>
<%@ Register Src="../../../Controls/LossRatio.ascx" TagName="LossRatio" TagPrefix="uc4" %>
<%@ Register Src="../../../Controls/NewBeneficiary.ascx" TagName="NewBeneficiary"
    TagPrefix="uc8" %>
<%@ Register Src="../../../Controls/NewInsured.ascx" TagName="NewInsured" TagPrefix="uc7" %>
<%@ Register Src="../../../Controls/Flex.ascx" TagName="Flex" TagPrefix="uc3" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script type="text/javascript">
        function DeleteFileConfimation(ConFirmMessage) {
            return confirm(ConFirmMessage);
        }

        function EffictiveDateOfNewEndorsementGreaterOrEqualtheLastEndorsement(source, args) {
            var strLastEffictiveDate = document.getElementById('<%=hfEffictiveDateOfLastEndorsement.ClientID%>').value;
            if (strLastEffictiveDate != '' && strLastEffictiveDate != null) {
                var EffectiveDate = new Date();
                var LastEffictiveDate = new Date();

                EffectiveDate = ConvertToDate(args.Value);
                LastEffictiveDate = ConvertToDate(strLastEffictiveDate.split(' ')[0]);

                var EffectiveTime = document.getElementById('ctl00_ContentPlaceHolder1_dpEffectiveDate_txtTime').value;
                var ExpiryTime = strLastEffictiveDate.split(' ')[1] + ' ' + strLastEffictiveDate.split(' ')[2];

                if (EffectiveTime && ExpiryTime) {

                    EffectiveDate.setHours(parseInt(Convert_12HRS_To_24HRS(EffectiveTime).split(':')[0]));
                    EffectiveDate.setMinutes(parseInt(Convert_12HRS_To_24HRS(EffectiveTime).split(':')[1]));
                    EffectiveDate.setSeconds(59);

                    LastEffictiveDate.setHours(parseInt(Convert_12HRS_To_24HRS(ExpiryTime).split(':')[0]));
                    LastEffictiveDate.setMinutes(parseInt(Convert_12HRS_To_24HRS(ExpiryTime).split(':')[1]));
                    LastEffictiveDate.setSeconds(59);
                }

                if (EffectiveDate >= LastEffictiveDate) {
                    args.IsValid = true;
                }
                else {
                    args.IsValid = false;
                }
            }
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


        function CalculateExpiryDate() {

            var strEffectiveDate = document.getElementById("<%=dpEffectiveDate.ClientID%>").value;
            if (strEffectiveDate) {
                strEffectiveDate = strEffectiveDate.substr(3, 2) + "/" + strEffectiveDate.substr(0, 2) + "/" + strEffectiveDate.substr(6, 4);
                strEffectiveDate = new Date(strEffectiveDate);

                var strSearchExpiryDate = document.getElementById("<%=txtSearchExpiryDate.ClientID%>").value;
                strSearchExpiryDate = strSearchExpiryDate.substr(3, 2) + "/" + strSearchExpiryDate.substr(0, 2) + "/" + strSearchExpiryDate.substr(6, 4);
                var strSearchExpiryDate = new Date(strSearchExpiryDate);

                var ExpiryDate = document.getElementById("<%=dpExpiryDate.ClientID%>");
                if (strEffectiveDate.setMonth(strEffectiveDate.getMonth() + 1) < strSearchExpiryDate) {
                    if (FormateNumber(strEffectiveDate.getDate()) == 1) {
                        var vLastDay = new Date(strEffectiveDate.getFullYear(), strEffectiveDate.getMonth(), 0).getDate();
                        ExpiryDate.value = vLastDay + "-" + FormateNumber(strEffectiveDate.getMonth()) + "-" + strEffectiveDate.getFullYear();
                    }
                    else
                        ExpiryDate.value = FormateNumber(strEffectiveDate.getDate()) + "-" + FormateNumber(strEffectiveDate.getMonth() + 1) + "-" + strEffectiveDate.getFullYear();
                }
                else {

                    ExpiryDate.value = FormateNumber(strSearchExpiryDate.getDate()) + "-" + FormateNumber(strSearchExpiryDate.getMonth() + 1) + "-" + strSearchExpiryDate.getFullYear();
                }
            }
        }
        function EffectiveAndPolicyEffective(source, args) {
            var strFromDate = document.getElementById("<%=hfPolicyEffectiveDate.ClientID%>").value;
            var strToDate = document.getElementById("<%=dpEffectiveDate.ClientID%>").value;

            var EffectiveDate = new Date();
            var ExpiryDate = new Date();

            EffectiveDate = ConvertToDate(strFromDate.split(' ')[0]);
            ExpiryDate = ConvertToDate(strToDate);

            var EffectiveTime = strFromDate.split(' ')[1] + ' ' + strFromDate.split(' ')[2];

            var ExpiryTime = document.getElementById('ctl00_ContentPlaceHolder1_dpEffectiveDate_txtTime').value;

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
        function ExpiryAndPolicyExpiry(source, args) {
            var strToDate = document.getElementById('<%=txtSearchExpiryDate.ClientID%>').value;
            var strFromDate = args.Value;
            ValidateCalendarDate(source, args, strFromDate, strToDate);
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
        function ComparePolicyAndEndorsementEffictive(source, args) {
            var strEndorsementType = document.getElementById('<%=hfEndorsementType.ClientID%>').value;
            if (strEndorsementType != "") {
                if (strEndorsementType = "24") {
                    var strFromDate = document.getElementById('<%=hfPolicyEffectiveDate.ClientID%>').value;
                    var strToDate = args.Value;
                    if ((strFromDate.length != 0) && (strToDate.length != 0)) {
                        var fromDate = ConvertToDate(strFromDate);
                        var toDate = ConvertToDate(strToDate);
                        if (toDate > fromDate) {
                            args.IsValid = true;
                        }
                        else {
                            args.IsValid = false;
                        }
                    }
                    else {
                        args.IsValid = true;
                    }
                }
            }
            else {
                args.IsValid = true;
            }
        }

        function CompareFreezeAndUnfreezeEndorsementEffictive(source, args) {

            var strFromDate = document.getElementById('<%=hfFreezEndorsementEffectiveDate.ClientID%>').value;
            var strToDate = args.Value;
            if ((strFromDate.length != 0) && (strToDate.length != 0)) {
                var fromDate = ConvertToDate(strFromDate);
                var toDate = ConvertToDate(strToDate);
                if (toDate >= fromDate) {
                    args.IsValid = true;
                }
                else {
                    args.IsValid = false;
                }
            }
            else {
                args.IsValid = true;
            }
        }

        function CompareEndorsementWithUnfreezeEndorsementEffictive(source, args) {

            var strFromDate = document.getElementById('<%=hfUnFreezEndorsementEffectiveDate.ClientID%>').value;
            var strToDate = args.Value;
            if ((strFromDate.length != 0) && (strToDate.length != 0)) {
                var fromDate = ConvertToDate(strFromDate);
                var toDate = ConvertToDate(strToDate);
                if (toDate >= fromDate) {
                    args.IsValid = true;
                }
                else {
                    args.IsValid = false;
                }
            }
            else {
                args.IsValid = true;
            }
        }

        function ValidateInsuredMaxShare(source, args) {
            var CurrentShare = args.Value;
            var MaxShare = ESKA_parseFloat(document.getElementById('<%=hfMaxInsuredShare.ClientID%>').value);
            if (CurrentShare) {
                CurrentShare = ESKA_parseFloat(CurrentShare);
                if (CurrentShare > MaxShare) {
                    args.IsValid = false;
                }
                else {
                    args.IsValid = true;
                }
            }
            else {
                args.IsValid = false;
            }
        }

        function ValidateBeneficiaryMaxShare(source, args) {
            var CurrentShare = args.Value;
            var MaxShare = ESKA_parseFloat(document.getElementById('<%=hfMaxBeneficiaryShare.ClientID%>').value);
            if (CurrentShare) {
                CurrentShare = ESKA_parseFloat(CurrentShare);
                if (CurrentShare > MaxShare) {
                    args.IsValid = false;
                }
                else {
                    args.IsValid = true;
                }
            }
            else {
                args.IsValid = false;
            }
        }

        function ValidateAgentMaxShare(source, args) {
            var CurrentShare = args.Value;
            var MaxShare = ESKA_parseFloat(document.getElementById('<%=hfMaxAgentShare.ClientID%>').value);
            if (CurrentShare) {
                CurrentShare = ESKA_parseFloat(CurrentShare);
                if (CurrentShare > MaxShare) {
                    args.IsValid = false;
                }
                else {
                    args.IsValid = true;
                }
            }
            else {
                args.IsValid = false;
            }
        }
        function CalculateEffectiveDate() {
            var strIssueDate = document.getElementById("<%=dpIssueDate.ClientID%>").value;
            if (strIssueDate) {
                document.getElementById("<%=dpVoucherDate.ClientID%>").value = strIssueDate;
                var hfEffectiveDate = document.getElementById('<%= hfAllowCopyIssueDateToEffectiveDate.ClientID %>');
                if (hfEffectiveDate.value == "FALSE" || hfEffectiveDate.value == '') {
                    document.getElementById("<%=dpEffectiveDate.ClientID%>").value = strIssueDate;
                }
            }
        }
        function CustomConfirmMsg(elem, ErrMsg) {
            if (elem != null) {
                var myValue = elem.options[elem.selectedIndex].value;
                if (myValue == "DeleteReinsurance") {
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
        function WordingLenght(source, args) {
            var Text = document.getElementById('<%=txtWording.ClientID %>');
            if (Text.value.length > 4000) {
                args.IsValid = false;
            }
            else {
                args.IsValid = true;
            }
        }
        function DecAdjEffectiveAndGreaterDecEffective(source, args) {
            var strFromDate = document.getElementById('<%=hfDeclarationEffectiveDate.ClientID%>').value;
            var strToDate = args.Value;
            ValidateCalendarDate(source, args, strFromDate, strToDate);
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
        function UpdateMaintanceTestDates(val, args) {
            if (document.getElementById("<%=dpEffectiveDate.ClientID%>")) {

                var strEffectiveDate = ConvertToDate(document.getElementById("<%=dpEffectiveDate.ClientID%>").value);
                if (document.getElementById("<%=dpExpiryDate.ClientID%>")) {

                    var strExpiryDate = ConvertToDate(document.getElementById("<%=dpExpiryDate.ClientID%>").value);

                    var dpMaintenanceDate = document.getElementById("<%=dpMaintenanceExpiryDate.ClientID%>");
                    var dpTestingDate = document.getElementById("<%=dpTestingPeriodExpiryDate.ClientID%>");

                    var hfMaintenanceDate = document.getElementById("<%=hfMaintenancePeriodExpiryDate.ClientID%>");
                    var hfTestingDate = document.getElementById("<%=hfTestingPeriodExpiryDate.ClientID%>");

                    if ((strExpiryDate.getTime() - strEffectiveDate.getTime()) >= 0) {
                        var timeDiff = Math.abs(strExpiryDate.getTime() - strEffectiveDate.getTime());
                        var diffDays = Math.ceil(timeDiff / (1000 * 3600 * 24));

                        var strTestingDate = ConvertToDate(hfTestingDate.value);
                        strTestingDate.setDate(strTestingDate.getDate() + diffDays);
                        dpTestingDate.value = FormateNumber(strTestingDate.getDate()) + "-" + FormateNumber(strTestingDate.getMonth() + 1) + "-" + strTestingDate.getFullYear();


                        var strMaintenanceDate = ConvertToDate(hfMaintenanceDate.value);
                        strMaintenanceDate.setDate(strMaintenanceDate.getDate() + diffDays);
                        dpMaintenanceDate.value = FormateNumber(strMaintenanceDate.getDate()) + "-" + FormateNumber(strMaintenanceDate.getMonth() + 1) + "-" + strMaintenanceDate.getFullYear();


                        dpMaintenanceDate.CalendarDate = strMaintenanceDate;
                        dpTestingDate.CalendarDate = strMaintenanceDate
                    }
                    else {
                        var strTestingDate = ConvertToDate(hfTestingDate.value);
                        strTestingDate.setDate(strTestingDate.getDate());
                        dpTestingDate.value = FormateNumber(strTestingDate.getDate()) + "-" + FormateNumber(strTestingDate.getMonth() + 1) + "-" + strTestingDate.getFullYear();


                        var strMaintenanceDate = ConvertToDate(hfMaintenanceDate.value);
                        strMaintenanceDate.setDate(strMaintenanceDate.getDate());
                        dpMaintenanceDate.value = FormateNumber(strMaintenanceDate.getDate()) + "-" + FormateNumber(strMaintenanceDate.getMonth() + 1) + "-" + strMaintenanceDate.getFullYear();


                        dpMaintenanceDate.CalendarDate = strMaintenanceDate;
                        dpTestingDate.CalendarDate = strMaintenanceDate

                    }
                }
            }
        }
        function FormateNumber(Number) {
            if (parseInt(Number) <= 9) {
                return "0" + Number;
            }
            else {
                return Number;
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

                if (document.getElementById('<%=txtCalculateExpiry.ClientID %>') != null)
                    document.getElementById('<%=txtCalculateExpiry.ClientID %>').value = (Math.round(difference_ms / one_day)).toString();
            }
            else {
                document.getElementById('<%=txtCalculateExpiry.ClientID %>').value = '';
            }
        }
    </script>

    <div id="content">
        <%-- Policy Search--%>

        <asp:UpdatePanel ID="upSearch" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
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
                                        <asp:Label ID="lblSearchCompany" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSearchCompanyResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchCompany" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                    TabIndex="-1" meta:resourcekey="txtSearchCompanyResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchBranch" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSearchBranchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchBranch" runat="server" AddEmptyItem="False" OnSelectedIndexChanged="ddlSearchBranch_SelectedIndexChanged"
                                                    AutoPostBack="True"
                                                    CssClass="form form-control" meta:resourcekey="ddlSearchBranchResource1">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchBusinessType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSearchBusinessTypeResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchBusinessType" runat="server" CssClass="form form-control"
                                                    OnSelectedIndexChanged="ddlSearchBusinessType_SelectedIndexChanged" AutoPostBack="True"
                                                    meta:resourcekey="ddlSearchBusinessTypeResource1">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchProduct" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSearchProductResource1">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchProduct" runat="server" CssClass="form form-control"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlSearchProduct_SelectedIndexChanged"
                                                    meta:resourcekey="ddlSearchProductResource1">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchInsuranceClass" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSearchInsuranceClassResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchInsuranceClass" runat="server" CssClass="form form-control"
                                                    OnSelectedIndexChanged="ddlSearchInsuranceClass_SelectedIndexChanged" AutoPostBack="True"
                                                    meta:resourcekey="ddlSearchInsuranceClassResource1">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchPolicyType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSearchPolicyTypeResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchPolicyType" runat="server" CssClass="form form-control"
                                                    OnSelectedIndexChanged="ddlSearchPolicyType_SelectedIndexChanged" AutoPostBack="True"
                                                    meta:resourcekey="ddlSearchPolicyTypeResource1">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchPolicyNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSearchPolicyNoResource1">Policy No.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox runat="server" ID="SggTxtSearchPolicyNo" CssClass="ajax-form-req form-control"
                                                    Source="StoredProcedure" DataTextField="SEGMENT_CODE,POLICY_NO"
                                                    DataValueField="ID" AutoPostBack="True" OnTextChange="SggTxtSearchPolicyNo_TextChange"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="SggTxtSearchPolicyNoResource1"
                                                    OnChange="" OrderBy="" SQLQuery="" />
                                                <asp:HiddenField ID="hfPolicyNetPremium" runat="server" />
                                                <asp:HiddenField ID="hfPolicyNetPremiumLC" runat="server" />
                                                <asp:HiddenField ID="hfAccountedFor" runat="server" />
                                                <asp:HiddenField ID="hfPolicyGrossPremium" runat="server" />
                                                <asp:HiddenField ID="hfPolicyGrossPremiumLC" runat="server" />
                                                <asp:RequiredFieldValidator ID="rfvSearchPolicyNo" runat="server" CssClass="error-control" ErrorMessage="Policy No. is required"
                                                    ControlToValidate="SggTxtSearchPolicyNo" ValidationGroup="SearchGroup" SetFocusOnError="True"
                                                    meta:resourcekey="rfvSearchPolicyNoResource1">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceSearchPolicyNo" runat="server" TargetControlID="rfvSearchPolicyNo"
                                                    Enabled="True" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblSearchEndorsementNo" meta:resourcekey="lblSearchEndorsementNoResource">
                                            Endorsement No.
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox runat="server" ID="sggSearchEndorsementNo" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" DataTextField="SEGMENT_CODE,POLICY_NO"
                                                    DataValueField="ID" DataTable="" FilterBy="" FilterMode="AnyWhere" OnChange=""
                                                    AutoPostBack="True" OnTextChange="sggSearchEndorsementNo_TextChange" OrderBy=""
                                                    SQLQuery="">
                                                </eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicySubjects" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicySubjectsResource1">Interest</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox runat="server" ID="sggPolicySubjects" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" DataTextField="NAME" DataValueField="Serial" FilterMode="AnyWhere"
                                                    OrderBy="Serial" meta:resourcekey="sggPolicySubjectsResource1" AutoPostBack="false" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchInsured" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSearchInsuredResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchInsured" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                    TabIndex="-1" meta:resourcekey="txtSearchInsuredResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchIssueDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSearchIssueDateResource1">Issue Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchIssueDate" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                    TabIndex="-1" meta:resourcekey="txtSearchIssueDateResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchEffectiveDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSearchEffectiveDateResource1">Effective Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchEffectiveDate" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                    TabIndex="-1" meta:resourcekey="txtSearchEffectiveDateResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchExpiryDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSearchExpiryDateResource1">Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchExpiryDate" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                    TabIndex="-1" meta:resourcekey="txtSearchExpiryDateResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchPaymentMethod" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSearchPaymentMethodResource1">Payment Method</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchPaymentMethod" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                    TabIndex="-1" meta:resourcekey="txtSearchPaymentMethodResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchSumInsured" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSearchSumInsuredResource1">Sum Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchSumInsured" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                    TabIndex="-1" meta:resourcekey="txtSearchSumInsuredResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchSumInsuredLC" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSearchSumInsuredLCResource1">Sum Insured LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchSumInsuredLC" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                    TabIndex="-1" meta:resourcekey="txtSearchSumInsuredLCResource1"></asp:TextBox></li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSearchUW_Year" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSearchUW_YearResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchUWYear" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                    TabIndex="-1" meta:resourcekey="txtSearchUWYearResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInterestNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInterestNoResource1">Interests Count</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInterestNo" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                    TabIndex="-1" meta:resourcekey="txtSearchUWYearResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblSearchPolicyNote" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblSearchPolicyNoteResource1">Policy Note</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <eska:MultiLineTextBox ID="txtSearchPolicyNote" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True" TabIndex="-1" Rows="2" meta:resourcekey="txtSearchPolicyNoteResource1"></eska:MultiLineTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="TDAccountManagerSearch" runat="server">
                                        <asp:Label ID="lblAccountManagerSearch" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountManagerResource1">Account Manager</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox ID="sggAccountManagersearch" runat="server" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" OnChange="" OrderBy="" SQLQuery="">
                                                </eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <ul class="input-group col-sm-12 col-xs-12">
                                            <li>
                                                <asp:CheckBox ID="chkIsFronting" Checked="false" CssClass="lst-check checkbox-inline" runat="server" Text="Fronting" resourcekey="chkIsFrontingResource1" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-8">
                                        <ul class="input-group col-sm-12 col-xs-12">
                                            <li>
                                                <asp:Label ID="lblSearchOpenCover" runat="server" CssClass="Flag" Visible="False"
                                                    meta:resourcekey="lblSearchOpenCoverResource1">OPEN COVER</asp:Label>
                                                <asp:Label ID="lblSearchPosted" runat="server" CssClass="Flag" Visible="False" meta:resourcekey="lblSearchPostedResource1">POSTED</asp:Label>
                                                <asp:Label ID="lblSearchClaimed" runat="server" CssClass="Flag" Visible="False" meta:resourcekey="lblSearchClaimedResource1">CLAIMED</asp:Label>
                                                <asp:Label ID="lblSearchReinsured" runat="server" CssClass="Flag" Visible="False"
                                                    meta:resourcekey="lblSearchReinsuredResource1">REINSURED</asp:Label>
                                                <asp:Label ID="lblSearchCanceled" runat="server" CssClass="Flag" Visible="False"
                                                    meta:resourcekey="lblSearchCanceledResource1">CANCELED</asp:Label>
                                                <asp:Label ID="lblRenewed" runat="server" CssClass="Flag" meta:resourcekey="lblRenewedResource1">RENEWED</asp:Label>
                                                <asp:Label ID="lblSearchCalculated" Visible="false" runat="server" CssClass="Flag"
                                                    meta:resourcekey="lblCalculatedResource1">CALCULATED</asp:Label>
                                                <asp:Label ID="lblSearchConverted" Visible="false" runat="server" CssClass="Flag"
                                                    meta:resourcekey="lblConvertedResource1">CONVERTED</asp:Label>
                                                <asp:Label ID="lblSearchVIPCustomer" Visible="false" runat="server" CssClass="Flag"
                                                    meta:resourcekey="lblSearchVIPCustomerResource">VIP PREMIUM CUSTOMER</asp:Label>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <uc4:LossRatio ID="ucLossRatio" runat="server" />
                            </div>
                            <div class="box-footer">
                                <asp:Button ID="btnShowLR" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Loss Ratio"
                                    meta:resourcekey="btnShowLRResource1" OnClick="btnShowLR_Click"></asp:Button>
                                <asp:Button ID="btnShow" runat="server" CssClass="btn btn-primary btn-xs pull-right" Style="display: none"></asp:Button>
                                <asp:Button ID="btnShowEndorsements" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Show Endorsements"
                                    ValidationGroup="SearchGroup" OnClick="btnShowEndorsements_Click" meta:resourcekey="btnShowEndorsementsResource1" />
                            </div>
                        </div>
                    </div>
                </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
        <%--j--%>
        <asp:UpdatePanel runat="server" ID="upEndorsementsList" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblEndorsementsList" runat="server" meta:resourcekey="lblEndorsementsListResource1">Endorsements List</asp:Label></span>
                                </h3>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgBtnPolicyDelete" OnClick="ImgBtnPolicyDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnPolicyPrint" OnClick="ImgbtnPolicyPrint_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnPolicyFinancialPrint" OnClick="ImgbtnPolicyFinancialPrint_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-money"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgBtnExportEndorsement" OnClick="ImgBtnExportEndorsement_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divEndorsements, 30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divEndorsements,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>
                                <!-- /.box-tools -->
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdEndorsements">
                                                <div id="divEndorsements" class="grid-container3">
                                                    <eska:GridView ID="gvEndorsements" runat="server" CssClass="new-grid" GridContainer="tdEndorsements"
                                                        ShowCheckBox="True" AllowPaging="true" DataKeyNames="ID" AllowCustomPaging="true"
                                                        AutoGenerateColumns="False"
                                                        RowHoverCssClass="HoverRow" RowHoverTitle="click endorsement to edit" OnSelectedIndexChanging="gvEndorsements_SelectedIndexChanging"
                                                        PageSize="10" OnPageIndexChanging="gvEndorsements_PageIndexChanging" meta:resourcekey="gvEndorsementsResource1">
                                                        <Columns>
                                                            <asp:BoundField>
                                                                <HeaderStyle Width="2%" />
                                                                <ItemStyle Width="2%" />  
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Endorsement No." meta:resourcekey="BoundSEGMENT_CODEResource">
                                                                <ItemStyle Width="18%"></ItemStyle>
                                                                <HeaderStyle Width="18%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="ENDORSEMENT_TYPE_NAME" HeaderText="Endorsement Type" meta:resourcekey="BoundENDORSEMENT_TYPE_NAMEResource">
                                                                <ItemStyle Width="16%"></ItemStyle>
                                                                <HeaderStyle Width="16%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CLASS_NAME" HeaderText="Class" meta:resourcekey="BoundCLASS_NAMEResource">
                                                                <ItemStyle Width="12%"></ItemStyle>
                                                                <HeaderStyle Width="12%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="POLICY_TYPE_NAME" HeaderText="Policy Type" meta:resourcekey="BoundPOLICY_TYPE_NAMEResource">
                                                                <ItemStyle Width="18%"></ItemStyle>
                                                                <HeaderStyle Width="18%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EFFECTIVE_DATE"
                                                                HeaderText="Effective Date" meta:resourcekey="BoundEFFECTIVE_DATEResource">
                                                                <ItemStyle Width="9%"></ItemStyle>
                                                                <HeaderStyle Width="9%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EXPIRY_DATE"
                                                                HeaderText="Expiry Date" meta:resourcekey="BoundEXPIRY_DATEResource">
                                                                <ItemStyle Width="8%"></ItemStyle>
                                                                <HeaderStyle Width="8%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Curr." meta:resourcekey="BoundCRG_CUR_CODEResource">
                                                                <ItemStyle Width="6%"></ItemStyle>
                                                                <HeaderStyle Width="6%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SUMINSURED" HeaderText="Sum Insured" meta:resourcekey="BoundSUMINSUREDResource">
                                                                <ItemStyle Width="11%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="11%"></HeaderStyle>
                                                            </asp:BoundField>
                                                          
                                                        </Columns>
                                                        <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                    </eska:GridView>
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
                <asp:PostBackTrigger ControlID="ImgBtnExportEndorsement" />
            </Triggers>
        </asp:UpdatePanel>

        <%--Endorsement Type--%>

        <asp:UpdatePanel ID="upTransactions" runat="server" UpdateMode="Conditional">
            <ContentTemplate>

                <div class="box-body">
                    <div class="row form-row">
                        <div class="form-group col-md-4">
                            <asp:Label ID="lblEndorsementTrans" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEndorsementTransResource">Transactions:</asp:Label>
                            <ul class="input-group col-sm-7 col-xs-12">
                                <li>
                                    <eska:DropDownList ID="ddlEndorsementTransaction" runat="server" CssClass="form form-control"
                                        AutoPostBack="True" OnSelectedIndexChanged="ddlEndorsementTransaction_SelectedIndexChanged">
                                        <asp:ListItem meta:resourcekey="TransactionResource">----Select Endorsement Transaction----</asp:ListItem>
                                        <asp:ListItem Value="Policy" meta:resourcekey="GotoPolicyResource">Goto Policy</asp:ListItem>
                                        <asp:ListItem Value="Reinsurance" meta:resourcekey="GotoReinsuranceResources">Goto Reinsurance</asp:ListItem>
                                        <asp:ListItem Value="Automatic" meta:resourcekey="AutomaticResource">Do Automatic Reinsurance</asp:ListItem>
                                        <asp:ListItem Value="DeleteReinsurance" meta:resourceKey="ListItemResource7">Delete Reinsurance</asp:ListItem>
                                        <asp:ListItem Value="Voucher" meta:resourcekey="ShowVoucherResource">Show Voucher</asp:ListItem>
                                        <asp:ListItem Value="FlagAsPrinted" meta:resourcekey="FlagAsPrintedResource">Flag As: Printed</asp:ListItem>
                                        <asp:ListItem Value="FlagAsNotPrinted" meta:resourcekey="FlagAsNotPrintedResource">Flag As: Not Printed</asp:ListItem>
                                        <asp:ListItem Value="FlagAsSigned" meta:resourcekey="FlagAsSignedResource">Flag As: Signed</asp:ListItem>
                                        <asp:ListItem Value="FlagAsNotSigned" meta:resourcekey="FlagAsNotSignedResource">Flag As: Not Signed</asp:ListItem>
                                        <asp:ListItem Value="CreateRelatedPolicy" Enabled="false" meta:resourcekey="CreateRelatedPolicyResource">Create Related Endorsement</asp:ListItem>
                                    </eska:DropDownList>
                                </li>
                            </ul>
                        </div>
                    </div>
                    <div class="row form-row">
                        <div class="form-group col-md-4">
                            <asp:Label ID="lblTransactions" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTransactionsResource12">Add New Endorsement:</asp:Label>
                            <ul class="input-group col-sm-7 col-xs-12">
                                <li>
                                    <eska:DropDownList ID="ddlTransactions" runat="server" CssClass="form form-control"
                                        Enabled="False" AutoPostBack="True" OnSelectedIndexChanged="ddlTransactions_SelectedIndexChanged"
                                        meta:resourcekey="ddlTransactionsResource1">
                                    </eska:DropDownList>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>

            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ddlTransactions" />
            </Triggers>
        </asp:UpdatePanel>

        <br />
        <%--Endorsement Entry--%>
        <asp:UpdatePanel runat="server" ID="upEndorsementEntry" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblEndorsementEntry" runat="server" meta:resourcekey="lblEndorsementEntryResource1">Endorsement Entry</asp:Label>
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
                                        <asp:Label ID="lblCompany" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCompanyResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCompany" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-des form-control" meta:resourcekey="txtCompanyResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBranch" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-des form-control" meta:resourcekey="txtBranchResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBusinessType" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-des form-control" meta:resourcekey="txtBusinessTypeResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyProduct" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyProductResource1">Policy Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyProduct" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-des form-control" meta:resourcekey="txtPolicyProductResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInsuranceClass" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-des form-control" meta:resourcekey="txtInsuranceClassResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyTypeResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyType" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-des form-control" meta:resourcekey="txtPolicyTypeResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEndorsementNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblEndorsementNoResource1">Endorsement No.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtEndorsementNo" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-des form-control" meta:resourcekey="txtEndorsementNoResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEndorsementSerial" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEndorsementSerialResource1">Endorsement Serial</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtEndorsementSerial" TabIndex="-1" runat="server"
                                                    ReadOnly="True" CssClass="form-des form-control" meta:resourcekey="txtEndorsementSerialResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInwardPolicyNo" class="control-label col-sm-5 col-xs-12" runat="server" Text="Inward Policy No." meta:resourcekey="lblInwardPolicyNoResource"></asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtInwardPolicyNo" CssClass="form-des form-control" Enabled="false"></asp:TextBox>
                                                <asp:RequiredFieldValidator CssClass="error-control" ID="rfvInwardPolicyNo" runat="server" ControlToValidate="txtInwardPolicyNo"
                                                    ErrorMessage="Inward Policy Is Required" SetFocusOnError="true" ValidationGroup="save"
                                                    Enabled="false" meta:resourcekey="rfvInwardPolicyNo">*
                                                </asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceInwardPolicyNo" runat="server" Enabled="false"
                                                    CalloutPosition="Left" TargetControlID="rfvInwardPolicyNo">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblIssueDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblIssueDateResource1">Issue Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpIssueDate" runat="server" AcceptTime="true" CssClass="form-req form-control time-date" TimeEmptyErrorMessage="Issue Time is required"
                                                    TimeIsRequired="true" TimeValidationGroup="save" />

                                                <asp:RequiredFieldValidator ID="rfvIssueDate" CssClass="error-control" runat="server" ControlToValidate="dpIssueDate"
                                                    ErrorMessage="Issue Date is required" meta:resourcekey="rfvIssueDateResource1"
                                                    ValidationGroup="save">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="IssueDate" runat="server" Enabled="True" TargetControlID="rfvIssueDate" />
                                                <asp:CustomValidator ID="cvIssuePrevDays" CssClass="error-control" runat="server" ClientValidationFunction="CheckIssueDatePrevDays"
                                                    ControlToValidate="dpIssueDate" Enabled="true" ErrorMessage="Previous days exceeded"
                                                    meta:resourcekey="cvIssuePrevDays" ValidationGroup="save">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceIssuePrevDays" runat="server" Enabled="true"
                                                    TargetControlID="cvIssuePrevDays">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:HiddenField ID="hfNoOfPrevDays" runat="server" Value="0" />
                                                <asp:HiddenField ID="hfDateValue" runat="server" />
                                                <asp:HiddenField ID="hfAllowCopyIssueDateToEffectiveDate" runat="server" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEffectiveDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEffectiveDateResource1">Effective Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <asp:HiddenField ID="hfDeclarationEffectiveDate" runat="server" />
                                                <asp:HiddenField ID="hfPolicyEffectiveDate" runat="server" />
                                                <asp:HiddenField ID="hfFreezEndorsementEffectiveDate" runat="server" />
                                                <asp:HiddenField ID="hfUnFreezEndorsementEffectiveDate" runat="server" />
                                                <asp:HiddenField ID="hfEndorsementType" runat="server" />

                                                <uc1:Date ID="dpEffectiveDate" runat="server" AcceptTime="true" CssClass="form-des form-control time-date"
                                                    ReadOnly="false" TimeEmptyErrorMessage="Effective Time is required" TimeIsRequired="true"
                                                    TimeValidationGroup="save" />

                                                <asp:RequiredFieldValidator CssClass="error-control" ID="rfvEffectiveDate" runat="server" ControlToValidate="dpEffectiveDate"
                                                    ErrorMessage="Effective Date is required" meta:resourcekey="rfvEffectiveDateResource1"
                                                    ValidationGroup="save">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffectiveDate" runat="server" Enabled="True"
                                                    TargetControlID="rfvEffectiveDate" />
                                                <asp:CustomValidator ID="cvEffetiveAndExpiry" CssClass="error-control" runat="server" ClientValidationFunction="EffectiveAndExpiry"
                                                    ControlToValidate="dpEffectiveDate" ErrorMessage="Effective Date must be less than Exipry Date"
                                                    meta:resourcekey="cvEffetiveAndExpiryResource1" ValidationGroup="save">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffetiveAndExpiry" runat="server" Enabled="True"
                                                    TargetControlID="cvEffetiveAndExpiry">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:CustomValidator ID="cvEffectiveAndPolicyEffective" CssClass="error-control" runat="server" ClientValidationFunction="EffectiveAndPolicyEffective"
                                                    ControlToValidate="dpEffectiveDate" ErrorMessage="Effective Date can't be less than policy effective date"
                                                    meta:resourcekey="cvEffectiveAndPolicyEffectiveResource1" ValidationGroup="save">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffectiveAndPolicyEffective" runat="server"
                                                    Enabled="True" TargetControlID="cvEffectiveAndPolicyEffective">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:CustomValidator ID="cvDecAdjEffectiveAndLastDecEffective" CssClass="error-control" runat="server" ClientValidationFunction="DecAdjEffectiveAndGreaterDecEffective"
                                                    ControlToValidate="dpEffectiveDate" ErrorMessage="Effective Date can't be less than last declaration effective date"
                                                    ValidationGroup="save">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceDecAdjEffectiveAndLastDecEffective" runat="server"
                                                    Enabled="True" TargetControlID="cvDecAdjEffectiveAndLastDecEffective">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:CustomValidator ID="cvEffictiveandEndorsementdateEffictive" CssClass="error-control" runat="server" ClientValidationFunction="ComparePolicyAndEndorsementEffictive"
                                                    ControlToValidate="dpEffectiveDate" ErrorMessage="The Endorsement Effective Date equal the Policy Inception date ,please create endorsement with type Policy Cancelation."
                                                    meta:resourcekey="cvEffictiveandEndorsementdateEffictiveResource1" ValidationGroup="save">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffictiveandEndorsementdateEffictive" runat="server"
                                                    Enabled="True" TargetControlID="cvEffictiveandEndorsementdateEffictive">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:CustomValidator ID="cvEffectivedateofUnfreezEndorsement" CssClass="error-control" runat="server" ErrorMessage="The UnFreeze endorsement effective Date should be greater or equal effective date of freeze endorsement "
                                                    ControlToValidate="dpEffectiveDate" ValidationGroup="save" ClientValidationFunction="CompareFreezeAndUnfreezeEndorsementEffictive"
                                                    meta:resourcekey="cvEffectivedateofUnfreezEndorsementResource1">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffectivedateofUnfreezEndorsement" runat="server"
                                                    TargetControlID="cvEffectivedateofUnfreezEndorsement" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:CustomValidator ID="cvEffectivedateofNewEndorsement" CssClass="error-control" runat="server" ErrorMessage="The endorsement effective Date should be greater or equal effective date of latest un freeze endorsement"
                                                    ControlToValidate="dpEffectiveDate" ValidationGroup="save" ClientValidationFunction="CompareEndorsementWithUnfreezeEndorsementEffictive"
                                                    meta:resourcekey="cvEffectivedateofNewEndorsementResource1">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffectivedateofNewEndorsement" runat="server"
                                                    TargetControlID="cvEffectivedateofNewEndorsement" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:CustomValidator ID="cvEffictiveDateOfNewEndorsementGreaterOrEqualtheLastEndorsement" CssClass="error-control" runat="server" ErrorMessage="The endorsement effective Date should be greater or equal the effective date of latest endorsement"
                                                    ControlToValidate="dpEffectiveDate" ValidationGroup="save" ClientValidationFunction="EffictiveDateOfNewEndorsementGreaterOrEqualtheLastEndorsement">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffictiveDateOfNewEndorsementGreaterOrEqualtheLastEndorsement" runat="server"
                                                    TargetControlID="cvEffictiveDateOfNewEndorsementGreaterOrEqualtheLastEndorsement" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:HiddenField ID="hfEffictiveDateOfLastEndorsement" runat="server" />


                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExpiryDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblExpiryDateResource1">Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpExpiryDate" runat="server" AcceptTime="true" CssClass="form-des form-control time-date"
                                                    ReadOnly="true" TimeCalloutPosition="Left" TimeEmptyErrorMessage="Expiry Time is required"
                                                    TimeIsRequired="true" TimeValidationGroup="save" />

                                                <asp:RequiredFieldValidator ID="rfvExpiryDate" CssClass="error-control" runat="server" ControlToValidate="dpExpiryDate"
                                                    ErrorMessage="Expiry Date is required" meta:resourcekey="rfvExpiryDateResource1"
                                                    ValidationGroup="save">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceExpiryDate" runat="server" CalloutPosition="Left"
                                                    Enabled="True" TargetControlID="rfvExpiryDate" />
                                                <asp:CustomValidator ID="cvExpiryAndPolicyExpiry" CssClass="error-control" runat="server" ClientValidationFunction="ExpiryAndPolicyExpiry"
                                                    ControlToValidate="dpExpiryDate" ErrorMessage="policy Expiry date Date can't be less than  Expiry date"
                                                    meta:resourcekey="cvExpiryAndPolicyExpiryResource1" ValidationGroup="save">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceExpiryAndPolicyExpiry" runat="server" Enabled="True"
                                                    TargetControlID="cvExpiryAndPolicyExpiry">
                                                </AJAX:ValidatorCalloutExtender>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" runat="server" id="TREngineering">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblTestingPeriodExpiryDate" meta:resourcekey="lblTestingPeriodExpiryDateResource">Testing Period Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpTestingPeriodExpiryDate" runat="server" TabIndex="0" AcceptTime="true"
                                                    CssClass="form form-control  time-date" TimeValidationGroup="save"></uc1:Date>
                                                <asp:HiddenField ID="hfTestingPeriodExpiryDate" runat="server" />

                                                <asp:CustomValidator ID="cstvTestingPeriodExpiryDate" CssClass="error-control" runat="server" ValidationGroup="save"
                                                    ControlToValidate="dpTestingPeriodExpiryDate" ClientValidationFunction="CustomValidateTestingDateToExpiryDate"
                                                    ErrorMessage="Testing period Expiry Date must be larger than Expiry Date Of This Document"
                                                    Display="None" meta:resourcekey="dpTestingPeriodExpiryDateResource"></asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceTestingPeriodExpiryDate" runat="server" CalloutPosition="Right"
                                                    TargetControlID="cstvTestingPeriodExpiryDate" Enabled="true">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblMaintenanceExpiryDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblMaintenanceExpiryDateResource">Maintenance Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpMaintenanceExpiryDate" runat="server" TabIndex="0" AcceptTime="true"
                                                    CssClass="form form-control time-date" TimeValidationGroup="save"></uc1:Date>
                                                <asp:HiddenField ID="hfMaintenancePeriodExpiryDate" runat="server" />
                                                <asp:CustomValidator ID="cstvMaintenanceExpiryDate" CssClass="error-control" runat="server" ValidationGroup="save"
                                                    ControlToValidate="dpMaintenanceExpiryDate" ClientValidationFunction="CustomValidateMaintenanceDateToExpiryDate"
                                                    ErrorMessage="Maintenance Expiry Date must be larger than Expiry Date Of This Document"
                                                    Display="None" meta:resourcekey="dpMaintenanceExpiryDateResource"></asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceMaintenanceExpiryDate" runat="server" CalloutPosition="Right"
                                                    TargetControlID="cstvMaintenanceExpiryDate" Enabled="true">
                                                </AJAX:ValidatorCalloutExtender>

                                            </li>
                                        </ul>
                                    </div>

                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-12">
                                        <asp:Label ID="lblPeriodNotes" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblPeriodNotesResource">Period Notes</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <eska:MultiLineTextBox ID="txtPeriodNotes" runat="server" CssClass="form form-control" Rows="1"
                                                    MaxLength="2048"></eska:MultiLineTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblUWYear" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblUWYearResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtUWYear" runat="server" CssClass="form-des form-control" meta:resourcekey="txtUWYearResource1"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblFiscalYear" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFiscalYearResource1">Fiscal Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtFiscalYear" runat="server" CssClass="form-des form-control" meta:resourcekey="txtFiscalYearResource1"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblRenewal" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblRenewalResource1">Renewal</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtRenewal" runat="server" CssClass="form-des form-control" meta:resourcekey="txtRenewalResource1"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPaymentCycle" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPaymentCycleResource1">Policy Payment Cycle</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlPaymentMethod" runat="server" AddEmptyItem="False" CssClass="form-req form-control"
                                                    meta:resourcekey="ddlPaymentMethodResource1" Enabled="false">
                                                </eska:DropDownList>
                                                <asp:RequiredFieldValidator ID="rfvPaymentCycle" CssClass="error-control" runat="server" ControlToValidate="ddlPaymentMethod"
                                                    ErrorMessage="Policy Payment Cycle is required" meta:resourcekey="rfvPaymentCycleResource1"
                                                    ValidationGroup="save">*</asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExrate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblExrateResource1">Exrate</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <uc2:Currency ID="cExrate" runat="server" CssClass="form-des form-control" ReadOnly="true" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblVoucherDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblVoucherDateResource1">Voucher Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpVoucherDate" runat="server" CssClass="form-req form-control" TabIndex="0" />
                                                <asp:RequiredFieldValidator ID="rfvVoucherDate" CssClass="error-control" runat="server" ControlToValidate="dpVoucherDate"
                                                    ErrorMessage="Voucher Date is required" meta:resourcekey="rfvVoucherDateResource1"
                                                    ValidationGroup="save">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceVoucherDate" runat="server" CalloutPosition="Left"
                                                    Enabled="True" TargetControlID="rfvVoucherDate" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsured" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuredResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInsured" TabIndex="-1" runat="server" ReadOnly="True"
                                                    CssClass="form-des form-control" meta:resourcekey="txtInsuredResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div id="tdAccountManagerLabel" runat="server" class="form-group col-md-4">
                                        <asp:Label ID="lblAccountManager" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAccountManagerResource1">Account Manager</asp:Label>
                                        <ul id="tdAccountManagerLabelsgg" runat="server" class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" CssClass="form-des form-control" ID="txtAccountManager"
                                                    ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div runat="server" id="tdCancellation" class="form-group col-md-4">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblCancellationReason" meta:resourceKey="lblCancellationReasonResource1">Cancellation Reason</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlCancellationReason" runat="server" AddEmptyItem="true"
                                                    CssClass="form-req form-control" meta:resourcekey="ddlCancellationReason">
                                                </eska:DropDownList>
                                                <asp:RequiredFieldValidator ID="rfvlblCancellationReason" CssClass="error-control" runat="server" ErrorMessage="Cancellation Reason is required"
                                                    ControlToValidate="ddlCancellationReason" Enabled="false" ValidationGroup="save"
                                                    meta:resourcekey="rfvlblCancellationReasonResource1">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vcCancellationReason" runat="server" TargetControlID="rfvlblCancellationReason"
                                                    CalloutPosition="Left" Enabled="true" />

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblAttachments" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblAttachmentsResource1">Attachments</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <asp:FileUpload ID="fuAttachment" runat="server" CssClass="form form-control" Height="20px" meta:resourcekey="fuAttachmentResource1" onchange="return CheckExtension(this);"
                                                    onkeydown="return false;" onkeypress="return false;" />

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCollector" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCollectorResource1">Collector</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox ID="sggCollector" runat="server" CssClass="ajax-form-des form-control"
                                                    Enabled="false" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" OnChange="" OrderBy="" SQLQuery="">
                                                </eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblInsuredName" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblInsuredNameResource1">Insured Name</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInsuredName" TextMode="MultiLine" runat="server"
                                                    CssClass="form-des form-control" TabIndex="-1" ReadOnly="True" meta:resourcekey="txtInsuredNameResource1"></asp:TextBox>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCalculationBasis" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCalculationBasisResource1">Calculation Basis</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlCalculationBasis" runat="server" AddEmptyItem="False" CssClass="form-req form-control"
                                                    meta:resourcekey="ddlCalculationBasisResource1">
                                                </eska:DropDownList>
                                                <asp:RequiredFieldValidator ID="rfvCalculationBasis" CssClass="error-control" runat="server" ControlToValidate="ddlCalculationBasis"
                                                    ErrorMessage="Calculation Basis is required" meta:resourcekey="rfvCalculationBasisResource1"
                                                    ValidationGroup="save">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceCalculationBasis" runat="server" CalloutPosition="Left"
                                                    Enabled="True" TargetControlID="rfvCalculationBasis" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblBeneficiary" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblBeneficiaryResource1">Beneficiary</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBeneficiary" runat="server" CssClass="form-des form-control" meta:resourcekey="txtBeneficiaryResource1"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAccountedFor" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAccountedForResource1">Accounted For</asp:Label>

                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlAccountedFor" runat="server" AddEmptyItem="true" AutoPostBack="true"
                                                    CssClass="form-req form-control" Enabled="true" meta:resourcekey="ddlAccountedForResource1"
                                                    OnSelectedIndexChanged="ddlAccountedFor_SelectedIndexChanged">
                                                </eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender ID="vceAccountedFor" runat="server" CalloutPosition="Left"
                                                    Enabled="True" TargetControlID="rfvAccountedFor">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvAccountedFor" CssClass="error-control" runat="server" ControlToValidate="ddlAccountedFor"
                                                    ErrorMessage="Accounted For is required" meta:resourcekey="rfvAccountedForResource1"
                                                    ValidationGroup="save">*
                                                </asp:RequiredFieldValidator>

                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAccountedCustomer" class="control-label col-sm-5 col-xs-12" runat="server" meta:ResourceKey="lblAccountedCustomerResource1">Accounted Customer</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox ID="sggAccountedCustomer" runat="server" CssClass="ajax-form-req form-control"
                                                    Source="StoredProcedure" Enabled="false" AutoPostBack="true" OnTextChange="sggAccountedCustomer_TextChange"
                                                    DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2">
                                                </eska:SuggestTextBox>
                                                <AJAX:ValidatorCalloutExtender ID="vceAccountedCustomer" runat="server" TargetControlID="rfvAccountedCustomer">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvAccountedCustomer" CssClass="error-control" runat="server" ControlToValidate="sggAccountedCustomer"
                                                    ErrorMessage="Accounted Customer is required" meta:resourcekey="rfvAccountedCustomerResource1"
                                                    ValidationGroup="save">*
                                                </asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAccountedAccount" class="control-label col-sm-5 col-xs-12" runat="server" meta:ResourceKey="lblAccountedAccountResource1">Accounted Account</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox ID="sggAccountedAccount" runat="server" CssClass="ajax-form-req form-control"
                                                    Source="StoredProcedure" Enabled="false" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2">
                                                </eska:SuggestTextBox>
                                                <AJAX:ValidatorCalloutExtender ID="vceAccountedAccount" runat="server" CalloutPosition="Left"
                                                    TargetControlID="rfvAccountedAccount">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvAccountedAccount" CssClass="error-control" runat="server" ControlToValidate="sggAccountedAccount"
                                                    ErrorMessage="Accounted Account is required" meta:resourcekey="rfvAccountedAccountResource1"
                                                    ValidationGroup="save">*
                                                </asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAgentType" class="control-label col-sm-5 col-xs-12" runat="server" meta:ResourceKey="lblAgentTypeResource1">Agent type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlAgenttype" runat="server" AddEmptyItem="true" AutoPostBack="true"
                                                    CssClass="form-des form-control" Enabled="false">
                                                </eska:DropDownList>
                                                <asp:RequiredFieldValidator ID="rfvAgentType" runat="server" CssClass="error-control" ControlToValidate="ddlAgenttype"
                                                    ErrorMessage="Agent type is required" meta:resourcekey="rfvddlAgenttypeResource1"
                                                    ValidationGroup="save"></asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblAgent" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblEndoAgentResource1">Agent</asp:Label>
                                        <asp:Label ID="lblBroker" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblBrokerResource1" Visible="false">Broker</asp:Label>
                                        <asp:Label ID="lblSalesPerson" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblSalesPersonResource1"
                                            Visible="false">Sales Person</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtAgent" runat="server" CssClass="form-des form-control" meta:resourcekey="txtAgentResource1"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAgentCommission" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentCommissionResource1">Agent Comm. %</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtAgentCommission" runat="server" CssClass="form-des form-control" meta:resourcekey="txtAgentCommissionResource1"
                                                    ReadOnly="True" TabIndex="-1" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblReferenceFileNo" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblReferenceFileNoResource1">Agent Ref. No</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtReferenceFileNo" MaxLength="80" runat="server" TabIndex="-1"
                                                    ReadOnly="true" CssClass="form-des form-control"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvAgentRefNo" CssClass="error-control" runat="server" ControlToValidate="txtReferenceFileNo"
                                                    Enabled="false" ErrorMessage="Agent Ref. No is required" meta:resourceKey="rfvAgentRefNoResource1"
                                                    SetFocusOnError="true" ValidationGroup="save">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceReferenceFileNo" runat="server" Enabled="True"
                                                    TargetControlID="rfvAgentRefNo">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSumInsuredLC" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSumInsuredLCResource1">Sum Insured LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSumInsuredLC" runat="server" CssClass="form-des form-control" meta:resourcekey="txtSumInsuredLCResource1"
                                                    ReadOnly="True" TabIndex="-1" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblGrossPremiumLC" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblGrossPremiumLCResource1">Gross Premium LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtGrossPremiumLC" runat="server" CssClass="form-des form-control" meta:resourcekey="txtGrossPremiumLCResource1"
                                                    ReadOnly="True" TabIndex="-1" />

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTotalFeesLC" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblTotalFeesLCResource1">Total Fees LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtTotalFeesLC" runat="server" CssClass="form-des form-control" meta:resourcekey="txtTotalFeesLCResource1"
                                                    ReadOnly="True" TabIndex="-1" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCreatedby" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblCreatedbyResource">Created by</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtcreatedby" runat="server" CssClass="form-des form-control" ReadOnly="true"
                                                    TabIndex="-1">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCreateddate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourceKey="lblCreateddateResource">Creation Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCreateddate" runat="server" CssClass="form-des form-control" ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblModifiedby" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblModifiedbyResource">Modified by</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtmodifiedby" runat="server" CssClass="form-des form-control" ReadOnly="true"
                                                    TabIndex="-1">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblModificationDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblModificationDateResource">Modification Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtModificationDate" runat="server" CssClass="form-des form-control" ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblOSPremium" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblOSPremiumResource">OS Premium</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtOSPremium" runat="server" CssClass="form-des form-control" ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTotalOSPremium" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTotalOSPremiumResource">OS Commission</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtOSCommission" runat="server" CssClass="form-des form-control" ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInterestCount" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourceKey="lblInterestCountResource1">
                                                                Interests Count
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInterestCount" runat="server" CssClass="form-des form-control" ReadOnly="true">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" id="trInward" runat="server">
                                    <div class="form-group col-md-4" id="tdoursharePercent" runat="server">
                                        <asp:Label ID="lblOurShare_PoliciesEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblOurShare_PoliciesEntryResource">Our Share %</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:IntegerField ID="txtOurShare" runat="server" CssClass="form-des form-control" FieldType="Percent"
                                                    meta:resourcekey="txtOurShareResource1" ReadOnly="true">
                                                </eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceCompany_PoliciesEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuranceCompany_PoliciesEntryResource">
                                                           Leading Company
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInsruanceComapny" runat="server" CssClass="form-des form-control" ReadOnly="true"
                                                    TabIndex="-1">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCompanyShare" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="ResourcelblCompanyShare"
                                            Text="Leader Share %">
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:IntegerField ID="txt_CompanyShare" runat="server" CssClass="form-des form-control" FieldType="Percent"
                                                    meta:resourcekey="ResourcetxtCompanyShare" ReadOnly="true" ToolTip="Leading Company Share %">
                                                </eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" id="trInwardPrem" runat="server">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInwardPrem" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInwardPremResource">
                                                    Inward Premium
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:IntegerField ID="txtInwardPrem" runat="server" AcceptDecimalPoint="true" CssClass="form-des form-control"
                                                    DecimalMaxLength="3" FieldType="None" IntegerMaxLength="15" ReadOnly="true" TabIndex="-1">
                                                </eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInwardCom" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblInwardComResource">
                                                    Inward Commission
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:IntegerField ID="txtInwardCom" runat="server" AcceptDecimalPoint="true" CssClass="form-des form-control"
                                                    DecimalMaxLength="3" FieldType="Percent" IntegerMaxLength="15" ReadOnly="true"
                                                    TabIndex="-1">
                                                </eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblNotes" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblNotesResource1">Notes</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <eska:MultiLineTextBox ID="txtNotes" runat="server" CssClass="form form-control" Rows="2"
                                                    meta:resourcekey="txtNotesResource1" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranchCurrency" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranchCurrencyResource">Branch Ex-Rate
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <uc2:Currency ID="curBranchExRate" runat="server" CalloutPosition="Left" CssClass="form-des form-control"
                                                    CurrencyRequired="true" Enabled="false" ReadOnly="true" />
                                                <asp:HiddenField ID="hfExrateBranch" runat="server" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblWording" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblWordingResource1">Wordings</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <eska:MultiLineTextBox ID="txtWording" runat="server" CssClass="form form-control" Rows="2"
                                                    meta:resourcekey="txtWordingResource1" />
                                                <asp:CustomValidator ID="cvWording" runat="server" CssClass="error-control" ClientValidationFunction="WordingLenght"
                                                    ControlToValidate="txtWording" ErrorMessage="The Text size should be less than or equal 2048 character"
                                                    ValidationGroup="save">*
                                                </asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceWording" runat="server" TargetControlID="cvWording">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-2">
                                        <ul class="input-group col-sm-12 col-xs-12">
                                            <li>
                                                <asp:Button ID="btnCustomizeWordings" runat="server" CausesValidation="False" CssClass="btn btn-primary btn-xs "
                                                    Enabled="False" meta:resourcekey="btnCustomizeWordingsResource1" Text="Customize Wordings" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-2">
                                        <ul class="input-group col-sm-12 col-xs-12">
                                            <li>
                                                <asp:CheckBox ID="cbFrontingPolicy" runat="server" CssClass="lst-check checkbox-inline" Visible="false" Text="Fronting Policy"
                                                    meta:resourcekey="cbFrontingPolicyResource1" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblOfficeName" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblOfficeNameResource1"> Office Name </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList runat="server" ID="ddlOfficeName" ReadOnly="true" TabIndex="-1"
                                                    CssClass="form-req form-control" AddEmptyItem="true">
                                                </eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceOfficeName" TargetControlID="rfvOfficeName"
                                                    CalloutPosition="Left">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator runat="server" CssClass="error-control" ID="rfvOfficeName" ControlToValidate="ddlOfficeName"
                                                    ErrorMessage="Office Name is required" ValidationGroup="save" SetFocusOnError="true"
                                                    meta:Resourcekey="rfvOfficeNameResource1">*
                                                </asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdApplyToSubjects" runat="server" visible="false">
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:CheckBox ID="cbApplyToAllSubjects" runat="server" Checked="true" CssClass="label"
                                                    ForeColor="Black" meta:resourceKey="cbApplyToAllSubjectsResource1" Text="Apply to all Interests"
                                                    Visible="true" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdRelatedpolicyNo" runat="server">
                                        <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" Visible="false" ID="lblRelatedpolicyNo" meta:resourcekey="lblRelatedpolicyNoResource1">Related Endorsement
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
                                    <div class="form-group col-md-4" id="tdlbMarketingCost" runat="server">
                                        <asp:Label runat="server" ID="lblMarketingCost" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblMarketingCostReasource1"> Marketing Cost </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="tdtxtMarketingCost" runat="server">
                                            <li>
                                                <eska:IntegerField ID="txtMarketingCost" FieldType="Currency" runat="server" CssClass="form form-control"
                                                    MaxLength="18">
                                                </eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdlbMarketingCostLC" runat="server">
                                        <asp:Label runat="server" ID="lblMarketingCostLC" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblMarketingCostLCReasource1"> Marketing Cost LC </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" id="tdtxtMarketingCostLC" runat="server">
                                            <li>
                                                <eska:IntegerField ID="txtMarketingCostLC" FieldType="Currency" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="true" MaxLength="18">
                                                </eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li></li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessChannel" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBusinessChannelResource1">Business Channel</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBusinessChannel" CssClass="form-des form-control" ReadOnly="true" runat="server">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdlblMinPremium" visible="false">
                                        <asp:Label ID="lblMinimumPremium" runat="server" meta:resourcekey="lblMinimumPremiumResource1">Minimum Premium</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" runat="server" id="tdtxtMinPremium" visible="false">
                                            <li>
                                                <asp:TextBox ID="txtMinimumPremium" CssClass="form-des form-control" ReadOnly="true" runat="server">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:CheckBox ID="chkIncludeInProd" runat="server" Text="Include In Production" meta:resourcekey="chkIncludeInProdResource1"
                                                    AutoPostBack="False" Visible="false"></asp:CheckBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" runat="server" id="trCalculateExpiry" visible="false">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblcalculate" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblcalculateResource">Number Of Days.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:IntegerField ID="txtCalculateExpiry" runat="server" CssClass="form form-control"
                                                    MaxLength="4">
                                                </eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li></li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" runat="server">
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

                                <uc3:Flex ID="ucFlex" runat="server" />
                                <div class="row form-row">
                                    <asp:Label ID="lblPosted" runat="server" CssClass="Flag" Visible="False" Width="200px"
                                        meta:resourcekey="lblPostedResource1">POSTED</asp:Label>
                                    <asp:Label ID="lblPrinted" runat="server" CssClass="Flag" Visible="False" meta:resourcekey="lblPrintedResource1">PRINTED</asp:Label>
                                    <asp:Label ID="lblReinsured" runat="server" CssClass="Flag" Visible="False" meta:resourcekey="lblReinsuredResource1">REINSURED</asp:Label>
                                    <asp:Label ID="lblCanceled" runat="server" CssClass="Flag" Visible="False" meta:resourcekey="lblCanceledResource1">CANCELED</asp:Label>
                                    <asp:Label ID="lblFreezed" runat="server" CssClass="Flag" Visible="False" meta:resourcekey="lblFreezedResource1">FREEZED</asp:Label>
                                    <asp:Label ID="lblCalculated" runat="server" CssClass="Flag" Visible="false" meta:resourcekey="lblCalculatedResource1">CALCULATED</asp:Label>
                                </div>
                            </div>
                            <div class="box-footer">
                                <asp:Button ID="btnConfirmAttachments" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Confirm Attachments"
                                    Visible="False" Enabled="False" OnClick="btnConfirmAttachments_Click"
                                    meta:resourcekey="btnConfirmAttachmentsResource1" />
                                <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Save" ValidationGroup="save"
                                    Enabled="False" OnClick="btnSave_Click" meta:resourcekey="btnSaveResource1" />
                                <asp:Button ID="btnUpdate" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Update" ValidationGroup="save"
                                    Visible="False" Enabled="False" OnClick="btnUpdate_Click" meta:resourcekey="btnUpdateResource1" />
                            </div>
                            <eska:BallonToolTip ID="BallonExt" runat="server" ShowToolTip="false" TargetControlID="btnSave"
                                ToolTipText="To save your changes  please click save " />
                        </div>
                    </div>
                </div>
                <div class="popup-wrapper">
                <AJAX:ModalPopupExtender ID="mpeWordingCustomization" runat="server" TargetControlID="btnCustomizeWordings"
                    PopupControlID="pnlWordingCustomization" DropShadow="True" BackgroundCssClass="ModalPopupBackground"
                    CancelControlID="btnCancel" DynamicServicePath="" Enabled="True">
                </AJAX:ModalPopupExtender>

                <asp:Panel ID="pnlWordingCustomization" runat="server" Style="display: none" meta:resourcekey="pnlWordingCustomizationResource1">
                    <div class="modal">
                        <div class="modal-dialog modal-sm">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblWordingCustomization" runat="server" meta:resourcekey="lblWordingCustomizationResource1">Wording Customization</asp:Label></span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="modal-body">
                                    <fieldset style="margin: 2px;">
                                        <legend class="subject-legend">Suggested Wordings</legend>
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span></span>
                                                        </h3>
                                                        <div class="box-tools pull-right">
                                                        </div>
                                                        <!-- /.box-tools -->
                                                    </div>
                                                    <!-- /.box-header -->
                                                    <div class="box-body">
                                                        <div class="dataTables_wrapper">
                                                            <div class="row">
                                                                <div class="col-sm-12 table-responsive">
                                                                    <div id="tdEndorsmentWording">
                                                                        <div id="DivEndorsmentWording" class="grid-container3">
                                                                            <eska:GridView ID="gvEndorsmentWording" runat="server" CssClass="new-grid" Width="100%"
                                                                                ShowCheckBox="True" RowHoverCssClass="HoverRow" AutoGenerateColumns="False" DataKeyNames="ID"
                                                                                GridContainer="tdEndorsmentWording" LinkableRows="False" meta:resourcekey="gvEndorsmentWordingResource1">
                                                                                <Columns>
                                                                                    <asp:BoundField meta:resourcekey="BoundFieldResource11">
                                                                                        <ItemStyle Width="2%" HorizontalAlign="Center"></ItemStyle>
                                                                                        <HeaderStyle Width="2%" HorizontalAlign="Center"></HeaderStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="WORD_TEXT" HeaderText="Wordings" meta:resourcekey="BoundWORD_TEXTResource">
                                                                                        <ItemStyle Width="98%"></ItemStyle>
                                                                                        <HeaderStyle Width="98%"></HeaderStyle>
                                                                                    </asp:BoundField>
                                                                                </Columns>
                                                                            </eska:GridView>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="row">
                                                            <asp:Button ID="btnAddWording" runat="server" CssClass="btn btn-primary btn-xs" Text="Add Wording"
                                                                CausesValidation="False" OnClick="btnAddWording_Click" meta:resourcekey="btnAddWordingResource1" />
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-12">
                                                                <ul class="input-group col-sm-12 col-xs-12">
                                                                    <li>
                                                                        <fieldset style="margin: 2px;">
                                                                            <legend class="subject-legend">Endorsement Wordings</legend>
                                                                            <eska:MultiLineTextBox ID="txtWordingCustomization" runat="server" CssClass="form form-control"
                                                                                BorderColor="White" meta:resourcekey="txtWordingCustomizationResource1"></eska:MultiLineTextBox>
                                                                        </fieldset>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                    </div>

                                                </div>
                                            </div>
                                        </div>
                                    </fieldset>
                                </div>
                                <div class="modal-footer">
                                      <asp:Button ID="btnAcceptWording" runat="server" CssClass="btn btn-primary btn-xs" Text="Accept" CausesValidation="False"
                                                        OnClick="btnAcceptWording_Click" meta:resourcekey="btnAcceptWordingResource1" />
                                      <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-primary btn-xs" Text="Cancel" CausesValidation="False"
                                                        meta:resourcekey="btnCancelResource1" />
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>
                </div>

            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="btnSave" />
                <asp:PostBackTrigger ControlID="btnUpdate" />
            </Triggers>
        </asp:UpdatePanel>
        <%-- Endorsement Shares--%>

         <div class="row">
            <div class="col-md-12">
                <div class="box-body">
                    <div class="row form-row">
                        <div class="form-group col-md-12">
                            <asp:UpdatePanel runat="server" ID="upShares" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Panel ID="pnlShares" runat="server" meta:resourcekey="pnlSharesResource1">
                                        <AJAX:TabContainer runat="server" ID="tcPolicyShares" ActiveTabIndex="0">
                                            <AJAX:TabPanel ID="tpPolicyattachment" runat="server" HeaderText="Attachments" TabIndex="3"
                                                meta:resourcekey="tpPolicyattachmentResource">
                                                <ContentTemplate>
                                                    <asp:UpdatePanel runat="server" ID="upTransactionsList" RenderMode="Inline" UpdateMode="Conditional">
                                                        <ContentTemplate>
                                                            <asp:Panel ID="pnlTransactionsList" runat="server">                                           
                                                                <div class="row form-row">
                                                                    <div class="form-group col-md-4">
                                                                        <asp:Label ID="lblTransaction" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTransactionResource">Transaction</asp:Label>
                                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                                            <li>
                                                                                 <eska:DropDownList ID="ddlTransactionsAttachments" runat="server" AddEmptyItem="true" 
                                                                                AutoPostBack="True" CssClass="form form-control" OnSelectedIndexChanged="ddlTransactionsAttachments_SelectedIndexChanged"
                                                                                >
                                                                                <asp:ListItem Text="" Value=""></asp:ListItem>
                                                                                <asp:ListItem Text="Mark as recieved" Value="1" meta:resourcekey="MarkAsRecievedResource"></asp:ListItem>
                                                                            </eska:DropDownList>
                                                                            </li>
                                                                        </ul>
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
                                                                                    <asp:Label ID="Label79" runat="server" meta:resourcekey="lblEndoAttachmentsListResource">Endorsement Attachments List</asp:Label>
                                                                                </span>
                                                                            </h3>
                                                                            <div class="box-tools pull-right">
                                                                                <asp:LinkButton ID="ImgBtnAttachmentDelete" OnClick="ImgBtnAttachmentDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                                                <asp:LinkButton ID="ImgBtnAttachmentAdd" OnClick="ImgBtnAttachmentsAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                                                <asp:LinkButton ID="ImgBtnAttachmentPrint" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                                                                <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyAttachments,30);"><i class="fa fa-plus-square-o"></i></button>
                                                                                <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyAttachments,-30);"><i class="fa fa-minus-square-o"></i></button>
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
                                                                                                        <eska:GridView ID="gvPolicyAttachments" runat="server" CssClass="new-grid" RowHoverTitle="click attachment to view"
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
                                                                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                                                                            </asp:BoundField>
                                                                                                            <asp:TemplateField HeaderText="Attachment" meta:resourcekey="AttachmentResource">
                                                                                                                <ItemStyle Width="24%"></ItemStyle>
                                                                                                                <HeaderStyle Width="24%"></HeaderStyle>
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
                                                                                                            <asp:TemplateField HeaderText="Received Date" meta:resourcekey="ReceivedDateResource">
                                                                                                                <ItemStyle Width="8%"></ItemStyle>
                                                                                                                <HeaderStyle Width="8%"></HeaderStyle>
                                                                                                                <ItemTemplate>
                                                                                                                    <asp:Label ID="lblReceivedDate" runat="server" Text='<%# DocumentReceivedDate(Eval("RECEIVED_DATE")) %>'></asp:Label>
                                                                                                                </ItemTemplate>
                                                                                                            </asp:TemplateField>
                                                                                                            <asp:BoundField DataField="REMARKS" HeaderText="Remarks" meta:resourcekey="BoundRemarksResource20">
                                                                                                                <ItemStyle Width="26%" />
                                                                                                                <HeaderStyle Width="26%" />
                                                                                                            </asp:BoundField>
                                                                                                            <asp:TemplateField HeaderText="Document Type" meta:resourcekey="DocumentTypeResorces">
                                                                                                                <ItemStyle Width="15%"></ItemStyle>
                                                                                                                <HeaderStyle Width="15%"></HeaderStyle>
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
                                                                                                    </eska:GridView>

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
                                                                                        <asp:Label ID="lblPolicyAttachmentsEntry" runat="server" meta:resourcekey="lblEndoAttachmentsEntryResource">Endorsement Attachments Entry</asp:Label>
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
                                                                                        <asp:Label ID="lblDocType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDocTypeResource1">Document Type</asp:Label>
                                                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                                                            <li>
                                                                                                <eska:SuggestTextBox ID="sggDocType" runat="server" AutoPostBack="true" CssClass="ajax-form form-control"
                                                                                                    DataTable="" DataTextField="A.Name" DataValueField="A.ID" FilterBy="" FilterMode="AnyWhere"
                                                                                                    Source="StoredProcedure" OnTextChange="sggDocType_TextChange">
                                                                                                </eska:SuggestTextBox>
                                                                                            </li>
                                                                                        </ul>
                                                                                    </div>
                                                                                    <div class="form-group col-md-4">
                                                                                        <asp:Label ID="lblReciveDate" runat="server" meta:resourcekey="lblReciveDateResource1">Receive Date</asp:Label>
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
                                                                                <div class="row form-row"  id="trCertificateAttachment" runat="server" visible="false">
                                                                                    <div class="form-group col-md-4">
                                                                                        <asp:Label ID="lblCertificateNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCertificateNoResource1">Certificate No</asp:Label>
                                                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                                                            <li>
                                                                                                <eska:SuggestTextBox ID="sggCertificateNo" runat="server" AutoPostBack="true" CssClass="ajax-form form-control"
                                                                                                    DataTable="" DataTextField="NAME" DataValueField="ID" FilterBy="" FilterMode="AnyWhere"
                                                                                                    Source="StoredProcedure" OnTextChange="sggCertificateNo_TextChange">
                                                                                                </eska:SuggestTextBox>
                                                                                            </li>
                                                                                        </ul>
                                                                                    </div>
                                                                                    <div class="form-group col-md-4">
                                                                                        <asp:Label ID="lblCertificatesTypes" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCertificatesTypesResource">Certificate Type</asp:Label>
                                                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                                                            <li>
                                                                                                 <eska:DropDownList ID="ddlCertificatesTypes" Enabled="false" AddEmptyItem="True" runat="server" CssClass="form form-control">
                                                                                                </eska:DropDownList>
                                                                                            </li>
                                                                                        </ul>
                                                                                    </div>
                                                                                </div>
                                                                                <div class="row form-row">
                                                                                    <div class="form-group col-md-12">
                                                                                        <asp:Label ID="lblRemarks" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblRemarksResource1">Remarks</asp:Label>
                                                                                        <ul class="input-group col-sm-10 col-xs-12">
                                                                                            <li>
                                                                                                 <asp:TextBox ID="txtRemark" runat="server" CssClass="form" MaxLength="80"></asp:TextBox>
                                                                                            </li>
                                                                                        </ul>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                            <div class="box-footer">
                                                                                <asp:Button ID="btnAttachmentSave" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Save" meta:resourcekey="btnAttachmentSaveResource1"
                                                                                                    OnClick="btnAttachmentSave_Click"></asp:Button>
                                                                                <asp:Button ID="btnAttachmentUpdate" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Update"
                                                                                                    OnClick="btnAttachmentUpdate_Click" meta:resourcekey="btnAttachmentUpdateResource"></asp:Button>

                                                                            </div>
                                                                        </div>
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
                                            </AJAX:TabPanel>
                                            <AJAX:TabPanel ID="tpPolicyInuredEntry" runat="server" Enabled="false" HeaderText="Insureds"
                                                TabIndex="0" meta:resourcekey="tpPolicyInuredEntryResource">
                                                <ContentTemplate>                               
                                                    <div class="row">
                                                        <div class="col-md-12">
                                                            <div class="box box-blue box-solid">
                                                                <div class="box-header with-border">
                                                                    <h3 class="box-title">
                                                                        <span>
                                                                            <asp:Label ID="lblEndorsementInsuredList" runat="server" meta:resourcekey="lblEndorsementInsuredListResource1">Endorsement Insured List</asp:Label>
                                                                        </span>
                                                                    </h3>
                                                                    <div class="box-tools pull-right">
                                                                        <asp:LinkButton ID="ImgBtnInsuredsDelete" OnClick="ImgBtnInsuredsDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                                        <asp:LinkButton ID="ImgBtnInsuredsAdd" OnClick="ImgBtnInsuredsAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divInsured,30);"><i class="fa fa-plus-square-o"></i></button>
                                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divInsured,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                                    </div>
                                                                    <!-- /.box-tools -->
                                                                </div>
                                                                <!-- /.box-header -->
                                                                <div class="box-body">
                                                                    <div class="dataTables_wrapper">
                                                                        <div class="row">
                                                                            <div class="col-sm-12 table-responsive">
                                                                                <div id="tdInsured">
                                                                                    <div id="divInsured" class="grid-container3">
                                                                                        <eska:GridView ID="gvInsured" runat="server" CssClass="new-grid" RowHoverTitle="click insured to edit"
                                                                                            RowHoverCssClass="HoverRow" AutoGenerateColumns="False" DataKeyNames="FCS_CST_ID"
                                                                                            ShowCheckBox="True" GridContainer="tdInsured" OnSelectedIndexChanging="gvPolicyInsured_SelectedIndexChanging"
                                                                                            meta:resourcekey="gvInsuredResource1" ASC_Image_Url="~/App_Themes/Images/asc_Image.png"
                                                                                            DESC_Image_Url="~/App_Themes/Images/desc_Image.png" Modified_By="" SkipFirstRow="False"
                                                                                            SortExp=" ASC ASC ASC ASC ASC ASC ASC ASC ASC ASC">
                                                                                            <Columns>
                                                                                                <asp:BoundField>
                                                                                                    <HeaderStyle Width="2%" />
                                                                                                    <ItemStyle Width="2%" />  
                                                                                                </asp:BoundField>
                                                                                                <asp:TemplateField HeaderText="Insured" meta:resourcekey="BoundCustomerNameResource">
                                                                                                    <ItemTemplate>
                                                                                                        <%#Eval("Customer"+this.GetName) %>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle Width="36%"></ItemStyle>
                                                                                                    <HeaderStyle Width="36%"></HeaderStyle>
                                                                                                </asp:TemplateField>
                                                                                                <asp:BoundField DataField="SHARE_PER" HeaderText="Share %" meta:resourcekey="BoundSHARE_PERResource">
                                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                                </asp:BoundField>
                                                                                                <asp:BoundField DataField="AmountLCFormated" HeaderText="Amount" meta:resourcekey="BoundAmountLCFormatedResource">
                                                                                                    <ItemStyle Width="16%" HorizontalAlign="Right"></ItemStyle>
                                                                                                    <HeaderStyle Width="16%"></HeaderStyle>
                                                                                                </asp:BoundField>
                                                                                                <asp:BoundField DataField="NOTES" HeaderText="Note" meta:resourcekey="BoundNOTESResource">
                                                                                                    <ItemStyle Width="36%"></ItemStyle>
                                                                                                    <HeaderStyle Width="36%"></HeaderStyle>
                                                                                                </asp:BoundField>
                                                                                            </Columns>
                                                                                            <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                                        </eska:GridView>

                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <asp:Panel ID="pnlInsuredsEntry" runat="server" Visible="False" meta:resourcekey="pnlInsuredsEntryResource1">
                                                        <div class="row">
                                                            <div class="col-md-12">
                                                                <div class="box box-blue box-solid">
                                                                    <div class="box-header with-border">
                                                                        <h3 class="box-title">
                                                                            <span>
                                                                                <asp:Label ID="lblEndoresementInsuredEntry" runat="server" meta:resourcekey="lblEndoresementInsuredEntryResource11">Endorsement Insured Entry</asp:Label>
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
                                                                                <asp:Label ID="lblEntryInsured" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblEntryInsuredResource1">Insured</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                         <eska:SuggestTextBox ID="sggEntryInsured" runat="server" CssClass="ajax-form-req form-control"
                                                                                            AutoPostBack="True" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                                                            OnTextChange="sggEntryInsured_TextChange" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                                                            meta:resourcekey="sggEntryInsuredResource1" OnChange="" OrderBy="" SQLQuery=""
                                                                                            SpName="" SpParameters="">
                                                                                        </eska:SuggestTextBox>
                                                                                        <asp:RequiredFieldValidator
                                                                                            ID="rfvEntryInsured" runat="server" CssClass="error-control" ValidationGroup="insured" ControlToValidate="sggEntryInsured"
                                                                                            ErrorMessage="Insured is required" meta:resourcekey="rfvEntryInsuredResource1">*</asp:RequiredFieldValidator>
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceEntryInsured" runat="server" TargetControlID="rfvEntryInsured"
                                                                                            Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                 <asp:Label ID="lblShare" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblShareResource1">Share %</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                         <eska:IntegerField ID="txtInsuredPercentage" runat="server" CssClass="form-req form-control"
                                                                                            AcceptDecimalPoint="True" DecimalMaxLength="5" IntegerMaxLength="5" FieldType="None"
                                                                                            meta:resourcekey="txtInsuredPercentageResource1"></eska:IntegerField>
                                                                                        <asp:HiddenField ID="hfMaxInsuredShare" runat="server" />
                                                                                       <asp:RequiredFieldValidator
                                                                                            ID="rfvInsuredPercentage" runat="server" CssClass="error-control" ValidationGroup="insured" ControlToValidate="txtInsuredPercentage"
                                                                                            ErrorMessage="Insured Share is required" meta:resourcekey="rfvInsuredPercentageResource1">*</asp:RequiredFieldValidator>
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceInsuredPercentage" runat="server" TargetControlID="rfvInsuredPercentage"
                                                                                            Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                        <asp:CustomValidator ID="cvMaxInsuredShare" CssClass="error-control" runat="server" ValidationGroup="insured"
                                                                                            ControlToValidate="txtInsuredPercentage" ClientValidationFunction="ValidateInsuredMaxShare"
                                                                                            Text="*" meta:resourcekey="cvMaxInsuredShareResource1" />
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceMaxInsuredShare" runat="server" TargetControlID="cvMaxInsuredShare"
                                                                                            Enabled="True" />
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblAccountNo" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAccountNoResource1">Account No.</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                         <eska:SuggestTextBox ID="sggChartOfAccount" runat="server" CssClass="ajax-form-req form-control"
                                                                                            DataTable="" DataTextField="ID, NAME,NAME2" DataValueField="ID" FilterBy="" FilterMode="AnyWhere"
                                                                                            meta:resourceKey="sggEntryInsuredResource1" OnChange="" OrderBy="" Source="StoredProcedure"
                                                                                            SQLQuery="" Visible="False" Width="186px" SpName="" SpParameters="">
                                                                                        </eska:SuggestTextBox>
                                                                                        <asp:TextBox ID="txtInsuredAccountNo" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                                                            meta:resourcekey="txtInsuredAccountNoResource1"></asp:TextBox>
                                                                                        <asp:HiddenField ID="hfInsuredAccountNo" runat="server" />
                                                                                        <asp:RequiredFieldValidator runat="server" CssClass="error-control" ID="rfvInsuredCOA" ErrorMessage="Account no. is required"
                                                                                            ControlToValidate="sggChartOfAccount" meta:resourceKey="rfvInsuredCOAResource1"
                                                                                            Enabled="False" ValidationGroup="insured">*
                                                                                        </asp:RequiredFieldValidator>
                                                                                        <AJAX:ValidatorCalloutExtender runat="server" ID="vceInsuredCOA" CalloutPosition="Left"
                                                                                            TargetControlID="rfvInsuredCOA" Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="row form-row">
                                                                            <div class="form-group col-md-12">
                                                                                 <asp:Label ID="lblInsuredNote" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblInsuredNoteResource1">Note</asp:Label>
                                                                                <ul class="input-group col-sm-10 col-xs-12">
                                                                                    <li>
                                                                                        <eska:MultiLineTextBox ID="txtInsuredNote" runat="server" CssClass="form form-control" MaxLength="500"
                                                                                           meta:resourcekey="txtInsuredNoteResource1"></eska:MultiLineTextBox>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                    <div class="box-footer">
                                                                        <asp:Button runat="server" ID="btnNewInsured" CssClass="btn btn-primary btn-xs pull-right" Text="New Insured"
                                                                                            CausesValidation="False" OnClick="btnNewProfile_Click" />
                                                                        <asp:Button ID="btnInsuredSave" runat="server" ValidationGroup="insured"
                                                                                            CssClass="btn btn-primary btn-xs pull-right" Text="Save" OnClick="btnInsuredSave_Click" meta:resourcekey="btnInsuredSaveResource1"></asp:Button>
                                                                        <asp:Button ID="btnInsuredUpdate" runat="server" ValidationGroup="insured"
                                                                                            CssClass="btn btn-primary btn-xs pull-right" Text="Update" OnClick="btnInsuredUpdate_Click" meta:resourcekey="btnInsuredUpdateResource1"></asp:Button>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </asp:Panel>
                                                    <uc7:NewInsured ID="ucNewInsured" runat="server" />
                                                </ContentTemplate>
                                            </AJAX:TabPanel>
                                            <AJAX:TabPanel ID="tpPolicyBeneficiary" runat="server" HeaderText="Beneficiaries"
                                                Enabled="false" TabIndex="1" meta:resourcekey="tpPolicyBeneficiaryResource">
                                                <ContentTemplate>
                                                    <div class="row">
                                                        <div class="col-md-12">
                                                            <div class="box box-blue box-solid">
                                                                <div class="box-header with-border">
                                                                    <h3 class="box-title">
                                                                        <span><asp:Label ID="lblEndorsementBeneficiariesList" runat="server" meta:resourcekey="lblEndorsementBeneficiariesListResource1">Endorsement Beneficiaries List</asp:Label></span>
                                                                    </h3>
                                                                    <div class="box-tools pull-right">
                                                                        <asp:LinkButton ID="ImgBtnBeneficiariesDelete" OnClick="ImgBtnBeneficiariesDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                                        <asp:LinkButton ID="ImgBtnBeneficiariesAdd" OnClick="ImgBtnBeneficiariesAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divBeneficiaries,30);"><i class="fa fa-plus-square-o"></i></button>
                                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divBeneficiaries,-30);"><i class="fa fa-minus-square-o" ></i></button>
                                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                                    </div>
                                                                    <!-- /.box-tools -->
                                                                </div>
                                                                <!-- /.box-header -->
                                                                <div class="box-body">
                                                                    <div class="dataTables_wrapper">
                                                                        <div class="row">
                                                                            <div class="col-sm-12 table-responsive">
                                                                                <div id="tdBeneficiaries">
                                                                                    <div id="divBeneficiaries" class="grid-container3">
                                                                                            <eska:GridView ID="gvBenefficiaies" runat="server" CssClass="new-grid" RowHoverTitle="click beneficiary to edit"
                                                                                            RowHoverCssClass="HoverRow" AutoGenerateColumns="False" DataKeyNames="FCS_CST_ID"
                                                                                            ShowCheckBox="True" GridContainer="tdBeneficiaries" OnSelectedIndexChanging="gvBenefficiaies_SelectedIndexChanging"
                                                                                            meta:resourcekey="gvBenefficiaiesResource1">
                                                                                            <Columns>
                                                                                                 <asp:BoundField>
                                                                                                        <HeaderStyle Width="2%" />
                                                                                                        <ItemStyle Width="2%" />  
                                                                                                    </asp:BoundField>
                                                                                                <asp:TemplateField HeaderText="Benefficiary" meta:resourcekey="BoundCustomerNameResource1">
                                                                                                    <ItemTemplate>
                                                                                                        <%#Eval("Customer"+this.GetName)%>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle Width="36%"></ItemStyle>
                                                                                                    <HeaderStyle Width="36%"></HeaderStyle>
                                                                                                </asp:TemplateField>
                                                                                                <asp:BoundField DataField="SHARE_PER" HeaderText="Share %" meta:resourcekey="BoundSHARE_PERResource1">
                                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                                </asp:BoundField>
                                                                                                <asp:BoundField DataField="AmountLCFormated" HeaderText="Amount" meta:resourcekey="BoundAmountLCFormatedResource1">
                                                                                                    <ItemStyle Width="16%" HorizontalAlign="Right"></ItemStyle>
                                                                                                    <HeaderStyle Width="16%"></HeaderStyle>
                                                                                                </asp:BoundField>
                                                                                                <asp:BoundField DataField="NOTES" HeaderText="Notes" meta:resourcekey="BoundNOTESResource1">
                                                                                                    <ItemStyle Width="36%"></ItemStyle>
                                                                                                    <HeaderStyle Width="36%"></HeaderStyle>
                                                                                                </asp:BoundField>
                                                                                            </Columns>
                                                                                            <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                                        </eska:GridView>
                                                                                    </div>
                                                                                </div>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <asp:Panel ID="pnlBeneficiariesEntry" runat="server" Visible="False" meta:resourcekey="pnlBeneficiariesEntryResource1">

                                                        <div class="row">
                                                            <div class="col-md-12">
                                                                <div class="box box-blue box-solid">
                                                                    <div class="box-header with-border">
                                                                        <h3 class="box-title">
                                                                            <span><asp:Label ID="lblEndorsementBeneficiariesEntry" runat="server" meta:resourcekey="lblEndorsementBeneficiariesEntryResource1">Endorsement Beneficiaries Entry</asp:Label></span>
                                                                        </h3>
                                                                        <div class="box-tools pull-right">
                                                                        </div>
                                                                        <!-- /.box-tools -->
                                                                    </div>
                                                                    <!-- /.box-header -->
                                                                    <div class="box-body">
                                                                        <div class="row form-row">
                                                                            <div class="form-group col-md-4">
                                                                                 <asp:Label ID="lblEntryBeneficiary" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEntryBeneficiaryResource1">Beneficiary</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                         <eska:SuggestTextBox ID="sggEntryBeneficiary" runat="server" CssClass="ajax-form-req form-control"
                                                                                            AutoPostBack="True" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                                                            OnTextChange="sggEntryBeneficiary_TextChange" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                                                            meta:resourcekey="sggEntryBeneficiaryResource1" OnChange="" OrderBy="" SQLQuery="">
                                                                                        </eska:SuggestTextBox>
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceEntryBeneficiary" runat="server" TargetControlID="rfvEntryBeneficiary"
                                                                                            Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>                                                                  
                                                                                        <asp:RequiredFieldValidator ID="rfvEntryBeneficiary" runat="server" CssClass="error-control" ValidationGroup="beneficiary"
                                                                                            ControlToValidate="sggEntryBeneficiary" ErrorMessage="Beneficiary is required"
                                                                                            meta:resourcekey="rfvEntryBeneficiaryResource1">*</asp:RequiredFieldValidator>

                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblBeneficiaryShare" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBeneficiaryShareResource1">Share %</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                         <eska:IntegerField ID="txtBeneficaryPercentage" runat="server" CssClass="form-req form-control"
                                                                                            AcceptDecimalPoint="True" DecimalMaxLength="5" IntegerMaxLength="5" FieldType="None"
                                                                                            meta:resourcekey="txtBeneficaryPercentageResource1"></eska:IntegerField>
                                                                                        <asp:HiddenField ID="hfMaxBeneficiaryShare" runat="server" />
                                                                                        <asp:RequiredFieldValidator
                                                                                            ID="rfvBeneficaryPercentage" runat="server" CssClass="error-control" ValidationGroup="beneficiary" ControlToValidate="txtBeneficaryPercentage"
                                                                                            ErrorMessage="Beneficary Share is required" meta:resourcekey="rfvBeneficaryPercentageResource1">*</asp:RequiredFieldValidator>
                                                                                        <asp:CustomValidator ID="cvMaxBeneficiaryShare" CssClass="error-control" runat="server" ValidationGroup="beneficiary"
                                                                                            ControlToValidate="txtBeneficaryPercentage" ClientValidationFunction="ValidateBeneficiaryMaxShare"
                                                                                            Text="*" meta:resourcekey="cvMaxBeneficiaryShareResource1" />
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceMaxBeneficiaryShare" runat="server" TargetControlID="cvMaxBeneficiaryShare"
                                                                                            Enabled="True" />
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceBeneficaryPercentage" runat="server" TargetControlID="rfvBeneficaryPercentage"
                                                                                            Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>

                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblBeneficiaryAccountNo" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBeneficiaryAccountNoResource1">Account No.</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                         <asp:TextBox ID="txtBeneficiaryAccountNo" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                                                            meta:resourcekey="txtBeneficiaryAccountNoResource1"></asp:TextBox>
                                                                                        <asp:HiddenField ID="hfBeneficiaryAccountNo" runat="server" />
                                                                                        <asp:HiddenField ID="hfOldCustomer" runat="server" />
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="row form-row">
                                                                            <div class="form-group col-md-12">
                                                                                <asp:Label ID="lblBeneficiaryNote" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblBeneficiaryNoteResource1">Notes</asp:Label>
                                                                                <ul class="input-group col-sm-10 col-xs-12">
                                                                                    <li>
                                                                                        <eska:MultiLineTextBox ID="txtBeneficiaryNote" runat="server" MaxLength="500" CssClass="form form-control"
                                                                                            meta:resourcekey="txtBeneficiaryNoteResource1"></eska:MultiLineTextBox>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                    <div class="box-footer">
                                                                        <asp:Button ID="btnNewBeneficiary" runat="server" CssClass="btn btn-primary btn-xs pull-right" CausesValidation="False"
                                                                                            Text="New Beneficiary" OnClick="btnNewBeneficiary_Click" meta:resourcekey="btnNewBeneficiaryResource1"></asp:Button>
                                                                        <asp:Button ID="btnBeneficiarySave" runat="server" ValidationGroup="beneficiary"
                                                                                            CssClass="btn btn-primary btn-xs pull-right" Text="Save" OnClick="btnBeneficiarySave_Click" meta:resourcekey="btnBeneficiarySaveResource1"></asp:Button>
                                                                        <asp:Button ID="btnBeneficiaryUpdate" runat="server" ValidationGroup="beneficiary"
                                                                                            CssClass="btn btn-primary btn-xs pull-right" Text="Update" OnClick="btnBeneficiaryUpdate_Click"
                                                                                            meta:resourcekey="btnBeneficiaryUpdateResource1"></asp:Button>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </asp:Panel>
                                                    <uc8:NewBeneficiary ID="ucNewBeneficiary" runat="server" />
                                                </ContentTemplate>
                                            </AJAX:TabPanel>
                                            <AJAX:TabPanel ID="tpPolicyAgentEntry" runat="server" HeaderText="Agents" TabIndex="2"
                                                Enabled="false" meta:resourcekey="tpPolicyAgentEntryResource">
                                                <ContentTemplate>
                                                    <div class="row">
                                                        <div class="col-md-12">
                                                            <div class="box box-blue box-solid">
                                                                <div class="box-header with-border">
                                                                    <h3 class="box-title">
                                                                        <span>
                                                                            <asp:Label ID="lblEndorsementAgentsList" runat="server" meta:resourcekey="lblEndorsementAgentsListResource1">Endorsement Agents List</asp:Label>
                                                                        </span>
                                                                    </h3>
                                                                    <div class="box-tools pull-right">
                                                                        <asp:LinkButton ID="ImgBtnAgentsDelete" OnClick="ImgBtnAgentsDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                                        <asp:LinkButton ID="ImgBtnAgentsAdd" OnClick="ImgBtnAgentsAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divAgents,30);"><i class="fa fa-plus-square-o"></i></button>
                                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divAgents,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>

                                                                    </div>
                                                                    <!-- /.box-tools -->
                                                                </div>
                                                                <!-- /.box-header -->
                                                                <div class="box-body">
                                                                    <div class="dataTables_wrapper">
                                                                        <div class="row">
                                                                            <div class="col-sm-12 table-responsive">
                                                                                <div id="tdAgents">
                                                                                    <div id="divAgents" class="grid-container3">
                                                                                         <eska:GridView ID="gvAgents" runat="server" CssClass="new-grid" RowHoverTitle="click agent to edit"
                                                                                            RowHoverCssClass="HoverRow" AutoGenerateColumns="False" DataKeyNames="FCS_CST_ID"
                                                                                            ShowCheckBox="True" GridContainer="tdAgents" OnSelectedIndexChanging="gvAgents_SelectedIndexChanging"
                                                                                            meta:resourcekey="gvAgentsResource1">
                                                                                            <Columns>
                                                                                                <asp:BoundField>
                                                                                                    <HeaderStyle Width="2%" />
                                                                                                    <ItemStyle Width="2%" />  
                                                                                                </asp:BoundField>
                                                                                                <asp:TemplateField HeaderText="Agent" meta:resourcekey="BoundCustomerNameResource3">
                                                                                                    <ItemTemplate>
                                                                                                        <%# Eval("Customer"+this.GetName) %>
                                                                                                    </ItemTemplate>
                                                                                                    <ItemStyle Width="36%"></ItemStyle>
                                                                                                    <HeaderStyle Width="36%"></HeaderStyle>
                                                                                                </asp:TemplateField>
                                                                                                <asp:BoundField DataField="SHARE_PER" HeaderText="Share %" meta:resourcekey="BoundSHARE_PERResource2">
                                                                                                    <ItemStyle Width="15%" HorizontalAlign="Right"></ItemStyle>
                                                                                                    <HeaderStyle Width="15%"></HeaderStyle>
                                                                                                </asp:BoundField>
                                                                                                <asp:BoundField DataField="COMM_PER" HeaderText="Agent Comm %" meta:resourcekey="BoundCOMM_PERResource">
                                                                                                    <ItemStyle Width="15%" HorizontalAlign="Right"></ItemStyle>
                                                                                                    <HeaderStyle Width="15%"></HeaderStyle>
                                                                                                </asp:BoundField>
                                                                                                <asp:BoundField DataField="AmountFormated" HeaderText="Commission Amount" meta:resourcekey="BoundAmountFormatedResource">
                                                                                                    <ItemStyle Width="16%" HorizontalAlign="Right"></ItemStyle>
                                                                                                    <HeaderStyle Width="16%"></HeaderStyle>
                                                                                                </asp:BoundField>
                                                                                                <asp:BoundField DataField="AmountLCFormated" HeaderText="Commission Amount LC" meta:resourcekey="BoundAmountLCFormatedResource3">
                                                                                                    <ItemStyle Width="16%" HorizontalAlign="Right"></ItemStyle>
                                                                                                    <HeaderStyle Width="16%"></HeaderStyle>
                                                                                                </asp:BoundField>
                                                                                               
                                                                                            </Columns>
                                                                                            <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                                        </eska:GridView>
                                                                                    </div>
                                                                                 </div>
                                                                             </div>
                                                                        </div>
                                                                     </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>

                                                    <asp:Panel ID="pnlAgentsEntry" runat="server" Visible="False" meta:resourcekey="pnlAgentsEntryResource1">
                                                        <div class="row">
                                                            <div class="col-md-12">
                                                                <div class="box box-blue box-solid">
                                                                    <div class="box-header with-border">
                                                                        <h3 class="box-title">
                                                                            <span><asp:Label ID="lblEndorsementAgentsEntry" runat="server" meta:resourcekey="lblEndorsementAgentsEntryResource1">Endorsement Agents Entry</asp:Label></span>
                                                                        </h3>
                                                                        <div class="box-tools pull-right">
                                                                        </div>
                                                                        <!-- /.box-tools -->
                                                                    </div>
                                                                    <!-- /.box-header -->
                                                                    <div class="box-body">
                                                                        <div class="row form-row">
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblEntryAgent" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblEntryAgentResource1">Agent</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <eska:SuggestTextBox ID="sggEntryAgent" runat="server" CssClass="ajax-form-req form-control"
                                                                                            AutoPostBack="True" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                                                            OnTextChange="sggEntryAgent_TextChange" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                                                            meta:resourcekey="sggEntryAgentResource1" OnChange="" OrderBy="" SQLQuery="">
                                                                                        </eska:SuggestTextBox>
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceEntryAgent" runat="server" TargetControlID="rfvEntryAgent"
                                                                                            Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                        <asp:RequiredFieldValidator ID="rfvEntryAgent" CssClass="error-control" runat="server" ValidationGroup="agent"
                                                                                            ControlToValidate="sggEntryAgent" ErrorMessage="Agent is required" meta:resourcekey="rfvEntryAgentResource1">*</asp:RequiredFieldValidator>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblAgentShare" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAgentShareResource1">Share %</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <eska:IntegerField ID="txtAgentShare" runat="server" CssClass="form-req form-control"
                                                                                            AcceptDecimalPoint="True" DecimalMaxLength="5" IntegerMaxLength="5" FieldType="None"
                                                                                            meta:resourcekey="txtAgentShareResource1"></eska:IntegerField>
                                                                                        <asp:HiddenField ID="hfMaxAgentShare" runat="server" />
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceAgentShare" runat="server" TargetControlID="rfvAgentShare"
                                                                                            Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                         <asp:RequiredFieldValidator CssClass="error-control" 
                                                                                            ID="rfvAgentShare" runat="server" ValidationGroup="agent" ControlToValidate="txtAgentShare"
                                                                                            ErrorMessage="Agent Share is required" meta:resourcekey="rfvAgentShareResource1">*</asp:RequiredFieldValidator>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblAgentAccountNo" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAgentAccountNoResource1">Account No.</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <asp:TextBox ID="txtAgentAccountNo" TabIndex="-1" runat="server" CssClass="form-des form-control"
                                                                                            meta:resourcekey="txtAgentAccountNoResource1"></asp:TextBox>
                                                                                        <asp:HiddenField ID="hfAgentAccountNo" runat="server" />
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="row form-row" runat="server" id="trAgentComm">
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblAgentComm" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentCommResource1">Agent Comm. %</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                         <eska:IntegerField ID="txtAgentCommPercent" runat="server" CssClass="form-req form-control"
                                                                                            AcceptDecimalPoint="True" DecimalMaxLength="5" IntegerMaxLength="5" FieldType="None"
                                                                                            meta:resourcekey="txtAgentCommPercentResource1"></eska:IntegerField>
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceAgentCommPercent" runat="server" TargetControlID="rfvAgentCommPercent"
                                                                                            Enabled="True">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                        <asp:RequiredFieldValidator CssClass="error-control"
                                                                                            ID="rfvAgentCommPercent" runat="server" ControlToValidate="txtAgentCommPercent"
                                                                                            ErrorMessage="Agent Commission Percent is required" ValidationGroup="agent" meta:resourcekey="rfvAgentCommPercentResource1">*</asp:RequiredFieldValidator>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblAgentCommAmount" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentCommAmountResource1">Commission Amount</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <asp:TextBox ID="txtCommissionAmount" TabIndex="-1" runat="server"
                                                                                            ReadOnly="True" CssClass="form-des form-control" meta:resourcekey="txtCommissionAmountResource1"></asp:TextBox>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblAgentCommAmountLC" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentCommAmountLCResource1">Comm. Amount LC</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <asp:TextBox ID="txtCommissionAmountLC" TabIndex="-1" runat="server"
                                                                                            ReadOnly="True" CssClass="form-des form-control" meta:resourcekey="txtCommissionAmountLCResource1"></asp:TextBox>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="row form-row" runat="server" id="trAgentCommissionLatest">
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblAgentComPercentLatest" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentComPercentLatestResource1">Agent Comm. % Latest</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <eska:IntegerField ID="intAgentComPercentLatest" runat="server" CssClass="form-des form-control"
                                                                                            AcceptDecimalPoint="True" DecimalMaxLength="5" IntegerMaxLength="5" FieldType="None"
                                                                                            meta:resourcekey="txtAgentCommPercentResource1"></eska:IntegerField>

                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblAgentComAmtLatest" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentComAmtLatestResource1">Commission Amount Latest</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <asp:TextBox ID="txtAgentComAmtLatest" TabIndex="-1" runat="server"
                                                                                            ReadOnly="True" CssClass="form-des form-control"></asp:TextBox>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblAgentComAmtLatestLC" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentCommAmountLCLatestResource1">Commission Amount LC Latest</asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <asp:TextBox ID="txtAgentComAmtLCLatest" TabIndex="-1" runat="server"
                                                                                            ReadOnly="True" CssClass="form-des form-control" meta:resourcekey="txtAgentComAmtLCLatestResource1"></asp:TextBox>

                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="row form-row" runat="server" id="trCommissionModified" visible="false">
                                                                            <div class="form-group col-md-4">
                                                                                <asp:Label ID="lblAgentCommissionModified" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblAgentCommissionModificedResource1">
                                                                                 Agent Commission %
                                                                                        </asp:Label>
                                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                                    <li>
                                                                                        <eska:IntegerField ID="intAgentCommissionModified" runat="server" CssClass="form-req form-control"
                                                                                            AcceptDecimalPoint="True" AcceptNegative="false" DecimalMaxLength="5" IntegerMaxLength="5"
                                                                                            FieldType="None" meta:resourcekey="intAgentCommissionDifferenceResource1"></eska:IntegerField>

                                                                                        <asp:RequiredFieldValidator ID="rfvAgentCommissionModified" CssClass="error-control" runat="server" ValidationGroup="agent"
                                                                                            ControlToValidate="intAgentCommissionModified" Display="Dynamic" ErrorMessage="Agent Commission value is required"
                                                                                            meta:resourcekey="rfvAgentCommissionModifiedResource1">*</asp:RequiredFieldValidator>
                                                                                        <asp:CompareValidator ID="cpvAgentCommissionGreaterThanZero" CssClass="error-control" runat="server" ValueToCompare="0"
                                                                                            Operator="GreaterThanEqual" Display="Dynamic" ControlToValidate="intAgentCommissionModified"
                                                                                            ValidationGroup="agent" ErrorMessage="Agent commission cannot be less than zero"
                                                                                            meta:resourcekey="cpvAgentCommissionGreaterThanZeroResource1">*
                                                                                        </asp:CompareValidator>
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceAgentComGreaterThanZero" runat="server" CalloutPosition="Right"
                                                                                            TargetControlID="cpvAgentCommissionGreaterThanZero">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                        <asp:CompareValidator ID="cpvAgentComLessThanMax" CssClass="error-control" runat="server" ValueToCompare="100"
                                                                                            Operator="LessThanEqual" Type="Double" Display="Dynamic" ControlToValidate="intAgentCommissionModified"
                                                                                            ValidationGroup="agent" ErrorMessage="Agent commission cannot be more than {0}"
                                                                                            meta:resourcekey="cpvAgentComLessThanMaxResource1">*
                                                                                        </asp:CompareValidator>
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceAgentComLessThanMax" runat="server" CalloutPosition="Right"
                                                                                            TargetControlID="cpvAgentComLessThanMax">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                        <AJAX:ValidatorCalloutExtender ID="vceAgentCommissionModificed" runat="server" CalloutPosition="Right"
                                                                                            TargetControlID="rfvAgentCommissionModified">
                                                                                        </AJAX:ValidatorCalloutExtender>
                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                        <div class="row form-row">
                                                                            <div class="form-group col-md-12">
                                                                                <asp:Label ID="lblAgentNote" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblAgentNoteResource1">Note</asp:Label>
                                                                                <ul class="input-group col-sm-10 col-xs-12">
                                                                                    <li>
                                                                                        <eska:MultiLineTextBox ID="txtAgentNote" runat="server" CssClass="form form-control"
                                                                                            MaxLength="500" meta:resourcekey="txtAgentNoteResource1"></eska:MultiLineTextBox>

                                                                                    </li>
                                                                                </ul>
                                                                            </div>
                                                                        </div>
                                                                    </div>
                                                                    <div class="box-footer">
                                                                        <asp:Button ID="btnAgentSave" runat="server" ValidationGroup="agent"
                                                                                            CssClass="btn btn-primary btn-xs pull-right" Text="Save" OnClick="btnAgentSave_Click" meta:resourcekey="btnAgentSaveResource1"></asp:Button>
                                                                        <asp:Button ID="btnAgentUpdate" runat="server" ValidationGroup="agent"
                                                                                            CssClass="btn btn-primary btn-xs pull-right" Text="Update" OnClick="btnAgentUpdate_Click" meta:resourcekey="btnAgentUpdateResource1"></asp:Button>

                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>

                                                    </asp:Panel>
                                                </ContentTemplate>
                                            </AJAX:TabPanel>
                                            <AJAX:TabPanel ID="tpPolicyCoinsurance" Enabled="false" runat="server" HeaderText="Coinsruance Companies"
                                                TabIndex="3">
                                                <ContentTemplate>
                                                    <asp:UpdatePanel ID="upPolicyCoinsurer" runat="server" RenderMode="Inline" UpdateMode="Conditional">
                                                        <ContentTemplate>
                                                            <div class="row">
                                                                <div class="col-md-12">
                                                                    <div class="box box-blue box-solid">
                                                                        <div class="box-header with-border">
                                                                            <h3 class="box-title">
                                                                                <span> <asp:Label ID="lblCoinsurer" runat="server" meta:resourceKey="lblCoinsurerResource1">Coinsurer Companies</asp:Label></span>
                                                                            </h3>
                                                                            <div class="box-tools pull-right">
                                                                                <asp:LinkButton ID="ImgbtnCoinsurersPrint" OnClick="ImgbtnCoinsurersPrint_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                                                                <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(dvCoinsurer,30);"><i class="fa fa-plus-square-o"></i></button>
                                                                                <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(dvCoinsurer,-30);"><i class="fa fa-minus-square-o"></i></button>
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
                                                                                                 <eska:GridView ID="gvCoinsurer" ShowCheckBox="true" LinkableRows="false" runat="server"
                                                                                                    CssClass="new-grid" ShowFooter="true" OnRowDataBound="gvCoinsurer_RowDataBound"
                                                                                                    RowHoverCssClass="HoverRow"  DataKeyNames="ID" AutoGenerateColumns="False" GridContainer="tdPolicyCoinsurer"
                                                                                                    AllowPaging="True" meta:resourcekey="gvCoinsurerResource1">
                                                                                                    <Columns>
                                                                                                        <asp:BoundField>
                                                                                                          <ItemStyle Width="2%" />  
                                                                                                           <HeaderStyle Width="2%" />
                                                                                                            <FooterStyle Width="2%"  />
                                                                                                        </asp:BoundField>
                                                                                                        <asp:BoundField DataField="CoinsurerCompanyName" HeaderText="Coinsurance Company"
                                                                                                            meta:resourceKey="CoinsurerCompanyNameResource1">
                                                                                                            <ItemStyle Width="16%"></ItemStyle>
                                                                                                            <HeaderStyle Width="16%"></HeaderStyle>
                                                                                                            <FooterStyle Width="16%" HorizontalAlign="Left" />
                                                                                                        </asp:BoundField>
                                                                                                        <asp:BoundField DataField="COMM_PER" HeaderText="servicing fees%" meta:resourceKey="CommPerResource1">
                                                                                                            <ItemStyle Width="10.5%" HorizontalAlign="Right"></ItemStyle>
                                                                                                            <HeaderStyle Width="10.5%"></HeaderStyle>
                                                                                                            <FooterStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                                        </asp:BoundField>
                                                                                                        <asp:BoundField DataField="crg_cur_code" HeaderText="Curr.">
                                                                                                            <ItemStyle Width="9%"></ItemStyle>
                                                                                                            <HeaderStyle Width="9%"></HeaderStyle>
                                                                                                            <FooterStyle Width="9%" />
                                                                                                        </asp:BoundField>
                                                                                                        <asp:TemplateField HeaderText="servicing fees Amount" meta:resourceKey="CommAmountResource1">
                                                                                                            <ItemStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                                            <HeaderStyle Width="10.5%" />
                                                                                                            <ItemTemplate>
                                                                                                                <%# Convert.ToDecimal(Eval("COMM_AMOUNT")).ToString(CurrencyFormat)%>
                                                                                                            </ItemTemplate>
                                                                                                            
                                                                                                            <FooterStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                                        </asp:TemplateField>
                                                                                                        <asp:BoundField DataField="SHARE_PER" HeaderText="Share%" meta:resourceKey="SharePerResource1">
                                                                                                            <ItemStyle Width="9%" HorizontalAlign="Right"></ItemStyle>
                                                                                                            <HeaderStyle Width="9%"></HeaderStyle>
                                                                                                            <FooterStyle Width="9%" HorizontalAlign="Right" />
                                                                                                        </asp:BoundField>
                                                                                                        <asp:TemplateField HeaderText="Premium" meta:resourceKey="PremiumResource1">
                                                                                                            <ItemStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                                            <HeaderStyle Width="10.5%" />
                                                                                                            <ItemTemplate>
                                                                                                                <%# Convert.ToDecimal(Eval("PREMIUM_AMOUNT")).ToString(CurrencyFormat)%>
                                                                                                            </ItemTemplate>
                                                                                                           
                                                                                                            <FooterStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                                        </asp:TemplateField>
                                                                                                        <asp:TemplateField HeaderText="Sum insured" meta:resourceKey="SuminsuredResource1">
                                                                                                            <ItemStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                                            <HeaderStyle Width="10.5%" />
                                                                                                            <ItemTemplate>
                                                                                                                <%# Convert.ToDecimal(Eval("SUMINSURED")).ToString(CurrencyFormat)%>
                                                                                                            </ItemTemplate>
                                                                                                           
                                                                                                            <FooterStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                                        </asp:TemplateField>
                                                                                                        <asp:TemplateField HeaderText="Total Fees" meta:resourceKey="TotalFeesResource1">
                                                                                                            <ItemStyle Width="11.5%" HorizontalAlign="Right" />
                                                                                                            <HeaderStyle Width="11.5%" />
                                                                                                            <ItemTemplate>
                                                                                                                <%# Convert.ToDecimal(Eval("TOTAL_FEE")).ToString(CurrencyFormat)%>
                                                                                                            </ItemTemplate>
                                                                                                           
                                                                                                            <FooterStyle Width="11.5%" HorizontalAlign="Right" />
                                                                                                        </asp:TemplateField>
                                                                                                        <asp:TemplateField HeaderText="Net Premium" meta:resourceKey="NetPremiumResource1">
                                                                                                            <ItemStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                                            <HeaderStyle Width="10.5%" />
                                                                                                            <ItemTemplate>
                                                                                                                <%# Convert.ToDecimal(Eval("NET_PREMIUM")).ToString(CurrencyFormat)%>
                                                                                                            </ItemTemplate>
                                                                                                           
                                                                                                            <FooterStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                                        </asp:TemplateField>
                                                                                                        
                                                                                                    </Columns>
                                                                                                </eska:GridView>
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
                                                                </div>
                                                            </div>
                                                        </ContentTemplate>
                                                    </asp:UpdatePanel>
                                                </ContentTemplate>
                                            </AJAX:TabPanel>
                                        </AJAX:TabContainer>
                                    </asp:Panel>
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
