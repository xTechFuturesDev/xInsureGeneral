<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" AutoEventWireup="true"
    Inherits="Production_GUI_Underwriting_FrmImportSubjects" Title="Untitled Page"
    CodeBehind="FrmImportSubjects.aspx.cs" %>

<%@ MasterType VirtualPath="~/GeneralMasterPage.master" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="Eska" %>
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
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBranch" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>

                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBusinessType" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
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
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInusranceClass" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInusranceClassResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInusranceClass" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyTypeResource1">Policy Type</asp:Label>

                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyType" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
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
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEffectiveDate" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEffectiveDateResource1">Effective Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtEffectiveDate" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExpiryDate" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblExpiryDateResource1">Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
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
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicySumInsured" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicySumInsuredResource1">Policy Sum Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicySumInsured" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblUWYear" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblUWYearResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtUWYear" runat="server" CssClass="form-control form-des" MaxLength="80"
                                                    ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row" runat="server" id="tdParentSubjectsLabel">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblParentSubjects" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblParentSubjects">Parent Subjects</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox ID="sggParentSubjects" runat="server" CssClass="form-control ajax-form"
                                                    Source="StoredProcedure">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div>
                                    <asp:UpdatePanel runat="server" ID="upBrowser" RenderMode="Inline" UpdateMode="Conditional">
                                        <ContentTemplate>
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="row form-row">
                                                        <div class="form-group col-md-8">
                                                            <asp:Label ID="lblExcelFilePath" runat="server" CssClass="control-label col-sm-2 col-xs-12" meta:resourcekey="lblExcelFilePathResource1">Interests Excel File</asp:Label>
                                                            <ul class="input-group col-sm-10 col-xs-12" runat="server" id="tdExcelFilePath">
                                                                <li>
                                                                    <asp:FileUpload ID="upExcelFilePath" runat="server" CssClass="form-control form-req" onchange="return CheckExtension(this);"
                                                                        onkeypress="return false;" onkeydown="return false;" EnableViewState="False"
                                                                        ForeColor="Black"></asp:FileUpload>
                                                                    <asp:RequiredFieldValidator ID="rfvExcelFilePath" runat="server" ControlToValidate="upExcelFilePath"
                                                                        ErrorMessage="Excel File Path is required" SetFocusOnError="True" ValidationGroup="ExcelFile" CssClass="error-control">*</asp:RequiredFieldValidator><AJAX:ValidatorCalloutExtender
                                                                            ID="vce_rfvExcelFilePath" runat="server" TargetControlID="rfvExcelFilePath">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-4">
                                                            <asp:Button ID="btnUpload" OnClick="btnUpload_Click" runat="server"
                                                                CssClass="btn btn-primary btn-xs" Text="Upload" ValidationGroup="ExcelFile" meta:resourcekey="btnUploadResource1"></asp:Button>
                                                            <asp:Button ID="btnGetTemplate" OnClick="btnGetTemplate_Click" runat="server"
                                                                CssClass="btn btn-primary btn-xs" Text="Show Template" ValidationGroup="Template" meta:resourcekey="btnGetTemplateResource1"></asp:Button>
                                                        </div>
                                                    </div>
                                                    <div class="row form-row">
                                                        <div class="form-group col-md-12">
                                                            <asp:Label ID="lblResult" runat="server" Visible="False" ForeColor="Red" meta:resourcekey="lblResultResource1"></asp:Label>
                                                            <asp:HyperLink ID="hlkLogFile" Text="view errors" runat="server" Target="_blank"
                                                                Visible="False" ForeColor="Blue"></asp:HyperLink>
                                                        </div>
                                                    </div>
                                                    <div>
                                                        <Eska:DropDownList ID="ddlProffession" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlSubjectType" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlNationality" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlVehicleUsage" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlVechicelType" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlVehicleBody" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlVehicleCategory" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlVehicleModel" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlVehicleColor" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlVehicleDefinitionType" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlRepairCondition" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlCylinder" CssClass="form" AddEmptyItem="false"
                                                            Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlCountry" CssClass="form" AddEmptyItem="false"
                                                            Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlCity" CssClass="form" AddEmptyItem="false"
                                                            Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlArea" CssClass="form" AddEmptyItem="false"
                                                            Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlRiskLocations" CssClass="form" AddEmptyItem="false"
                                                            Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlIsImported" CssClass="form" AddEmptyItem="false"
                                                            Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlDriverGender" CssClass="form" AddEmptyItem="false"
                                                            Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlRiskCategory" CssClass="form" AddEmptyItem="false"
                                                            Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlLiabilityLimitStructure" CssClass="form"
                                                            AddEmptyItem="false" Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlDeductibleStructures" CssClass="form"
                                                            AddEmptyItem="false" Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlRiskOccupation" CssClass="form"
                                                            AddEmptyItem="false" Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlMaritalStatusForGA" CssClass="form"
                                                            AddEmptyItem="false" Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList runat="server" ID="ddlPlateCodes" CssClass="form"
                                                            AddEmptyItem="false" Visible="false">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlVehicleUsageDesc" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                         <Eska:DropDownList ID="ddlDriverNationality" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                         <Eska:DropDownList ID="ddlEducationLevel" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlMartialStatus" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlOccupation" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlResidentialCity" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                         <Eska:DropDownList ID="ddlOfficeCity" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                         <Eska:DropDownList ID="ddlResidentialDistrict" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                         <Eska:DropDownList ID="ddlOfficeDistrict" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlRoadConvictions" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                         <Eska:DropDownList ID="ddlMedicalCondition" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                         <Eska:DropDownList ID="ddlDriverLicensesCountry" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                        <Eska:DropDownList ID="ddlJurisdiction" runat="server" CssClass="form" AddEmptyItem="False"
                                                            Visible="False">
                                                        </Eska:DropDownList>
                                                    </div>
                                                </div>
                                            </div>
                                        </ContentTemplate>
                                        <Triggers>
                                            <asp:PostBackTrigger ControlID="btnGetTemplate" />
                                            <asp:PostBackTrigger ControlID="btnUpload" />
                                        </Triggers>
                                    </asp:UpdatePanel>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!-- /.box -->
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
        <%--Workman Subjects--%>
        <asp:UpdatePanel runat="server" ID="upWorkmanList" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnWorkman" runat="server" Visible="True">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblImportSubject1" runat="server" meta:resourcekey="lblImportSubject1Resource1">Imported Interests List</asp:Label>
                                        </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                        <asp:LinkButton ID="ImgbtnWorkmanDelete" OnClick="ImgbtnDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server" Visible="false"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                        <asp:LinkButton ID="ImgBtnExportWorkman" OnClick="ImgBtnExportWorkman_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divWorkman,30);"><i class="fa fa-plus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divWorkman,-30);"><i class="fa fa-minus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                    </div>
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="dataTables_wrapper">
                                        <div class="row">
                                            <div class="col-sm-12 table-responsive">
                                                <div id="tdWorkman">
                                                    </cc1:gridview>
                                                        <div id="divWorkman" class="grid-container3">
                                                            <!-- Edit DataGrid -->
                                                            <Eska:GridView ID="gvWorkmanSubjects" runat="server" Width="100%" CssClass="new-grid"
                                                                DataKeyNames="Index" OnRowDeleting="gvSubjects_RowDeleting" ShowCheckBox="false"
                                                                RowHoverCssClass="HoverRow" LinkableRows="False" GridContainer="tdWorkman" AutoGenerateColumns="False"
                                                                AllowPaging="true" OnPageIndexChanging="gvWorkmanSubjects_PageIndexChanging"
                                                                meta:resourcekey="gvWorkmanSubjectsResource1">
                                                                <Columns>
                                                                    <asp:BoundField Visible="false">
                                                                        <ItemStyle Width="2%"></ItemStyle>
                                                                        <HeaderStyle Width="2%"></HeaderStyle>
                                                                        <FooterStyle Width="2%"></FooterStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Interest Serial" HeaderText="Interest Serial" meta:resourcekey="BoundSubejctSerialResource"
                                                                        Visible="false">
                                                                        <ItemStyle Width="8%"></ItemStyle>
                                                                        <HeaderStyle Width="8%"></HeaderStyle>
                                                                        <FooterStyle Width="8%"></FooterStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Name" HeaderText="Name" meta:resourcekey="BoundNameResource">
                                                                        <ItemStyle Width="21%"></ItemStyle>
                                                                        <HeaderStyle Width="21%"></HeaderStyle>
                                                                        <FooterStyle Width="21%"></FooterStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Sum Insured" HeaderText="Sum Insured" meta:resourcekey="BoundSumInsuredResource">
                                                                        <ItemStyle Width="7%" HorizontalAlign="Right"></ItemStyle>
                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                        <FooterStyle Width="7%" HorizontalAlign="Right"></FooterStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="Effective Date"
                                                                        meta:resourcekey="BoundEffictiveDateResource" HeaderText="Effective Date">
                                                                        <ItemStyle Width="7%"></ItemStyle>
                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                        <FooterStyle Width="7%"></FooterStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="Expiry Date"
                                                                        HeaderText="Expiry Date" meta:resourcekey="BoundExpiryDateResource">
                                                                        <ItemStyle Width="7%"></ItemStyle>
                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                        <FooterStyle Width="7%"></FooterStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="No of persons" HeaderText="No of Persons" meta:resourcekey="BoundPersonsNoResource">
                                                                        <ItemStyle Width="6%" HorizontalAlign="Right"></ItemStyle>
                                                                        <HeaderStyle Width="6%"></HeaderStyle>
                                                                        <FooterStyle Width="6%" HorizontalAlign="Right"></FooterStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Salary" HeaderText="Salary" meta:resourcekey="BoundSalaryResource">
                                                                        <ItemStyle Width="7%" HorizontalAlign="Right"></ItemStyle>
                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                        <FooterStyle Width="7%" HorizontalAlign="Right"></FooterStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Liability" HeaderText="Liability" meta:resourcekey="BoundLiabilityResource">
                                                                        <ItemStyle Width="7%" HorizontalAlign="Right"></ItemStyle>
                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                        <FooterStyle Width="7%" HorizontalAlign="Right"></FooterStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Profession" HeaderText="Profession" meta:resourcekey="BoundProfessionResource">
                                                                        <ItemStyle Width="7%"></ItemStyle>
                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                        <FooterStyle Width="7%"></FooterStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Liability Limit Structure" HeaderText="Liability Limit Structure"
                                                                        meta:resourcekey="BoundLiabilityLimitStructureResource">
                                                                        <ItemStyle Width="7%"></ItemStyle>
                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                        <FooterStyle Width="7%"></FooterStyle>
                                                                    </asp:BoundField>
                                                                     <asp:BoundField DataField="Risk Occupation" HeaderText="Risk Occupation"
                                                                        meta:resourcekey="BoundRiskOccupationResource">
                                                                        <ItemStyle Width="7%"></ItemStyle>
                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                        <FooterStyle Width="7%"></FooterStyle>
                                                                    </asp:BoundField>
                                                                    <asp:BoundField DataField="Jurisdiction" HeaderText="Jurisdiction"
                                                                        meta:resourcekey="BoundJurisdictionResource">
                                                                        <ItemStyle Width="7%"></ItemStyle>
                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                        <FooterStyle Width="7%"></FooterStyle>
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
                    </div>
                </asp:Panel>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnExportWorkman" />
            </Triggers>
        </asp:UpdatePanel>
        <%--Motor Subjects--%>
        <asp:UpdatePanel runat="server" ID="upCars" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnCars" runat="server" Visible="false">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblImportSubject2" runat="server" meta:resourcekey="lblImportSubject2Resource1">Imported Interests List</asp:Label>
                                        </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                        <asp:LinkButton ID="ImgbtnDelete" OnClick="ImgbtnDelete_Click1" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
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
                                                        <Eska:GridView ID="gvCars" runat="server" Width="100%" CssClass="new-grid" DataKeyNames="Index"
                                                            OnRowDeleting="gvCars_RowDeleting" ShowCheckBox="False" RowHoverTitle="View"
                                                            RowHoverCssClass="HoverRow" LinkableRows="False" GridContainer="tdCars" AutoGenerateColumns="False"
                                                            AllowPaging="true" OnPageIndexChanging="gvCars_PageIndexChanging" meta:resourcekey="gvCarsResource1">
                                                            <Columns>
                                                                <asp:BoundField Visible="false">
                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                    <FooterStyle Width="2%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Interest Serial" HeaderText="Serial" meta:resourcekey="BoundSubjectSerialResource"
                                                                    Visible="false">
                                                                    <ItemStyle Width="15%"></ItemStyle>
                                                                    <HeaderStyle Width="15%"></HeaderStyle>
                                                                    <FooterStyle Width="15%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Subject Type" HeaderText="Interest Type" Visible="False"
                                                                    meta:resourcekey="BoundSubjectTypeResource" />
                                                                <asp:BoundField Visible="False" HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}"
                                                                    DataField="Effective Date" HeaderText="Effective Date" meta:resourcekey="BoundEffictiveDateResource1" />
                                                                <asp:BoundField Visible="False" HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}"
                                                                    DataField="Expiry Date" HeaderText="Expiry Date" meta:resourcekey="BoundExpiryDateResource" />
                                                                <asp:BoundField DataField="Owner" HeaderText="Owner" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundOwnerResource">
                                                                    <ItemStyle Width="14%"></ItemStyle>
                                                                    <HeaderStyle Width="14%"></HeaderStyle>
                                                                    <FooterStyle Width="14%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Sum Insured" HeaderText="Sum Insured" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundSumInsuredResource1">
                                                                    <ItemStyle Width="14%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="14%"></HeaderStyle>
                                                                    <FooterStyle Width="14%" HorizontalAlign="Right"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="VehicleMake" HeaderText="Vehicle Make" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundVehicleMakeResource">
                                                                    <ItemStyle Width="14%"></ItemStyle>
                                                                    <HeaderStyle Width="14%"></HeaderStyle>
                                                                    <FooterStyle Width="14%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField Visible="False" DataField="Vehicle Usage" HeaderText="Vehicle Usage"
                                                                    meta:resourcekey="BoundVehicleUsageResource" ConvertEmptyStringToNull="False" />
                                                                <asp:BoundField DataField="VehicleType" HeaderText="Vehicle Type" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundVehicleTypeResource">
                                                                    <ItemStyle Width="13%"></ItemStyle>
                                                                    <HeaderStyle Width="13%"></HeaderStyle>
                                                                    <FooterStyle Width="13%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField Visible="False" DataField="Vehicle Nationality" HeaderText="Vehicle Nationality"
                                                                    ConvertEmptyStringToNull="False" meta:resourcekey="BoundVehicleNationalityResource" />
                                                                <asp:BoundField DataField="ProductionYear" HeaderText="Production Year" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundProductionYearResource">
                                                                    <ItemStyle Width="14%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="14%"></HeaderStyle>
                                                                    <FooterStyle Width="14%" HorizontalAlign="Right"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="PlateNo" HeaderText="Plate No" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundPlateNoResource">
                                                                    <ItemStyle Width="14%"></ItemStyle>
                                                                    <HeaderStyle Width="14%"></HeaderStyle>
                                                                    <FooterStyle Width="14%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField Visible="False" DataField="Engine No" HeaderText="Engine No" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundEngineNoResource" />
                                                                <asp:BoundField Visible="False" DataField="ChassisNo" HeaderText="Chassis No" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundChassisNoResource" />
                                                                <asp:BoundField Visible="False" DataField="No Coverd Passeanger" HeaderText="Coverd Passeanger"
                                                                    ConvertEmptyStringToNull="False" meta:resourcekey="BoundNoCoverdPasseangerResource" />
                                                                <asp:BoundField DataField="Vehicle Category" HeaderText="Vehicle Category" Visible="False"
                                                                    ConvertEmptyStringToNull="False" meta:resourcekey="BoundVehicleCategoryResource" />
                                                                <asp:BoundField DataField="Vehicle Body" HeaderText="Vehicle Body" Visible="False"
                                                                    ConvertEmptyStringToNull="False" meta:resourcekey="BoundVehicleBodyResource" />
                                                                <asp:BoundField DataField="Vehicle Color" HeaderText="Vehicle Color" Visible="False"
                                                                    ConvertEmptyStringToNull="False" meta:resourcekey="BoundVehicleColorResource" />
                                                                <asp:BoundField DataField="License No." HeaderText="License No" Visible="False" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundLicenseNoResource" />
                                                                <asp:BoundField DataField="Interest Name" HeaderText="Interest Name" Visible="False" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundInterestNameResource" />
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
        <%--Fire Subjects--%>
        <asp:UpdatePanel runat="server" ID="upFireSubject" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnlFieSubject" runat="server" Visible="false">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblImportInterestFire" runat="server" meta:resourcekey="lblImportSubject1Resource1">Imported Interests List</asp:Label>
                                        </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                        <asp:LinkButton ID="imgFireDelete" OnClick="imgFireDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server" Visible="false"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                        <asp:LinkButton ID="ImgBtnExportFire" OnClick="ImgBtnExportFire_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divFireInterest,30);"><i class="fa fa-plus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divFireInterest,-30);"><i class="fa fa-minus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                    </div>
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="dataTables_wrapper">
                                        <div class="row">
                                            <div class="col-sm-12 table-responsive">
                                                <div id="tdFireSubjects">
                                                    <div id="divFireInterest" class="grid-container3">
                                                        <!-- Edit DataGrid -->
                                                        <Eska:GridView ID="gvFireSubjects" runat="server" Width="100%" CssClass="new-grid"
                                                            DataKeyNames="Index" OnRowDeleting="gvFireSubjects_RowDeleting" ShowCheckBox="false"
                                                            RowHoverCssClass="HoverRow" LinkableRows="False" GridContainer="tdFireSubjects"
                                                            AutoGenerateColumns="False" AllowPaging="true" OnPageIndexChanging="gvFireSubjects_PageIndexChanging"
                                                            meta:resourcekey="gvFireSubjectsResource1">
                                                            <Columns>
                                                                <asp:BoundField Visible="false">
                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                    <FooterStyle Width="2%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Interest Serial" HeaderText="Serial" meta:resourcekey="BoundSubejctSerialResource"
                                                                    Visible="false">
                                                                    <ItemStyle Width="7%"></ItemStyle>
                                                                    <HeaderStyle Width="7%"></HeaderStyle>
                                                                    <FooterStyle Width="7%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Interest Type" HeaderText="Interest Type" meta:resourcekey="BoundSubejctTypeResource">
                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                    <FooterStyle Width="10%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Interest Name" HeaderText="Name" meta:resourcekey="BoundSubjectNameResource">
                                                                    <ItemStyle Width="23%"></ItemStyle>
                                                                    <HeaderStyle Width="23%"></HeaderStyle>
                                                                    <FooterStyle Width="23%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Sum Insured" HeaderText="Sum Insured" meta:resourcekey="BoundSumInsuredResource">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Unit Sum Insured" HeaderText="Unit Sum Insured" meta:resourcekey="BoundUnitSIResource">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="Effective Date"
                                                                    meta:resourcekey="BoundEffictiveDateResource" HeaderText="Effective Date">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="Expiry Date"
                                                                    HeaderText="Expiry Date" meta:resourcekey="BoundExpiryDateResource">
                                                                    <ItemStyle Width="7%"></ItemStyle>
                                                                    <HeaderStyle Width="7%"></HeaderStyle>
                                                                    <FooterStyle Width="7%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Country" HeaderText="Country" meta:resourcekey="BoundCountryResource">
                                                                    <ItemStyle Width="9%"></ItemStyle>
                                                                    <HeaderStyle Width="9%"></HeaderStyle>
                                                                    <FooterStyle Width="9%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="City" HeaderText="City" meta:resourcekey="BoundCityResource">
                                                                    <ItemStyle Width="9%"></ItemStyle>
                                                                    <HeaderStyle Width="9%"></HeaderStyle>
                                                                    <FooterStyle Width="9%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Area" HeaderText="Area" meta:resourcekey="BoundAreaResource">
                                                                    <ItemStyle Width="9%"></ItemStyle>
                                                                    <HeaderStyle Width="9%"></HeaderStyle>
                                                                    <FooterStyle Width="9%"></FooterStyle>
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
                </asp:Panel>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnExportFire" />
            </Triggers>
        </asp:UpdatePanel>
        <%--Engineering Subjects--%>
        <asp:UpdatePanel runat="server" ID="upEngineeringSubjects" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnEngineering" runat="server" Visible="false">

                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblImportInterestEng" runat="server" meta:resourcekey="lblImportSubject1Resource1">Imported Interests List</asp:Label>
                                        </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                        <asp:LinkButton ID="imgEngineeringDelete" OnClick="imgEngineeringDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server" Visible="false"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                        <asp:LinkButton ID="ImgBtnExportEngineering" OnClick="ImgBtnExportEngineering_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divEngineeringInterest,30);"><i class="fa fa-plus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divEngineeringInterest,-30);"><i class="fa fa-minus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                    </div>
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="dataTables_wrapper">
                                        <div class="row">
                                            <div class="col-sm-12 table-responsive">
                                                <div id="tdEngineeringSubjects">
                                                    <div id="divEngineeringInterest" class="grid-container3">
                                                        <!-- Edit DataGrid -->
                                                        <Eska:GridView ID="gvEngineeringSubjects" runat="server" Width="100%" CssClass="new-grid"
                                                            DataKeyNames="Index" OnRowDeleting="gvEngineeringSubjects_RowDeleting" ShowCheckBox="false"
                                                            RowHoverCssClass="HoverRow" LinkableRows="False" GridContainer="tdEngineeringSubjects"
                                                            AutoGenerateColumns="False" AllowPaging="true" OnPageIndexChanging="gvEngineeringSubjects_PageIndexChanging"
                                                            meta:resourcekey="gvEngineeringSubjectsResource1">
                                                            <Columns>
                                                                <asp:BoundField Visible="false">
                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                    <FooterStyle Width="2%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Interest Serial" HeaderText="Serial" meta:resourcekey="BoundSubejctSerialResource"
                                                                    Visible="false">
                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                    <FooterStyle Width="12%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Interest Type" HeaderText="Interest Type" meta:resourcekey="BoundSubejctTypeResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Interest Name" HeaderText="Name" meta:resourcekey="BoundSubjectNameResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Sum Insured" HeaderText="Sum Insured" meta:resourcekey="BoundSumInsuredResource">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Unit Sum Insured" HeaderText="Unit Sum Insured" meta:resourcekey="BoundUnitSIResource">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="Effective Date"
                                                                    meta:resourcekey="BoundEffictiveDateResource" HeaderText="Effective Date">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="Expiry Date"
                                                                    HeaderText="Expiry Date" meta:resourcekey="BoundExpiryDateResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="No of Equipment" HeaderText="No of Equipment" meta:resourcekey="BoundNoofEquipmentResource">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Interest Description" HeaderText="Interest Description"
                                                                    meta:resourcekey="BoundInterestDescriptionResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Contract Title" HeaderText="Contract Title" meta:resourcekey="BoundContractTitleResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Limit of Indemnity" HeaderText="Limit of Indemnity" meta:resourcekey="BoundLimitofIndemnityResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Equipment Capacity" HeaderText="Equipment Capacity" meta:resourcekey="BoundEquipmentCapacityResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Production Year" HeaderText="Production Year" meta:resourcekey="BoundProductionYearResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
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
                </asp:Panel>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnExportFire" />
            </Triggers>
        </asp:UpdatePanel>
        <%--Credit Subjects--%>
        <asp:UpdatePanel runat="server" ID="upCreditSubjects" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnCredit" runat="server" Visible="false">

                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblImportCreditSubject" runat="server" meta:resourcekey="lblImportSubject1Resource1">Imported Interests List</asp:Label>
                                        </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                        <asp:LinkButton ID="imgCreditDelete" OnClick="ImgCreditDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server" Visible="false"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                        <asp:LinkButton ID="imgCreditExport" OnClick="ImgCreditExport_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divEngineeringInterest,30);"><i class="fa fa-plus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divEngineeringInterest,-30);"><i class="fa fa-minus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                    </div>
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="dataTables_wrapper">
                                        <div class="row">
                                            <div class="col-sm-12 table-responsive">
                                                <div id="tdCreditSubjects">
                                                    <div id="divCreditInterest" class="grid-container3">
                                                        <!-- Edit DataGrid -->
                                                        <Eska:GridView ID="gvCreditSubjects" runat="server" Width="100%" CssClass="new-grid"
                                                            DataKeyNames="Index" OnRowDeleting="gvCreditSubjects_RowDeleting" ShowCheckBox="false"
                                                            RowHoverCssClass="HoverRow" LinkableRows="False" GridContainer="tdCreditSubjects"
                                                            AutoGenerateColumns="False" AllowPaging="true" OnPageIndexChanging="gvCreditSubjects_PageIndexChanging"
                                                            meta:resourcekey="gvCreditSubjectssResource1">
                                                            <Columns>
                                                                <asp:BoundField Visible="false">
                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                    <FooterStyle Width="2%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Interest Serial-Interest Name" HeaderText="Serial" meta:resourcekey="BoundSubejctSerialResource"
                                                                    Visible="false">
                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                    <FooterStyle Width="12%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Interest Serial-Interest Name" HeaderText="Interest Name" meta:resourcekey="BoundInterestNameResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Interest Type" HeaderText="Interest Type" meta:resourcekey="BoundInterestTypeResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="Effective Date"
                                                                    meta:resourcekey="BoundEffictiveDateResource" HeaderText="Effective Date">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="Expiry Date"
                                                                    HeaderText="Expiry Date" meta:resourcekey="BoundExpiryDateResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                              
                                                                <asp:BoundField DataField="Notes" HeaderText="Notes" meta:resourcekey="BoundNotesResource">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Notes2" HeaderText="Notes2" meta:resourcekey="BoundNotes2Resource">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Interest Description" HeaderText="Interest Description"
                                                                    meta:resourcekey="BoundInterestDescriptionResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                               <%-- <asp:BoundField DataField="Deductible" HeaderText="Deductible %" meta:resourcekey="BoundDeductibleResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>--%>
                                                                  <asp:BoundField DataField="Annual T/O SI" HeaderText="Annual T/O SI" meta:resourcekey="BoundSumInsuredResource">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Actual Sales" HeaderText="Actual Sales" meta:resourcekey="BoundActualSalesResource">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Actual OS Balance Facility" HeaderText="Actual OS Balance Facility" meta:resourcekey="BoundActualOSBalanceFacilityResource">
                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Min Deductible" HeaderText="Min Deductible" meta:resourcekey="BoundMinDeductibleResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Max Deductible" HeaderText="Max Deductible" meta:resourcekey="BoundMaxDeductibleResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="Deductible Notes" HeaderText="Deductible Notes" meta:resourcekey="BoundDeductibleNotesResource">
                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                    <FooterStyle Width="8%"></FooterStyle>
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
                </asp:Panel>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnExportFire" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="UpdatePanel1" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box-footer">
                            <asp:Button ID="btnGoToInterest" OnClick="btnGoToInterest_Click" runat="server"
                                CssClass="btn btn-primary btn-xs pull-right" Enabled="False" Text="GoTo Interest" meta:resourcekey="btnGoToInterestResource1"></asp:Button>
                            <asp:Button ID="btnSavegg" OnClick="btnSave_Click" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                Enabled="False" Text="Import Interests" meta:resourcekey="btnSaveggResource1"></asp:Button>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
