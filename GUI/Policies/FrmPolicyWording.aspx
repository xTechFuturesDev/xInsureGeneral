<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/GeneralMasterPage.master"
    Inherits="GUI_Policies_FrmPolicyWording" Culture="auto" meta:resourcekey="PageResource1"
    UICulture="auto" CodeBehind="FrmPolicyWording.aspx.cs" ValidateRequest="false" %>

<%--<%@ Register Assembly="FreeTextBox" Namespace="FreeTextBoxControls" TagPrefix="FTB" %>--%>
<%@ Register TagPrefix="HTMLEditor" Namespace="CKEditor.NET" Assembly="CKEditor.NET" %>
<%@ Register Src="../../../Controls/Currency.ascx" TagName="Currency" TagPrefix="uc1" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="eska" %>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
    <div id="content">
        <asp:UpdatePanel runat="server" ID="upPolicyInfo" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblPolicyInfo" runat="server" meta:resourcekey="lblPolicyInfoResource1">Policy Info</asp:Label></span>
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
                                                <asp:TextBox ID="txtCompany" runat="server" CssClass="form-des form-control" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBranch" runat="server" CssClass="form-des form-control" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBusinesType" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblProduct" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblProductResource1">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtProduct" runat="server" CssClass="form-des form-control" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInsuranceClass" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyTypeR">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyType" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPolicyNoResource1">Policy No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyNo" runat="server" CssClass="form-des form-control" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEffectiveDate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEffectiveDateResource1">Effective Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtEffectiveDate" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExpiryDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblExpiryDateResource1">Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsured" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuredResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInsured" runat="server" CssClass="form-des form-control" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicySumInsured" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicySumInsuredResource1">Sum Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicySumInsured" runat="server" CssClass="form-des form-control"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblUWYear" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblUWYearResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtUWYear" runat="server" CssClass="form-des form-control" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <div class="box-footer">
                                <asp:Button ID="btnViewAll" runat="server" Text="View All" CssClass="btn btn-primary btn-xs pull-right"
                                    meta:resourcekey="btnViewAllResource1" OnClick="btnViewAll_Click"></asp:Button>
                                <asp:Button ID="btnGetClauses" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Get Wordings Automatically"
                                    OnClick="btnGetClauses_Click" meta:resourcekey="btnGetClausesResource1" />
                            </div>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upPolicyClauseList" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblCountriesList" runat="server" meta:resourcekey="lblCountriesListResource1">Clauses</asp:Label></span>
                                </h3>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgbtnClauseDelete" OnClick="ImgbtnClauseDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnClauseAdd" OnClick="ImgbtnClauseAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnClausePrint" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                    <asp:LinkButton ID="imgExportClause" OnClick="imgExportClause_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyClauseList,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyClauseList,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>
                                <!-- /.box-tools -->
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdPolicyClauseList">
                                                <div>
                                                    <div id="gridPolicyClauseList" class="grid-container3">
                                                        <eska:GridView ID="gvPolicyClauseList" runat="server" CssClass="new-grid" DataKeyNames="ID,GST_CLU_ID"
                                                            AllowPaging="True" GridContainer="tdPolicyClauseList" RowHoverCssClass="HoverRow"
                                                            AutoGenerateColumns="False" OnPageIndexChanging="gvPolicyClauseList_PageIndexChanging"
                                                            ShowCheckBox="True" meta:resourcekey="gvPolicyClauseListResource1" OnSelectedIndexChanging="gvPolicyClauseList_SelectedIndexChanging">
                                                            <Columns>
                                                                <asp:BoundField meta:resourcekey="BoundFieldResource1">
                                                                    <HeaderStyle Width="2%" />
                                                                      <ItemStyle Width="2%" />  
                                                                    <FooterStyle Width="2%" HorizontalAlign="Center" />
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="CODE" HeaderText="Code" meta:resourcekey="BoundCODEResource">
                                                                    <ItemStyle Width="8%" />
                                                                    <HeaderStyle Width="8%" />
                                                                    <FooterStyle Width="8%" />
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="NAME" HeaderText="NAME" meta:resourcekey="BoundNAMEResource">
                                                                    <ItemStyle Width="45%" />
                                                                    <HeaderStyle Width="45%" />
                                                                    <FooterStyle Width="45%" />
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="NAME2" HeaderText="NAME2" meta:resourcekey="BoundNAME2Resource">
                                                                    <ItemStyle Width="45%" />
                                                                    <HeaderStyle Width="45%" />
                                                                    <FooterStyle Width="45%" />
                                                                </asp:BoundField>
                                                            </Columns>
                                                            <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                            <PagerSettings FirstPageImageUrl="~/App_Themes/Images/First.gif" LastPageImageUrl="~/App_Themes/Images/last.gif"
                                                                Mode="NextPreviousFirstLast" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                                PreviousPageImageUrl="~/App_Themes/Images/prev.gif" />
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
                </div>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="imgExportClause" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upPolicyClauseEntry" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnlPolicyClauseEntry" runat="server" meta:resourcekey="pnlPolicyClauseEntryResource1">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblClauseEntry" runat="server" meta:resourcekey="lblClauseEntryResource1">Clause Entry</asp:Label></span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblClause_ClauseEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblClause_ClauseEntryResource1">Clause</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:SuggestTextBox ID="sggClause" runat="server" CssClass="ajax-form-req form-control"
                                                        Source="StoredProcedure" AutoPostBack="true" OnTextChange="sggClause_TextChange">
                                                    </eska:SuggestTextBox>
                                                    <AJAX:ValidatorCalloutExtender ID="vceClause" runat="server" TargetControlID="rfvClause"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                    <asp:RequiredFieldValidator ID="rfvClause" CssClass="form-date-time" runat="server" ErrorMessage="Clause is required"
                                                        ControlToValidate="sggClause" ValidationGroup="clausesave" meta:resourcekey="rfvClauseResource1">*</asp:RequiredFieldValidator>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblCode_ClauseEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCode_ClauseEntryResource1">Code</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtClauseCode" runat="server" ReadOnly="True" CssClass="form-des form-control"
                                                        meta:resourcekey="txtClauseCodeResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li></li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer">
                                    <asp:Button ID="btnClauseSave" OnClick="btnClauseSave_Click" runat="server" Text="Save"
                                        CssClass="btn btn-primary btn-xs" ValidationGroup="clausesave" meta:resourcekey="btnClauseSaveResource1"></asp:Button><asp:Button ID="btnClauseUpdate" OnClick="btnClauseUpdate_Click" runat="server"
                                            Text="Update" CssClass="btn btn-primary btn-xs" ValidationGroup="clausesave" meta:resourcekey="btnClauseUpdateResource1"></asp:Button>

                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upPolicyWordingList" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblWording" runat="server" meta:resourcekey="lblWordingResource1">Wordings</asp:Label></span>
                                </h3>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgbtnWordingDelete" OnClick="ImgbtnWordingDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnWordingAdd" OnClick="ImgbtnWordingAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnWordingPrint" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                    <asp:LinkButton ID="imgExportWording" OnClick="imgExportWording_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyWordingList,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyWordingList,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>

                                <asp:HiddenField runat="server" ID="hfClu_ID" Value=""/>
                                <!-- /.box-tools -->
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdPolicyWordingList">
                                                <div id="gridPolicyWordingList" class="grid-container3">
                                                    <eska:GridView ID="gvPolicyWordingList" runat="server" CssClass="new-grid" ShowCheckBox="True"
                                                        OnPageIndexChanging="gvPolicyWordingList_PageIndexChanging" OnSelectedIndexChanging="gvPolicyWordingList_SelectedIndexChanging"
                                                        AutoGenerateColumns="False" RowHoverTitle="click wording to edit" RowHoverCssClass="HoverRow"
                                                        GridContainer="tdPolicyWordingList" AllowPaging="True" DataKeyNames="ID" meta:resourcekey="gvPolicyWordingListResource1">
                                                        <Columns>
                                                            <asp:BoundField>
                                                                <HeaderStyle Width="2%" />
                                                                <ItemStyle Width="2%" />  
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="ORDER_BY" HeaderText="Order" meta:resourcekey="BoundORDER_BYResource">
                                                                <ItemStyle Width="4%"></ItemStyle>
                                                                <HeaderStyle Width="4%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="ClauseName" HeaderText="Clause" meta:resourcekey="BoundClauseNameResource">
                                                                <ItemStyle Width="20%"></ItemStyle>
                                                                <HeaderStyle Width="20%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Wording Text" meta:resourcekey="TemplateFieldResource1">
                                                                <ItemStyle Width="42%"></ItemStyle>
                                                                <HeaderStyle Width="42%"></HeaderStyle>
                                                                <ItemTemplate>
                                                                    <%# GetTrancated(Server.HtmlDecode(Eval(this.GetWordingTextLanguage).ToString()),250)%>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="CoverType" HeaderText="Cover Type" meta:resourcekey="CoverTypeResource">
                                                                <ItemStyle Width="16%"></ItemStyle>
                                                                <HeaderStyle Width="16%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="DISCOUNT_NAME" HeaderText="Discount Type" meta:resourcekey="DISCOUNT_NAMEResource">
                                                                <ItemStyle Width="16%"></ItemStyle>
                                                                <HeaderStyle Width="16%"></HeaderStyle>
                                                            </asp:BoundField>
                                                        </Columns>
                                                        <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                        <PagerSettings FirstPageImageUrl="~/App_Themes/Images/First.gif" LastPageImageUrl="~/App_Themes/Images/last.gif"
                                                            Mode="NextPreviousFirstLast" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                            PreviousPageImageUrl="~/App_Themes/Images/prev.gif" />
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
                <asp:PostBackTrigger ControlID="imgExportWording" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upPolicyWordingEntry" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnlPolicyWordingEntry" runat="server" meta:resourcekey="pnlPolicyWordingEntryResource1">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblWordingEntry" runat="server" meta:resourcekey="lblWordingEntryResource1">Wording  Entry</asp:Label></span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblCode_WordingEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCode_WordingEntryResource1">Code</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtWordingCode" runat="server" ReadOnly="True" CssClass="form-des form-control"
                                                        meta:resourcekey="txtWordingCodeResource1"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblOrder_WordingEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblOrder_WordingEntryResource1">Order</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:IntegerField ID="txtWordingOrder" MaxLength="9" runat="server"
                                                        CssClass="form-req form-control" meta:resourcekey="txtWordingOrderResource1"></eska:IntegerField>
                                                    <AJAX:ValidatorCalloutExtender ID="vceWordingOrder" runat="server" TargetControlID="rfvWordingOrder"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                    <asp:RequiredFieldValidator CssClass="error-control"
                                                        ID="rfvWordingOrder" runat="server" ErrorMessage="Wording Order is required"
                                                        ControlToValidate="txtWordingOrder" ValidationGroup="wordingsave" meta:resourcekey="rfvWordingOrderResource1">*</asp:RequiredFieldValidator>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblInterest_WordingEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInterest_WordingEntryResource1">Interest</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:SuggestTextBox ID="sggWordingSubject" runat="server" AutoPostBack="true" OnTextChange="sggWordingSubject_OnTextChange"
                                                        CssClass="ajax-form form-control" Source="StoredProcedure">
                                                    </eska:SuggestTextBox>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblClause_WordingEntry" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblClause_WordingEntryResource1">Clause</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:DropDownList ID="ddlWordingClause" runat="server" CssClass="form form-control"
                                                        AutoPostBack="True" meta:resourcekey="ddlWordingClauseResource1">
                                                    </eska:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblClausesCover" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblClausesCoverResource1">Cover Type</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:DropDownList ID="ddlClausesCover" runat="server" CssClass="form form-control"
                                                        AutoPostBack="false" AddEmptyItem="true">
                                                    </eska:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblDiscountType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDiscountTypeResource">Discount Type</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:SuggestTextBox ID="sggDiscountType" runat="server" CssClass="ajax-form form-control"
                                                        Source="StoredProcedure">
                                                    </eska:SuggestTextBox>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblCoverageType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCoverageType_EntrywordingResource1">Coverage type</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:DropDownList ID="ddlCoverageTypeEntry" runat="server" CssClass="form form-control"
                                                        AutoPostBack="false" AddEmptyItem="true">
                                                    </eska:DropDownList>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-12">
                                            <asp:Label ID="lblWordingTexts" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblWordingResource">Wording Texts</asp:Label>
                                            <ul class="input-group col-sm-10 col-xs-12">
                                                <li>
                                                    <AJAX:TabContainer runat="server" ID="tcPLText" ActiveTabIndex="0">
                                                        <AJAX:TabPanel ID="tpPolicyText" runat="server" HeaderText="Text 1" TabIndex="0"
                                                            meta:resourcekey="tpPolicyTextResource">
                                                            <ContentTemplate>
                                                                <HTMLEditor:CKEditorControl ID="txtWordingText"  runat="server" BasePath="~/HTMLCKEditor" CssClass="form-control"></HTMLEditor:CKEditorControl>
                                                            </ContentTemplate>
                                                        </AJAX:TabPanel>
                                                        <AJAX:TabPanel ID="tpPolicyText2" runat="server" HeaderText="Text 2" TabIndex="1"
                                                            meta:resourcekey="tpPolicyText2Resource">
                                                            <ContentTemplate>
                                                                 <HTMLEditor:CKEditorControl ID="txtWordingText2"  runat="server" BasePath="~/HTMLCKEditor" CssClass="form-control"></HTMLEditor:CKEditorControl>
                                                            </ContentTemplate>
                                                        </AJAX:TabPanel>
                                                    </AJAX:TabContainer>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <div class="box-footer">
                                    <asp:Button ID="btnWordingSave" OnClick="btnWordingSave_Click" runat="server" Text="Save"
                                        CssClass="btn btn-primary btn-xs pull-right" ValidationGroup="wordingsave" meta:resourcekey="btnWordingSaveResource1"></asp:Button>
                                    <asp:Button ID="btnWordingUpdate" OnClick="btnWordingUpdate_Click" runat="server"
                                        Text="Update" CssClass="btn btn-primary btn-xs pull-right" ValidationGroup="wordingsave" meta:resourcekey="btnWordingUpdateResource1"></asp:Button>
                                </div>
                            </div>
                        </div>
                    </div>

                </asp:Panel>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upCoversText" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row ">
                    <div class="col-md-4">
                        <asp:Label ID="lblCoverType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCoverTypeResource1">Cover Type</asp:Label>
                        <ul class="input-group col-sm-7 col-xs-12">
                            <li>
                                <eska:DropDownList ID="ddlCoverType" runat="server" AutoPostBack="True"
                                    CssClass="form form-control" meta:resourcekey="ddlCoverTypeResource1" OnSelectedIndexChanged="ddlCoverType_SelectedIndexChanged">
                                </eska:DropDownList>
                            </li>
                        </ul>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblCoverText" runat="server" meta:resourcekey="lblCoverTextResource1">Cover Text</asp:Label></span>
                                </h3>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgbtnCoverText" OnClick="ImgbtnCoverText_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="btnAddCover" OnClick="btnAddCover_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                   <asp:LinkButton ID="imgExportCoverText" OnClick="imgExportCoverText_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridCoverText,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridCoverText,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>
                                <!-- /.box-tools -->
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdCoverText">
                                                <div id="gridCoverText" class="grid-container3">
                                                    <eska:GridView ID="gvCoverText" runat="server" CssClass="new-grid" DataKeyNames="ID"
                                                        GridContainer="tdCoverText" RowHoverCssClass="HoverRow" ShowCheckBox="True" RowHoverTitle="click Interest to edit"
                                                        AutoGenerateColumns="False" OnPageIndexChanging="gvCoverText_PageIndexChanging"
                                                        meta:resourcekey="gvCoverTextResource1" OnSelectedIndexChanging="gvCoverText_SelectedIndexChanging">
                                                        <Columns>
                                                           <asp:BoundField>
                                                                    <HeaderStyle Width="2%" />
                                                                    <ItemStyle Width="2%" />  
                                                                </asp:BoundField>
                                                               
                                                            <asp:BoundField DataField="ORDER_BY" HeaderText="Order" meta:resourcekey="BoundFieldResource6">
                                                                <ItemStyle Width="4%"></ItemStyle>
                                                                <HeaderStyle Width="4%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CoverType" HeaderText="Cover Type" meta:resourcekey="BoundCoverTypeResource">
                                                                <ItemStyle Width="20%"></ItemStyle>
                                                                <HeaderStyle Width="20%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Wording Text" meta:resourcekey="TemplateFieldResource12">
                                                                <ItemStyle Width="71%"></ItemStyle>
                                                                <HeaderStyle Width="71%"></HeaderStyle>
                                                                <ItemTemplate>
                                                                    <%# GetTrancated(Server.HtmlDecode(Eval(this.GetWordingTextLanguage).ToString()),250)%>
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
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="imgExportCoverText" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upPolicyCoverEntry" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnlPolicyCoverEntry" runat="server" Visible="false">
                    
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblCoversEntry" runat="server" meta:resourcekey="lblCoversEntryResource1">Wording  Entry</asp:Label></span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label class="control-label col-sm-5 col-xs-12" ID="lblCoverentryCode" runat="server" meta:resourcekey="lblCoverentryCodeResource1">Code</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:TextBox ID="txtCoverentryCode" runat="server" ReadOnly="True"
                                                        CssClass="form-des form-control"></asp:TextBox>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblCoverOrder" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCoverOrderResource1">Order</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:IntegerField ID="txtCoverOrder" MaxLength="9" runat="server"
                                                        CssClass="form-req form-control"></eska:IntegerField>
                                                    <AJAX:ValidatorCalloutExtender ID="vceCoverOrder" runat="server" TargetControlID="rfvCoverOrder"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                    <asp:RequiredFieldValidator CssClass="error-control" ID="rfvCoverOrder" runat="server" ErrorMessage="Wording Order is required"
                                                        ControlToValidate="txtCoverOrder" ValidationGroup="Coversave" meta:resourcekey="rfvCoverOrderResource1">*</asp:RequiredFieldValidator>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblCoverInterest" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCoverInterestResource1">Interest</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:SuggestTextBox runat="server" AutoPostBack="true" ID="sggCoverSubject" OnTextChange="sggCoverSubject_OnTextChange"
                                                        CssClass="ajax-form form-control" Source="StoredProcedure">
                                                    </eska:SuggestTextBox>

                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblCoverEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCoverEntryResource1">Cover Type</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:DropDownList ID="ddlCover" runat="server" CssClass="form-req form-control" AutoPostBack="True"
                                                        AddEmptyItem="true">
                                                    </eska:DropDownList>
                                                    <AJAX:ValidatorCalloutExtender ID="vceddlCover" runat="server" TargetControlID="rfvddlCover"
                                                        Enabled="True">
                                                    </AJAX:ValidatorCalloutExtender>
                                                    <asp:RequiredFieldValidator CssClass="error-control" ID="rfvddlCover" runat="server" ErrorMessage="Cover type is required"
                                                        ControlToValidate="ddlCover" ValidationGroup="Coversave" meta:resourcekey="rfvddlCoverResource1">*</asp:RequiredFieldValidator>
                                                </li>
                                            </ul>
                                        </div>
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblCoversCoverageType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCoverageType_EntrywordingResource1">Coverage type</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:DropDownList ID="ddlCoversCoverageType" runat="server" CssClass="form form-control"
                                                        AutoPostBack="false" AddEmptyItem="true">
                                                    </eska:DropDownList>
                                                </li>
                                            </ul>
                                        </div>

                                    </div>
                                    <div class="row form-row">
                                        <div class="form-group col-md-12">
                                            <asp:Label ID="lblCoverTextEntry" class="control-label col-sm-2 col-xs-12" runat="server" meta:resourcekey="lblCoverTextEntryResource1">Wording Texts</asp:Label>
                                            <ul class="input-group col-sm-10 col-xs-12">
                                                <li>
                                                    <AJAX:TabContainer runat="server" ID="tcCoverText" ActiveTabIndex="0">
                                                        <AJAX:TabPanel ID="WordingCoText1" runat="server" HeaderText="Text 1" TabIndex="0"
                                                            meta:resourcekey="tpCoverTextResource">
                                                            <ContentTemplate>
                                                                <HTMLEditor:CKEditorControl ID="txtCoverText"  runat="server" BasePath="~/HTMLCKEditor" CssClass="form-control"></HTMLEditor:CKEditorControl>
                                                            </ContentTemplate>
                                                        </AJAX:TabPanel>
                                                        <AJAX:TabPanel ID="WordingCoText2" runat="server" HeaderText="Text 2" TabIndex="0"
                                                            meta:resourcekey="tpCoverText2Resource">
                                                            <ContentTemplate>
                                                                <HTMLEditor:CKEditorControl ID="txtCoverText2"  runat="server" BasePath="~/HTMLCKEditor" CssClass="form-control"></HTMLEditor:CKEditorControl>
                                                            </ContentTemplate>
                                                        </AJAX:TabPanel>
                                                    </AJAX:TabContainer>
                                                </li>
                                            </ul>
                                        </div>
                                    </div>
                                </div>
                                <div class="box-footer">
                                    <asp:Button ID="btnCoverSave" runat="server" Text="Save"  CssClass="btn btn-primary btn-xs pull-right"
                                        ValidationGroup="Coversave" meta:resourcekey="btnCoverSaveResource1" OnClick="btnCoverSave_Click"></asp:Button>
                                    <asp:Button ID="btnCoverUpdate" runat="server" Text="Update" CssClass="btn btn-primary btn-xs pull-right"
                                        ValidationGroup="Coversave" meta:resourcekey="btnCoverUpdateResource1" OnClick="btnCoverUpdate_Click"></asp:Button>
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
