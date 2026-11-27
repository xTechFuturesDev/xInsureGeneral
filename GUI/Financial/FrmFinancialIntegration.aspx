<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" AutoEventWireup="true"
    Inherits="Production_GUI_Financial_FrmFinancialIntegration" Culture="auto" meta:resourcekey="PageResource1"
    UICulture="auto" CodeBehind="FrmFinancialIntegration.aspx.cs" %>

<%@ Register Src="../../../Controls/Date.ascx" TagName="Date" TagPrefix="uc1" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="Eska" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Src="../../../Controls/PostToFinancial.ascx" TagName="PostToFinancial"
    TagPrefix="uc2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="content">
        <asp:UpdatePanel runat="server" ID="upSearch" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title"><span>
                                    <asp:Label ID="lblFinancialIntegrationSearch" runat="server" meta:resourcekey="lblFinancialIntegrationSearchResource1">Financial Integration Search</asp:Label>
                                </span>
                                </h3>
                                <div class="box-tools pull-right">
                                </div>
                            </div>

                            <div class="box-body">
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCompany" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCompanyResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCompany" runat="server" CssClass="form-control form-des" ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlBranch" runat="server" CssClass="form-control form" AutoPostBack="True"
                                                    OnSelectedIndexChanged="ddlBranch_SelectedIndexChanged" AddEmptyItem="False">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlBusinessType" runat="server" CssClass="form-control form"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlBusinessType_SelectedIndexChanged">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlInsuranceClass" runat="server" CssClass="form-control form"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlInsuranceClass_SelectedIndexChanged">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyTypeResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlPolicyType" runat="server" CssClass="form-control form"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlPolicyType_SelectedIndexChanged">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblProduct" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblProductResource1">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlProduct" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlProduct_SelectedIndexChanged"
                                                    CssClass="form-control form">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblFromDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFromDateResource1">From Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpFromDate" runat="server" CssClass="form-control form" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblToDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblToDateResource1">To Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpToDate" runat="server" CssClass="form-control form" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPremiumStatus" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPremiumStatusResource1">Premium Status</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlPremiumStatus" runat="server" CssClass="form-control form"
                                                    AddEmptyItem="true">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyNo" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyNoResource1">Document No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="SggTxtPolicyNo" runat="server" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" AutoPostBack="true" OnTextChange="SggTxtPolicyNo_TextChange"
                                                    DataTable="" DataTextField="" DataValueField="" FilterBy="" FilterMode="AnyWhere"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </Eska:SuggestTextBox>
                                                <asp:RequiredFieldValidator ID="rfvSggTxtPolicyNo" runat="server" ErrorMessage="Document No is required"
                                                    ControlToValidate="SggTxtPolicyNo" Display="Dynamic" CssClass="error-control"
                                                    ValidationGroup="Search" SetFocusOnError="True" Enabled="false">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender CalloutPosition="Right" ID="vceSggTxtPolicyNo" runat="server"
                                                    TargetControlID="rfvSggTxtPolicyNo" Enabled="false">
                                                </AJAX:ValidatorCalloutExtender>

                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblAgent" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAgentResource1">Agent</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="SggTxtAgent" runat="server" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" DataTable="" DataTextField="" DataValueField="" FilterBy=""
                                                    FilterMode="AnyWhere" OnChange="" OrderBy=""
                                                    SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsured" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuredResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="SggTxtInsured" runat="server" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" DataTable="" DataTextField="" DataValueField="" FilterBy=""
                                                    FilterMode="AnyWhere" OnChange="" OrderBy=""
                                                    SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblVoucherNumber" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblVoucherNumberResource1">Voucher Number</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="SggtxtVoucherNumber" runat="server" CssClass="form-control ajax-form"
                                                    Source="SQLQuery" DataTable="" DataTextField="" DataValueField="" FilterBy=""
                                                    FilterMode="AnyWhere" OnChange="" OrderBy=""
                                                    SQLQuery="">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>

                            <div class="box-footer">
                                <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Search"
                                    CausesValidation="True" ValidationGroup="Search" OnClick="btnSearch_Click" meta:resourcekey="btnSearchResource1" />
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
                                        <asp:Label ID="lblDocumentsList" runat="server" meta:resourcekey="lblDocumentsListResource1">Documents List</asp:Label>
                                    </span>
                                </h3>

                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgBtnExportPolicy" OnClick="ImgBtnExportPolicy_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divPoliciesList,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divPoliciesList,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>

                            </div>

                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdPolicies">
                                                <div id="divPoliciesList" class="grid-container3">
                                                    <Eska:GridView ID="gvPoliciesList" runat="server" CssClass="new-grid" OnPageIndexChanging="gvPoliciesList_PageIndexChanging"
                                                        AllowPaging="True" GridContainer="tdPolicies" ShowCheckBox="false" DataKeyNames="ID"
                                                        AutoGenerateColumns="False" OnSelectedIndexChanging="gvPoliciesList_SelectedIndexChanging"
                                                        RowHoverCssClass="HoverRow" RowHoverTitle="click policy to edit" meta:resourcekey="gvPoliciesListResource1">
                                                        <Columns>
                                                            <asp:BoundField Visible="false" HeaderText="">
                                                                <ItemStyle Width="2%"></ItemStyle>
                                                                <HeaderStyle Width="2%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Policy No." meta:resourcekey="BoundSEGMENT_CODEResource">
                                                                <ItemStyle Width="13%"></ItemStyle>
                                                                <HeaderStyle Width="13%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="INSURED" HeaderText="Insured" meta:resourcekey="BoundInsuredResource">
                                                                <ItemStyle Width="18%"></ItemStyle>
                                                                <HeaderStyle Width="18%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CLASS" HeaderText="Class" meta:resourcekey="BoundClassResource">
                                                                <ItemStyle Width="13%"></ItemStyle>
                                                                <HeaderStyle Width="13%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="POLICY_TYPE" HeaderText="Policy Type" meta:resourcekey="BoundPOLICY_TYPEResource">
                                                                <ItemStyle Width="15%"></ItemStyle>
                                                                <HeaderStyle Width="15%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EFFECTIVE_DATE"
                                                                HeaderText="Effective Date" meta:resourcekey="BoundEFFECTIVE_DATEResource">
                                                                <ItemStyle Width="7%"></ItemStyle>
                                                                <HeaderStyle Width="7%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EXPIRY_DATE"
                                                                HeaderText="Expiry Date" meta:resourcekey="BoundEXPIRY_DATEResource">
                                                                <ItemStyle Width="7%"></ItemStyle>
                                                                <HeaderStyle Width="7%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="CurrencyBoundFieldresource8">
                                                                <ItemStyle Width="6%" HorizontalAlign="left"></ItemStyle>
                                                                <HeaderStyle Width="6%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Sum Insured" meta:resourcekey="SUMINSUREDResource1">
                                                                <ItemStyle Width="9%" HorizontalAlign="Right" />
                                                                <HeaderStyle Width="9%" />
                                                                <ItemTemplate>
                                                                    <%# Convert.ToDecimal(Eval("SUMINSURED")).ToString(CurrencyFormat)%>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Posted" meta:resourcekey="TemplateFieldResource4">
                                                                <ItemStyle Width="10%" />
                                                                <HeaderStyle Width="10%" />
                                                                <ItemTemplate>
                                                                    <%# GetPostedString(Convert.ToInt32(Eval("IS_POSTED"))) %>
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
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnExportPolicy" />
            </Triggers>
        </asp:UpdatePanel>

        <asp:UpdatePanel runat="server" ID="upInstallments" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblInstallmentsList" runat="server" meta:resourcekey="lblInstallmentsListResource1">Installments List</asp:Label>
                                    </span>
                                </h3>

                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgBtnExportFinancial" OnClick="ImgBtnExportFinancial_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divInstallments,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divInstallments,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>

                            </div>

                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdInstallments">
                                                <div id="divInstallments" class="grid-container3">
                                                    <Eska:GridView ID="gvInstallments" runat="server" AutoGenerateColumns="False" CssClass="new-grid"
                                                        DataKeyNames="ID" LinkableRows="False" ShowCheckBox="false" RowHoverCssClass="HoverRow"
                                                        OnPageIndexChanging="gvInstallmetns_PageIndexChanging" GridContainer="tdInstallments"
                                                        AllowPaging="True" meta:resourcekey="gvInstallmentsResource1">
                                                        <Columns>
                                                            <asp:BoundField Visible="false">
                                                                <ItemStyle Width="2%"></ItemStyle>
                                                                <HeaderStyle Width="2%"></HeaderStyle>
                                                            </asp:BoundField>

                                                            <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Document No." meta:resourcekey="BoundSEGMENT_CODEResource">
                                                                <ItemStyle Width="9%"></ItemStyle>
                                                                <HeaderStyle Width="9%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Insured" meta:resourcekey="BoundINSURED_NAMEResource">
                                                                <ItemTemplate><%#Eval("INSURED_"+this.GetName) %></ItemTemplate>
                                                                <ItemStyle Width="19%"></ItemStyle>
                                                                <HeaderStyle Width="19%"></HeaderStyle>
                                                            </asp:TemplateField>

                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="DUE_DATE"
                                                                HeaderText="Due Date" meta:resourcekey="BoundDUE_DATEResource">
                                                                <ItemStyle Width="7%"></ItemStyle>
                                                                <HeaderStyle Width="7%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Gross Premium" meta:resourcekey="TemplateFieldResource1">
                                                                <ItemStyle HorizontalAlign="Right" Width="9%" />
                                                                <HeaderStyle Width="9%" />
                                                                <ItemTemplate>
                                                                    <%# Convert.ToDecimal(Eval("GROSS_PREMIUM")).ToString(CurrencyFormat) %>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="COMM_AMOUNT" HeaderText="Inward Comm. Amount" meta:resourcekey="BoundCOMM_AMOUNTResource">
                                                                <ItemStyle Width="9%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="9%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="AGT_COMM_AMT" HeaderText="Agent Comm. Amount" meta:Resourcekey="BoundAGT_COMM_AMTResource">
                                                                <ItemStyle Width="9%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="9%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Fees" meta:resourcekey="TemplateFieldResource20">
                                                                <ItemStyle HorizontalAlign="Right" Width="7%" />
                                                                <HeaderStyle Width="7%" />
                                                                <ItemTemplate>
                                                                    <%# Convert.ToDecimal(Eval("INST_FEES")).ToString(CurrencyFormat) %>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Premium" meta:resourcekey="TemplateFieldResource3">
                                                                <ItemStyle HorizontalAlign="Right" Width="9%" />
                                                                <HeaderStyle Width="9%" />
                                                                <ItemTemplate>
                                                                    <%# Convert.ToDecimal(Eval("INST_AMOUNT")).ToString(CurrencyFormat) %>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Total Premium" meta:resourcekey="Total_PremiumResource">
                                                                <ItemStyle HorizontalAlign="Right" Width="9%" />
                                                                <HeaderStyle Width="9%" />
                                                                <ItemTemplate>
                                                                    <%# Convert.ToDecimal(Eval("TOTAL_PREMIUM")).ToString(CurrencyFormat)%>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Posted" meta:resourcekey="TemplateFieldResource4">
                                                                <ItemStyle Width="11%" />
                                                                <HeaderStyle Width="11%" />
                                                                <ItemTemplate>
                                                                    <%# GetPostedString(Convert.ToInt32(Eval("IS_FIN"))) %>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                        </Columns>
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
                <asp:PostBackTrigger ControlID="ImgBtnExportFinancial" />
            </Triggers>
        </asp:UpdatePanel>

        <asp:UpdatePanel runat="server" ID="upActions" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>

                <fieldset class="fieldset-box">
                    <legend class="legend-label">
                        <asp:Label ID="lblLegendTitle" Text="Posting Option" runat="server" meta:resourcekey="lblLegendTitle"></asp:Label>
                    </legend>

                    <asp:Label ID="lblPostingType" Visible="false" runat="server" meta:Resourcekey="lblPostingTypeResource1">Coinsurance leading posting options : </asp:Label>
                    <asp:RadioButtonList ID="rdlPostingType" CssClass="lst-radio" Visible="false"
                        runat="server" RepeatDirection="Horizontal">
                        <asp:ListItem Value="1" Text="Full Premium">
                        </asp:ListItem>
                        <asp:ListItem Value="2" Text="Our Share">
                        </asp:ListItem>
                    </asp:RadioButtonList>

                    <asp:Button ID="btnCreateVoucher" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Create Voucher"
                        OnClick="btnCreateVoucher_Click" meta:resourcekey="btnCreateVoucherResource1" />
                    <asp:Button ID="btnViewVouchers" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="View Voucher"
                        Visible="false" OnClick="btnViewVouchers_Click" meta:resourcekey="btnViewVoucherResource1" />
                    <asp:Button ID="btnFlagAsPosted" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Flag As Posted"
                        Visible="false" OnClick="btnFlagAsPosted_Click" meta:resourcekey="btnFlagAsPostedResource1" />
                    <asp:Button ID="btnFlagAsUnposted" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Flag As Unposted"
                        Visible="false" OnClick="btnFlagAsUnposted_Click" meta:resourcekey="btnFlagAsUnPostedResource1" />
                    <uc2:PostToFinancial ID="ucPostTofinancial" runat="server" OnLoadDetailsComplete="ucPostTofinancial_LoadDetailsComplete"
                        OnPostComplete="ucPostTofinancial_PostComplete" OnUnPostComplete="ucPostTofinancial_UnPostComplete"></uc2:PostToFinancial>

                </fieldset>

            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
