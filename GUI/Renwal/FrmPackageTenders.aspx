<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" AutoEventWireup="true"
    Inherits="Production_GUI_Renwal_FrmPackageTenders" Title="Untitled Page" Culture="auto"
    meta:resourcekey="PageResource1" UICulture="auto" CodeBehind="FrmPackageTenders.aspx.cs" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="eska" %>
<%@ Register Src="../../../Controls/Date.ascx" TagName="Date" TagPrefix="uc1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script type="text/javascript">
        function DocumentDate(source, args) {
            var strFromDate = document.getElementById("<%=dpFromIssueDate.ClientID%>").value;
            var strToDate = document.getElementById("<%=dpToIssueDate.ClientID%>").value;
            ValidateCalendarDate(source, args, strFromDate, strToDate);

        }

    </script>

    <div id="content">
        <asp:UpdatePanel ID="upSearch" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title"><span>
                                    <asp:Label ID="lblPackageTendersSearch" runat="server" meta:resourcekey="lblPackageTendersSearchResource1">Package Tenders Search</asp:Label>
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
                                                <asp:TextBox ID="txtSearchCompany" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchBranch" runat="server" AddEmptyItem="False"
                                                    CssClass="form-control form">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchBusinessType" runat="server" CssClass="form-control form"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlSearchBusinessType_SelectedIndexChanged">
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
                                                <eska:DropDownList ID="ddlSearchProduct" runat="server" AutoPostBack="true"
                                                    OnSelectedIndexChanged="ddlSearchProduct_SelectedIndexChanged" CssClass="form-control form">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchInsuranceClass" runat="server" CssClass="form-control form"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlSearchInsuranceClass_SelectedIndexChanged">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyTypeResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchPolicyType" runat="server" CssClass="form-control form">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblFromIssueDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFromIssueDateResource1">From Issue Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date runat="server" ID="dpFromIssueDate" CssClass="form-control form" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblToIssueDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblToIssueDateResource1">To Issue Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date runat="server" ID="dpToIssueDate" CssClass="form-control form" />
                                                <asp:CustomValidator ID="cvToIssueDate" runat="server" ErrorMessage="Issue Date To shoud be less than or equal to Issue Date From"
                                                    ControlToValidate="dpToIssueDate" ValidationGroup="Search" ClientValidationFunction="DocumentDate" CssClass="error-control">*</asp:CustomValidator>
                                                <AJAX:ValidatorCalloutExtender ID="vceToIssueDate" runat="server" TargetControlID="cvToIssueDate"
                                                    Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblStatus" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblStatusResource1">Status</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchStatus" runat="server" CssClass="form-control form">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsured" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuredResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox runat="server" ID="SggTxtSearchInsured" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" DataTextField="NAME,SEGMENT_CODE,name2" DataValueField="ID"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                    OnChange="" OrderBy="" SQLQuery="" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTenderNo" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTenderNoResource1">Tender No.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox runat="server" ID="SggTxtTenderNo" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" DataTextField="NAME,SEGMENT_CODE" DataValueField="ID" DataTable=""
                                                    FilterBy="" FilterMode="AnyWhere" meta:resourcekey="SggTxtTenderNoResource1"
                                                    OnChange="" OrderBy="" SQLQuery="" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>

                            <div class="box-footer">
                                <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Search" ValidationGroup="Search"
                                    OnClick="btnSearch_Click" meta:resourcekey="btnSearchResource1" />
                            </div>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>

        <asp:UpdatePanel ID="upTendersGrid" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblPackageTendersList" runat="server" meta:resourcekey="lblPackageTendersListResource1">Package Tenders List</asp:Label>
                                    </span>
                                </h3>

                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgBtnDeleteTender" OnClick="ImgBtnDeleteTender_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgBtnAddTender" OnClick="ImgBtnAddTender_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgBtnExportTender" OnClick="ImgBtnExportTender_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divTenders,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divTenders,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>

                            </div>

                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdTenders">
                                                <div id="divTenders" class="grid-container3">
                                                    <eska:GridView ID="gvTenders" runat="server" AutoGenerateColumns="False" CssClass="new-grid"
                                                        DataKeyNames="ID" GridContainer="tdTenders" RowHoverCssClass="HoverRow" RowHoverTitle="Select tender to edit and see tender policies"
                                                        ShowCheckBox="True" AllowPaging="True" OnSelectedIndexChanging="gvTenders_SelectedIndexChanging"
                                                        OnPageIndexChanging="gvTenders_PageIndexChanging" meta:resourcekey="gvTendersResource1">
                                                        <SelectedRowStyle CssClass="SelectedRow" />
                                                        <Columns>
                                                            <asp:BoundField>
                                                                <ItemStyle Width="2%" HorizontalAlign="Center"></ItemStyle>
                                                                <HeaderStyle Width="2%" HorizontalAlign="Center"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Tender No." meta:resourcekey="BoundTenderNoResource">
                                                                <ItemStyle Width="11%"></ItemStyle>
                                                                <HeaderStyle Width="11%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="INSURED_NAME" HeaderText="Insured" meta:resourcekey="BoundINSURED_NAMEResource">
                                                                <ItemStyle Width="20%"></ItemStyle>
                                                                <HeaderStyle Width="20%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="NAME" HeaderText="Tender Name" meta:resourcekey="BoundTenderNameResource">
                                                                <ItemStyle Width="17%"></ItemStyle>
                                                                <HeaderStyle Width="17%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CLASS_NAME" HeaderText="Class" meta:resourcekey="BoundCLASS_NAMEResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="POLICY_TYPE_NAME" HeaderText="Policy Type" meta:resourcekey="BoundPolicyTypeResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="ISSUE_DATE" HeaderText="Issue Date" HtmlEncode="False"
                                                                DataFormatString="{0:dd-MM-yyyy}" meta:resourcekey="BoundISSUE_DATEResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="STATUS" HeaderText="Status" meta:resourcekey="BoundSTATUSResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="DEAD_LINE_DATE" HeaderText="Deadline" DataFormatString="{0:dd-MM-yyyy}"
                                                                meta:resourcekey="BoundDeadLineResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                        </Columns>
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
                <asp:PostBackTrigger ControlID="ImgBtnExportTender" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel ID="upTendersEntry" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title"><span>
                                    <asp:Label ID="lblTendersEntry" runat="server" meta:resourcekey="lblTendersEntryResource1">Tenders Entry</asp:Label>
                                </span>
                                </h3>
                                <div class="box-tools pull-right">
                                </div>
                                <!-- /.box-tools -->
                            </div>


                            <div class="box-body">
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCompany_TendersEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCompany_TendersEntryResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCompany" runat="server" CssClass="form-control form-des" ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch_TendersEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranch_TendersEntryResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlBranch" runat="server" CssClass="form-control form-req"
                                                    AddEmptyItem="False">
                                                </eska:DropDownList>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvBranch" ControlToValidate="ddlBranch"
                                                    ErrorMessage="Branch is required" ValidationGroup="TenderGroup" SetFocusOnError="True" CssClass="error-control"
                                                    meta:resourcekey="rfvBranchResource1">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceBranch" TargetControlID="rfvBranch"
                                                    Enabled="True" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType_TendersEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessType_TendersEntryResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlBusinessType" runat="server" CssClass="form-control form"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlBusinessType_SelectedIndexChanged">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblProduct_TendersEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblProduct_TendersEntryResource1">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlProduct" runat="server" CssClass="form-control form">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass_TendersEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClass_TendersEntryResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlInsuranceClass" runat="server" CssClass="form-control form"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlInsuranceClass_SelectedIndexChanged">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType_TendersEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyType_TendersEntryResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlPolicyType" runat="server" CssClass="form-control form">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblTenderName_TendersEntry" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblTenderName_TendersEntryResource1">Tender Name</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtTenderName" runat="server" CssClass="form-control form-req" MaxLength="80"></asp:TextBox>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvTenderName" ControlToValidate="txtTenderName"
                                                    ErrorMessage="Tender Name is required" ValidationGroup="TenderGroup" SetFocusOnError="True" CssClass="error-control"
                                                    meta:resourcekey="rfvTenderNameResource1">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceTenderName" TargetControlID="rfvTenderName"
                                                    Enabled="True" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTenderNo_TendersEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTenderNo_TendersEntryResource1">Tender No.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:IntegerField ID="txtTenderNo" runat="server" CssClass="form-control form-req"
                                                    IntegerMaxLength="15" FieldType="None" />
                                                <asp:RequiredFieldValidator runat="server" ID="rfvTenderNo" ControlToValidate="txtTenderNo"
                                                    ErrorMessage="Tender No. is required" ValidationGroup="TenderGroup" SetFocusOnError="True" CssClass="error-control"
                                                    meta:resourcekey="rfvTenderNoResource1">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceTenderNo" TargetControlID="rfvTenderNo"
                                                    CalloutPosition="Left" Enabled="True" />
                                            </li>
                                        </ul>
                                    </div>

                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblInsured_TendersEntry" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblInsured_TendersEntryResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox ID="SggTxtInsured" runat="server" CssClass="form-control ajax-form-req"
                                                    Source="StoredProcedure" DataTextField="NAME,SEGMENT_CODE,name2" DataValueField="ID"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                    OnChange="" OrderBy="" SQLQuery="" />
                                                <asp:RequiredFieldValidator runat="server" ID="rfvInsured" ControlToValidate="SggTxtInsured"
                                                    ErrorMessage="Insured is required" ValidationGroup="TenderGroup" SetFocusOnError="True" CssClass="error-control"
                                                    meta:resourcekey="rfvInsuredResource1">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceInsured" TargetControlID="rfvInsured"
                                                    Enabled="True" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblTender_TendersEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTender_TendersEntryResource1">Tender</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtTenderSegment" runat="server" CssClass="form-control form-des" ReadOnly="True"
                                                    TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>

                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblInwardCompany" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblInwardCompanyResource1">Inward Company</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox ID="SggTxtInwardCompany" runat="server" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" DataTextField="NAME,SEGMENT_CODE,name2" DataValueField="ID"
                                                    DataTable="" FilterBy="" FilterMode="AnyWhere"
                                                    OnChange="" OrderBy="" SQLQuery="" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblOurShare" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblOurShareResource1">Our Share %</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:IntegerField ID="txtOurShare" runat="server" FieldType="Percent" CssClass="form-control form" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblBeneficiary" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblBeneficiaryResource1">Beneficiary</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox ID="SggTxtBeneficiary" runat="server" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure" DataTextField="NAME,SEGMENT_CODE" DataValueField="ID" DataTable=""
                                                    FilterBy="" FilterMode="AnyWhere"
                                                    OnChange="" OrderBy="" SQLQuery="" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblUWYear" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblUWYearResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtUWYear" runat="server" CssClass="form-control form-des" ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblIssueDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblIssueDateResource1">Issue Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date runat="server" ID="dpIssueDate" CssClass="form-control form-req" />
                                                <asp:RequiredFieldValidator runat="server" ID="rfvIssueDate" ControlToValidate="dpIssueDate" CssClass="error-control"
                                                    ErrorMessage="Issue Date is required" ValidationGroup="TenderGroup" meta:resourcekey="rfvIssueDateResource1">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceIssueDate" TargetControlID="rfvIssueDate"
                                                    Enabled="True" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblStatus_TendersEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblStatus_TendersEntryResource1">Status</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlStatus" runat="server" CssClass="form-control form-req"
                                                    AddEmptyItem="False">
                                                </eska:DropDownList>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvStatus" ControlToValidate="ddlStatus"
                                                    ErrorMessage="Status is required" ValidationGroup="TenderGroup" SetFocusOnError="True" CssClass="error-control"
                                                    meta:resourcekey="rfvStatusResource1">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceStatus" TargetControlID="rfvStatus"
                                                    Enabled="True" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblStatusDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblStatusDateResource1">Status Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtStatusDate" runat="server" CssClass="form-control form-des" ReadOnly="True"
                                                    TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>

                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblDescription" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblDescriptionResource1">Description</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <eska:MultiLineTextBox ID="txtDescription" runat="server" Rows="1" CssClass="form-control form-req" MaxLength="200"></eska:MultiLineTextBox>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvDescription" ControlToValidate="txtDescription"
                                                    ErrorMessage="Description is required" ValidationGroup="TenderGroup" SetFocusOnError="True" CssClass="error-control"
                                                    meta:resourcekey="rfvDescriptionResource1">*</asp:RequiredFieldValidator>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceDescription" TargetControlID="rfvDescription"
                                                    Enabled="True" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblDeadLineDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDeadLineDateResource1">Deadline</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date runat="server" ID="dpDeadLineDate" CssClass="form-control form" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>


                            <div class="box-footer">
                                <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Save" ValidationGroup="TenderGroup"
                                    OnClick="btnSave_Click" meta:resourcekey="btnSaveResource1" />
                                <asp:Button ID="btnUpdate" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Update"
                                    ValidationGroup="TenderGroup" Visible="False" OnClick="btnUpdate_Click" meta:resourcekey="btnUpdateResource1" />
                            </div>

                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel ID="upPolicies" runat="server" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnlPolicies" runat="server" Visible="False" meta:resourcekey="pnlPoliciesResource1">

                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblTenderPoliciesList" runat="server" meta:resourcekey="lblTenderPoliciesListResource1">Tender Policies List</asp:Label>
                                        </span>
                                    </h3>

                                    <div class="box-tools pull-right">
                                        <asp:LinkButton ID="ImgBtnExportPolicies" OnClick="ImgBtnExportPolicies_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divPolicies,30);"><i class="fa fa-plus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divPolicies,-30);"><i class="fa fa-minus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                    </div>

                                </div>

                                <div class="box-body">
                                    <div class="dataTables_wrapper">
                                        <div class="row">
                                            <div class="col-sm-12 table-responsive">
                                                <div id="tdPolicies">
                                                    <div id="divPolicies" class="grid-container3">
                                                        <eska:GridView ID="gvPolicies" runat="server" AutoGenerateColumns="False" CssClass="new-grid"
                                                            DataKeyNames="ID" GridContainer="tdPolicies" RowHoverCssClass="HoverRow" OnSelectedIndexChanging="gvPolicies_SelectedIndexChanging"
                                                            meta:resourcekey="gvPoliciesResource1">
                                                            <SelectedRowStyle CssClass="SelectedRow" />
                                                            <Columns>
                                                                 <asp:BoundField>
                                                                    <HeaderStyle Width="2%" />
                                                                    <ItemStyle Width="2%" />  
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Policy No." meta:resourcekey="BoundSEGMENT_CODEResource">
                                                                    <ItemStyle Width="15%"></ItemStyle>
                                                                    <HeaderStyle Width="15%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="INSURED_NAME" HeaderText="Insured" meta:resourcekey="BoundInsuredResource">
                                                                    <ItemStyle Width="24%"></ItemStyle>
                                                                    <HeaderStyle Width="24%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="PRODUCT_NAME" HeaderText="Product" meta:resourcekey="BoundProductResource">
                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="CLASS_NAME" HeaderText="Class" meta:resourcekey="BoundClassResource">
                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="POLICY_TYPE_NAME" HeaderText="Policy type" meta:resourcekey="BoundPOLICY_TYPEResource">
                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EXPIRY_DATE"
                                                                    HeaderText="Expiry Date" meta:resourcekey="BoundEXPIRY_DATEResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="GROSS_PREMIUM_LC" HeaderText="Premium" meta:resourcekey="BoundPremiumResource">
                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="LOSS_RATIO" HeaderText="Loss Ratio" meta:resourcekey="BoundLOSS_RATIOResource">
                                                                    <ItemStyle Width="11%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="11%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                
                                                            </Columns>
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

                    <div class="actions">
                        <asp:Button ID="btnGotoPolicy" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Go To Policy" 
                            Visible="False" OnClick="btnGotoPolicy_Click" CausesValidation="False" meta:resourcekey="btnGotoPolicyResource1" />
                    </div>

                </asp:Panel>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnExportPolicies" />
            </Triggers>
        </asp:UpdatePanel>
    </div>
</asp:Content>
