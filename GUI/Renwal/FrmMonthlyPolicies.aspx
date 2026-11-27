<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" AutoEventWireup="true"
    Inherits="Production_GUI_Renwal_FrmMonthlyPolicies" CodeBehind="FrmMonthlyPolicies.aspx.cs" %>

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
                <asp:UpdatePanel ID="upSearch" runat="server" RenderMode="Inline" UpdateMode="Conditional">
                    <ContentTemplate>
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblMonthlyPolicySearch" runat="server" meta:resourcekey="lblMonthlyPolicySearchResource1">Monthly Policy Search</asp:Label>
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
                                                <asp:TextBox ID="txtCompany" runat="server" CssClass="form-des form-control" ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlBranch" runat="server" CssClass="form form-control" AddEmptyItem="false">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlBusinessType" runat="server" CssClass="form form-control"
                                                    OnSelectedIndexChanged="ddlBusinessType_SelectedIndexChanged" AutoPostBack="True">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblProduct" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblProductResource1">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlProduct" runat="server" CssClass="form form-control" AutoPostBack="True"
                                                    OnSelectedIndexChanged="ddlProduct_SelectedIndexChanged">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlInsuranceClass" runat="server" CssClass="form form-control"
                                                    OnSelectedIndexChanged="ddlInsuranceClass_SelectedIndexChanged" AutoPostBack="True">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyTypeResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlPolicyType" runat="server" CssClass="form form-control"
                                                    OnSelectedIndexChanged="ddlPolicyType_SelectedIndexChanged" AutoPostBack="True">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblFromExpiryDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblFromExpiryDateResource1">From Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date runat="server" ID="dpFromExpiryDate" CssClass="form-req form-control" />
                                                <asp:RequiredFieldValidator runat="server" CssClass="error-control" ValidationGroup="RenewalSearch" ID="rfvFromDate"
                                                    ErrorMessage="From expriy date is required" ControlToValidate="dpFromExpiryDate"
                                                    meta:resourcekey="rfvFromDateresource1">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceFromDate" TargetControlID="rfvFromDate">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblToExpiryDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblToExpiryDateResource1">To Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date runat="server" ID="dpToExpiryDate" CssClass="form-req form-control" />
                                                <asp:RequiredFieldValidator runat="server" CssClass="error-control" ValidationGroup="RenewalSearch" ID="rfvToDate"
                                                    ErrorMessage="To expriy date is required" ControlToValidate="dpToExpiryDate"
                                                    meta:resourcekey="rfvToDateresource1">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="ValidatorCalloutExtender1" TargetControlID="rfvToDate">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:CustomValidator ID="cvExpiryDate" runat="server" CssClass="error-control" ErrorMessage="Expiry Date To should be greater than or equal to Expiry Date From"
                                                    ControlToValidate="dpToExpiryDate" ValidationGroup="RenewalSearch" ClientValidationFunction="DocumentDate">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceExpiryDate" runat="server" TargetControlID="cvExpiryDate"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsured" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuredResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox runat="server" ID="SggTxtInsured" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAgent" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAgentResource">Agent</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox runat="server" ID="sggAgent" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyNoResource1">Policy No.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox AutoPostBack="true" runat="server" ID="SggTxtPolicyNo" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" OnTextChange="SggTxtPolicyNo_TextChange" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblRenewalStatus" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblRenewalStatusResource1">Renewal Status</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlRenewalStatus" runat="server" CssClass="form form-control">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <div class="box-footer">
                                <asp:Button ID="btnSearch" runat="server" ValidationGroup="RenewalSearch" CssClass="btn btn-primary btn-xs pull-right"
                                    Text="Search" OnClick="btnSearch_Click" meta:resourcekey="btnSearchResource" />
                            </div>
                        </div>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>
        </div>

        <asp:UpdatePanel ID="upTransactions" runat="server" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="form-group col-md-4">
                        <asp:Label ID="lblTransactions" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblTransactionsResource1">Transactions</asp:Label>
                        <ul class="input-group col-sm-7 col-xs-12">
                            <li>
                                <asp:DropDownList ID="ddlTransactions" runat="server" CssClass="form form-control"
                                    OnSelectedIndexChanged="ddlTransactions_SelectedIndexChanged" AutoPostBack="True">
                                    <asp:ListItem Text="------ Policy Transactions ------" Value="0" meta:resourcekey="ListItemResource1" />
                                    <asp:ListItem Text="Go To Policy" Value="1" meta:resourcekey="ListItemResource2" />
                                    <asp:ListItem Text="Add Special Note" Value="2" meta:resourcekey="ListItemResource3" />
                                    <asp:ListItem Text="Create Renewal Notice" Value="3" meta:resourcekey="CreateRenewalNoticeResource" />
                                    <asp:ListItem Text="Apply Monthly Renewal" Value="4" meta:resourcekey="ListItemResource5" />
                                    <asp:ListItem Text="Apply status: Company Termination" Value="5" meta:resourcekey="CTResource1" />
                                    <asp:ListItem Text="Apply Status : Client Termination" Value="6" meta:resourcekey="ClientTerminationresource1" />
                                    <asp:ListItem Text="Renewal Quotation" Value="7" meta:resourcekey="RenewalQuoResource1" />
                                    <asp:ListItem Text="Reset Transaction Status" Value="8" meta:ResourceKey="ResetTransStatusResoruce1" />
                                    <asp:ListItem Text="Apply Monthly Extention" Value="9" meta:resourcekey="ListItemResource3"></asp:ListItem>
                                </asp:DropDownList>
                            </li>
                        </ul>
                    </div>
                    <div class="form-group col-md-4">
                        <ul class="input-group col-sm-7 col-xs-12">
                            <li>
                                <asp:Button ID="btnViewLog" runat="server" CssClass="btn btn-primary btn-xs " Text="View Log" CausesValidation="False"
                                    Visible="False" OnClick="btnViewLog_Click"></asp:Button>
                                <asp:Button ID="btnSendRenewalNotification" runat="server" CssClass="btn btn-primary btn-xs" Text="Send Renewal Notification"
                                    CausesValidation="False" Visible="False" OnClick="btnSendRenewalNotification_Click"></asp:Button>
                            </li>
                        </ul>
                    </div>
                </div>
                <div class="row">
                    <div class="form-group col-md-12">
                        <asp:Label ID="lblResult" runat="server" class="control-label col-sm-5 col-xs-12" Visible="false" ForeColor="Red"></asp:Label>
                        <ul class="input-group col-sm-7 col-xs-12">
                            <li>
                                <asp:HyperLink ID="hlkLogFile" CssClass="form-control" Text="view errors" runat="server" Target="_blank"
                                    Visible="False" ForeColor="Blue"></asp:HyperLink>
                            </li>
                        </ul>
                    </div>
                </div>

                <asp:Button runat="server" ID="btnRenewedPolicy" Style="display: none" Text="Policy Renewal" />
                <AJAX:ModalPopupExtender ID="mpeRenewedpolicy" runat="server" TargetControlID="btnRenewedPolicy"
                    PopupControlID="pnlRenewedPolicy" DropShadow="True" BackgroundCssClass="ModalPopupBackground"
                    CancelControlID="btnCancleRenewal" DynamicServicePath="" Enabled="True">
                </AJAX:ModalPopupExtender>
                <asp:Panel runat="server" ID="pnlRenewedPolicy" Style="display: none" Width="350px">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblrenewedPolicy" runat="server" meta:resourcekey="lblrenewedPolicyResource1">Policy Renewal </asp:Label>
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
                                            <asp:Label runat="server" class="control-label col-sm-5 col-xs-12" ID="lblRenewalIssueDate">Issue  Date</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <uc1:Date ID="dpIssueDate" runat="server" CssClass="form-req form-control" TimeEmptyErrorMessage="Issue Time is required"
                                                        Width="156px"></uc1:Date>
                                                    <AJAX:ValidatorCalloutExtender ID="vceIssueDate" runat="server" TargetControlID="rfvRenewalIssueDate"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                    <asp:RequiredFieldValidator CssClass="error-control" ID="rfvRenewalIssueDate" runat="server" ErrorMessage="Issue Date is required"
                                                        ControlToValidate="dpIssueDate" ValidationGroup="DoRenewal" meta:resourcekey="rfvRenewalIssueDateResource1">*</asp:RequiredFieldValidator>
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
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblSpecialNote" runat="server" meta:resourcekey="lblSpecialNoteResource1">Renewal special note </asp:Label></span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="row form-row">
                                        <div class="form-group col-md-12">
                                            <asp:Label ID="lblInsuredAccountNo" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblRenewalNoteResource1">Renewal Note</asp:Label>
                                            <ul class="input-group col-sm-10 col-xs-12">
                                                <li>
                                                    <eska:MultiLineTextBox ID="txtRenewalNote" runat="server" Height="50"
                                                        CssClass="form form-control" MaxLength="1024"></eska:MultiLineTextBox>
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
                                        <asp:Label ID="lblPoliciesList" runat="server" meta:resourcekey="lblPoliciesListResource1">Policies List</asp:Label></span>
                                </h3>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgBtnPrint" AccessKey="p" ToolTip="Print" OnClick="ImgBtnPrint_Click" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgBtnExportRenewal" OnClick="ImgBtnExportRenewal_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divPolicies,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divPolicies,-30);"><i class="fa fa-minus-square-o"></i></button>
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
                                                    <eska:GridView ID="gvMonthlyPolicies" runat="server" AutoGenerateColumns="False"
                                                        CssClass="new-grid" DataKeyNames="ID" GridContainer="tdPolicies" RowHoverCssClass="HoverRow"
                                                        AllowPaging="True" RowHoverTitle="Click to see Policies" meta:resourcekey="gvMonthlyPoliciesResource1"
                                                        OnSelectedIndexChanging="gvMonthlyPolicies_SelectedIndexChanging" OnPageIndexChanging="gvMonthlyPolicies_PageIndexChanging"
                                                        ShowCheckBox="True">
                                                        <Columns>
                                                             <asp:BoundField>
                                                                <HeaderStyle Width="2%" />
                                                                <ItemStyle Width="2%" />  
                                                            </asp:BoundField>
                                                          
                                                            <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Policy No." meta:resourcekey="BoundSEGMENT_CODEResource">
                                                                <ItemStyle Width="13%"></ItemStyle>
                                                                <HeaderStyle Width="13%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="INSURED_NAME" HeaderText="Insured" meta:resourcekey="BoundINSURED_NAMEResource">
                                                                <ItemStyle Width="20%"></ItemStyle>
                                                                <HeaderStyle Width="20%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="InsuranceClass" HeaderText="Insurance Class" meta:resourcekey="BoundInsuranceClassResource">
                                                                <ItemStyle Width="17%"></ItemStyle>
                                                                <HeaderStyle Width="17%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="POLICY_TYPE_NAME" HeaderText="Policy type" meta:resourcekey="BoundPOLICY_TYPE_NAMEResource">
                                                                <ItemStyle Width="16%"></ItemStyle>
                                                                <HeaderStyle Width="16%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EXPIRY_DATE"
                                                                HeaderText="Expiry Date" meta:resourcekey="BoundEXPIRY_DATEResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="NO_OF_EXTENION_ENDO" HeaderText="No of Extenion Endorsement"
                                                                meta:resourcekey="BoundExtEndoResource">
                                                                <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="RENEWAL_STATUS_NAME" HeaderText="Renewal Status" meta:resourcekey="BountRENEWAL_STATUS_NAMEResource">
                                                                <ItemStyle Width="12%"></ItemStyle>
                                                                <HeaderStyle Width="12%"></HeaderStyle>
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
                <asp:Panel ID="pnlRenewalNoteEntry" runat="server" Visible="false" meta:resourcekey="pnlCustomerAgentBindResource1">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblSpecialNoteEntry" runat="server" meta:resourcekey="lblSpecialNoteResource">Renewal Note</asp:Label></span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="row form-row">
                                        <div class="form-group col-md-12">
                                            <asp:Label ID="lblInsuredAccountNoEntry" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblRenewalNoteResource1">Renewal Note</asp:Label>
                                            <ul class="input-group col-sm-10 col-xs-12">
                                                <li>
                                                    <eska:MultiLineTextBox ID="txtRenewalNoteEntry" runat="server" Height="50"
                                                        CssClass="form form-control" MaxLength="1024"></eska:MultiLineTextBox>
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
                                            <asp:Label ID="Label1" runat="server" meta:resourcekey="lblPolicyRenewalsResource">Policy Renewals History List</asp:Label></span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                        <asp:LinkButton ID="imgExportExcel" OnClick="imgExportExcel_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divPoliciesHistory,30);"><i class="fa fa-plus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divPoliciesHistory,-30);"><i class="fa fa-minus-square-o"></i></button>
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
                                                        <eska:GridView ID="gvPolicyHistory" runat="server" AutoGenerateColumns="False" CssClass="new-grid"
                                                            DataKeyNames="ID" GridContainer="tdPoliciesHistory" RowHoverCssClass="HoverRow"
                                                            OnPageIndexChanging="gvPolicyHistory_PageIndexChanging" AllowPaging="True" LinkableRows="False">
                                                            <Columns>
                                                                 <asp:BoundField>
                                                                    <HeaderStyle Width="2%" />
                                                                    <ItemStyle Width="2%" />  
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="RENEWAL_NO" HeaderText="Renewal No." meta:resourcekey="BoundRENEWAL_NOResource">
                                                                    <ItemStyle Width="5%"></ItemStyle>
                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Policy No." meta:resourcekey="BoundSEGMENT_CODEResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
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
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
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
                                                                <asp:BoundField DataField="GROSS_PREMIUM_LC" HeaderText="Premium" meta:resourcekey="BoundGROSS_PREMIUM_LCResource1">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="LOSS_RATIO" HeaderText="Loss Ratio" meta:resourcekey="BoundLOSS_RATIOResource">
                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:TemplateField>
                                                                    <ItemStyle Width="14%" />
                                                                    <HeaderStyle Width="14%" />
                                                                    <ItemTemplate>
                                                                        <asp:Button runat="server" CssClass="btn" Width="90px" CommandName="btn_Viewinfo"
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
