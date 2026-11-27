<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/GeneralMasterPage.master"
    Inherits="GUI_Policies_FrmPolicyCertificates" Culture="auto" meta:resourcekey="PageResource1"
    UICulture="auto" CodeBehind="FrmPolicyCertificates.aspx.cs" %>

<%@ Register Src="../../../Controls/Date.ascx" TagName="Date" TagPrefix="uc1" %>
<%@ Register Src="../../../Controls/Currency.ascx" TagName="Currency" TagPrefix="uc2" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="Eska" %>
<%@ Register Src="../../../Controls/AutomaticReinsurance.ascx" TagName="AutomaticReinsurance"
    TagPrefix="uc6" %>
<%@ Register Src="../../../Controls/NewBeneficiary.ascx" TagName="NewBeneficiary"
    TagPrefix="uc8" %>
<%@ Register Src="../../../Controls/LossRatio.ascx" TagName="LossRatio" TagPrefix="uc3" %>
<%@ Register Src="../../../Controls/Flex.ascx" TagName="Flex" TagPrefix="uc4" %>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">

    <script type="text/javascript">
        function DeleteFileConfimation(ConFirmMessage) {
            return confirm(ConFirmMessage);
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
        function CalculateExpiryDate() {

            var strEffectiveDate = document.getElementById("<%=dpEffectiveDate.ClientID%>").value;
            if (strEffectiveDate) {
                strEffectiveDate = strEffectiveDate.substr(3, 2) + "/" + strEffectiveDate.substr(0, 2) + "/" + strEffectiveDate.substr(6, 4);
                strEffectiveDate = new Date(strEffectiveDate);
                strEffectiveDate.setDate(strEffectiveDate.getDate() - 1);
                strEffectiveDate.setFullYear(strEffectiveDate.getFullYear() + 1);
                var ExpiryDate = document.getElementById("<%=dpExpiryDate.ClientID%>");
                ExpiryDate.value = FormateNumber(strEffectiveDate.getDate()) + "-" + FormateNumber(strEffectiveDate.getMonth() + 1) + "-" + strEffectiveDate.getFullYear();
                SetDaysDifference();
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
        function IssueAndEffective(source, args) {
            var strFromDate = args.Value;
            var strToDate = document.getElementById(source.getAttribute("EffectiveDate")).value;
            ValidateCalendarDate(source, args, strFromDate, strToDate);
        }
        function EffectiveAndExpiry(source, args) {
            var strFromDate = args.Value;
            var strToDate = document.getElementById(source.getAttribute("ExpiryDate")).value;

            if (strToDate != '' && strToDate != null) {
                ValidateCalendarDate(source, args, strFromDate, strToDate);
            }
        }
        function PolicyAndCertificateEffectiveDate(source, args) {
            var strFromDate = args.Value;
            var strToDate = document.getElementById(source.getAttribute("PolicyEffectiveDate")).value;
            ValidateCalendarDate(source, args, strToDate, strFromDate);
        }
        function PolicyAndCertificateIssueDate(source, args) {
            var strFromDate = args.Value;
            var strToDate = document.getElementById(source.getAttribute("PolicyIssueDate")).value;
            ValidateCalendarDate(source, args, strToDate, strFromDate);
        }
        function PolicyAndCertificateExpiryDate(source, args) {
            var strFromDate = args.Value;
            var strToDate = document.getElementById(source.getAttribute("PolicyExpiryDate")).value;
            if (strToDate != "" && strToDate != "01-01-1900 12:00 AM") {
                ValidateCalendarDate(source, args, strFromDate, strToDate);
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
        function ValidateInsuredMaxShare(source, args) {
            var CurrentShare = args.Value;
            if (CurrentShare) {
                CurrentShare = ESKA_parseFloat(CurrentShare);
                if (CurrentShare > 100) {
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
        function DeclarationEffAndLastAdjEff(source, args) {
            var strFromDate = args.Value;
            var strToDate = document.getElementById(source.getAttribute("LastAdjEffDate")).value;
            ValidateCalendarDate(source, args, strToDate, strFromDate);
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
                                        <asp:Label ID="lblPolicySearch" runat="server" meta:resourcekey="lblPolicySearchResource">Policy Search</asp:Label>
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
                                        <asp:Label ID="lblCompany_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCompany_PolicySearchResource">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchCompany" runat="server" CssClass="form-control form-des" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranch_PolicySearchResource">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchBranch" AutoPostBack="true" OnSelectedIndexChanged="ddlSearchBranch_SelectedIndexChanged"
                                                    runat="server" AddEmptyItem="False" CssClass="form-control form">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessType_PolicySearchResource">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchBusinessType" runat="server" AutoPostBack="True"
                                                    CssClass="form-control form" OnSelectedIndexChanged="ddlSearchBusinessType_SelectedIndexChanged">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblProduct_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblProduct_PolicySearchResource">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchProduct" runat="server" CssClass="form-control form"
                                                    AutoPostBack="true" OnSelectedIndexChanged="ddlSearchProduct_SelectedIndexChanged">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClass_PolicySearchResource">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchInsuranceClass" runat="server" AutoPostBack="True"
                                                    CssClass="form-control form" OnSelectedIndexChanged="ddlSearchInsuranceClass_SelectedIndexChanged">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyType_PolicySearchResource">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSearchPolicyType" runat="server" AutoPostBack="True" CssClass="form-control form"
                                                    OnSelectedIndexChanged="ddlSearchPolicyType_SelectedIndexChanged">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyNo_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyNo_PolicySearchResource">Policy No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggSearchPolicyNo" runat="server" AutoPostBack="True" CssClass="form-control ajax-form-req"
                                                    DataTable="" DataTextField="SEGMENT_CODE" DataValueField="ID" FilterBy="" FilterMode="AnyWhere"
                                                    OnChange="" OnTextChange="sggSearchPolicyNo_TextChange" OrderBy="" Source="StoredProcedure"
                                                    SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vcePolicyNo" TargetControlID="rfvPolicyNo">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvPolicyNo" Display="Dynamic" ErrorMessage="Policy no is required"
                                                    ValidationGroup="certificateShow" ControlToValidate="sggSearchPolicyNo" meta:resourceKey="rfvPolicyNoResource" CssClass="error-control">*</asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblCertificateNoSearch" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCertificateNoSeasrchResource">Certificate No.
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggCertificateNo" runat="server" CssClass="form-control ajax-form" DataTable=""
                                                    DataTextField="SEGMENT_CODE" DataValueField="ID" FilterBy="" FilterMode="AnyWhere"
                                                    OnChange="" OrderBy="" Source="StoredProcedure" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsured_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsured_PolicySearchResource">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchInsured" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblUWYear_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblUWYear_PolicySearchResource">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchUWYear" runat="server" CssClass="form-control form-des" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblIssueDate_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblIssueDate_PolicySearchResource">Issue Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchIssueDate" runat="server" CssClass="form-control form-des" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEffectiveDate_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEffectiveDate_PolicySearchResource">Effective Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchEffectiveDate" runat="server" CssClass="form-control form-des" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExpiryDate_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblExpiryDate_PolicySearchResource">Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchExpiryDate" runat="server" CssClass="form-control form-des" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPaymentMethod_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPaymentMethod_PolicySearchResource">Payment Method</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchPaymentMethod" runat="server" CssClass="form-control form-des" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSumInsured_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSumInsured_PolicySearchResource">Sum Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchSumInsured" runat="server" CssClass="form-control form-des" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSumInsuredLC_PolicySearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSumInsuredLC_PolicySearchResource">Sum Insured LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchSumInsuredLC" runat="server" CssClass="form-control form-des" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblFromDate" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFromDateResource1">From Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpFromDate" runat="server" CssClass="form-control form"></uc1:Date>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblToDate" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblToDateResource1">To Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpToDate" runat="server" CssClass="form-control form"></uc1:Date>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblLcNumber" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSearchLcNumberResource1">Letter Of Credit No.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtsearchLcNumber" runat="server" CssClass="form-control form" MaxLength="80"
                                                    meta:resourcekey="txtSearchLcNumberResource1">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="TDAccountManagerSearch" runat="server">
                                        <asp:Label ID="lblAccountManagerSearch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAccountManagerResource1">Account Manager</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggAccountManagersearch" runat="server" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdIsFronting" runat="server">
                                        <asp:CheckBox ID="chkIsFronting" Checked="false" runat="server" CssClass="lst-check checkbox-inline"
                                            Text="Fronting" resourcekey="chkIsFrontingResource1" />
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-12">
                                        <asp:Label ID="lblPolicyNote_PolicySearch" runat="server" CssClass="control-label col-sm-2 col-xs-12" meta:resourcekey="lblPolicyNote_PolicySearchResource">Policy Note</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <Eska:MultiLineTextBox ID="txtSearchPolicyNote" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" MaxLength="2048"></Eska:MultiLineTextBox>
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
                                                   CssClass="form-control" MaxLength="18">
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
                                                <Eska:IntegerField ID="txtToDbr" runat="server"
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
                                <div class="row form-row">
                                    <div class="form-group col-md-12">
                                        <asp:Label ID="lblSearchPosted" runat="server" CssClass="Flag" meta:resourcekey="lblSearchPostedResource"></asp:Label>
                                        <asp:Label ID="lblSearchOpenCover" runat="server" CssClass="Flag" meta:resourcekey="lblSearchOpenCoverResource">OPEN COVER</asp:Label>
                                        <asp:Label ID="lblRenewed" runat="server" CssClass="Flag" meta:resourcekey="lblRenewedResource1">RENEWED</asp:Label>
                                        <asp:Label ID="lblSearchCancelled" runat="server" CssClass="Flag" meta:resourcekey="lblSearchCancelledResource1">CANCELLED</asp:Label>
                                        <asp:Label ID="lblSearchFreezed" runat="server" CssClass="Flag" meta:resourcekey="lblSearchFreezedResource1">FREEZED</asp:Label>
                                        <asp:Label ID="lblSearchCalculated" Visible="false" runat="server" CssClass="Flag"
                                            meta:resourcekey="lblCalculatedResource1">CALCULATED</asp:Label>
                                    </div>
                                </div>
                            </div>
                            <div class="box-footer">
                                <asp:Button ID="btnShowCertificates" ValidationGroup="certificateShow" runat="server"
                                    CssClass="btn btn-primary btn-xs pull-right" OnClick="btnShowCertificates_Click" Text="Show Certificates" meta:resourcekey="btnShowCertificatesResource" />
                            </div>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upCertificatesList" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblCertificateList" runat="server" meta:resourcekey="lblCertificateListResource">Certificates List</asp:Label>
                                    </span>
                                </h3>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgbtnCertificateDelete" OnClick="ImgbtnCertificateDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnCertificateAdd" OnClick="ImgbtnCertificateAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgBtnCertificatePrint" OnClick="ImgBtnCertificatePrint_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgBtnExportCertificate" OnClick="ImgBtnExportCertificate_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridCertificates,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridCertificates,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdCertificates">
                                                <div id="gridCertificates" class="grid-container3">
                                                    <!-- Edit DataGrid -->
                                                    <Eska:GridView ID="gvCertificates" runat="server" CssClass="new-grid" OnPageIndexChanging="gvCertificates_PageIndexChanging"
                                                        DataKeyNames="ID" AutoGenerateColumns="False" ShowCheckBox="True" GridContainer="tdCertificates"
                                                        RowHoverTitle="click certificate to edit" RowHoverCssClass="HoverRow" OnSelectedIndexChanging="gvCertificates_SelectedIndexChanging"
                                                        AllowPaging="True" ShowFooter="True" OnRowDataBound="gvCertificates_RowDataBound"
                                                        meta:resourcekey="gvCertificatesResource1">
                                                        <Columns>
                                                            <asp:BoundField>
                                                                <ItemStyle Width="2%"></ItemStyle>
                                                                <HeaderStyle Width="2%"></HeaderStyle>
                                                                <FooterStyle Width="2%" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CERTIFICATE_SERIAL" HeaderText="Serial" meta:resourcekey="BoundCERTIFICATE_SERIALResource">
                                                                <ItemStyle Width="9%"></ItemStyle>
                                                                <HeaderStyle Width="9%"></HeaderStyle>
                                                                <FooterStyle Width="9%"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Certificate No." meta:resourcekey="BoundSEGMENT_CODEResource">
                                                                <ItemStyle Width="15%"></ItemStyle>
                                                                <HeaderStyle Width="15%"></HeaderStyle>
                                                                <FooterStyle Width="15%"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CLASS" HeaderText="Insurance Class" meta:resourcekey="BoundCLASSResource">
                                                                <ItemStyle Width="12%"></ItemStyle>
                                                                <HeaderStyle Width="12%"></HeaderStyle>
                                                                <FooterStyle Width="12%"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="POLICY_TYPE" HeaderText="Policy Type" meta:resourcekey="BoundPOLICY_TYPEResource">
                                                                <ItemStyle Width="16%"></ItemStyle>
                                                                <HeaderStyle Width="16%"></HeaderStyle>
                                                                <FooterStyle Width="16%"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EFFECTIVE_DATE"
                                                                HeaderText="Effective Date" meta:resourcekey="BoundEFFECTIVE_DATEResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                                <FooterStyle Width="10%"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="BoundCRG_CUR_CODEResource">
                                                                <ItemStyle Width="8%" HorizontalAlign="left"></ItemStyle>
                                                                <HeaderStyle Width="8%"></HeaderStyle>
                                                                <FooterStyle Width="8%" HorizontalAlign="left"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SUMINSURED" HeaderText="Sum Insured" meta:resourcekey="BoundSUMINSUREDResource">
                                                                <ItemStyle Width="12%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="12%"></HeaderStyle>
                                                                <FooterStyle Width="12%" HorizontalAlign="Right"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="NET_PREMIUM" HeaderText="Premium" meta:resourcekey="BoundNET_PREMIUMResource">
                                                                <ItemStyle Width="16%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="16%"></HeaderStyle>
                                                                <FooterStyle Width="16%" HorizontalAlign="Right"></FooterStyle>
                                                            </asp:BoundField>
                                                        </Columns>
                                                        <SelectedRowStyle CssClass="SelectedRow" />
                                                    </Eska:GridView>
                                                    <asp:HiddenField ID="hfTotalPremium" runat="server" />
                                                    <asp:HiddenField ID="hfTotalSumInsured" runat="server" />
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
                <asp:PostBackTrigger ControlID="ImgBtnExportCertificate" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upTransactions" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box-body">
                            <div class="row form-row">
                                <div class="form-group col-md-4">
                                    <asp:Label ID="lblTransactions" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTransactionsResource">Transactions</asp:Label>
                                    <ul class="input-group col-sm-7 col-xs-12">
                                        <li>
                                            <Eska:DropDownList ID="ddlCertificateTransaction" runat="server" CssClass="form-control form"
                                                AutoPostBack="True" OnSelectedIndexChanged="ddlCertificateTransaction_SelectedIndexChanged">
                                                <asp:ListItem meta:resourcekey="ListTransactionsResource">----Select Transactions----</asp:ListItem>
                                                <asp:ListItem Value="Endorsement" meta:resourcekey="ListEndorsementResource">Goto Endorsements</asp:ListItem>
                                                <asp:ListItem Value="Claim" meta:resourcekey="ListClaimResource">Goto Claims</asp:ListItem>
                                                <asp:ListItem Value="Reinsurance" meta:resourcekey="ListReinsuranceResource">Goto Reinsurance</asp:ListItem>
                                                <asp:ListItem Value="Automatic" meta:resourcekey="ListAutomaticResource">Do Automatic Reinsurance</asp:ListItem>
                                                <asp:ListItem Value="DeleteReinsurance" meta:resourceKey="ListDeleteReinsuranceResource">Delete Reinsurance</asp:ListItem>
                                                <asp:ListItem Value="Voucher" meta:resourcekey="ListVoucherResource">Show Voucher</asp:ListItem>
                                                <asp:ListItem Value="CopyPolicy" meta:resourcekey="ListItemResource8">Copy Document</asp:ListItem>
                                                <asp:ListItem Value="FlagAsPrinted" meta:resourcekey="FlagAsPrintedResource">Flag As: Printed</asp:ListItem>
                                                <asp:ListItem Value="FlagAsNotPrinted" meta:resourcekey="FlagAsNotPrintedResource">Flag As: Not Printed</asp:ListItem>
                                                <asp:ListItem Value="FlagAsSigned" meta:resourcekey="FlagAsSignedResource">Flag As: Signed</asp:ListItem>
                                                <asp:ListItem Value="FlagAsNotSigned" meta:resourcekey="FlagAsNotSignedResource">Flag As: Not Signed</asp:ListItem>
                                            </Eska:DropDownList>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <uc6:AutomaticReinsurance ID="ucAutomaticReinsruanceOptions" runat="server" Visible="false" />
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upCertificatesEntry" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblCertificatesEntry" runat="server" meta:resourcekey="lblCertificatesEntryResource1">Certificates Entry</asp:Label>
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
                                        <asp:Label ID="lblCertificateNo" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCertificateNoResource11">Certificate No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCertificateNo" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtCertificateNoResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCertificateYear" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCertificateYearResource1">Certificate Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCertificateYear" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtCertificateYearResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyNo" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyNoResource1">Policy No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyNo" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtPolicyNoResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblIssueDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblIssueDateResource1">Issue Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpIssueDate" runat="server" CssClass="form-control form-req time-date" AcceptTime="true"
                                                    TimeEmptyErrorMessage="Issue Time is required"
                                                    TimeIsRequired="true" TimeValidationGroup="save"></uc1:Date>
                                                <AJAX:ValidatorCalloutExtender ID="vceIssueDate" runat="server" TargetControlID="rfvIssueDate"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vceIssueAndEffective" runat="server" TargetControlID="cvIssueAndEffective"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vcePolicyAndCertificateIssueDate" runat="server"
                                                    TargetControlID="cvPolicyAndCertificateIssueDate" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvIssueDate" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Issue Date is required" ControlToValidate="dpIssueDate" meta:resourcekey="rfvIssueDateResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <asp:CustomValidator ID="cvIssueAndEffective" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Issue Date Greater Than Effective Date" ControlToValidate="dpIssueDate"
                                                    ClientValidationFunction="IssueAndEffective" meta:resourcekey="cvIssueAndEffectiveResource1"
                                                    Enabled="False" CssClass="error-control">*</asp:CustomValidator>
                                                <asp:CustomValidator ID="cvPolicyAndCertificateIssueDate" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Issue Date Less Than Policy Issue Date" ControlToValidate="dpIssueDate"
                                                    ClientValidationFunction="PolicyAndCertificateIssueDate" meta:resourcekey="cvPolicyAndCertificateIssueDateResource1" CssClass="error-control">*</asp:CustomValidator>
                                                <asp:CustomValidator ID="cvIssuePrevDays" runat="server" ErrorMessage="Previous days exceeded"
                                                    ControlToValidate="dpIssueDate" ValidationGroup="save" ClientValidationFunction="CheckIssueDatePrevDays"
                                                    Enabled="true" meta:resourcekey="cvIssuePrevDays" CssClass="error-control">*</asp:CustomValidator>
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
                                        <asp:Label ID="lblEffectiveDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEffectiveDateResource1">Effective Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <asp:HiddenField ID="hfLastAdjEffDate" runat="server" />
                                                <uc1:Date ID="dpEffectiveDate" runat="server" CssClass="form-control form-req time-date" AcceptTime="true"
                                                    TimeEmptyErrorMessage="Effective Time is required"
                                                    TimeIsRequired="true" TimeValidationGroup="save"></uc1:Date>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffectiveDate" runat="server" TargetControlID="rfvEffectiveDate"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffetiveAndExpiry" runat="server" TargetControlID="cvEffetiveAndExpiry"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vcePolicyAndCertificateEffectiveDate" runat="server"
                                                    TargetControlID="cvPolicyAndCertificateEffectiveDate" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvEffectiveDate" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Effective Date is required" ControlToValidate="dpEffectiveDate"
                                                    meta:resourcekey="rfvEffectiveDateResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <asp:CustomValidator ID="cvEffetiveAndExpiry" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Effective Date Greater Than Expiry Date" ControlToValidate="dpEffectiveDate"
                                                    ClientValidationFunction="EffectiveAndExpiry" meta:resourcekey="cvEffetiveAndExpiryResource1" CssClass="error-control">*</asp:CustomValidator>
                                                <asp:CustomValidator ID="cvEffectiveDataAndPolicyExpiryDate" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Effective Date Greater Than Policy Expiry Date" ControlToValidate="dpEffectiveDate"
                                                    ClientValidationFunction="PolicyAndCertificateExpiryDate" meta:resourcekey="cvEffectiveDataAndPolicyExpiryDateResource1"
                                                    Enabled="true" CssClass="error-control">*</asp:CustomValidator>
                                                <asp:CustomValidator ID="cvPolicyAndCertificateEffectiveDate" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Effective Date Less Than Policy Effictive Date" ControlToValidate="dpEffectiveDate"
                                                    ClientValidationFunction="PolicyAndCertificateEffectiveDate" meta:resourcekey="cvPolicyAndCertificateEffectiveDateResource1" CssClass="error-control">*</asp:CustomValidator>
                                                <asp:CustomValidator ID="cvDeclarationEffAndLastAdjEff" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Effective Date Should be greater than last Declaration adjustment Effective Date"
                                                    ControlToValidate="dpEffectiveDate" ClientValidationFunction="DeclarationEffAndLastAdjEff" CssClass="error-control">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceDeclarationEffAndLastAdjEff" runat="server"
                                                    TargetControlID="cvDeclarationEffAndLastAdjEff" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vceEffectiveDataAndPolicyExpiryDate" runat="server"
                                                    CalloutPosition="Right" TargetControlID="cvEffectiveDataAndPolicyExpiryDate"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExpiryDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblExpiryDateResource1">Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpExpiryDate" runat="server" CssClass="form-control form-req time-date" AcceptTime="true"
                                                    TimeEmptyErrorMessage="Expiry Time is required" TimeCalloutPosition="Left"
                                                    TimeIsRequired="true" TimeValidationGroup="save"></uc1:Date>
                                                <AJAX:ValidatorCalloutExtender ID="vceExpiryDate" runat="server" CalloutPosition="Left"
                                                    TargetControlID="rfvExpiryDate" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <AJAX:ValidatorCalloutExtender ID="vcePolicyAndCertificateExpiryDate" runat="server"
                                                    CalloutPosition="Left" TargetControlID="cvPolicyAndCertificateExpiryDate" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvExpiryDate" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Expiry Date  is required" ControlToValidate="dpExpiryDate" meta:resourcekey="rfvExpiryDateResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <asp:CustomValidator ID="cvPolicyAndCertificateExpiryDate" runat="server" ValidationGroup="save"
                                                    ErrorMessage="Expiry Date Greater Than Policy Expiry Date" ControlToValidate="dpExpiryDate"
                                                    ClientValidationFunction="PolicyAndCertificateExpiryDate" meta:resourcekey="cvPolicyAndCertificateExpiryDateResource1"
                                                    Enabled="false" CssClass="error-control">*</asp:CustomValidator>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblCertificateNote" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblCertificateNoteResource1">Certificate Note</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <Eska:MultiLineTextBox ID="txtCertificateNote" runat="server" CssClass="form-control form"
                                                    MaxLength="2048" meta:resourcekey="txtCertificateNoteResource1"></Eska:MultiLineTextBox></li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:CheckBox ID="cbFrontingPolicy" runat="server" Visible="false" CssClass="lst-check checkbox-inline" Text="Fronting Policy"
                                            meta:resourcekey="cbFrontingPolicyResource1" />
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8" id="trPeriodNotes" runat="server">
                                        <asp:Label ID="lblPeriodNotes" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblPeriodNotesResource">Period Notes</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPeriodNotes" runat="server" CssClass="form-control form" TextMode="MultiLine"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblReferenceFileNo" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblReferenceFileNoResource">Agent Ref. No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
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
                                        <asp:Label ID="lblBranchCurrency" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranchCurrencyResource1">Branch Ex-Rate
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" runat="server" id="tdBranchCurrency">
                                            <li>
                                                <uc2:Currency ID="curBranchExRate" runat="server" CssClass="form-control form-des"
                                                    CurrencyRequired="false" Enabled="false" ReadOnly="true"></uc2:Currency>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" id="tdAccountManagerLabel" runat="server">
                                        <asp:Label ID="lblAccountManager" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAccountManagerResource1">Account Manager</asp:Label>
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
                                        <asp:Label ID="lblAttachments" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblAttachmentsResource1">Attachments</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li class="input-group">
                                                <asp:FileUpload ID="fuAttachment" runat="server" CssClass="form-control form" onkeypress="return false;" onchange="return CheckExtension(this);"
                                                    onkeydown="return false;" meta:resourcekey="fuAttachmentResource1"></asp:FileUpload>
                                                <label class="input-group-btn">
                                                    <asp:Button ID="btnMoreattachments" OnClick="btnMoreattachments_Click" runat="server"
                                                        CssClass="btn btn-primary btn-xs ctl-button" Text="Attach More" meta:resourcekey="btnMoreattachmentsResource1"></asp:Button>
                                                </label>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblFinancialDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFinancialDateResource1">Financial Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpFinancialDate" TabIndex="0" runat="server" CssClass="form-control form-req"></uc1:Date>
                                                <AJAX:ValidatorCalloutExtender ID="vceFinancialDate" runat="server" CalloutPosition="Left"
                                                    TargetControlID="rfvFinancialDate" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator ID="rfvFinancialDate" runat="server" ControlToValidate="dpFinancialDate"
                                                    ErrorMessage="Financial Date is required" ValidationGroup="save" meta:resourcekey="rfvFinancialDateResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAccountedFor" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAccountedForResource1">Accounted For</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlAccountedFor" runat="server" CssClass="form-control form-req"
                                                    AddEmptyItem="False" OnSelectedIndexChanged="ddlAccountedFor_SelectedIndexChanged"
                                                    AutoPostBack="True" meta:resourcekey="ddlAccountedForResource1">
                                                </Eska:DropDownList>
                                                <AJAX:ValidatorCalloutExtender ID="vceAccountedFor" runat="server" TargetControlID="rfvAccountedFor"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator
                                                    ID="rfvAccountedFor" runat="server" ErrorMessage="Accounted For is required"
                                                    ControlToValidate="ddlAccountedFor" ValidationGroup="save" meta:resourcekey="rfvAccountedForResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblAccountedCustomer" class="control-label col-sm-5 col-xs-12" meta:ResourceKey="lblAccountedCustomerResource1">Accounted Customer</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggAccountedCustomer" runat="server" CssClass="form-control ajax-form-req"
                                                    Source="StoredProcedure" Enabled="false" AutoPostBack="true" DataValueField="ID"
                                                    OnTextChange="sggAccountedCustomer_TextChange" DataTextField="SEGMENT_CODE, NAME,NAME2">
                                                </Eska:SuggestTextBox>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceAccountedCustomer" TargetControlID="rfvAccountedCustomer">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvAccountedCustomer" ControlToValidate="sggAccountedCustomer"
                                                    ErrorMessage="Accounted Customer is required" meta:resourcekey="rfvAccountedCustomerResource1"
                                                    ValidationGroup="save" Display="Dynamic" SetFocusOnError="true" CssClass="error-control">*
                                                </asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblAccountedAccount" class="control-label col-sm-5 col-xs-12" meta:ResourceKey="lblAccountedAccountResource">Accounted Account</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggAccountedAccount" runat="server" CssClass="form-control ajax-form-req"
                                                    Source="StoredProcedure" Enabled="false" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2">
                                                </Eska:SuggestTextBox>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceAccountedAccount" CalloutPosition="Left"
                                                    TargetControlID="rfvAccountedAccount">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvAccountedAccount" ControlToValidate="sggAccountedAccount"
                                                    ErrorMessage="Accounted Account is required" SetFocusOnError="true" meta:resourcekey="rfvAccountedAccountResource1"
                                                    ValidationGroup="save" Display="Dynamic" CssClass="error-control">*
                                                </asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCalculationBasis" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCalculationBasisResource1">Calculation Basis</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlCalculationBasis" runat="server" CssClass="form-control form-req"
                                                    AddEmptyItem="False" meta:resourcekey="ddlCalculationBasisResource1">
                                                </Eska:DropDownList>
                                                <asp:RequiredFieldValidator ID="rfvCalculationBasis" runat="server" ErrorMessage="Calculation Basis is required"
                                                    ControlToValidate="ddlCalculationBasis" ValidationGroup="EntryGroup" meta:resourcekey="rfvCalculationBasisResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceCalculationBasis" runat="server" TargetControlID="rfvCalculationBasis"
                                                    CalloutPosition="Left" Enabled="True" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessChannel" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessChannelResource1">Business Channel</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBusinessChannel" CssClass="form-control form-des" ReadOnly="true" runat="server">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdCollector">
                                        <asp:Label ID="lblCollector" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCollectorResource1">Collector</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggCollector" runat="server" CssClass="form-control ajax-form"
                                                    Enabled="false" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere" OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" id="trInwardPrem" runat="server">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblInwardPrem" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblInwardPremResource1">
                                                    Inward Premium
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField runat="server" ID="txtInwardPrem" FieldType="None" AcceptDecimalPoint="true"
                                                    CssClass="form-control form-des" ReadOnly="true" TabIndex="-1" IntegerMaxLength="15"
                                                    DecimalMaxLength="3">
                                                </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblInwardCom" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblInwardComResource1">
                                                    Inward Commession
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField runat="server" ID="txtInwardCom" FieldType="Percent" AcceptDecimalPoint="true"
                                                    CssClass="form-control form-des" ReadOnly="true" TabIndex="-1" IntegerMaxLength="15"
                                                    DecimalMaxLength="3">
                                                </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblOpenCoverSILC" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblOpenCoverSILCResource">Open Cover SI LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtOpenCoverSILC" runat="server" ReadOnly="true" TabIndex="-1" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAllCertificatesSILC" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAllCertificatesSILCResource">All Certificates SI LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtAllCertificatesSILC" runat="server" ReadOnly="true" TabIndex="-1"
                                                    CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCertificatesSILC" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCertificatesSILCResource">Certificate SI LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCertificatesSILC" runat="server" ReadOnly="true" TabIndex="-1"
                                                    CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblGrossPremiumLC" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblGrossPremiumLCResource">Gross Premium LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtGrossPremiumLC" runat="server" ReadOnly="true" TabIndex="-1"
                                                    CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTotalFeesLC" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTotalFeesLCResource">Total Fees LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtTotalFeesLC" runat="server" ReadOnly="true" TabIndex="-1" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCommissionLC" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCommissionLCResource">Commission LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCommissionLC" runat="server" ReadOnly="true" TabIndex="-1" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblNetPremiumLC" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblNetPremiumLCResources">Net Premium LC </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtNetPremiumLC" runat="server" ReadOnly="true" TabIndex="-1" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblOSPremium" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblOSPremiumResource1">OS Premium</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtOSPremium" runat="server" ReadOnly="true" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblOSPremiumLC" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblOSPremiumLCResource1">OS Premium LC</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtOSPremiumLC" runat="server" ReadOnly="true" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblOSCommission" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblOSCommissionResource1">OS Commission</asp:Label>

                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtOSCommission" runat="server" ReadOnly="true" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblOSCommissionLC" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblOSCommissionLCResource1">OS Commission LC</asp:Label>

                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtOSCommissionLC" runat="server" ReadOnly="true" CssClass="form-control form-des"></asp:TextBox></li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblRemainingSumInsured" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblRemainingSumInsuredResource1">Remaining Sum Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtRemainingSumInsured" runat="server" ReadOnly="true" CssClass="form-control  form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblCreatedby" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblCreatedbyResource1">Created by</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtcreatedby" TabIndex="-1" ReadOnly="true"
                                                    CssClass="form-control form-des">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblCreateddate" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblCreateddateResource1">Creation Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" CssClass="form-control form-des" ID="txtCreateddate"
                                                    ReadOnly="true"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblModifiedby" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblModifiedbyResource1">Modified by</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtmodifiedby" TabIndex="-1" ReadOnly="true"
                                                    CssClass="form-control form-des">
                                                </asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblModificationDate" class="control-label col-sm-5 col-xs-12" meta:resourceKey="lblModificationDateResource1">Modification Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <asp:TextBox runat="server" CssClass="form-control form-des" ID="txtModificationDate"
                                                ReadOnly="true"></asp:TextBox>
                                            <li></li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblcalculate" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblcalculateResource">Number Of Days.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:IntegerField ID="txtCalculateExpiry" runat="server" CssClass="form-control form">
                                                </Eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdIncludeInProduction">
                                        <asp:CheckBox ID="chkIncludeInProd" runat="server" Text="Include In Production" meta:resourcekey="chkIncludeInProdResource1"
                                            AutoPostBack="False" Visible="false" CssClass="lst-check checkbox-inline"></asp:CheckBox>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4" runat="server" id="tdAllDecPremlbl">
                                        <asp:Label ID="lblAllDeclarationPremium" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAllDeclarationPremiumResource1">All Declaration Premium</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtAllDeclarationPremium" runat="server" ReadOnly="true" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4" runat="server" id="tdRemDecPremlbl">
                                        <asp:Label ID="lblRemainingDeclarationPremium" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblRemainingDeclarationPremiumResource1">Remaining Declaration Premium</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtRemainingDeclarationPremium" runat="server" ReadOnly="true" CssClass="form-control form-des"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-12">
                                        <asp:Label ID="lblPosted" runat="server" CssClass="Flag" Width="150px" meta:resourcekey="lblPostedResource1"
                                            Visible="false"></asp:Label>
                                        <asp:Label ID="lblReinsured" runat="server" CssClass="Flag" meta:resourcekey="lblReinsuredResource1"
                                            Visible="false">REINSURED</asp:Label>
                                        <asp:Label ID="lblClaimed" runat="server" CssClass="Flag" meta:resourcekey="lblClaimedResource1"
                                            Visible="false">CLAIMED</asp:Label>
                                        <asp:Label ID="lblEndorsed" runat="server" CssClass="Flag" meta:resourcekey="lblEndorsedResource1"
                                            Visible="false">ENDORSED</asp:Label>
                                        <asp:Label ID="lblCancelled" runat="server" CssClass="Flag" meta:resourcekey="lblCancelledResource1"
                                            Visible="false">CANCELLED</asp:Label>
                                        <asp:Label ID="lblFreezed" runat="server" CssClass="Flag" Visible="False" meta:resourcekey="lblFreezedResource1">FREEZED</asp:Label>
                                        <asp:Label ID="lblCalculated" runat="server" CssClass="Flag" Visible="false" meta:resourcekey="lblCalculatedResource1">CALCULATED</asp:Label>
                                        <asp:Label ID="lblPrinted" runat="server" CssClass="Flag" Visible="false" meta:resourcekey="lblPrintedResource1">PRINTED</asp:Label>
                                    </div>
                                </div>
                                <uc4:Flex ID="ucFlex" runat="server" />
                            </div>
                            <div class="box-footer">
                                <asp:Button ID="btnShow" runat="server" CssClass="btn btn-primary btn-xs pull-right" Style="display: none" meta:resourcekey="btnShowResource"></asp:Button>
                                <asp:Button ID="btnConfirmAttachments" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Confirm Attachments"
                                    ValidationGroup="EntryGroup" Visible="False" Enabled="False" OnClick="btnConfirmAttachments_Click"
                                    meta:resourcekey="btnConfirmAttachmentsResource1"></asp:Button>
                                <asp:Button ID="btnUpdateCertificate" OnClick="btnUpdateCertificate_Click" runat="server"
                                    ValidationGroup="save" Visible="false" CssClass="btn btn-primary btn-xs pull-right" Text="Update"
                                    meta:resourcekey="btnUpdateCertificateResource1"></asp:Button>
                                <asp:Button ID="btnShowLR" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Loss Ratio"
                                    meta:resourcekey="btnShowLRResource1" OnClick="btnShowLR_Click"></asp:Button>
                                <asp:Button ID="btnSaveCertificate" OnClick="btnSaveCertificate_Click" runat="server"
                                    ValidationGroup="save" CssClass="btn btn-primary btn-xs pull-right" Text="Save" meta:resourcekey="btnSaveCertificateResource1"></asp:Button>
                            </div>
                        </div>
                    </div>
                    <!-- /.box -->
                </div>
                <Eska:BallonToolTip ID="BallonExt" runat="server" ShowToolTip="false" TargetControlID="btnSaveCertificate"
                    ToolTipText="To save your changes  please click save " />
                <div>
                    <uc3:LossRatio ID="ucLossRatio" runat="server" />
                </div>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="btnMoreattachments" />
                <asp:PostBackTrigger ControlID="btnSaveCertificate" />
                <asp:PostBackTrigger ControlID="btnUpdateCertificate" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upPlcShares" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnlShares" runat="server" Visible="False" meta:resourcekey="pnlSharesResource1">
                    <AJAX:TabContainer runat="server" ID="tcPLCshares" ActiveTabIndex="0">
                        <AJAX:TabPanel ID="tpPolicyInsuredEntry" runat="server" HeaderText="Insureds" TabIndex="0"
                            meta:resourcekey="tpPolicyInsuredEntryResource">
                            <ContentTemplate>
                                <div class="row">
                                    <div class="col-md-12">
                                        <div class="box box-blue box-solid">
                                            <div class="box-header with-border">
                                                <h3 class="box-title">
                                                    <span>
                                                        <asp:Label ID="lblPolicyInsuredList" runat="server" meta:resourcekey="lblPolicyInsuredListResource">Insured List</asp:Label>
                                                    </span>
                                                </h3>
                                                <div class="box-tools pull-right">
                                                    <asp:LinkButton ID="ImgBtnInsuredsDelete" OnClick="ImgBtnInsuredsDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                    <asp:LinkButton ID="ImgBtnInsuredsAdd" OnClick="ImgBtnInsuredsAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyInsureds,30);"><i class="fa fa-plus-square-o"></i></button>
                                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyInsureds,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                </div>
                                            </div>
                                            <!-- /.box-header -->
                                            <div class="box-body">
                                                <div class="dataTables_wrapper">
                                                    <div class="row">
                                                        <div class="col-sm-12 table-responsive">
                                                            <div id="tdPolicyInsureds">
                                                                <div id="gridPolicyInsureds" class="grid-container3">
                                                                    <!-- Edit DataGrid -->
                                                                    <Eska:GridView ID="gvPolicyInsureds" runat="server" CssClass="new-grid" RowHoverTitle="click insured to edit"
                                                                        RowHoverCssClass="HoverRow" AutoGenerateColumns="False" DataKeyNames="ID,FCS_CST_ID"
                                                                        ShowCheckBox="True" GridContainer="tdPolicyInsureds" OnSelectedIndexChanging="gvPolicyInsureds_SelectedIndexChanging"
                                                                        AllowPaging="True" OnPageIndexChanging="gvPolicyInsureds_PageIndexChanging">
                                                                        <Columns>
                                                                            <asp:BoundField>
                                                                                <ItemStyle Width="2%"></ItemStyle>
                                                                                <HeaderStyle Width="2%"></HeaderStyle>
                                                                            </asp:BoundField>
                                                                            <asp:TemplateField HeaderText="Insured" meta:resourcekey="CustomerNameResource">
                                                                                <ItemTemplate>
                                                                                    <%# Eval("Customer"+this.GetName)%>
                                                                                </ItemTemplate>
                                                                                <ItemStyle Width="36%"></ItemStyle>
                                                                                <HeaderStyle Width="36%"></HeaderStyle>
                                                                            </asp:TemplateField>
                                                                            <asp:BoundField DataField="SHARE_PER" HeaderText="Share %" meta:resourcekey="SHARE_PERResource">
                                                                                <ItemStyle Width="16%" HorizontalAlign="Right"></ItemStyle>
                                                                                <HeaderStyle Width="16%"></HeaderStyle>
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="NOTES" HeaderText="Note" meta:resourcekey="NOTESResourc1">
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
                                <asp:Panel ID="pnlInsuredsEntry" runat="server" Visible="False" meta:resourcekey="pnlInsuredsEntryResource1">
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblEndoresementInsuredEntry" runat="server" meta:resourcekey="lblCertificateInsuredEntryResource1">Certificate Insured Entry</asp:Label>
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
                                                            <asp:Label ID="lblEntryInsured" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEntryInsuredResource1">Insured</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <Eska:SuggestTextBox ID="sggEntryInsured" runat="server" CssClass="form-control ajax-form-req"
                                                                        AutoPostBack="True" Source="StoredProcedure" sDataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                                        OnTextChange="sggEntryInsured_TextChange" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                                        meta:resourcekey="sggEntryInsuredResource1" OnChange="" OrderBy="" SQLQuery="">
                                                                    </Eska:SuggestTextBox>
                                                                    <AJAX:ValidatorCalloutExtender ID="vceEntryInsured" runat="server" TargetControlID="rfvEntryInsured"
                                                                        Enabled="True">
                                                                    </AJAX:ValidatorCalloutExtender>
                                                                    <asp:RequiredFieldValidator
                                                                        ID="rfvEntryInsured" runat="server" ValidationGroup="insured" ControlToValidate="sggEntryInsured"
                                                                        ErrorMessage="Insured is required" meta:resourcekey="rfvEntryInsuredResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-4">
                                                            <asp:Label ID="lblShare" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblShareResource1">Share %</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <Eska:IntegerField ID="txtInsuredPercentage" runat="server" CssClass="form-control form-req"
                                                                        AcceptDecimalPoint="True" DecimalMaxLength="5" IntegerMaxLength="5" FieldType="None"
                                                                        meta:resourcekey="txtInsuredPercentageResource1"></Eska:IntegerField>
                                                                    <asp:RequiredFieldValidator
                                                                        ID="rfvInsuredPercentage" runat="server" ValidationGroup="insured" ControlToValidate="txtInsuredPercentage"
                                                                        ErrorMessage="Insured Share is required" meta:resourcekey="rfvInsuredPercentageResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                    <AJAX:ValidatorCalloutExtender ID="vceInsuredPercentage" runat="server" TargetControlID="rfvInsuredPercentage"
                                                                        Enabled="True">
                                                                    </AJAX:ValidatorCalloutExtender>
                                                                    <asp:CustomValidator ID="cvMaxInsuredShare" runat="server" ValidationGroup="insured"
                                                                        ControlToValidate="txtInsuredPercentage" ClientValidationFunction="ValidateInsuredMaxShare"
                                                                        Text="*" meta:resourcekey="cvMaxInsuredShareResource1" CssClass="error-control" />
                                                                    <AJAX:ValidatorCalloutExtender ID="vceMaxInsuredShare" runat="server" TargetControlID="cvMaxInsuredShare"
                                                                        Enabled="True" />
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-4">
                                                            <asp:Label ID="lblAccountNo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAccountNoResource1">Account No.</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <Eska:SuggestTextBox ID="sggChartOfAccount" runat="server" CssClass="form-control ajax-form-req"
                                                                        DataTable="" DataTextField="ID, NAME,NAME2" DataValueField="ID" FilterBy="" FilterMode="AnyWhere"
                                                                        meta:resourceKey="sggEntryInsuredResource1" OnChange="" OrderBy="" Source="StoredProcedure"
                                                                        SQLQuery="" Visible="false">
                                                                    </Eska:SuggestTextBox>
                                                                    <asp:TextBox ID="txtInsuredAccountNo" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                        meta:resourcekey="txtInsuredAccountNoResource1" ReadOnly="true"></asp:TextBox>
                                                                    <asp:HiddenField ID="hfInsuredAccountNo" runat="server" />
                                                                    <asp:RequiredFieldValidator runat="server" ID="rfvInsuredCOA" ErrorMessage="Account no. is required"
                                                                        ControlToValidate="sggChartOfAccount" meta:resourceKey="rfvInsuredCOAResource1"
                                                                        Enabled="false" ValidationGroup="insured" CssClass="error-control">*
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
                                                            <asp:Label ID="lblInsuredNote" runat="server" CssClass="control-label col-sm-2 col-xs-12" meta:resourcekey="lblInsuredNoteResource1">Note</asp:Label>
                                                            <ul class="input-group col-sm-10 col-xs-12">
                                                                <li>
                                                                    <Eska:MultiLineTextBox ID="txtInsuredNote" runat="server" CssClass="form-control form"
                                                                        meta:resourcekey="txtInsuredNoteResource1" MaxLength="500"></Eska:MultiLineTextBox>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="box-footer">
                                                    <asp:Button ID="btnInsuredSave" runat="server" ValidationGroup="insured" CssClass="btn btn-primary btn-xs pull-right"
                                                        Text="Save" OnClick="btnInsuredSave_Click" meta:resourcekey="btnInsuredSaveResource1"></asp:Button>
                                                    <asp:Button ID="btnInsuredUpdate" runat="server" ValidationGroup="insured" CssClass="btn btn-primary btn-xs pull-right"
                                                        Text="Update" OnClick="btnInsuredUpdate_Click" meta:resourcekey="btnInsuredUpdateResource1"></asp:Button>
                                                </div>
                                            </div>
                                        </div>
                                        <!-- /.box -->
                                    </div>
                                </asp:Panel>
                            </ContentTemplate>
                        </AJAX:TabPanel>
                        <AJAX:TabPanel ID="tpPolicyAgentEntry" runat="server" Enabled="false" HeaderText="Agents"
                            TabIndex="1" meta:resourcekey="tpPolicyAgentEntryResource">
                            <ContentTemplate>
                                <div id="DivgvPolicyAgent" style="display: none" runat="server">
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblPolicyAgentsList" runat="server" meta:resourcekey="lblPolicyAgentsListResource">Agents List</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyAgents,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyAgents,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdPolicyAgents">
                                                                    <div id="gridPolicyAgents" class="grid-container3">
                                                                        <!-- Edit DataGrid -->
                                                                        <Eska:GridView ID="gvPolicyAgents" runat="server" AllowPaging="True" AutoGenerateColumns="False"
                                                                            CssClass="new-grid" DataKeyNames="ID" GridContainer="tdPolicyAgents" OnPageIndexChanging="gvPolicyAgents_PageIndexChanging"
                                                                            RowHoverCssClass="HoverRow" ShowCheckBox="false" LinkableRows="False">
                                                                            <Columns>
                                                                                <asp:BoundField Visible="false">
                                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                                </asp:BoundField>
                                                                                <asp:TemplateField HeaderText="Agent" meta:resourcekey="BoundFieldResource16">
                                                                                    <ItemTemplate>
                                                                                        <%# Eval("Customer"+this.GetName)%>
                                                                                    </ItemTemplate>
                                                                                    <ItemStyle Width="34%" />
                                                                                    <HeaderStyle Width="34%" />
                                                                                </asp:TemplateField>
                                                                                <asp:BoundField DataField="SHARE_PER" HeaderText="Share %" meta:resourcekey="BoundFieldResource17">
                                                                                    <ItemStyle Width="15%" HorizontalAlign="Right" />
                                                                                    <HeaderStyle Width="15%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="COMM_PER" HeaderText="Agent Comm %" meta:resourcekey="BoundFieldResource18">
                                                                                    <ItemStyle Width="15%" HorizontalAlign="Right" />
                                                                                    <HeaderStyle Width="15%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="AmountFormated" HeaderText="Commission Amount" meta:resourcekey="BoundFieldResource19">
                                                                                    <ItemStyle Width="17%" HorizontalAlign="Right" />
                                                                                    <HeaderStyle Width="17%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="AmountLCFormated" HeaderText="Commission Amount LC" meta:resourcekey="BoundFieldResource20">
                                                                                    <ItemStyle Width="17%" HorizontalAlign="Right" />
                                                                                    <HeaderStyle Width="17%" />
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
                                        </div>
                                    </div>
                                </div>
                            </ContentTemplate>
                        </AJAX:TabPanel>
                        <AJAX:TabPanel ID="tpPolicyBeneficiary" runat="server" HeaderText="Beneficiaries"
                            TabIndex="2" meta:resourcekey="tpPolicyBeneficiaryResource">
                            <ContentTemplate>
                                <div class="row">
                                    <div class="col-md-12">
                                        <div class="box box-blue box-solid">
                                            <div class="box-header with-border">
                                                <h3 class="box-title">
                                                    <span>
                                                        <asp:Label ID="lblPolicyBeneficiariesList" runat="server" meta:resourcekey="lblPolicyBeneficiariesListResource">Beneficiaries List</asp:Label>
                                                    </span>
                                                </h3>
                                                <div class="box-tools pull-right">
                                                    <asp:LinkButton ID="ImgBtnBeneficiariesDelete" OnClick="ImgBtnBeneficiariesDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                    <asp:LinkButton ID="ImgBtnBeneficiariesAdd" OnClick="ImgBtnBeneficiariesAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyBeneficiaries,30);"><i class="fa fa-plus-square-o"></i></button>
                                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyBeneficiaries,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                </div>
                                            </div>
                                            <!-- /.box-header -->
                                            <div class="box-body">
                                                <div class="dataTables_wrapper">
                                                    <div class="row">
                                                        <div class="col-sm-12 table-responsive">
                                                            <div id="tdPolicyBeneficiaries">
                                                                <div id="gridPolicyBeneficiaries" class="grid-container3">
                                                                    <!-- Edit DataGrid -->
                                                                    <Eska:GridView ID="gvPolicyBenefficiaies" runat="server" CssClass="new-grid" RowHoverTitle="click beneficiary to edit"
                                                                        RowHoverCssClass="HoverRow" AutoGenerateColumns="False" DataKeyNames="ID,FCS_CST_ID"
                                                                        ShowCheckBox="True" OnSelectedIndexChanging="gvPolicyBenefficiaies_SelectedIndexChanging"
                                                                        GridContainer="tdPolicyBeneficiaries" AllowPaging="True" OnPageIndexChanging="gvPolicyBenefficiaies_PageIndexChanging">
                                                                        <Columns>
                                                                            <asp:BoundField meta:resourcekey="BoundFieldResource22">
                                                                                <ItemStyle Width="2%"></ItemStyle>
                                                                                <HeaderStyle Width="2%"></HeaderStyle>
                                                                            </asp:BoundField>
                                                                            <asp:TemplateField HeaderText="Beneficiary" meta:resorcekey="BeneficiaryColResource">
                                                                                <ItemTemplate>
                                                                                    <%# Eval("Customer"+this.GetName)%>
                                                                                </ItemTemplate>
                                                                                <ItemStyle Width="36%"></ItemStyle>
                                                                                <HeaderStyle Width="36%"></HeaderStyle>
                                                                            </asp:TemplateField>
                                                                            <asp:BoundField DataField="SHARE_PER" HeaderText="Share %" meta:resourcekey="ShareBenffResource">
                                                                                <ItemStyle Width="17%" HorizontalAlign="Right"></ItemStyle>
                                                                                <HeaderStyle Width="17%"></HeaderStyle>
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="NOTES" HeaderText="Notes" meta:resourcekey="NotesBeneffResource">
                                                                                <ItemStyle Width="45%"></ItemStyle>
                                                                                <HeaderStyle Width="45%"></HeaderStyle>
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
                                <asp:Panel ID="pnlPolicyBeneficiariesEntry" Visible="false" runat="server" meta:resourcekey="pnlPolicyBeneficiariesEntryResource1">
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblPolicyBeneficiariesEntry" runat="server" meta:resourcekey="lblPolicyBeneficiariesEntryResource1">Certificate Beneficiaries Entry</asp:Label>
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
                                                            <asp:Label ID="lblBeneficiary" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBeneficiaryResource1">Beneficiary</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <Eska:SuggestTextBox ID="sggEntryBeneficiary" runat="server" CssClass="form-control ajax-form-req"
                                                                        AutoPostBack="True" Source="StoredProcedure" DataValueField="ID" DataTextField="SEGMENT_CODE, NAME,NAME2"
                                                                        OnTextChange="sggEntryBeneficiary_TextChange" DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                                        meta:resourcekey="sggEntryBeneficiaryResource1" OnChange="" OrderBy="" SQLQuery="">
                                                                    </Eska:SuggestTextBox>
                                                                    <AJAX:ValidatorCalloutExtender ID="vceEntryBeneficiary" runat="server" TargetControlID="rfvEntryBeneficiary"
                                                                        Enabled="True">
                                                                    </AJAX:ValidatorCalloutExtender>
                                                                    <asp:RequiredFieldValidator ID="rfvEntryBeneficiary" runat="server" ValidationGroup="beneficiary"
                                                                        ControlToValidate="sggEntryBeneficiary" ErrorMessage="Beneficiary is required"
                                                                        meta:resourcekey="rfvEntryBeneficiaryResource12" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-4">
                                                            <asp:Label ID="lblShare_PolicyBeneficiariesEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblShare_PltBenefEntryResource1">Share %</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <Eska:IntegerField ID="txtBeneficaryPercentage" runat="server" CssClass="form-control form-req"
                                                                        FieldType="Percent" meta:resourcekey="txtBeneficaryPercentageResource1"></Eska:IntegerField>
                                                                    <AJAX:ValidatorCalloutExtender ID="vceBeneficaryPercentage" runat="server" TargetControlID="rfvBeneficaryPercentage"
                                                                        Enabled="True">
                                                                    </AJAX:ValidatorCalloutExtender>
                                                                    <asp:RequiredFieldValidator
                                                                        ID="rfvBeneficaryPercentage" runat="server" ValidationGroup="beneficiary" ControlToValidate="txtBeneficaryPercentage"
                                                                        ErrorMessage="Beneficary Share is required" meta:resourcekey="rfvBeneficaryPercentageResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-4">
                                                            <asp:Label ID="lblAccountNo_PolicyBeneficiariesEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAccountNo_PolicyBeneficiariesEntryResource1">Account No.</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <asp:TextBox ID="txtBeneficiaryAccountNo" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                        meta:resourcekey="txtBeneficiaryAccountNoResource1"></asp:TextBox>
                                                                    <asp:HiddenField ID="hfBeneficiaryAccountNo" runat="server" />
                                                                </li>
                                                            </ul>
                                                        </div>
                                                    </div>
                                                    <div class="row form-row">
                                                        <div class="form-group col-md-8">
                                                            <asp:Label ID="lblNotes_PolicyBeneficiariesEntry" runat="server" CssClass="control-label col-sm-2 col-xs-12" meta:resourcekey="lblNotes_PolicyBeneficiariesEntryResource1">Notes</asp:Label>
                                                            <ul class="input-group col-sm-10 col-xs-12">
                                                                <li>
                                                                    <Eska:MultiLineTextBox ID="txtBeneficiaryNote" runat="server" CssClass="form-control form"
                                                                        meta:resourcekey="txtBeneficiaryNoteResource1" MaxLength="500"></Eska:MultiLineTextBox>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="box-footer">
                                                    <asp:Button ID="btnBeneficiarySave" OnClick="btnBeneficiarySave_Click" runat="server"
                                                        ValidationGroup="beneficiary" CssClass="btn btn-primary btn-xs pull-right" Text="Next" meta:resourcekey="btnBeneficiarySaveResource1"></asp:Button>
                                                    <asp:Button ID="btnBeneficiaryUpdate" OnClick="btnBeneficiaryUpdate_Click" runat="server"
                                                        ValidationGroup="beneficiary" CssClass="btn btn-primary btn-xs pull-right" Text="Next" meta:resourcekey="btnBeneficiaryUpdateResource1"></asp:Button>
                                                    <asp:Button ID="btnNewBeneficiary" runat="server" CssClass="btn btn-primary btn-xs pull-right" CausesValidation="False"
                                                        Text="New Beneficiary" OnClick="btnNewBeneficiary_Click" meta:resourcekey="btnNewBeneficiaryResource1"></asp:Button>
                                                </div>
                                            </div>
                                        </div>
                                        <!-- /.box -->
                                    </div>
                                </asp:Panel>
                                <uc8:NewBeneficiary ID="ucNewBeneficiary" runat="server" />
                            </ContentTemplate>
                        </AJAX:TabPanel>
                        <AJAX:TabPanel ID="tpAttachments" runat="server" HeaderText="Attachments" TabIndex="3"
                            meta:resourcekey="tpAttachmentsResource">
                            <ContentTemplate>
                                <asp:UpdatePanel runat="server" ID="upTransactionsList" RenderMode="Inline" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <asp:Panel ID="pnlTransactionsList" runat="server">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="box-body">
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblTransaction" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTransactionResource">Transaction</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <Eska:DropDownList ID="ddlTransactionsAttachments" runat="server" AddEmptyItem="true"
                                                                            AutoPostBack="True" CssClass="form-control form" OnSelectedIndexChanged="ddlTransactionsAttachments_SelectedIndexChanged">
                                                                            <asp:ListItem Text="" Value=""></asp:ListItem>
                                                                            <asp:ListItem Text="Mark as recieved" Value="1"></asp:ListItem>
                                                                        </Eska:DropDownList>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                                <!-- /.box -->
                                            </div>
                                        </asp:Panel>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                                <asp:UpdatePanel runat="server" ID="upCertificateAttachmentsList" RenderMode="Inline"
                                    UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblCertificateAttachmentsList" runat="server" meta:resourcekey="lblCertificateAttachmentsList">Certificate Attachments List</asp:Label></h1>
                                                            </span>
                                                        </h3>
                                                        <div class="box-tools pull-right">
                                                            <asp:LinkButton ID="ImgBtnAttachmentDelete" OnClick="ImgBtnAttachmentDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="ImgBtnAttachmentAdd" OnClick="ImgBtnAttachmentsAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                            <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridCertificatesAttachments,30);"><i class="fa fa-plus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridCertificatesAttachments,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                        </div>
                                                    </div>
                                                    <!-- /.box-header -->
                                                    <div class="box-body">
                                                        <div class="dataTables_wrapper">
                                                            <div class="row">
                                                                <div class="col-sm-12 table-responsive">
                                                                    <div id="tdCertificatesAttachments">
                                                                        <div id="gridCertificatesAttachments" class="grid-container3">
                                                                            <!-- Edit DataGrid -->
                                                                            <Eska:GridView ID="gvCertificatesAttachments" runat="server" CssClass="new-grid"
                                                                                DataKeyNames="ID,ATTACHED_PATH" AutoGenerateColumns="False" ShowCheckBox="True"
                                                                                GridContainer="tdCertificatesAttachments" RowHoverTitle="click attachment to view"
                                                                                RowHoverCssClass="HoverRow" AllowPaging="True" OnSelectedIndexChanging="gvCertificatesAttachments_SelectedIndexChanging"
                                                                                OnRowCommand="gvCertificatesAttachments_RowCommand" OnRowDataBound="gvCertificatesAttachments_RowDataBound"
                                                                                OnPageIndexChanging="gvCertificatesAttachments_PageIndexChanging">
                                                                                <Columns>
                                                                                    <asp:BoundField meta:resourcekey="BoundFieldResource11">
                                                                                        <ItemStyle Width="2%"></ItemStyle>
                                                                                        <HeaderStyle Width="2%"></HeaderStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="SERIAL" HeaderText="Serial" meta:resourcekey="SerialAttResource">
                                                                                        <ItemStyle Width="5%"></ItemStyle>
                                                                                        <HeaderStyle Width="5%"></HeaderStyle>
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
                                            </div>
                                        </div>
                                        <asp:Panel ID="pnlCertificateAttachmentsEntry" runat="server" meta:resourcekey="pnlPolicyAttachmentsEntryResource1">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="box box-blue box-solid">
                                                        <div class="box-header with-border">
                                                            <h3 class="box-title">
                                                                <span>
                                                                    <asp:Label ID="lblPolicyAttachmentsEntry" runat="server" meta:resourcekey="lblPolicyAttachmentsEntryResource1">Certificate Attachment Entry</asp:Label>
                                                                </span>
                                                            </h3>
                                                            <div class="box-tools pull-right">
                                                            </div>
                                                            <!-- /.box-tools -->
                                                        </div>
                                                        <!-- /.box-header -->
                                                        <div class="box-body">
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-8">
                                                                    <asp:Label ID="lblPath_PolicyAttachmentsEntry" runat="server" CssClass="control-label col-sm-2 col-xs-12" meta:resourcekey="lblPath_PolicyAttachmentsEntryResource1">Path</asp:Label>
                                                                    <ul class="input-group col-sm-10 col-xs-12">
                                                                        <li>
                                                                            <asp:FileUpload ID="fuPolicyAttachment" runat="server" CssClass="form-control form" onchange="return CheckExtension(this);"
                                                                                onkeypress="return false;" onkeydown="return false;" meta:resourcekey="FileUpload2Resource1"></asp:FileUpload>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblDocType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDocTypeResource1">Document Type</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <Eska:SuggestTextBox ID="sggDocType" runat="server" AutoPostBack="false" CssClass="form-control ajax-form"
                                                                                DataTable="" DataTextField="A.Name" DataValueField="A.ID" FilterBy="" FilterMode="AnyWhere"
                                                                                Source="StoredProcedure">
                                                                            </Eska:SuggestTextBox>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblReciveDate" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblReciveDateResource1">Receive Date</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li class="form-date-time">
                                                                            <uc1:Date ID="dpReciveDate" runat="server" AcceptTime="false" CssClass="form-control form-des"
                                                                                ReadOnly="true" />
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:CheckBox runat="server" ID="chkReceived" Text="Received" CssClass="lst-check checkbox-inline" meta:resourcekey="chkReceivedResource" />
                                                                </div>
                                                            </div>
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-12">
                                                                    <asp:Label ID="lblRemarks" runat="server" CssClass="control-label col-sm-2 col-xs-12" meta:resourcekey="lblRemarksResource1">Remarks</asp:Label>
                                                                    <ul class="input-group col-sm-10 col-xs-12">
                                                                        <li>
                                                                            <asp:TextBox ID="txtRemark" runat="server" CssClass="form-control form" MaxLength="80"></asp:TextBox>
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
                                                <!-- /.box -->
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
                        <AJAX:TabPanel ID="tpPolicyCoinsurance" Enabled="false" runat="server" HeaderText="Coinsruance Companies"
                            meta:resourceKey="CoinsruanceCompaniesResource" TabIndex="4">
                            <ContentTemplate>
                                <asp:UpdatePanel ID="upPolicyCoinsurer" runat="server" RenderMode="Inline" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblCoinsurer" runat="server" meta:resourceKey="lblCoinsurerResource1">Coinsurer Companies</asp:Label>
                                                            </span>
                                                        </h3>
                                                        <div class="box-tools pull-right">
                                                            <asp:LinkButton ID="ImgbtnCoinsurersPrint" OnClick="ImgbtnCoinsurersPrint_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                                            <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(dvCoinsurer,30);"><i class="fa fa-plus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(dvCoinsurer,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                        </div>
                                                    </div>
                                                    <!-- /.box-header -->
                                                    <div class="box-body">
                                                        <div class="dataTables_wrapper">
                                                            <div class="row">
                                                                <div class="col-sm-12 table-responsive">
                                                                    <div id="tdPolicyCoinsurer">
                                                                        <div id="dvCoinsurer" class="grid-container3">
                                                                            <!-- Edit DataGrid -->
                                                                            <Eska:GridView ID="gvCoinsurer" Width="100%" ShowCheckBox="false" LinkableRows="false"
                                                                                runat="server" CssClass="new-grid" ShowFooter="true" OnRowDataBound="gvCoinsurer_RowDataBound"
                                                                                RowHoverCssClass="HoverRow" DataKeyNames="ID" AutoGenerateColumns="False" GridContainer="tdPolicyCoinsurer"
                                                                                AllowPaging="True" meta:resourcekey="gvCoinsurerResource1">
                                                                                <Columns>
                                                                                    <asp:BoundField Visible="false">
                                                                                        <ItemStyle Width="2%"></ItemStyle>
                                                                                        <HeaderStyle Width="2%"></HeaderStyle>
                                                                                        <FooterStyle Width="2%" />
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="CoinsurerCompanyName" HeaderText="Coinsurance Company"
                                                                                        meta:resourceKey="CoinsurerCompanyNameResource1">
                                                                                        <ItemStyle Width="10%"></ItemStyle>
                                                                                        <HeaderStyle Width="10%"></HeaderStyle>
                                                                                        <FooterStyle Width="10%" HorizontalAlign="Left" />
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="COMM_PER" HeaderText="servicing fees%" meta:resourceKey="CommPerResource12">
                                                                                        <ItemStyle Width="12.5%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="12.5%"></HeaderStyle>
                                                                                        <FooterStyle Width="12.5%" HorizontalAlign="Right" />
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="crg_cur_code" HeaderText="Curr." meta:resourcekey="CurrResource">
                                                                                        <ItemStyle Width="6%"></ItemStyle>
                                                                                        <HeaderStyle Width="6%"></HeaderStyle>
                                                                                        <FooterStyle Width="6%" />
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
                                                                                        <ItemStyle Width="6%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="6%"></HeaderStyle>
                                                                                        <FooterStyle Width="6%" HorizontalAlign="Right" />
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="Premium" meta:resourceKey="PremiumResource1">
                                                                                        <ItemStyle Width="12%" HorizontalAlign="Right" />
                                                                                        <HeaderStyle Width="12%" />
                                                                                        <ItemTemplate>
                                                                                            <%# Convert.ToDecimal(Eval("PREMIUM_AMOUNT")).ToString(CurrencyFormat)%>
                                                                                        </ItemTemplate>
                                                                                        <FooterStyle Width="12%" HorizontalAlign="Right" />
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Sum insured" meta:resourceKey="SuminsuredResource1">
                                                                                        <ItemStyle Width="13%" HorizontalAlign="Right" />
                                                                                        <HeaderStyle Width="13%" />
                                                                                        <ItemTemplate>
                                                                                            <%# Convert.ToDecimal(Eval("SUMINSURED")).ToString(CurrencyFormat)%>
                                                                                        </ItemTemplate>
                                                                                        <FooterStyle Width="13%" HorizontalAlign="Right" />
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Total Fees" meta:resourceKey="TotalFeesResource1">
                                                                                        <ItemStyle Width="13%" HorizontalAlign="Right" />
                                                                                        <HeaderStyle Width="13%" />
                                                                                        <ItemTemplate>
                                                                                            <%# Convert.ToDecimal(Eval("TOTAL_FEE")).ToString(CurrencyFormat)%>
                                                                                        </ItemTemplate>
                                                                                        <FooterStyle Width="13%" HorizontalAlign="Right" />
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Net Premium" meta:resourceKey="NetPremiumResource1">
                                                                                        <ItemStyle Width="15%" HorizontalAlign="Right" />
                                                                                        <HeaderStyle Width="15%" />
                                                                                        <ItemTemplate>
                                                                                            <%# Convert.ToDecimal(Eval("NET_PREMIUM")).ToString(CurrencyFormat)%>
                                                                                        </ItemTemplate>
                                                                                        <FooterStyle Width="15%" HorizontalAlign="Right" />
                                                                                    </asp:TemplateField>
                                                                                </Columns>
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
</asp:Content>
