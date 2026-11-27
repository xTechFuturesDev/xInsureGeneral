<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" AutoEventWireup="true"
    Inherits="Production_GUI_Renwal_FrmPolicyRenewals" CodeBehind="FrmPolicyRenewals.aspx.cs" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="eska" %>
<%@ Register Src="../../../Controls/Date.ascx" TagName="Date" TagPrefix="uc1" %>
<%@ Register Src="../../../Controls/LossRatio.ascx" TagName="LossRatio" TagPrefix="uc4" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script type="text/javascript">
        function DocumentDate(source, args) {
            var strFromDate = document.getElementById("<%=dpFromExpiryDate.ClientID%>").value;
            var strToDate = document.getElementById("<%=dpToExpiryDate.ClientID%>").value;
            ValidateCalendarDate(source, args, strFromDate, strToDate);

        }

    </script>

    <div id="content">
        <div class="row">
            <div class="col-md-12">
                <div class="box box-blue box-solid">
                    <div class="box-header with-border">
                        <h3 class="box-title"><span>
                            <asp:Label ID="lblPolicyRenewalSearch" runat="server" meta:resourcekey="lblPolicyRenewalSearchResource1">Policy Renewal Search</asp:Label></h1>
                        </span>
                        </h3>
                        <div class="box-tools pull-right">
                        </div>
                    </div>
                    <asp:UpdatePanel ID="upSearch" runat="server" RenderMode="Inline" UpdateMode="Conditional">
                        <ContentTemplate>
                            <div class="box-body">
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblCompany" runat="server" meta:resourcekey="lblCompanyResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCompany" runat="server" CssClass="form-control form-des" ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblBranch" runat="server" meta:resourcekey="lblBranchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlBranch" AutoPostBack="true" runat="server" CssClass="form-control form" AddEmptyItem="true">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblBusinessType" runat="server" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlBusinessType" runat="server" CssClass="form-control form"
                                                    OnSelectedIndexChanged="ddlBusinessType_SelectedIndexChanged" AutoPostBack="True">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblProduct" runat="server" meta:resourcekey="lblProductResource1">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlProduct" runat="server" CssClass="form-control form" AutoPostBack="True"
                                                    OnSelectedIndexChanged="ddlProduct_SelectedIndexChanged">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblInsuranceClass" runat="server" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlInsuranceClass" runat="server" CssClass="form-control form"
                                                    OnSelectedIndexChanged="ddlInsuranceClass_SelectedIndexChanged" AutoPostBack="True">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblPolicyType" runat="server" meta:resourcekey="lblPolicyTypeResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlPolicyType" runat="server" CssClass="form-control form"
                                                    OnSelectedIndexChanged="ddlPolicyType_SelectedIndexChanged" AutoPostBack="True">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblFromExpiryDate" runat="server" meta:resourcekey="lblFromExpiryDateResource1">From Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <asp:RequiredFieldValidator runat="server" Display="Dynamic" ValidationGroup="RenewalSearch"
                                                    ID="rfvFromDate" ErrorMessage="From expriy date is required" ControlToValidate="dpFromExpiryDate"
                                                    meta:resourcekey="rfvFromDateresource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceFromDate" TargetControlID="rfvFromDate">
                                                </AJAX:ValidatorCalloutExtender>

                                                <uc1:Date runat="server" ID="dpFromExpiryDate" CssClass="form-control form-req" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblToExpiryDate" runat="server" meta:resourcekey="lblToExpiryDateResource1">To Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <asp:RequiredFieldValidator runat="server" ValidationGroup="RenewalSearch" ID="rfvToDate"
                                                    ErrorMessage="To expriy date is required" ControlToValidate="dpToExpiryDate"
                                                    meta:resourcekey="rfvToDateresource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="ValidatorCalloutExtender1" TargetControlID="rfvToDate">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:CustomValidator ID="cvExpiryDate" runat="server" ErrorMessage="Expiry Date To should be less than or equal to Expiry Date From"
                                                    ControlToValidate="dpToExpiryDate" ValidationGroup="RenewalSearch" ClientValidationFunction="DocumentDate" CssClass="error-control">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceExpiryDate" runat="server" TargetControlID="cvExpiryDate"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>

                                                <uc1:Date runat="server" ID="dpToExpiryDate" CssClass="form-control form-req" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblUW_Year" runat="server" meta:resourcekey="lblUW_YearResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:IntegerField ID="txtUWYear" runat="server" CssClass="form-control form" IntegerMaxLength="4"
                                                    FieldType="None" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblInsured" runat="server" meta:resourcekey="lblInsuredResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox runat="server" ID="SggTxtInsured" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblPolicyNo" runat="server" meta:resourcekey="lblPolicyNoResource1">Policy No.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox AutoPostBack="true" runat="server" ID="SggTxtPolicyNo" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" OnTextChange="SggTxtPolicyNo_TextChange" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblRenewalStatus" runat="server" meta:resourcekey="lblRenewalStatusResource1">Renewal Status</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlRenewalStatus" runat="server" CssClass="form-control form">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblAgent" runat="server" meta:resourcekey="lblAgentResource">Agent</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox runat="server" ID="sggAgent" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblMaxLossRatio" runat="server" meta:resourcekey="lblMaxLossRatioResource">Loss Ratio From</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:IntegerField ID="txtFromLossRatio" runat="server" CssClass="form-control form"
                                                    FieldType="None" AcceptDecimalPoint="true" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblToLossRatio" runat="server" meta:resourcekey="lblToLossRatioResource">Loss Ratio To</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:IntegerField ID="txtToLossRatio" runat="server" CssClass="form-control form"
                                                    FieldType="None" AcceptDecimalPoint="true"></eska:IntegerField>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <div class="box-footer">
                                <asp:CheckBox ID="chkExclude" runat="server" Text="Exclude Insured"
                                    Checked="false" CssClass="lst-check checkbox-inline" BorderStyle="None" ForeColor="Black" meta:resourcekey="chkExcludeResource" />

                                <asp:CheckBox ID="chkExcludeOS" CssClass="lst-check checkbox-inline" runat="server" Text="Exclude O.S" Checked="false"
                                    BorderStyle="None" ForeColor="Black" meta:resourcekey="chkExcludeOSResource" />

                                <asp:Button ID="btnSearch" runat="server" ValidationGroup="RenewalSearch" CssClass="btn btn-primary btn-xs pull-right"
                                    Text="Search" OnClick="btnSearch_Click" meta:resourcekey="btnSearchResource" />
                            </div>

                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
            </div>
        </div>
        <asp:UpdatePanel ID="upTransactions" runat="server" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box-body">
                            <div class="row form-row">
                                <div class="form-group col-md-4">
                                    <asp:Label ID="lblTransactions" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblTransactionsResource1">Transactions</asp:Label>
                                    <ul class="input-group col-sm-7 col-xs-12">
                                        <li>
                                            <asp:DropDownList ID="ddlTransactions" runat="server" CssClass="form-control form"
                                                OnSelectedIndexChanged="ddlTransactions_SelectedIndexChanged" AutoPostBack="True">
                                                <asp:ListItem Text="------ Policy Transactions ------" Value="0" meta:resourcekey="ListItemResource1" />
                                                <asp:ListItem Text="Go To Policy" Value="1" meta:resourcekey="ListItemResource2" />
                                                <asp:ListItem Text="Add Special Note" Value="2" meta:resourcekey="ListItemResource3" />
                                                <asp:ListItem Text="Create Renewal Notice" Value="3" meta:resourcekey="CreateRenewalNoticeResource" />
                                                <asp:ListItem Text="Apply Policy Renewal" Value="4" meta:resourcekey="ListItemResource5" />
                                                <asp:ListItem Text="Apply All Policies Renewal" Value="10" meta:resourcekey="ListItemResource10" />
                                                <asp:ListItem Text="Apply Status: Company Termination" Value="5" meta:resourcekey="CTResource1" />
                                                <asp:ListItem Text="Apply Status : Client Termination" Value="6" meta:resourcekey="ClientTerminationresource1" />
                                                <asp:ListItem Text="Apply Renewal to Quotation" Value="7" meta:resourcekey="RenewalQuoResource1" />
                                                <asp:ListItem Text="Reset Transaction Status" Value="9" meta:ResourceKey="ResetTransStatusResoruce1"></asp:ListItem>
                                            </asp:DropDownList>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                            <div class="row form-row">
                                <div class="form-group col-md-12">
                                    <div class="pull-right">
                                        <asp:Button ID="btnViewLog" runat="server" CssClass="btn btn-primary btn-xs" Text="View Log" CausesValidation="False"
                                            Visible="False" OnClick="btnViewLog_Click"></asp:Button>

                                        <asp:Button ID="btnNotifyFac" runat="server" CssClass="btn btn-primary btn-xs "
                                            Text="Notify Fac" OnClick="btnNotifyFac_Click" meta:resourcekey="btnNotifyFac" />

                                        <asp:Button ID="btnSendRenewalNotification" runat="server" CssClass="btn btn-primary btn-xs" Text="Send Renewal Notification"
                                            CausesValidation="False" Visible="False" OnClick="btnSendRenewalNotification_Click"></asp:Button>
                                    </div>
                                </div>
                            </div>
                            <div class="row form-row">
                                <div class="form-group col-md-4">
                                    <asp:Label ID="lblResult" runat="server" Visible="false" ForeColor="Red"></asp:Label>
                                </div>
                                <div class="form-group col-md-4">
                                    <asp:HyperLink ID="hlkLogFile" Text="view errors" runat="server" Target="_blank"
                                        Visible="False" ForeColor="Blue"></asp:HyperLink>
                                </div>
                            </div>
                        </div>
                        <div class="box-footer">
                            <asp:Button runat="server" ID="btnRenewedPolicy" Style="display: none" Text="Policy Renewal" />
                            <AJAX:ModalPopupExtender ID="mpeRenewedpolicy" runat="server" TargetControlID="btnRenewedPolicy"
                                PopupControlID="pnlRenewedPolicy" DropShadow="True" BackgroundCssClass="ModalPopupBackground"
                                CancelControlID="btnCancleRenewal" DynamicServicePath="" Enabled="True">
                            </AJAX:ModalPopupExtender>
                        </div>
                    </div>
                </div>
                <asp:Panel runat="server" ID="pnlRenewedPolicy" Style="display: none">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">

                                <div class="box-header with-border">
                                    <h3 class="box-title"><span>
                                        <asp:Label ID="lblrenewedPolicy" runat="server" meta:resourcekey="lblrenewedPolicyResource1">Policy Renewal </asp:Label>
                                    </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>

                                <div class="box-body">
                                    <div class="row form-row">
                                        <div class="form-group col-md-12">
                                            <asp:Label class="control-label col-sm-4 col-xs-12" runat="server" ID="lblRenewalIssueDate">Issue  Date</asp:Label>
                                            <ul class="input-group col-sm-8 col-xs-12">
                                                <li class="form-date-time">
                                                    <asp:RequiredFieldValidator ID="rfvRenewalIssueDate" runat="server" ErrorMessage="Issue Date is required"
                                                        ControlToValidate="dpIssueDate" ValidationGroup="DoRenewal" meta:resourcekey="rfvRenewalIssueDateResource1" CssClass="error-control">*</asp:RequiredFieldValidator>

                                                    <uc1:Date ID="dpIssueDate" runat="server" CssClass="form-control form-req time-date" TimeEmptyErrorMessage="Issue Time is required"
                                                        AcceptTime="true" TimeIsRequired="true" TimeValidationGroup="DoRenewal"></uc1:Date>
                                                    <AJAX:ValidatorCalloutExtender ID="vceIssueDate" runat="server" TargetControlID="rfvRenewalIssueDate"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <div class="box-footer">
                                    <asp:Button ID="btnDoRenewal" runat="server" CssClass="btn btn-primary btn-xs pull-right" ValidationGroup="DoRenewal"
                                        Text="Do Renewal" OnClick="btnDoRenewal_Click" />
                                    <asp:Button ID="btnCancleRenewal" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Cancel"
                                        CausesValidation="False" meta:resourcekey="btnCancelResource1" />
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>
                <asp:Button runat="server" ID="btnRenewedAllPolicies" Style="display: none" Text="Policy Renewal All" />
                <AJAX:ModalPopupExtender ID="mpeRenewedAllPolicies" runat="server" TargetControlID="btnRenewedAllPolicies"
                    PopupControlID="pnlRenewedAllPolicies" DropShadow="True" BackgroundCssClass="ModalPopupBackground"
                    CancelControlID="btnCancleRenewalAll" DynamicServicePath="" Enabled="True">
                </AJAX:ModalPopupExtender>
                <asp:Panel runat="server" ID="pnlRenewedAllPolicies" Style="display: none">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">

                                <div class="box-header with-border">
                                    <h3 class="box-title"><span>
                                        <asp:Label ID="Label2" runat="server" meta:resourcekey="lblrenewedPolicyResource1">Policy Renewal All</asp:Label>
                                    </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>

                                <div class="box-body">
                                    <div class="row form-row">
                                        <div class="form-group col-md-12">
                                            <asp:Label class="control-label col-sm-4 col-xs-12" runat="server" ID="Label3">Issue  Date</asp:Label>
                                            <ul class="input-group col-sm-8 col-xs-12">
                                                <li class="form-date-time">
                                                    <asp:RequiredFieldValidator ID="rfvRenewalIssueDateAll" runat="server" ErrorMessage="Issue Date is required"
                                                        ControlToValidate="dpIssueDateAll" ValidationGroup="DoRenewalAll" meta:resourcekey="rfvRenewalIssueDateAllResource1" CssClass="error-control">*</asp:RequiredFieldValidator>

                                                    <uc1:Date ID="dpIssueDateAll" runat="server" CssClass="form-control form-req time-date" TimeEmptyErrorMessage="Issue Time is required"
                                                        AcceptTime="true" TimeIsRequired="true" TimeValidationGroup="DoRenewalAll"></uc1:Date>
                                                    <AJAX:ValidatorCalloutExtender ID="vceIssueDateAll" runat="server" TargetControlID="rfvRenewalIssueDateAll"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <div class="box-footer">
                                    <asp:Button ID="btnDoRenewalAll" runat="server" CssClass="btn btn-primary btn-xs pull-right" ValidationGroup="DoRenewalAll"
                                        Text="Do Renewal All" OnClick="btnDoRenewalAll_Click" meta:resourcekey="btnDoRenewalAllResource1" />
                                    <asp:Button ID="btnCancleRenewalAll" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Cancel"
                                        CausesValidation="False" meta:resourcekey="btnCancleRenewalAllResource1" />
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>
                <asp:Button runat="server" Style="display: none" ID="btnAddNote" Text="Apear PopUp" />
                <AJAX:ModalPopupExtender ID="mpeRenewalNote" runat="server" TargetControlID="btnAddNote"
                    PopupControlID="pnlRenewalNote" DropShadow="True" BackgroundCssClass="ModalPopupBackground"
                    CancelControlID="btnCancelBind" DynamicServicePath="" Enabled="True">
                </AJAX:ModalPopupExtender>
                <asp:Panel ID="pnlRenewalNote" runat="server" Style="display: none"
                    meta:resourcekey="pnlCustomerAgentBindResource1">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">

                                <div class="box-header with-border">
                                    <h3 class="box-title"><span>
                                        <asp:Label ID="lblSpecialNote" runat="server" meta:resourcekey="lblSpecialNoteResource1">Renewal special note </asp:Label>
                                    </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>

                                <div class="box-body">
                                    <div class="row form-row">
                                        <div class="form-group col-md-12">
                                            <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblInsuredAccountNo" runat="server" meta:resourcekey="lblRenewalNoteResource1">Renewal Note</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:MultiLineTextBox ID="txtRenewalNote" runat="server" Rows="1"
                                                        CssClass="form-control form" MaxLength="1024"></eska:MultiLineTextBox>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <div class="box-footer">
                                    <asp:Button ID="btnsave" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Renew"
                                        meta:resourcekey="btnSaveResource1" OnClick="btnsave_Click" />
                                    <asp:Button ID="btnCancelBind" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Cancel"
                                        CausesValidation="False" meta:resourcekey="btnCancelResource1" />
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="btnViewLog" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel ID="upPolicies" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblCountriesList" runat="server" meta:resourcekey="lblCountriesListResource1">Policies List</asp:Label>
                                    </span>
                                </h3>

                                <div class="box-tools pull-right">

                                    <asp:LinkButton ID="ImgBtnPrint" OnClick="ImgBtnPrint_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgBtnExportRenewal" OnClick="ImgBtnExportRenewal_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool"><i class="fa fa-plus-square-o" onclick="IncreaseDecrease(tdPolicies,-30);"></i></button>
                                    <button type="button" class="btn btn-box-tool"><i class="fa fa-minus-square-o" onclick="IncreaseDecrease(tdPolicies,30);"></i></button>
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
                                                <div id="divPolicies" class="grid-container3">
                                                    <!-- Policies DataGrid -->
                                                    <eska:GridView ID="gvPolicies" runat="server" AutoGenerateColumns="False" CssClass="new-grid"
                                                        DataKeyNames="ID" GridContainer="tdPolicies" RowHoverCssClass="HoverRow" AllowPaging="True"
                                                        RowHoverTitle="Click to see Interests" OnSelectedIndexChanging="gvPolicies_SelectedIndexChanging"
                                                        OnPageIndexChanging="gvPolicies_PageIndexChanging" meta:resourcekey="gvPoliciesResource1"
                                                        ShowCheckBox="True">
                                                        <Columns>
                                                            <asp:BoundField HeaderText="">
                                                                <ItemStyle Width="2%"></ItemStyle>
                                                                <HeaderStyle Width="2%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Policy No." meta:resourcekey="BoundSEGMENT_CODEResource">
                                                                <ItemStyle Width="11%"></ItemStyle>
                                                                <HeaderStyle Width="11%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="INSURED_NAME" HeaderText="Insured" meta:resourcekey="BoundINSURED_NAMEResource">
                                                                <ItemStyle Width="12%"></ItemStyle>
                                                                <HeaderStyle Width="12%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="POLICY_TYPE_NAME" HeaderText="Policy type" meta:resourcekey="BoundPOLICY_TYPE_NAMEResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EXPIRY_DATE"
                                                                HeaderText="Expiry Date" meta:resourcekey="BoundEXPIRY_DATEResource">
                                                                <ItemStyle Width="7%"></ItemStyle>
                                                                <HeaderStyle Width="7%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="GROSS_PREMIUM_LC" HeaderText="Premium" meta:resourcekey="BoundGROSS_PREMIUM_LCResource">
                                                                <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="8%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="LOSS_RATIO" HeaderText="Loss Ratio" meta:resourcekey="BoundLOSS_RATIOResource">
                                                                <ItemStyle Width="9%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="9%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="TOTAL_LOSS_RATIO" HeaderText="Total Customer Loss Ratio"
                                                                meta:resourcekey="BoundTOTAL_LOSS_RATIOResource">
                                                                <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="8%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="PAID_CLAIMS" HeaderText="Paid Claims" meta:resourcekey="BoundPAID_CLAIMSResource">
                                                                <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="8%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="INCURRED_CLAIMS" HeaderText="Incurred Claims" meta:resourcekey="BountIncurred_Claims_NAMEResource">
                                                                <ItemStyle Width="8%"></ItemStyle>
                                                                <HeaderStyle Width="8%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="OS_AMOUNT" HeaderText="O.S Premium" meta:resourcekey="BoundOS_AMOUNTResource">
                                                                <ItemStyle Width="6%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="6%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="RENEWAL_STATUS_NAME" HeaderText="Renewal Status" meta:resourcekey="BountRENEWAL_STATUS_NAMEResource">
                                                                <ItemStyle Width="7%"></ItemStyle>
                                                                <HeaderStyle Width="7%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="COURTCASES" HeaderText="Has Court Case" meta:resourcekey="BountCOURT_STATUS_NAMEResource">
                                                                <ItemStyle Width="4%"></ItemStyle>
                                                                <HeaderStyle Width="4%"></HeaderStyle>
                                                            </asp:BoundField>

                                                        </Columns>
                                                        <SelectedRowStyle CssClass="SelectedRow" />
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
                <asp:Panel ID="pnlRenewalNoteEntry" runat="server" Visible="false" Width="100%" meta:resourcekey="pnlCustomerAgentBindResource1">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">

                                <div class="box-header with-border">
                                    <h3 class="box-title"><span>
                                        <asp:Label ID="lblSpecialNoteEntry" runat="server" meta:resourcekey="lblSpecialNoteResource">Renewal Note</asp:Label>
                                    </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>

                                <div class="box-body">
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblInsuredAccountNoEntry" runat="server" meta:resourcekey="lblRenewalNoteResource1">Renewal Note</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:MultiLineTextBox ID="txtRenewalNoteEntry" runat="server" Rows="1"
                                                        CssClass="form-control form" MaxLength="4000"></eska:MultiLineTextBox>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <div class="box-footer">
                                    <asp:Button ID="btnShowLR" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Loss Ratio"
                                        meta:resourcekey="btnShowLRResource1" OnClick="btnShowLR_Click"></asp:Button>
                                    <asp:Button ID="btnsaveEntry" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Renew"
                                        meta:resourcekey="btnSaveResource1" OnClick="btnsaveEntry_Click" />
                                    <asp:Button ID="btnShow" runat="server" CssClass="btn btn-primary btn-xs pull-right" Style="display: none"></asp:Button>
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>
                <uc4:LossRatio ID="ucLossRatio" runat="server" />
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnExportRenewal" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel ID="upPolicyHistory" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel runat="server" ID="pnlPolicyHistory" Visible="false">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="Label1" runat="server" meta:resourcekey="lblPolicyRenewalsResource">Policy Renewals History List</asp:Label>
                                        </span>
                                    </h3>

                                    <div class="box-tools pull-right">
                                        <asp:LinkButton ID="imgExportExcel" OnClick="imgExportExcel_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                        <button type="button" class="btn btn-box-tool"><i class="fa fa-plus-square-o" onclick="IncreaseDecrease(tdPoliciesHistory,-30);"></i></button>
                                        <button type="button" class="btn btn-box-tool"><i class="fa fa-minus-square-o" onclick="IncreaseDecrease(tdPoliciesHistory,30);"></i></button>
                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="dataTables_wrapper">
                                        <div class="row">
                                            <div class="col-sm-12 table-responsive">
                                                <div id="tdPoliciesHistory">
                                                    <div id="divPoliciesHistory" class="grid-container3">
                                                        <!-- Policies History DataGrid -->
                                                        <eska:GridView ID="gvPolicyHistory" runat="server" AutoGenerateColumns="False" CssClass="new-grid"
                                                            DataKeyNames="ID" GridContainer="tdPoliciesHistory" RowHoverCssClass="HoverRow"
                                                            AllowPaging="True" OnPageIndexChanging="gvPolicyHistory_PageIndexChanging" LinkableRows="False">
                                                            <Columns>
                                                                <asp:BoundField DataField="RENEWAL_NO" HeaderText="Renewal No." meta:resourcekey="BoundRENEWAL_NOResource">
                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Policy No." meta:resourcekey="BoundSEGMENT_CODEResource">
                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="INSURED_NAME" HeaderText="Insured" meta:resourcekey="BoundINSURED_NAMEResource">
                                                                    <ItemStyle Width="20%"></ItemStyle>
                                                                    <HeaderStyle Width="20%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="CLASS_NAME" HeaderText="Class" meta:resourcekey="BoundCLASS_NAMEResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="POLICY_TYPE_NAME" HeaderText="Policy type" meta:resourcekey="BoundPOLICY_TYPE_NAMEResource">
                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EFFECTIVE_DATE"
                                                                    HeaderText="Effective Date" meta:resourcekey="BoundEFFECTIVE_DATEResource">
                                                                    <ItemStyle Width="9%"></ItemStyle>
                                                                    <HeaderStyle Width="9%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EXPIRY_DATE"
                                                                    HeaderText="Expiry Date" meta:resourcekey="BoundEXPIRY_DATEResource">
                                                                    <ItemStyle Width="9%"></ItemStyle>
                                                                    <HeaderStyle Width="9%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="GROSS_PREMIUM_LC" HeaderText="Premium" meta:resourcekey="BoundGROSS_PREMIUM_LCResource1">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="LOSS_RATIO" HeaderText="Loss Ratio" meta:resourcekey="BoundLOSS_RATIOResource">
                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:TemplateField>
                                                                    <ItemStyle Width="12%" />
                                                                    <HeaderStyle Width="12%" />
                                                                    <ItemTemplate>
                                                                        <asp:Button runat="server" CssClass="btn btn-primary btn-xs pull-right" CommandName="btn_Viewinfo"
                                                                            meta:resourcekey="btn_ViewinfoResource" ID="btnGoPolicy" Text="Go To Document"
                                                                            OnClick="btnGoPolicy_Click" />
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                            </Columns>
                                                            <SelectedRowStyle CssClass="SelectedRow" />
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
                </asp:Panel>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="imgExportExcel" />
            </Triggers>
        </asp:UpdatePanel>
    </div>
</asp:Content>
