<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" AutoEventWireup="true"
    Inherits="Production_GUI_Underwriting_FrmVehicleDriverQuestionnaire_" Title="Untitled Page"
    Culture="auto" meta:resourcekey="PageResource1" UICulture="auto" CodeBehind="FrmSurveys.aspx.cs" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="eska" %>
<%@ Register Src="../../../Controls/Date.ascx" TagName="Date" TagPrefix="uc1" %>
<%@ Register Src="../../../Controls/Currency.ascx" TagName="Currency" TagPrefix="uc2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script type="text/javascript">
        function BirthDateValidation(source, args) {
            var strBirthDate = document.getElementById('<%=this.dpDriverBirthDate.ClientID%>').value;
            var CurrentDate = new Date();
            CurrentDate = CurrentDate.format("dd-MM-yyyy");
            if ((strBirthDate.length != 0) && (CurrentDate.length != 0)) {
                var fromDate = ConvertToDate(strBirthDate);
                var toDate = ConvertToDate(CurrentDate);
                if (toDate <= fromDate) {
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

        function EffectiveExpiryDate(source, args) {
            var strEffectiveDate = document.getElementById("<%=dpEffectiveDate.ClientID%>").value;
            var strExpiryDDate = document.getElementById("<%=dpExpiryDate.ClientID%>").value;
            ValidateCalendarDate(source, args, strEffectiveDate, strExpiryDDate);
        }

    </script>

    <div id="content">
        <asp:UpdatePanel runat="server" ID="upSearch" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblVehicleDriverQuestionnaireSearch" runat="server">Search</asp:Label></span>
                                </h3>
                                <div class="box-tools pull-right">
                                </div>
                                <!-- /.box-tools -->
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCompany" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCompanyResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtSearchCompany" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtSearchCompanyResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchBranch" runat="server" CssClass="form form-control"
                                                    OnSelectedIndexChanged="ddlSearchBranch_SelectedIndexChanged" AutoPostBack="True"
                                                    AddEmptyItem="False" meta:resourcekey="ddlSearchBranchResource1">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <ul class="input-group col-sm-12 col-xs-12">
                                            <li>
                                                <asp:RadioButton ID="rbSearchQuotation" runat="server" Checked="True" GroupName="QuotaionPolicySearchGroup"
                                                    Text="Quotation" OnCheckedChanged="rbSearchQuotation_CheckedChanged" AutoPostBack="True"
                                                    meta:resourcekey="rbSearchQuotationResource1" />
                                                <asp:RadioButton ID="rbSearchPolicy" runat="server" GroupName="QuotaionPolicySearchGroup"
                                                    Text="Policy" OnCheckedChanged="rbSearchPolicy_CheckedChanged" AutoPostBack="True"
                                                    meta:resourcekey="rbSearchPolicyResource1" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSurveyType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSurveyTypeResource">z Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSurveyType" AddEmptyItem="true" runat="server" CssClass="form form-control"
                                                    AutoPostBack="true" OnSelectedIndexChanged="ddlSurveyType_SelectedIndexChanged">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblProduct" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblProductResource1">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchProduct" runat="server" AutoPostBack="true"
                                                    OnSelectedIndexChanged="ddlSearchProduct_SelectedIndexChanged" CssClass="form form-control"
                                                    meta:resourcekey="ddlSearchProductResource1">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>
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
                                        <asp:Label ID="lblInsuranceClass" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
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
                                        <asp:Label ID="lblPolicyType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyTypeResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSearchPolicyType" runat="server" CssClass="form form-control"
                                                    OnSelectedIndexChanged="ddlSearchPolicyType_SelectedIndexChanged" AutoPostBack="True"
                                                    meta:resourcekey="ddlSearchPolicyTypeResource1">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblFromDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFromDateResource">From Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpSearchFromDate" runat="server" CssClass="form form-control" AcceptTime="false" />
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblToDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblToDateResource">To Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpSearchToDate" runat="server" CssClass="form form-control" AcceptTime="false" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblQuotationNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblQuotationNoResource">Document No.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox ID="SggTxtSearchQuotationNo" runat="server" Source="StoredProcedure"
                                                    CssClass="ajax-form form-control" AutoPostBack="True" OnTextChange="SggTxtSearchQuotationNo_TextChange"
                                                    DataTable="" DataTextField="" DataValueField="" FilterBy="" FilterMode="AnyWhere"
                                                    meta:resourcekey="SggTxtSearchQuotationNoResource1" OnChange="" OrderBy="" SQLQuery="" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEndorsementNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lbllblEndorsementNoResource">Endorsement No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox ID="sggSearchEndorsementNo" runat="server" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" DataTable="" DataTextField="SEGMENT_CODE" DataValueField="ID"
                                                    FilterBy="" FilterMode="AnyWhere" meta:resourcekey="SggTxtSearchEndorsementNo"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSurveyNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSurveyNoResource">Survey No.</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox ID="SggTxtSearchSurveyNo" runat="server" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" DataTable="" DataTextField="" DataValueField=""
                                                    FilterBy="" FilterMode="AnyWhere" meta:resourcekey="SggTxtSearchSurveyNoResource1"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInspector" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInspectorResource">Inspector</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox ID="SggTxtSearchInspector" runat="server" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" DataTable="" DataTextField="" DataValueField=""
                                                    FilterBy="" FilterMode="AnyWhere" meta:resourcekey="SggTxtSearchInspectorResource1"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSurveyStatus" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSurveyStatusResource">Survey Status</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlSurveyStatus" runat="server" CssClass="form form-control"
                                                    OnSelectedIndexChanged="ddlSearchPolicyType_SelectedIndexChanged" AutoPostBack="True">
                                                    <asp:ListItem Text="All" Value="0" Selected="True" meta:resourcekey="liAllResource"></asp:ListItem>
                                                    <asp:ListItem Text="Surveyed" Value="1" meta:resourcekey="liSurveyedResource"></asp:ListItem>
                                                    <asp:ListItem Text="Not Surveyed" Value="2" meta:resourcekey="liNotSurveyedResource"></asp:ListItem>
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4" runat="server" id="tdlblDriverName">
                                        <asp:Label ID="lblDriverName" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblDriverNameResource">Driver Name</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12" runat="server" id="tdtxtSearchDriverName">
                                            <li>
                                                <asp:TextBox runat="server" ID="txtSearchDriverName" MaxLength="80" CssClass="form form-control"
                                                    meta:resourcekey="txtSearchDriverNameResource1" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsured" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuredResource">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:SuggestTextBox ID="SggTxtSearchInsured" runat="server" CssClass="ajax-form form-control"
                                                    Source="StoredProcedure" DataTable="" DataTextField="" DataValueField=""
                                                    FilterBy="" FilterMode="AnyWhere" meta:resourcekey="SggTxtSearchInsuredResource1"
                                                    OnChange="" OrderBy="" SQLQuery="">
                                                </eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <div class="box-footer">
                                <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary btn-xs pull-right" ValidationGroup="SearchForm"
                                    Text="Search" OnClick="btnSearch_Click" meta:resourcekey="btnSearchResource" />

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
                                        <asp:Label ID="lblPoliciesQuotationsQuestionnaireList" runat="server" meta:resourcekey="lblPoliciesQuotationsListResource">Policies/Quotations List</asp:Label>
                                    </span>
                                </h3>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="imgExportPolicies" OnClick="imgExportPolicies_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divQuotationSurveyList,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divQuotationSurveyList,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>

                                </div>
                                <!-- /.box-tools -->
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdQuotationSurveyList">
                                                <div id="divQuotationSurveyList" class="grid-container3">
                                                    <eska:GridView ID="gvQuotationPolicies" runat="server" AutoGenerateColumns="False"
                                                        CssClass="new-grid" DataKeyNames="ID,EXRATE,CRG_CUR_CODE" GridContainer="tdQuotationSurveyList"
                                                        RowHoverCssClass="HoverRow" AllowPaging="True" RowHoverTitle="Click to see surveys"
                                                        OnPageIndexChanging="gvQuotationPolicies_PageIndexChanging" OnSelectedIndexChanging="gvQuotationPolicies_SelectedIndexChanging"
                                                        meta:resourcekey="gvQuotationPoliciesResource1">
                                                        <Columns>
                                                            <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Policy No." meta:resourcekey="BoundSEGMENT_CODEResource">
                                                                <ItemStyle Width="12%"></ItemStyle>
                                                                <HeaderStyle Width="12%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Insured" meta:resourcekey="BoundInsuredResource">
                                                                <ItemTemplate><%#Eval("INSURED_" + this.GetName)%></ItemTemplate>
                                                                <ItemStyle Width="23%"></ItemStyle>
                                                                <HeaderStyle Width="23%"></HeaderStyle>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="CLASS_NAME" HeaderText="Class" meta:resourcekey="BoundClassResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CLASS_NAME2" HeaderText="Class" meta:resourcekey="BoundClass2Resource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="POLICY_TYPE_NAME" HeaderText="Policy type" meta:resourcekey="BoundPolicy_typeResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="POLICY_TYPE_NAME2" HeaderText="Policy type" meta:resourcekey="BoundPolicy_type2Resource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EFFECTIVE_DATE"
                                                                HeaderText="Effective Date" meta:resourcekey="BoundEFFECTIVE_DATEResource">
                                                                <ItemStyle Width="9%"></ItemStyle>
                                                                <HeaderStyle Width="9%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Rate" meta:resourcekey="TFRateResource">
                                                                <ItemStyle HorizontalAlign="Right" Width="4%" />
                                                                <HeaderStyle Width="4%" />
                                                                <ItemTemplate>
                                                                    <%# Convert.ToDecimal(Eval("RATE")).ToString(CurrencyFormat) %>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="AVG PML" meta:resourcekey="TFAVG_PMLResource">
                                                                <ItemStyle HorizontalAlign="Right" Width="7%" />
                                                                <HeaderStyle Width="7%" />
                                                                <ItemTemplate>
                                                                    <%# Convert.ToDecimal(Eval("AVG_PML")).ToString(CurrencyFormat) %>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="AVG EML" meta:resourcekey="TFAVG_EMLResource">
                                                                <ItemStyle HorizontalAlign="Right" Width="7%" />
                                                                <HeaderStyle Width="7%" />
                                                                <ItemTemplate>
                                                                    <%# Convert.ToDecimal(Eval("AVG_EML")).ToString(CurrencyFormat) %>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Loading Factor" meta:resourcekey="LoadingFactorResource">
                                                                <ItemStyle HorizontalAlign="Right" Width="9%" />
                                                                <HeaderStyle Width="9%" />
                                                                <ItemTemplate>
                                                                    <%# Convert.ToDecimal(Eval("LOADING_FACTOR")).ToString(CurrencyFormat) %>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Surveyed" meta:resourcekey="TFSurveyedResource">
                                                                <ItemStyle Width="9%" />
                                                                <HeaderStyle Width="9%" />
                                                                <ItemTemplate>
                                                                    <%# SurveyedString(Convert.ToInt32(Eval("SURVAYED")))%>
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
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="imgExportPolicies" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upSubjectServeys" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel runat="server" ID="pnlSubjectsSurvey" Visible="False" meta:resourcekey="pnlSubjectsSurveyResource1">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblSurveySubjectList" runat="server" meta:resourcekey="lblVehicleDriverListResource">Interests List</asp:Label></span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                        <asp:LinkButton ID="ImgBtnSurveyDelete" OnClick="ImgBtnSurveyDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                        <asp:LinkButton ID="ImgBtnSurveySubjectsExport" OnClick="ImgBtnSurveySubjectsExport_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                        <asp:LinkButton ID="ImgBtnAddSurvey" OnClick="ImgBtnAddSurvey_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divSubjectsSurveyList,30);"><i class="fa fa-plus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divSubjectsSurveyList,-30);"><i class="fa fa-minus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="dataTables_wrapper">
                                        <div class="row">
                                            <div class="col-sm-12 table-responsive">
                                                <div id="tdSubjectSurvey">
                                                    <div id="divSubjectsSurveyList" class="grid-container3">
                                                        <eska:GridView ID="gvSubjectsSurvey" runat="server" AutoGenerateColumns="False" CssClass="new-grid"
                                                            DataKeyNames="ID" GridContainer="tdSubjectSurvey" RowHoverCssClass="HoverRow"
                                                            RowHoverTitle="Click to edit survey" ShowCheckBox="True" OnSelectedIndexChanging="gvSubjectsSurvey_SelectedIndexChanging"
                                                            meta:resourcekey="gvSubjectsSurveyResource1">
                                                            <Columns>
                                                                <asp:BoundField meta:resourcekey="BoundFieldResource9">
                                                                    <ItemStyle Width="3%" HorizontalAlign="Center"></ItemStyle>
                                                                    <HeaderStyle Width="3%" HorizontalAlign="Center"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="SURVEY_NO" HeaderText="Survey No" meta:resourcekey="BoundSurveyNoResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="SURVEY_DATE"
                                                                    HeaderText="Survey Date" meta:resourcekey="BoundSURVEY_DATEResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="POLICY_TYPE_NAME" HeaderText="Policy type" meta:resourcekey="BoundPolicytypeResource">
                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="POLICY_TYPE_NAME2" HeaderText="Policy type" meta:resourcekey="BoundPolicytype2Resource">
                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="SUBJECT_NAME" HeaderText="Interest" meta:resourcekey="BoundInterestResource">
                                                                    <ItemStyle Width="28%"></ItemStyle>
                                                                    <HeaderStyle Width="28%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="INSPECTOR_NAME" HeaderText="Inspector" meta:resourcekey="BoundInspectorResource1">
                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="INSPECTOR_NAME2" HeaderText="Inspector" meta:resourcekey="BoundInspectorResource2">
                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="RESULT_NAME" HeaderText="Result" meta:resourcekey="BoundResultResource">
                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="RESULT_NAME2" HeaderText="Result" meta:resourcekey="BoundResult2Resource">
                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="BASIC_RATE" HeaderText="Basic Rate" meta:resourcekey="BoundBASIC_RATEResource">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="LOADING_FACTOR" HeaderText="Loading Factor" meta:resourcekey="BoundLoadingFactorResource">
                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField>
                                                                    <ItemStyle Width="2%" />
                                                                    <HeaderStyle Width="2%" />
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
                </asp:Panel>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnSurveySubjectsExport" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upSurveyEntry" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnlSurveyEntry" runat="server" Visible="False" meta:resourcekey="pnlSurveyEntryResource1">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblVehicleDriverQuestionnaireEntry" runat="server" meta:resourcekey="lblVehicleDriverQuestionResource">Survey Entry</asp:Label></span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblBranchEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBranch_VehicleDriverQuestionnaireEntryResource">Branch</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtBranch" runat="server" CssClass="form-des form-control" ReadOnly="True" TabIndex="-1"
                                                        meta:resourcekey="txtBranchResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblPolicyEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyEntryResource">Document No</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtPolicyQuotationNo" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                        TabIndex="-1" meta:resourcekey="txtPolicyQuotationNoResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:RadioButton ID="rbQuotation" runat="server" Checked="True" GroupName="QuotaionPolicyGroup"
                                                        Text="Quotation" Enabled="False" meta:resourcekey="rbQuotationResource1" />
                                                    <asp:RadioButton ID="rbPolicy" runat="server" GroupName="QuotaionPolicyGroup" Text="Policy"
                                                        Enabled="False" meta:resourcekey="rbPolicyResource1" />
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblProductEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblProduct_VehicleDriverQuestionnaireEntryResource1">Product</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtProduct" runat="server" CssClass="form-des form-control" TabIndex="-1"
                                                        ReadOnly="True" meta:resourcekey="txtProductResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblInsuranceClassEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtInsuranceClass" runat="server" CssClass="form-des form-control"
                                                        ReadOnly="True" TabIndex="-1" meta:resourcekey="txtInsuranceClassResource1"></asp:TextBox>

                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblPolicyTypeEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyType_VehicleDriverQuestionnaireEntryResource1">Policy Type</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtPolicyType" runat="server" CssClass="form-des form-control"
                                                        ReadOnly="True" TabIndex="-1" meta:resourcekey="txtPolicyTypeResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblSurveyTypeEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSurveyTypeEntryResource">Survey Type</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:DropDownList ID="ddlSurveyTypeEntry" AddEmptyItem="false" runat="server" CssClass="form-req form-control"
                                                        AutoPostBack="true" OnSelectedIndexChanged="ddlSurveyTypeEntry_SelectedIndexChanged">
                                                    </eska:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-8">
                                            <asp:Label ID="lblSubjectEntry" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblSubject_VehicleDriverQuestionnaireEntryResource1">Interest</asp:Label>
                                            <ul class="input-group col-sm-10 col-xs-12">
                                                <li>
                                                    <eska:SuggestTextBox ID="SggTxtSubject" runat="server" CssClass="ajax-form-req form-control" Source="StoredProcedure"
                                                        AutoPostBack="True" OnTextChange="SggTxtSubject_TextChange" DataTable=""
                                                        DataTextField="" DataValueField="" FilterBy="" FilterMode="AnyWhere" OnChange=""
                                                        OrderBy="" SQLQuery="">
                                                    </eska:SuggestTextBox>
                                                    <asp:RequiredFieldValidator CssClass="error-control" ID="rfvSubject" runat="server" ErrorMessage="Interest is required"
                                                        ValidationGroup="SurveyEntry" SetFocusOnError="True" ControlToValidate="SggTxtSubject"
                                                        meta:resourcekey="rfvSubjectResource1">*</asp:RequiredFieldValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vceSubject" runat="server" TargetControlID="rfvSubject"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblQuestionaire_VehicleDriverQuestionnaireEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblQuestionaireResource">Survey</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:SuggestTextBox ID="SggTxtSubjectSurvey" runat="server" CssClass="ajax-form-req form-control"
                                                        Source="StoredProcedure" DataTable="" DataTextField="" DataValueField="" FilterBy=""
                                                        FilterMode="AnyWhere" meta:resourcekey="SggTxtSubjectSurveyResource1" OnChange=""
                                                        OrderBy="" SQLQuery="">
                                                    </eska:SuggestTextBox>
                                                    <asp:RequiredFieldValidator ID="rfvSubjectSurvey" CssClass="error-control" runat="server" ErrorMessage="Questionaire is required"
                                                        ValidationGroup="SurveyEntry" SetFocusOnError="True" ControlToValidate="SggTxtSubjectSurvey"
                                                        meta:resourcekey="rfvSubjectSurveyResource1">*</asp:RequiredFieldValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vceSubjectSurvey" runat="server" TargetControlID="rfvSubjectSurvey"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblSurveyNoEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSurveyNoEntryResource">Survey No.</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtSurveyNo" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                        TabIndex="-1" meta:resourcekey="txtSurveyNoResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblSumInsured_VehicleDriverQuestionnaireEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSumInsured_VehicleDriverQuestionnaireEntryResource1">Sum Insured</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtSumInsured" runat="server" CssClass="form-des form-control"
                                                        ReadOnly="True" TabIndex="-1" meta:resourcekey="txtSumInsuredResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblSurveyDateEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSurveyDateEntryResource">Survey Date</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li class="form-date-time">
                                                    <uc1:Date ID="dpSurveyDate" runat="server" CssClass="form-req form-control" AcceptTime="false"
                                                        TimeIsRequired="true" TimeEmptyErrorMessage="Survey Time is required" TimeValidationGroup="SurveyEntry" />
                                                    <asp:RequiredFieldValidator CssClass="error-control" ID="rfvSurveyDate" runat="server" ErrorMessage="Questionaire Date is required"
                                                        ValidationGroup="SurveyEntry" ControlToValidate="dpSurveyDate" meta:resourcekey="rfvSurveyDateResource1">*</asp:RequiredFieldValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vceSurveyDate" runat="server" TargetControlID="rfvSurveyDate"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblInspector_VehicleDriverQuestionnaireEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInspectorEntryResource">Inspector</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:SuggestTextBox ID="SggTxtInspector" runat="server" CssClass="ajax-form form-control" Source="StoredProcedure"
                                                        DataTable="" DataTextField="" DataValueField="" FilterBy="" FilterMode="AnyWhere"
                                                        meta:resourcekey="SggTxtInspectorResource1" OnChange="" OrderBy="" SQLQuery="">
                                                    </eska:SuggestTextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4" runat="server" id="tdlblUWYearEntry">
                                            <asp:Label ID="lblUWYearEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:Resourcekey="lblUWYearEntryResource">UW Year</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li runat="server" id="tdtxtUWYear">
                                                    <asp:TextBox ID="txtUWYear" runat="server" CssClass="form-des form-control" ReadOnly="True" TabIndex="-1"
                                                        meta:resourcekey="txtUWYearResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblLoadingFactor" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="LoadingFactorResource">Loading Factor</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtLoadingFactor" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                        TabIndex="-1" meta:resourcekey="txtLoadingFactorResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-8">
                                            <asp:Label ID="lblDescription" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblDescriptionResource1">Description</asp:Label>
                                            <ul class="input-group col-sm-10 col-xs-12">
                                                <li>
                                                    <eska:MultiLineTextBox ID="txtSurveyDescription" Rows="1" runat="server" CssClass="form-req form-control" MaxLength="2048"
                                                        meta:resourcekey="txtSurveyDescriptionResource1"></eska:MultiLineTextBox>
                                                    <asp:RequiredFieldValidator CssClass="error-control" ID="rvfSurveyDescription" runat="server" ErrorMessage="Description is required"
                                                        ValidationGroup="SurveyEntry" SetFocusOnError="True" ControlToValidate="txtSurveyDescription"
                                                        meta:resourcekey="rvfSurveyDescription" Enabled="true">*</asp:RequiredFieldValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vceSurveyDescription" runat="server" TargetControlID="rvfSurveyDescription"
                                                        Enabled="true" CalloutPosition="Left">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblSurveyResult" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSurveyResultResource">Survey Result</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:DropDownList ID="ddlSurveyResult" runat="server" CssClass="form-req form-control"
                                                        AddEmptyItem="False" meta:resourcekey="ddlSurveyResultResource1">
                                                    </eska:DropDownList>
                                                    <asp:RequiredFieldValidator CssClass="error-control" ID="rfvSurveyResult" runat="server" ErrorMessage="Questionaire Result is required"
                                                        ValidationGroup="SurveyEntry" SetFocusOnError="True" ControlToValidate="ddlSurveyResult"
                                                        Display="None" meta:resourcekey="rfvSurveyResultResource1">*</asp:RequiredFieldValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vceSurveyResult" runat="server" TargetControlID="rfvSurveyResult"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-8">
                                            <asp:Label ID="lblResultDescription" runat="server" class="control-label col-sm-2 col-xs-12" meta:resourcekey="lblResultDescriptionResource1">Result Description</asp:Label>
                                            <ul class="input-group col-sm-10 col-xs-12">
                                                <li>
                                                    <eska:MultiLineTextBox ID="txtResultDescription" Rows="1" runat="server" CssClass="form-req form-control" MaxLength="1024"
                                                        meta:resourcekey="txtResultDescriptionResource1"></eska:MultiLineTextBox>
                                                    <asp:RequiredFieldValidator CssClass="error-control" ID="rfvResultDescription" runat="server" ErrorMessage="Result Description is required"
                                                        ValidationGroup="SurveyEntry" SetFocusOnError="True" ControlToValidate="txtResultDescription"
                                                        meta:resourcekey="rfvResultDescription" Enabled="true">*</asp:RequiredFieldValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vceResultDescription" runat="server" TargetControlID="rfvResultDescription"
                                                        Enabled="true" CalloutPosition="Left">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row" runat="server" id="trDriverNameEntry">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblDriverBirthDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblDriverBirthDateResource">Driver Birth Date</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li class="form-date-time">
                                                    <uc1:Date ID="dpDriverBirthDate" runat="server" CssClass="form-req form-control" />
                                                    <asp:RequiredFieldValidator CssClass="error-control" ID="rfvDriverBirthDate" runat="server" ErrorMessage="Driver Birth Date is required"
                                                        ValidationGroup="SurveyEntry" ControlToValidate="dpDriverBirthDate" meta:resourcekey="rfvDriverBirthDateResource1">*</asp:RequiredFieldValidator>
                                                    <asp:CustomValidator CssClass="error-control" ID="cvBirthDate" runat="server" ClientValidationFunction="BirthDateValidation"
                                                        ControlToValidate="dpDriverBirthDate" ErrorMessage="Birth date shoud be less than to today's date"
                                                        ValidationGroup="SurveyEntry" meta:resourcekey="cvBirthDateResource1">*</asp:CustomValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vceDriverBirthDate" runat="server" TargetControlID="rfvDriverBirthDate"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                    <AJAX:ValidatorCalloutExtender ID="vceBirthDate2" runat="server" TargetControlID="cvBirthDate"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblDriverName_VehicleDriverQuestionnaireEntry" runat="server" meta:resourcekey="lblDriverNameEntryResource">Driver Name</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox runat="server" ID="txtDriverName" CssClass="form-req form-control" MaxLength="100"
                                                        meta:resourcekey="txtDriverNameResource1" />
                                                    <asp:RequiredFieldValidator CssClass="error-content" ID="rfvDriverName" runat="server" ErrorMessage="Driver Name is required"
                                                        ValidationGroup="SurveyEntry" SetFocusOnError="True" ControlToValidate="txtDriverName"
                                                        meta:resourcekey="rfvDriverNameResource1">*</asp:RequiredFieldValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vceDriverName" runat="server" TargetControlID="rfvDriverName"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>

                                    </div>
                                    <div class="row form-row" runat="server" id="tr1_VehicleOptions">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblVehicleType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblVehicleTypeResource1">Vehicle Type</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtVehicleType" runat="server" CssClass="form-des form-control"
                                                        ReadOnly="True" TabIndex="-1" meta:resourcekey="txtVehicleTypeResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblPlateNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPlateNoResource1">Plate No.</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtPlateNo" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                        TabIndex="-1" meta:resourcekey="txtPlateNoResource1"></asp:TextBox>

                                                </li>
                                            </ul>
                                        </div>

                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblProductionYear" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblProductionYearResource1">Production Year</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtProductionYear" runat="server" CssClass="form-des form-control"
                                                        ReadOnly="True" TabIndex="-1" meta:resourcekey="txtProductionYearResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>

                                    </div>
                                    <div class="row form-row" runat="server" id="tr2_VehicleOptions">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblVehicleModel" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblVehicleModelResource1">Vehicle Model</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtVehicleModel" runat="server" CssClass="form-des form-control"
                                                        ReadOnly="True" TabIndex="-1" meta:resourcekey="txtVehicleModelResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblVehicleBody" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblVehicleBodyResource1">Vehicle Body</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtVehicleBody" runat="server" CssClass="form-des form-control"
                                                        ReadOnly="True" TabIndex="-1" meta:resourcekey="txtVehicleBodyResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblVehicleColor" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblVehicleColorResource1">Vehicle Color</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtVehicleColor" runat="server" CssClass="form-des form-control"
                                                        ReadOnly="True" TabIndex="-1" meta:resourcekey="txtVehicleColorResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row" runat="server" id="tr1_SubjectSurvey">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblPML" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPMLResource1">PML %</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:IntegerField ID="txtPML" runat="server" CssClass="form form-control" FieldType="Percent"
                                                        DecimalMaxLength="5" meta:resourcekey="txtPMLResource1"></eska:IntegerField>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblEML" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEMLResource1">EML %</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:IntegerField ID="txtEML" runat="server" CssClass="form form-control" FieldType="Percent"
                                                        meta:resourcekey="txtEMLResource1"></eska:IntegerField>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:CheckBox ID="cbxTopLocation" runat="server" CssClass="lst-check checkbox-inline" Text="Is Top Location" meta:resourcekey="cbxTopLocationResource1" /></li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row" runat="server" id="tr2_SubjectSurvey">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblSurveyCostLC" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSurveyCostLCResource1">Survey Cost LC</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:IntegerField ID="txtSurveyCostLC" runat="server" CssClass="form-des form-control"
                                                        ReadOnly="true" AcceptDecimalPoint="True" AutoFormat="True" DecimalMaxLength="3"
                                                        IntegerMaxLength="15" FieldType="None" meta:resourcekey="txtSurveyCostLCResource1">0</eska:IntegerField>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblBasicRate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBasicRateResource1">Basic Rate</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtBasicRate" runat="server" CssClass="form-des form-control" ReadOnly="True"
                                                        TabIndex="-1" meta:resourcekey="txtBasicRateResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblExRate_PoliciesEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblExRate_PoliciesEntryResource1">Ex - Rate</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <uc2:Currency ID="cExrate" runat="server" CssClass="form-req form-control" ValidationGroup="SurveyEntry"
                                                        CurrencyErrorMessage="Currency is rquired" ExrateErrorMessage="Exchange Rate is rquired"
                                                        CurrencyRequired="true" ReadOnly="false">
                                                    </uc2:Currency>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-4" runat="server" id="tdlblEffectiveDate">
                                            <asp:Label ID="lblEffectiveDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="EffectiveResource">Effective Date</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12" runat="server" id="tddpEffectiveDate">
                                                <li class="form-date-time">
                                                    <uc1:Date ID="dpEffectiveDate" runat="server" CssClass="form-req form-control" AcceptTime="false"
                                                        TimeCssClass="form" TimeIsRequired="false" EnableTheming="False" />

                                                    <asp:RequiredFieldValidator ID="rfVEffectiveDate" CssClass="error-control" runat="server" ErrorMessage="Effective Date is required"
                                                        ValidationGroup="SurveyEntry" ControlToValidate="dpEffectiveDate" meta:resourcekey="rfvSurveyEffectiveDateResource1"
                                                        Display="Dynamic">*
                                                    </asp:RequiredFieldValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vEffectiveDate" runat="server" TargetControlID="rfVEffectiveDate"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4" runat="server" id="tdlblExpiryDate">
                                            <asp:Label ID="lblExpiryDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="ExpiryResource">Expiry Date</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li class="form-date-time" runat="server" id="tddpExpiryDate">
                                                    <uc1:Date ID="dpExpiryDate" runat="server" CssClass="form-req form-control" AcceptTime="false"
                                                        TimeCssClass="form" TimeIsRequired="false" EnableTheming="False" />
                                                    <asp:RequiredFieldValidator CssClass="error-control" ID="rfVExpiryDate" runat="server" ErrorMessage="Expiry Date is required"
                                                        ValidationGroup="SurveyEntry" ControlToValidate="dpExpiryDate" meta:resourcekey="rfvdpExpiryDateResource1">*</asp:RequiredFieldValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="ValidatorCalloutExtender1" runat="server" TargetControlID="rfVExpiryDate"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                    <asp:CustomValidator ID="cvExpiryDate" CssClass="error-control" runat="server" ErrorMessage="effective date greater than the expiry date"
                                                        Display="Dynamic" ControlToValidate="dpExpiryDate" ValidationGroup="SurveyEntry"
                                                        ClientValidationFunction="EffectiveExpiryDate">*</asp:CustomValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vceExpiryDate" runat="server" TargetControlID="cvExpiryDate"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4" runat="server" id="tdlblSurveyCost">
                                            <asp:Label ID="lblSurveyCost" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="SurveyCost">Survey Cost </asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12" runat="server" id="tdtxtSurveyCost">
                                                <li>
                                                    <eska:IntegerField ID="txtSurveyCost" runat="server" CssClass="form-req form-control"
                                                        AcceptDecimalPoint="True" AutoFormat="True" DecimalMaxLength="3" IntegerMaxLength="15"
                                                        FieldType="None" meta:resourcekey="txtSurveyCostResource1"></eska:IntegerField>

                                                    <asp:RequiredFieldValidator CssClass="error-control" ID="rfVSurveyCost" runat="server" ErrorMessage="Survey Cost is required"
                                                        ValidationGroup="SurveyEntry" SetFocusOnError="True" ControlToValidate="txtSurveyCost"
                                                        meta:resourcekey="rfvSurveyCostResource1">*</asp:RequiredFieldValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vSurveyCost" runat="server" CalloutPosition="Left"
                                                        TargetControlID="rfVSurveyCost" Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row" runat="server" id="divSrvDocandDocExpDate" visible="false">
                                        <div class="form-group col-md-4" runat="server" id="divSurveyDocument">
                                            <asp:Label ID="lblSurveyDocument" class="control-label col-sm-5 col-xs-12" runat="server">Survey Document</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12" runat="server">
                                                <li>
                                                    <eska:DropDownList runat="server" ID="ddlSurveyDocument" CssClass="form-control" Width="100%"
                                                        AutoPostBack="True" CauseValidation="false" AddEmptyItem="true" meta:resourcekey="ddlSurveyDocument">
                                                    </eska:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4" runat="server" id="divDocumentExpiryDate">
                                            <asp:Label ID="lblDocumentExpiryDate" runat="server" class="control-label col-sm-5 col-xs-12">Document Expiry Date</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li class="form-date-time" runat="server">
                                                    <uc1:Date ID="dateDocumentExpiryDate" runat="server" CssClass="form-control" AcceptTime="false" TimeCssClass="form" TimeIsRequired="false" EnableTheming="False" />
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row" runat="server" visible="true">
                                        <div class="form-group col-md-4" runat="server">
                                            <asp:Label ID="lblImpStatus" class="control-label col-sm-5 col-xs-12" runat="server">Implementation Status</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12" runat="server">
                                                <li>
                                                    <eska:DropDownList runat="server" ID="ddlImpStatus" CssClass="form-control" Width="100%"
                                                        AutoPostBack="True" CauseValidation="false" AddEmptyItem="true" meta:resourcekey="ddlSurveyDocument">
                                                    </eska:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4" runat="server">
                                            <asp:Label ID="lblImpDeadline" runat="server" class="control-label col-sm-5 col-xs-12">Implementation Deadline</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li class="form-date-time" runat="server">
                                                    <uc1:Date ID="dateImpDeadline" runat="server" CssClass="form-control" AcceptTime="false" TimeCssClass="form" TimeIsRequired="false" EnableTheming="False" />
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4" runat="server">
                                            <asp:Label ID="lblReinspecDate" runat="server" class="control-label col-sm-5 col-xs-12">Re-inspection Date</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li class="form-date-time" runat="server">
                                                    <uc1:Date ID="dateReinspecDate" runat="server" CssClass="form-control" AcceptTime="false" TimeCssClass="form" TimeIsRequired="false" EnableTheming="False" />
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row" runat="server" visible="true">
                                        <div class="form-group col-md-4" runat="server">
                                            <asp:Label ID="lblRiskRecommCompDate" runat="server" class="control-label col-sm-5 col-xs-12">Risk Recommendation Compliance Date</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li class="form-date-time" runat="server">
                                                    <uc1:Date ID="dateRiskRecomCompDate" runat="server" CssClass="form-control" AcceptTime="false" TimeCssClass="form" TimeIsRequired="false" EnableTheming="False" />
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4" runat="server">
                                            <asp:Label ID="lblFinalSurveyStatus" class="control-label col-sm-5 col-xs-12" runat="server">Final Survey Status</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12" runat="server">
                                                <li>
                                                    <eska:DropDownList runat="server" ID="ddlFinalSurveyStatus" CssClass="form-control" Width="100%"
                                                        AutoPostBack="True" CauseValidation="false" AddEmptyItem="true" meta:resourcekey="ddlSurveyDocument">
                                                    </eska:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:CheckBox ID="cbxRequiresResurvey" runat="server" CssClass="lst-check checkbox-inline" Text=" Is Requires Re-survey" AutoPostBack="true" OnCheckedChanged="cbxRequiresResurvey_CheckedChanged" meta:resourcekey="cbxRequiresResurvey" />
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row" runat="server" visible="false" id="divResurveyDate">
                                        <div class="form-group col-md-4" runat="server">
                                            <asp:Label ID="lblResurveyDate" runat="server" class="control-label col-sm-5 col-xs-12">Re-survey Date</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li class="form-date-time" runat="server">
                                                    <uc1:Date ID="dateResurveyDate" runat="server" CssClass=" form-req form-control" AcceptTime="false" TimeCssClass="form" TimeIsRequired="false" EnableTheming="False" />
                                                    <asp:RequiredFieldValidator CssClass="error-control" ID="rfvResurveyDate" runat="server" ErrorMessage="Re-survey Date is required"
                                                        ValidationGroup="SurveyEntry" SetFocusOnError="True" ControlToValidate="dateResurveyDate"
                                                        meta:resourcekey="rfvResurveyDate" Enabled="false">*</asp:RequiredFieldValidator>
                                                    <AJAX:ValidatorCalloutExtender ID="vceResurveyDate" runat="server" TargetControlID="rfvResurveyDate"
                                                        Enabled="false">
                                                    </AJAX:ValidatorCalloutExtender>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="box-footer">
                                        <asp:Button ID="btnGetSubjectSurvey" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Get Survey Details"
                                            CauseValidation="false" Visible="False" OnClick="btnGetSubjectSurvey_Click" meta:resourcekey="btnGetSubjectSurveyResource" />
                                        <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Save" ValidationGroup="SurveyEntry"
                                            OnClick="btnSave_Click" meta:resourcekey="btnSaveResource1" />
                                        <asp:Button ID="btnUpdate" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Update" Visible="False"
                                            ValidationGroup="SurveyEntry" OnClick="btnUpdate_Click" meta:resourcekey="btnUpdateResource1" />
                                    </div>
                                </div>
                            </div>
                        </div>
                </asp:Panel>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upSurveyDetails" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnlSurveyDetails" Style="display: none" runat="server" meta:resourcekey="pnlSurveyDetailsResource1">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblInterestSurveyDetails" runat="server" meta:resourcekey="lblInterestSurveyDetailsResource1">Survey Details</asp:Label>
                                        </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divSurveyDetails,30);"><i class="fa fa-plus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divSurveyDetails,-30);"><i class="fa fa-minus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="dataTables_wrapper">
                                        <div class="row">
                                            <div class="col-sm-12 table-responsive">
                                                <div id="tdSurveyDetails">
                                                    <div id="divSurveyDetails" class="grid-container3">
                                                        <eska:GridView ID="gvSurveyDetails" runat="server" AutoGenerateColumns="False" CssClass="new-grid"
                                                            DataKeyNames="ID" GridContainer="tdSurveyDetails" RowHoverCssClass="HoverRow"
                                                            RowHoverTitle="Click to edit survey detail" LinkableRows="False" OnSelectedIndexChanging="gvSurveyDetails_SelectedIndexChanging"
                                                            OnRowCancelingEdit="gvSurveyDetails_RowCancelingEdit" OnRowUpdating="gvSurveyDetails_RowUpdating"
                                                            meta:resourcekey="gvSurveyDetailsResource1">
                                                            <Columns>
                                                                <asp:TemplateField HeaderText="Serial" meta:resourcekey="TFieldSerialResource">
                                                                    <ItemTemplate>
                                                                        <%#Eval("SURVEY_ORDER")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="5%"></ItemStyle>
                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Element" meta:resourcekey="TFieldElementResource">
                                                                    <ItemTemplate>
                                                                        <%#Eval("ELEMENT_NAME")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="25%"></ItemStyle>
                                                                    <HeaderStyle Width="25%"></HeaderStyle>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Choice" meta:resourcekey="TFieldChoiceResource">
                                                                    <EditItemTemplate>
                                                                        <eska:DropDownList runat="server" ID="ddlChoice" CssClass="form-req" Width="100%"
                                                                            AddEmptyItem="true" AutoPostBack="True" CauseValidation="false" OnSelectedIndexChanged="ddlChoice_SelectedIndexChanged"
                                                                            meta:resourcekey="ddlChoiceResource1">
                                                                        </eska:DropDownList>
                                                                    </EditItemTemplate>
                                                                    <ItemTemplate>
                                                                        <%#Eval("CHOICE_NAME")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="20%"></ItemStyle>
                                                                    <HeaderStyle Width="20%"></HeaderStyle>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Loading Factor" meta:resourcekey="TFieldLoadingFactorResource">
                                                                    <EditItemTemplate>
                                                                        <eska:IntegerField ID="txtLoadingFactorDetail" CssClass="form-req form-control" runat="server"
                                                                            Text='<%# Convert.ToDecimal(Eval("ADJUST_RATE")) %>' Width="96%" AcceptNegative="True"
                                                                            FieldType="Percent" meta:resourcekey="txtLoadingFactorDetailResource1"></eska:IntegerField>
                                                                        <asp:RequiredFieldValidator ID="rfvLoadingFactorDetail" runat="server" ErrorMessage="Loading Factor is required"
                                                                            ValidationGroup="SurveyDetailEntry" SetFocusOnError="True" ControlToValidate="txtLoadingFactorDetail"
                                                                            Display="None" meta:resourcekey="rfvLoadingFactorDetailResource1"></asp:RequiredFieldValidator>
                                                                    </EditItemTemplate>
                                                                    <ItemTemplate>
                                                                        <%#Eval("ADJUST_RATE")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Note" meta:resourcekey="TFieldNoteResource">
                                                                    <EditItemTemplate>
                                                                        <eska:MultiLineTextBox ID="txtNote" CssClass="form" runat="server" Text='<%# Eval("NOTES") %>'
                                                                            Height="16px" MaxLength="1024" Width="68%" meta:resourcekey="txtNoteResource1"></eska:MultiLineTextBox>
                                                                        <asp:Button runat="server" ID="btnUpdateSurveyDetail" CssClass="btn btn-primary btn-xs" Text="Update"
                                                                            Width="11%" CommandName="Update" ValidationGroup="SurveyDetailEntry" meta:resourcekey="btnUpdateSurveyDetailResource1"></asp:Button>
                                                                        <asp:Button runat="server" ID="btnCancelSurveyDetail" CssClass="btn btn-primary btn-xs" Text="Cancel"
                                                                            Width="11%" CommandName="Cancel" CauseValidation="false" meta:resourcekey="btnCancelSurveyDetailResource1"></asp:Button>
                                                                    </EditItemTemplate>
                                                                    <ItemTemplate>
                                                                        <%#Eval("NOTES")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="40%"></ItemStyle>
                                                                    <HeaderStyle Width="40%"></HeaderStyle>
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
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upCovers" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnlCovers" runat="server" Visible="False">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblCovers" runat="server" meta:resourcekey="lblCoversResource">Covers</asp:Label>
                                        </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divCovers,30);"><i class="fa fa-plus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divCovers,-30);"><i class="fa fa-minus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="dataTables_wrapper">
                                        <div class="row">
                                            <div class="col-sm-12 table-responsive">
                                                <div id="tdCovers">
                                                    <div id="divCovers" class="grid-container3">
                                                        <eska:GridView ID="gvCovers" runat="server" AutoGenerateColumns="False" CssClass="new-grid"
                                                            DataKeyNames="ID" GridContainer="tdCovers" RowHoverCssClass="HoverRow" RowHoverTitle="Click to edit detail cover"
                                                            LinkableRows="false" OnSelectedIndexChanging="gvCovers_SelectedIndexChanging"
                                                            OnRowCancelingEdit="gvCovers_RowCancelingEdit" OnRowUpdating="gvCovers_RowUpdating">
                                                            <Columns>
                                                                <asp:TemplateField HeaderText="Cover Name">
                                                                    <ItemTemplate>
                                                                        <%#Eval("COVER_NAME")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="26%"></ItemStyle>
                                                                    <HeaderStyle Width="26%"></HeaderStyle>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Adjust Rate">
                                                                    <EditItemTemplate>
                                                                        <eska:IntegerField ID="txtCoverAdjustRate" CssClass="form" runat="server" Text='<%# Convert.ToDecimal(Eval("ADJUST_RATE")) %>'
                                                                            Width="96%" FieldType="NegativePercent"></eska:IntegerField>
                                                                    </EditItemTemplate>
                                                                    <ItemTemplate>
                                                                        <%#Eval("ADJUST_RATE")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Adjust Amount" meta:resourcekey="TemplateFieldResource9">
                                                                    <EditItemTemplate>
                                                                        <eska:IntegerField ID="txtCoverAdjustAmount" CssClass="form" runat="server" Text='<%# Convert.ToDecimal(Eval("ADJUST_AMOUNT")) %>'
                                                                            Width="96%" AcceptDecimalPoint="True" AcceptNegative="True" IntegerMaxLength="5"
                                                                            DecimalMaxLength="5" FieldType="NegativeCurrency"></eska:IntegerField>
                                                                    </EditItemTemplate>
                                                                    <ItemTemplate>
                                                                        <%#Eval("ADJUST_AMOUNT")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Excess Per">
                                                                    <ItemTemplate>
                                                                        <%#Eval("EXCESS_PER")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Excess Amount">
                                                                    <ItemTemplate>
                                                                        <%#Eval("EXCESS_AMT")%>
                                                                    </ItemTemplate>
                                                                    <ItemStyle Width="12%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Edit">
                                                                    <EditItemTemplate>
                                                                        <asp:Button runat="server" ID="btnUpdateCovers" CssClass="btn" Text="Update" Width="75px"
                                                                            CommandName="Update" meta:resourcekey="btnUpdateCoversResource"></asp:Button>
                                                                        <asp:Button runat="server" ID="btnCancelCovers" CssClass="btn" Text="Cancel" Width="75px"
                                                                            CommandName="Cancel" CauseValidation="false" meta:resourcekey="btnCancelCoversResource"></asp:Button>
                                                                    </EditItemTemplate>
                                                                    <ItemStyle Width="30%"></ItemStyle>
                                                                    <HeaderStyle Width="30%"></HeaderStyle>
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
        </asp:UpdatePanel>
    </div>
</asp:Content>
