<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" AutoEventWireup="true"
    Inherits="Production_GUI_Underwriting_FrmProposalPrinting" Culture="auto" meta:resourcekey="PageResource1"
    UICulture="auto" CodeBehind="FrmProposalPrinting.aspx.cs" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="eska" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <div id="content">
        <asp:UpdatePanel runat="server" ID="upSearch" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblPolicyBusinessSearch" runat="server" meta:resourcekey="lblPolicyBusinessSearchResource1">Policy Business Search</asp:Label>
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
                                        <asp:Label ID="lblCompany" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCompanyResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCompany" runat="server" CssClass="form-control form-des" ReadOnly="True"
                                                    TabIndex="-1" meta:resourcekey="txtCompanyResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlBusinessType" runat="server" CssClass="form-control form"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlBusinessType_SelectedIndexChanged"
                                                    meta:resourcekey="ddlBusinessTypeResource1">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlInsuranceClass" runat="server" CssClass="form-control form"
                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlInsuranceClass_SelectedIndexChanged"
                                                    meta:resourcekey="ddlInsuranceClassResource1">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyTypeResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <eska:DropDownList ID="ddlPolicyType" runat="server" CssClass="form-control form"
                                                    meta:resourcekey="ddlPolicyTypeResource1">
                                                </eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <div class="box-footer">
                                <asp:Button ID="btnSeatch" runat="server" Text="Search" CssClass="btn btn-primary btn-xs pull-right"
                                    OnClick="btnSeatch_Click" meta:resourcekey="btnSeatchResource1" />
                            </div>
                        </div>
                    </div>
                    <!-- /.box -->
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upPolicyBuisness" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                <asp:Label ID="lblPolicyBusinessList" runat="server" meta:resourcekey="lblPolicyBusinessListResource1">Policy Business List</asp:Label>
                                    </span>
                                </h3>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgbtnPolicyPrint" OnClick="ImgbtnPolicyPrint_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                    <asp:LinkButton ID="imgExportProposal" OnClick="imgExportProposal_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>

                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divPolicyBusiness,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divPolicyBusiness,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdPolicyBusiness">
                                                <div id="divPolicyBusiness" class="grid-container3">
                                                    <!-- Edit DataGrid -->
                                                    <eska:GridView ID="gvPolicyBusiness" runat="server" Width="100%" CssClass="new-grid"
                                                        RowHoverTitle="Click to select Policy Business" DataKeyNames="GST_PLT_CODE,GST_CLS_ID,GST_BTP_ID"
                                                        AutoGenerateColumns="False" GridContainer="tdPolicyBusiness" RowHoverCssClass="HoverRow"
                                                        meta:resourcekey="gvPolicyBusinessResource1" AllowPaging="True"  OnPageIndexChanging="gvPolicyBusiness_PageIndexChanging">
                                                        <Columns>
                                                             <asp:BoundField Visible="false">
                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Insurance Class" meta:resourcekey="BoundGST_CLS_NAMEResource">
                                                                <ItemTemplate><%#Eval("GST_CLS_" + this.GetName)%></ItemTemplate>
                                                                <ItemStyle Width="20%"></ItemStyle>
                                                                <HeaderStyle Width="20%"></HeaderStyle>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Policy Type" meta:resourcekey="BoundGST_PLT_NameResource">
                                                                <ItemTemplate><%#Eval("GST_PLT_"+this.GetName) %></ItemTemplate>
                                                                <ItemStyle Width="20%"></ItemStyle>
                                                                <HeaderStyle Width="20%"></HeaderStyle>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Business Type" meta:resourcekey="BoundGST_BTP_NAMEResource">
                                                                <ItemTemplate><%#Eval("GST_BTP_" + this.GetName)%></ItemTemplate>
                                                                <ItemStyle Width="20%"></ItemStyle>
                                                                <HeaderStyle Width="20%"></HeaderStyle>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="PROPOSAL_PEPORT" HeaderText="Proposal Form" meta:resourcekey="BoundPROPOSAL_PEPORTResource">
                                                                <ItemStyle Width="38%"></ItemStyle>
                                                                <HeaderStyle Width="38%"></HeaderStyle>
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
                <asp:PostBackTrigger ControlID="ImgbtnPolicyPrint" />
                <asp:PostBackTrigger ControlID="imgExportProposal" />
            </Triggers>
        </asp:UpdatePanel>
    </div>
</asp:Content>
