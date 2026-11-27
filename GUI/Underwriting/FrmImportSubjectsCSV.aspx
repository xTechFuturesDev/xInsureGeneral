<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" AutoEventWireup="true"
    Inherits="Production_GUI_Underwriting_FrmImportSubjectsCSV" Title="Import Interests CSV"
    CodeBehind="FrmImportSubjectsCSV.aspx.cs" Culture="auto" meta:resourcekey="PageResource1"
    UICulture="auto" %>

<%@ MasterType VirtualPath="~/GeneralMasterPage.master" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="Eska" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script language="javascript" type="text/javascript">
        function HandleActionSelection(ddlImportActionsID) {

            if (document.getElementById(ddlImportActionsID).value == 1) {
                document.getElementById('<%=btnImportData.ClientID %>').click();
            }
            else if (document.getElementById(ddlImportActionsID).value == 5) {

                document.getElementById('<%=btnExportInvalidData.ClientID %>').click();
            }
            else if (document.getElementById(ddlImportActionsID).value == 4) {
                document.getElementById('<%=btnGenerateErrorFile.ClientID %>').click();
            }
            else if (document.getElementById(ddlImportActionsID).value == 2) {

                document.getElementById('<%=btnCommitData.ClientID %>').click();
            }
            else if (document.getElementById(ddlImportActionsID).value == 3) {
                document.getElementById('<%=btnCommitData.ClientID %>').click();
            }

    document.getElementById(ddlImportActionsID).selectedIndex = 0;
    document.getElementById(ddlImportActionsID).value = ''

}
function HandleActionCoverSelection(ddlImportCoverActionsID) {

    if (document.getElementById(ddlImportCoverActionsID).value == 1) {
        document.getElementById('<%=btnImportCoverData.ClientID %>').click();
    }

    else if (document.getElementById(ddlImportCoverActionsID).value == 2) {

        document.getElementById('<%=btnCoverCommitData.ClientID %>').click();
    }
    else if (document.getElementById(ddlImportCoverActionsID).value == 3) {

        document.getElementById('<%=btnGenerateCoverErrorFile.ClientID %>').click();
     }
     else if (document.getElementById(ddlImportCoverActionsID).value == 4) {

         document.getElementById('<%=btnExportCoversInvalidData.ClientID %>').click();
    }

    document.getElementById(ddlImportCoverActionsID).selectedIndex = 0;
    document.getElementById(ddlImportCoverActionsID).value = ''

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
                                        <asp:Label ID="lblImportInterests" runat="server" meta:resourcekey="lblImportInterestsResource1">Import Interests</asp:Label>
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
                                                <asp:TextBox ID="txtCompany" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtCompanyResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBranch" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtBranchResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBusinessType" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtBusinessTypeResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblProduct" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblProductResource1">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtProduct" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtProductResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInusranceClass" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInusranceClassResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInusranceClass" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtInusranceClassResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyTypeResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyType" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtPolicyTypeResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyNo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyNoResource1">Policy No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyNo" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtPolicyNoResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEffectiveDate" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEffectiveDateResource1">Effective Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtEffectiveDate" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtEffectiveDateResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExpiryDate" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblExpiryDateResource1">Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtExpiryDateResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInusred" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInusredResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInusred" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtInusredResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicySumInsured" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicySumInsuredResource1">Policy Sum Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicySumInsured" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtPolicySumInsuredResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblUWYear" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblUWYearResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtUWYear" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtUWYearResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <%-- <div class="box-footer">                             
                            </div>--%>
                        </div>
                    </div>
                    <!-- /.box -->
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upBrowser" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box-body">
                            <div class="row form-row">
                                <div class="form-group col-md-6">
                                    <asp:Label ID="lblExcelFilePath" runat="server" CssClass="control-label col-sm-3 col-xs-12" meta:resourcekey="lblExcelFilePathResource1">Interests Excel File</asp:Label>
                                    <ul class="input-group col-sm-9 col-xs-12">
                                        <li>
                                            <asp:FileUpload ID="upExcelFilePath" runat="server" CssClass="form-control form-req" onchange="return CheckExtension(this);"
                                                onkeypress="return false;" onkeydown="return false;" EnableViewState="False"
                                                ForeColor="Black" meta:resourcekey="upExcelFilePathResource1"></asp:FileUpload>

                                            <asp:RequiredFieldValidator ID="rfvExcelFilePath" runat="server" ControlToValidate="upExcelFilePath"
                                                ErrorMessage="Excel File Path is required" SetFocusOnError="True" ValidationGroup="ExcelFile"
                                                meta:resourcekey="rfvExcelFilePathResource1" CssClass="error-control">*</asp:RequiredFieldValidator><AJAX:ValidatorCalloutExtender
                                                    ID="vce_rfvExcelFilePath" runat="server" TargetControlID="rfvExcelFilePath" Enabled="True">
                                                </AJAX:ValidatorCalloutExtender>
                                        </li>
                                    </ul>
                                </div>


                                <div class="form-group col-md-2">
                                    <Eska:DropDownList ID="ddlImportActions" runat="server" CssClass="form-control form"
                                        meta:resourcekey="ddlImportActionsResource1">
                                        <asp:ListItem Selected="True" meta:resourcekey="ListItemResource1"></asp:ListItem>
                                        <asp:ListItem Text="Import Data" Value="1" meta:resourcekey="ListItemResource2"></asp:ListItem>
                                        <asp:ListItem Text="Export Invalid Data" Value="5" meta:resourcekey="ListItemResource3"></asp:ListItem>
                                        <asp:ListItem Text="Generate Error File" Value="4" meta:resourcekey="ListItemResource4"></asp:ListItem>
                                        <asp:ListItem Text="Commit Data" Value="2" meta:resourcekey="ListItemResource5"></asp:ListItem>
                                        <asp:ListItem Text="Commit Valid Data" Value="3" meta:resourcekey="ListItemResource6"></asp:ListItem>
                                    </Eska:DropDownList>
                                </div>
                                <div class="form-group col-md-4">
                                    <asp:Button ID="btnGetTemplate" OnClick="btnGetTemplate_Click" runat="server"
                                        CssClass="btn btn-primary btn-xs" Text="Show Template" ValidationGroup="Template" meta:resourcekey="btnGetTemplateResource1"></asp:Button>
                                </div>
                            </div>
                            <div class="row form-row">
                                <div class="form-group col-md-4">
                                    <asp:Label runat="server" ID="lblImportType" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblImportTypeResource1">Import Type</asp:Label>
                                    <ul class="input-group col-sm-7 col-xs-12">
                                        <li>
                                            <Eska:DropDownList runat="server"
                                                ID="ddlImportType"
                                                CssClass="form-control form"
                                                AddEmptyItem="false">
                                            </Eska:DropDownList>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                            <div class="row form-row">
                                <div class="form-group col-md-12">
                                    <asp:Label ID="lblResult" runat="server" Visible="False" ForeColor="Red" CssClass="control-label col-sm-10 col-xs-10" meta:resourcekey="lblResultResource1"></asp:Label>
                                    <ul class="input-group col-sm-2 col-xs-2">
                                        <li>
                                            <asp:HyperLink ID="hlkLogFile" Text="view errors" runat="server" Target="_blank"
                                                Visible="False" ForeColor="Blue" meta:resourcekey="hlkLogFileResource1"></asp:HyperLink>
                                        </li>
                                    </ul>
                                </div>
                            </div>
                            <div class="row form-row" style="display: none">
                                <div class="form-group col-md-12">
                                    <asp:Button ID="btnExportInvalidData" OnClick="btnExportInvalidData_Click" runat="server"
                                        CssClass="btn btn-primary btn-xs " Text="Show Template" ValidationGroup="Template" meta:resourcekey="btnExportInvalidDataResource1"></asp:Button>
                                    <asp:Button ID="btnGenerateErrorFile" OnClick="btnGenerateErrorFile_Click" runat="server"
                                        CssClass="btn btn-primary btn-xs " ValidationGroup="Template" meta:resourcekey="btnGenerateErrorFileResource1"></asp:Button>
                                    <asp:Button ID="btnImportData" OnClick="btnImportData_Click" runat="server"
                                        CssClass="btn btn-primary btn-xs " ValidationGroup="Template" meta:resourcekey="btnImportDataResource1"></asp:Button>
                                    <asp:Button ID="btnCommitData" OnClick="btnCommitData_Click" runat="server"
                                        CssClass="btn btn-primary btn-xs " ValidationGroup="Template" meta:resourcekey="btnCommitDataResource1"></asp:Button>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- /.box -->
                </div>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="btnGetTemplate" />
                <asp:PostBackTrigger ControlID="btnExportInvalidData" />
                <asp:PostBackTrigger ControlID="btnGenerateErrorFile" />
                <asp:PostBackTrigger ControlID="btnImportData" />
                <asp:PostBackTrigger ControlID="btnCommitData" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upCars" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnCars" runat="server" Visible="False" meta:resourcekey="pnCarsResource1">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblImportSubject2" runat="server" meta:resourcekey="lblImportSubject2Resource1">Imported Interests List</asp:Label></h1>
                                        </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                        <asp:LinkButton ID="ImgBtnExportCars" OnClick="ImgBtnExportCars_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divCars,30);"><i class="fa fa-plus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divCars,-30);"><i class="fa fa-minus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                    </div>
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="dataTables_wrapper">
                                        <div class="row">
                                            <div class="col-sm-12 table-responsive">
                                                <div id="tdCars">
                                                    <div id="divCars" class="grid-container3">
                                                        <!-- Edit DataGrid -->
                                                        <Eska:GridView ID="gvCars" runat="server" Width="100%" CssClass="new-grid" DataKeyNames="STATUS_DESCRIPTION,STATUS,SYNC_STATUS,SYNC_STATUS_DESC,GPD_YKN_LOG_ID"
                                                            RowHoverTitle="View" RowHoverCssClass="HoverRow" LinkableRows="False" GridContainer="tdCars"
                                                            AutoGenerateColumns="False" AllowPaging="True" OnPageIndexChanging="gvCars_PageIndexChanging"
                                                            OnRowDataBound="gvCars_RowDataBound" meta:resourcekey="gvCarsResource1">
                                                            <Columns>
                                                                <asp:BoundField>
                                                                    <HeaderStyle Width="2%" />
                                                                    <ItemStyle Width="2%" />
                                                                </asp:BoundField>
                                                                <asp:BoundField Visible="false">
                                                                    <ItemStyle Width="4%"></ItemStyle>
                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="EFFECTIVE_DATE" HeaderText="Effective Date" DataFormatString="{0:dd-MM-yyyy}"
                                                                    meta:resourcekey="BoundFieldResource1">
                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="EXPIRY_DATE" HeaderText="Expiry Date" DataFormatString="{0:dd-MM-yyyy}"
                                                                    meta:resourcekey="BoundFieldResource2">
                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="SUMINSURED" HeaderText="Sum Insured" meta:resourcekey="BoundFieldResource3">
                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="MT_DEFINED_BY" HeaderText="Vehicle Identification Type"
                                                                    meta:resourcekey="BoundFieldResource4">
                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="MT_CUSTOM_ID" HeaderText="Custom ID" meta:resourcekey="BoundFieldResource5">
                                                                    <ItemStyle Width="13%"></ItemStyle>
                                                                    <HeaderStyle Width="13%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="MT_SEQUENCE_NO" HeaderText="Sequence No" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundFieldResource6">
                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="MT_PROD_YEAR" HeaderText="Production Year" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundFieldResource7">
                                                                    <ItemStyle Width="9%"></ItemStyle>
                                                                    <HeaderStyle Width="9%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:TemplateField HeaderText="Eska Status" meta:resourcekey="TemplateFieldResource1">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Center" />
                                                                    <HeaderStyle Width="8%" />
                                                                    <ItemTemplate>
                                                                        <asp:Image ID="imgEskaStatus" runat="server" meta:resourcekey="imgEskaStatusResource1" />
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:TemplateField HeaderText="Yakeen Status" meta:resourcekey="TemplateFieldResource2">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Center" />
                                                                    <HeaderStyle Width="8%" />
                                                                    <ItemTemplate>
                                                                        <asp:Image ID="imgYakeenStatus" runat="server" meta:resourcekey="imgYakeenStatusResource1" />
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
                </asp:Panel>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnExportCars" />
            </Triggers>
        </asp:UpdatePanel>

         <%-- Imported Covers --%>

        <%--Upload Covers from excel sheet to be imported--%>

        <asp:UpdatePanel runat="server" ID="UpdatePanelBrowserCover" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box-body">
                            <div class="row form-row">
                                <div class="form-group col-md-6">
                                    <asp:Label ID="lblCoverExcel" runat="server" CssClass="control-label col-sm-3 col-xs-12" meta:resourcekey="lblCoversExcelFilePathResource1">Covers Excel File</asp:Label>
                                    <ul class="input-group col-sm-9 col-xs-12">
                                        <li>
                                            <asp:FileUpload ID="upCoversExcelFilePath" runat="server" CssClass="form-control form-req" onchange="return CheckExtension(this);"
                                                onkeypress="return false;" onkeydown="return false;" EnableViewState="False"
                                                ForeColor="Black" meta:resourcekey="upCoversExcelFilePathResource1"></asp:FileUpload>

                                            <asp:RequiredFieldValidator ID="rfvCoversExcelFilePath" runat="server" ControlToValidate="upCoversExcelFilePath"
                                                ErrorMessage="Excel File Path is required" SetFocusOnError="True" ValidationGroup="CoversExcelFile"
                                                meta:resourcekey="rfvExcelFilePathResource1" CssClass="error-control">*</asp:RequiredFieldValidator>

                                            <AJAX:ValidatorCalloutExtender
                                                ID="vce_rfvCoversExcelFilePath" runat="server" TargetControlID="rfvCoversExcelFilePath" Enabled="True">
                                            </AJAX:ValidatorCalloutExtender>
                                        </li>
                                    </ul>
                                </div>


                                <div class="form-group col-md-2">
                                    <Eska:DropDownList ID="ddlImportCoverActions" runat="server" CssClass="form-control form"
                                        meta:resourcekey="ddlImportActionsResource1">
                                        <asp:ListItem Selected="True" meta:resourcekey="ListItemResource1"></asp:ListItem>
                                        <asp:ListItem Text="Import Data" Value="1" meta:resourcekey="ListItemResource2"></asp:ListItem>
                                        <asp:ListItem Text="Commit Valid Data" Value="2" meta:resourcekey="ListItemResource6"></asp:ListItem>
                                        <asp:ListItem Text="Generate Error File" Value="3" meta:resourcekey="ListItemResource4"></asp:ListItem>
                                        <asp:ListItem Text="Export Invalid Data" Value="4" meta:resourcekey="ListItemResource3"></asp:ListItem>
                                    </Eska:DropDownList>
                                </div>
                                <div class="form-group col-md-4">
                                    <asp:Button ID="btnGetCoversTemplate" OnClick="btnGetCoversTemplate_Click" runat="server"
                                        CssClass="btn btn-primary btn-xs" Text="Show Template" ValidationGroup="CoverTemplate" meta:resourcekey="btnGetTemplateResource1"></asp:Button>
                                </div>
                            </div>

                            <div class="row form-row">

                                <div class="form-group col-md-12">
                                    <asp:Label ID="lblCoverResult" runat="server" Visible="False" ForeColor="Red" CssClass="control-label col-sm-2 col-xs-12" meta:resourcekey="lblResultResource1"></asp:Label>
                                    <ul class="input-group col-sm-10 col-xs-12">
                                        <li>
                                            <asp:HyperLink ID="hlkCoverLogFile" Text="view errors" runat="server" Target="_blank"
                                                Visible="False" ForeColor="Blue" meta:resourcekey="hlkLogFileResource1"></asp:HyperLink>
                                        </li>
                                    </ul>
                                </div>
                            </div>

                            <div class="row form-row" style="display: none">
                                <div class="form-group col-md-12">
                                     <asp:Button ID="btnExportCoversInvalidData" OnClick="btnExportCoversInvalidData_Click" runat="server"
                                        CssClass="btn btn-primary btn-xs "   meta:resourcekey="btnExportInvalidDataResource1"></asp:Button>

                                     <asp:Button ID="btnGenerateCoverErrorFile" OnClick="btnGenerateCoverErrorFile_Click" runat="server"
                                        CssClass="btn btn-primary btn-xs " ValidationGroup="CoverTemplate"  meta:resourcekey="btnGenerateErrorFileResource1"></asp:Button>

                                    <asp:Button ID="btnImportCoverData" OnClick="btnImportCoverData_Click" runat="server"
                                        CssClass="btn btn-primary btn-xs " ValidationGroup="CoverTemplate" meta:resourcekey="btnImportDataResource1"></asp:Button>
                                    <asp:Button ID="btnCoverCommitData" OnClick="btnCoverCommitData_Click" runat="server"
                                        CssClass="btn btn-primary btn-xs " ValidationGroup="CoverTemplate" meta:resourcekey="btnCommitDataResource1"></asp:Button>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- /.box -->
                </div>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="btnGetCoversTemplate" />
                <asp:PostBackTrigger ControlID="btnGenerateCoverErrorFile" />
                <asp:PostBackTrigger ControlID="btnImportCoverData" />
                <asp:PostBackTrigger ControlID="btnCoverCommitData" />
                <asp:PostBackTrigger ControlID="btnExportCoversInvalidData" />
            </Triggers>
        </asp:UpdatePanel>

        <%-- End Upload Covers from excel sheet to be imported--%>

        <%--Covers List --%>

        <asp:UpdatePanel runat="server" ID="upCovers" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnCovers" runat="server" Visible="False" meta:resourcekey="pnCoversResource1">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblImportedCovers" runat="server" meta:resourcekey="lblImportCoversResource1">Imported Covers List</asp:Label></h1>
                                        </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                        <asp:LinkButton ID="ImgBtnExportCovers" OnClick="ImgBtnExportCovers_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divCovers,30);"><i class="fa fa-plus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divCovers,-30);"><i class="fa fa-minus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                    </div>
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="dataTables_wrapper">
                                        <div class="row">
                                            <div class="col-sm-12 table-responsive">
                                                <div id="tdCovers">
                                                    <div id="divCovers" class="grid-container3">
                                                        <!-- Edit DataGrid -->
                                                        <Eska:GridView ID="gvCovers" runat="server" Width="100%" CssClass="new-grid" DataKeyNames="STATUS_DESCRIPTION,STATUS"
                                                            RowHoverTitle="View" RowHoverCssClass="HoverRow" LinkableRows="False" GridContainer="tdCovers"
                                                            AutoGenerateColumns="False" AllowPaging="True" OnPageIndexChanging="gvCovers_PageIndexChanging"
                                                            OnRowDataBound="gvCovers_RowDataBound" meta:resourcekey="gvCoversResource1">
                                                            <Columns>
                                                                <asp:BoundField>
                                                                    <HeaderStyle Width="2%" />
                                                                    <ItemStyle Width="2%" />
                                                                </asp:BoundField>
                                                                <asp:BoundField Visible="false">
                                                                    <ItemStyle Width="4%"></ItemStyle>
                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="GPD_SBJ_SERIAL" HeaderText="Vehicle Serial" meta:resourcekey="BoundFieldVehicleSerial">
                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="COVER_TYPE" HeaderText="Cover Type"
                                                                    meta:resourcekey="BoundFieldCoverType">
                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="MIN_PREMIUM" HeaderText="Min Premium" meta:resourcekey="BoundFieldMinPremium">
                                                                    <ItemStyle Width="13%"></ItemStyle>
                                                                    <HeaderStyle Width="13%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="PREMIUM_RATE" HeaderText="Rate"
                                                                    meta:resourcekey="BoundFieldRate">
                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="MANUAL_PREMIUM" HeaderText="Premium Amount"
                                                                    meta:resourcekey="BoundFieldPremiumAmount">
                                                                    <ItemStyle Width="9%"></ItemStyle>
                                                                    <HeaderStyle Width="9%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="DEDUCTIBLE_AMOUNT" HeaderText="Deductible Amount"
                                                                    meta:resourcekey="BoundFieldDeductibleAmount">
                                                                    <ItemStyle Width="9%"></ItemStyle>
                                                                    <HeaderStyle Width="9%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:TemplateField HeaderText="Eska Status" meta:resourcekey="TemplateFieldResource1">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Center" />
                                                                    <HeaderStyle Width="8%" />
                                                                    <ItemTemplate>
                                                                        <asp:Image ID="imgEskaCoversStatus" runat="server" meta:resourcekey="imgEskaCoversStatusResource1" />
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
                </asp:Panel>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnExportCovers" />
            </Triggers>
        </asp:UpdatePanel>

        <%-- End Covers List --%>
    </div>
</asp:Content>
