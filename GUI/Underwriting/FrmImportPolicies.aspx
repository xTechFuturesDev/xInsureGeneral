<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" Inherits="Production_GUI_Underwriting_FrmImportPolicies"
    Title="Import Documents" CodeBehind="FrmImportPolicies.aspx.cs" UICulture="auto"
    Culture="auto" meta:resourcekey="PageResource1" %>

<%@ Register Src="../../../Controls/Date.ascx" TagName="Date" TagPrefix="uc1" %>
<%@ MasterType VirtualPath="~/GeneralMasterPage.master" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="Eska" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script type="text/javascript">
        function StartUpload(sender, args) {

            var filename = args.get_fileName();
            if (CheckExtension(filename)) {
                return true;
            }
            else {
                var err = new Error();
                err.name = 'Invalid File. ';
                err.message = "Valid extensions are:\n\n" + validFilesTypes.join(", ");
                throw (err);
               
            }
        }

        function uploadError(sender, args) {
            alert("Invalid File. Valid extensions are:\n\n" + validFilesTypes.join(", "));
            return false;
        }


    </script>

    <div id="content">
        <asp:UpdatePanel runat="server" ID="upPolicyEntry" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblImportInterests" runat="server" meta:resourcekey="lblImportPoliciesResource1">Import Policies</asp:Label>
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
                                        <asp:Label runat="server" ID="lblInsuranceClass" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClassResource1">
                                                        Insurance Class
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox runat="server" ID="sggInsruanceClass" Source="SQLQuery" DataTextField="name,name2"
                                                    DataValueField="id" AutoPostBack="true" OnTextChange="sggInsruanceClass_TextChange"
                                                    CssClass="form-control ajax-form-req" TabIndex="1">
                                                </Eska:SuggestTextBox>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceInsuranceClass" TargetControlID="rfvInsuranceClass">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvInsuranceClass" ValidationGroup="ExcelFile"
                                                    ErrorMessage="Insurance Class is require" ControlToValidate="sggInsruanceClass" CssClass="error-control"
                                                    meta:resourcekey="rfvInsuranceClassResource">*
                                                </asp:RequiredFieldValidator>
                                                <asp:HiddenField ID="hfFolderPath" runat="server" />
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblPolicyType" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyTypeResource1">
                                                        Polcy Type
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox runat="server" ID="sggPolicyType" Source="SQLQuery" DataTextField="name,name2"
                                                    DataValueField="id" CssClass="form-control ajax-form-req" TabIndex="2">
                                                </Eska:SuggestTextBox>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vcePolicyType" TargetControlID="rfvPolicyType">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvPolicyType" ValidationGroup="ExcelFile" CssClass="error-control"
                                                    ErrorMessage="Policy Type is required" ControlToValidate="sggPolicyType" meta:resourcekey="rfvPolicyTypeResource">*
                                                </asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblAgentName" CssClass="control-label col-sm-5 col-xs-12" meta:resourceKey="lblAgentNameResource1">Agent Name</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox runat="server" ID="sggAgentName" CssClass="form-control ajax-form-req"
                                                    SQLQuery="" Source="SQLQuery" DataTextField="name,name2,segment_code" DataValueField="id"
                                                    AutoPostBack="true" OnTextChange="sggAgentName_TextChange" TabIndex="3">
                                                </Eska:SuggestTextBox>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceAgentName" CalloutPosition="Left"
                                                    TargetControlID="rfvAgentName">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvAgentName" ControlToValidate="sggAgentName" CssClass="error-control"
                                                    ErrorMessage="Agent Name is required" ValidationGroup="ExcelFile" meta:resourcekey="rfvAgentNameResource">*
                                                </asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblAgentOffice" CssClass="control-label col-sm-5 col-xs-12" meta:resourceKey="lblAgentOfficeResource1">Agent Office</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox runat="server" DataTextField="name,name2" DataValueField="id"
                                                    ID="sggAgentOffices" CssClass="form-control ajax-form-req" SQLQuery="" Source="SQLQuery"
                                                    TabIndex="4">
                                                </Eska:SuggestTextBox>
                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceAgentOffices" TargetControlID="rfvAgentOffices">
                                                </AJAX:ValidatorCalloutExtender>
                                                <asp:RequiredFieldValidator runat="server" ID="rfvAgentOffices" ControlToValidate="sggAgentOffices" CssClass="error-control"
                                                    ErrorMessage="Agent Office is required" ValidationGroup="ExcelFile" meta:resourcekey="rfvAgentOfficesResource">*
                                                </asp:RequiredFieldValidator>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblFromDate" CssClass="control-label col-sm-5 col-xs-12" meta:resourceKey="lblEffectiveResource1">From Date
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpFromDate" runat="server" CssClass="form-control form" TimeIsRequired="false" AcceptTime="false"></uc1:Date>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblToDate" CssClass="control-label col-sm-5 col-xs-12" meta:resourceKey="lblToDateResource1">To Date
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li class="form-date-time">
                                                <uc1:Date ID="dpToDate" runat="server" CssClass="form-control form" TimeIsRequired="false" AcceptTime="false"></uc1:Date>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblBookNo" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBookNoresource1">
                                                    Book No.
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox runat="server" ID="sggBookNo" Source="SQLQuery" CssClass="form-control ajax-form"
                                                    DataTextField="BOOK_NO_POLICY,BOOK_NO_ENDORSEMENT" DataValueField="ID">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblPolicyNo" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyNoResource1">
                                                    Policy No
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:SuggestTextBox runat="server" ID="sggPolicyNo" Source="SQLQuery" CssClass="form-control ajax-form"
                                                    DataTextField="SEGMENT_CODE" DataValueField="ID">
                                                </Eska:SuggestTextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label runat="server" ID="lblConvertedPoliciesSearch" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblConvertedPoliciesSearchResource1">
                                                                Converting Status
                                        </asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlConvertedSearch" runat="server" CssClass="form-control form"
                                                    AddEmptyItem="False">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <asp:Label ID="lblExcelFilePath" runat="server" CssClass="control-label col-sm-2 col-xs-12" meta:resourcekey="lblExcelFilePathResource1">Policies Excel File</asp:Label>
                                        <ul class="input-group col-sm-10 col-xs-12">
                                            <li>
                                                <AJAX:AsyncFileUpload ID="upExcelFilePath" runat="server" CssClass="form-control form-req"
                                                    EnableViewState="False"  OnClientUploadStarted="StartUpload" OnClientUploadError="uploadError"></AJAX:AsyncFileUpload>
                                                <%--<asp:RequiredFieldValidator ID="rfvExcelFilePath" runat="server" ControlToValidate="upExcelFilePath"
                                                        ErrorMessage="Excel File Path is required" SetFocusOnError="True" ValidationGroup="ExcelFile"
                                                        meta:resourcekey="rfvExcelFilePathResource">*</asp:RequiredFieldValidator><AJAX:ValidatorCalloutExtender
                                                            ID="vce_rfvExcelFilePath" runat="server" CalloutPosition="Left" TargetControlID="rfvExcelFilePath">
                                                        </AJAX:ValidatorCalloutExtender>--%>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-8">
                                        <ul class="input-group col-sm-12 col-xs-12">
                                            <li>
                                                <asp:Label ID="lblResult" runat="server" Visible="False" meta:resourcekey="lblResultResource1"></asp:Label>
                                                <asp:HyperLink ID="hlkLogFile" Text="view errors" runat="server" Target="_blank"
                                                    Visible="False" ForeColor="Blue"></asp:HyperLink>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-12">
                                        <ul class="input-group col-sm-12 col-xs-12">
                                            <li>
                                                <Eska:DropDownList ID="ddlSubjectType" runat="server" CssClass="form-control form" AddEmptyItem="False"
                                                    Visible="False">
                                                </Eska:DropDownList>
                                                <Eska:DropDownList ID="ddlVehicleModel" runat="server" CssClass="form-control form" AddEmptyItem="False"
                                                    Visible="False">
                                                </Eska:DropDownList>
                                                <Eska:DropDownList runat="server" ID="ddlEntTypes" CssClass="form-control form" AddEmptyItem="false"
                                                    Visible="false">
                                                </Eska:DropDownList>
                                                <Eska:DropDownList ID="ddlBranch" runat="server" CssClass="form-control form" AddEmptyItem="false"
                                                    Visible="false">
                                                </Eska:DropDownList>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <div class="box-footer">
                                <asp:Button ID="btnSearch" OnClick="btnSearch_Click" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                    CausesValidation="false" Text="search" meta:resourcekey="btnsearchResource1"></asp:Button>
                                <asp:Button ID="btnGetTemplate" OnClick="btnGetTemplate_Click" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                    Text="Show Template" ValidationGroup="Template" meta:resourcekey="btnGetTemplateResource1"></asp:Button>
                                <asp:Button ID="btnUpload" OnClick="btnUpload_Click" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                    Text="Upload" ValidationGroup="ExcelFile" meta:resourcekey="btnUploadResource1"></asp:Button>
                                <asp:Button ID="btnClearData" OnClick="btnClearData_Click" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                    Text="Clear Data" ValidationGroup="Template" meta:resourcekey="btnClearData"></asp:Button>
                            </div>
                        </div>
                    </div>
                    <!-- /.box -->
                </div>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="btnGetTemplate" />
                <%--<asp:PostBackTrigger ControlID="btnUpload" />--%>
                <asp:PostBackTrigger ControlID="btnClearData" />
            </Triggers>
        </asp:UpdatePanel>
        <%--Policy Import --%>
        <asp:UpdatePanel runat="server" ID="upPolicies" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnCars" runat="server">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblImportSubject2" runat="server" meta:resourcekey="lblImportSubject2Resource1">Imported Policies List</asp:Label></h1>
                                        </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                        <asp:LinkButton ID="ImgbtnDelete" OnClick="ImgbtnDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                        <asp:LinkButton ID="ImgBtnExportPolicy" OnClick="ImgBtnExportPolicy_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                        <asp:LinkButton ID="ImgbtnPolicyPrint" OnClick="ImgbtnPolicyPrint_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divPolicies,30);"><i class="fa fa-plus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divPolicies,-30);"><i class="fa fa-minus-square-o"></i></button>
                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                    </div>
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="dataTables_wrapper">
                                        <div class="row">
                                            <div class="col-sm-12 table-responsive">
                                                <div id="tdPolicie">
                                                    <div id="divPolicies" class="grid-container3">
                                                        <Eska:GridView ID="gvPolicyImport" runat="server" CssClass="new-grid"
                                                            PageSize="250" DataKeyNames="ID,GPD_PLC_ID" OnRowDeleting="gvPolicyImport_RowDeleting"
                                                            RowHoverTitle="View" ShowCheckBox="true" RowHoverCssClass="HoverRow" LinkableRows="False"
                                                            GridContainer="tdPolicie" AutoGenerateColumns="false" AllowPaging="true" OnPageIndexChanging="gvPolicyImport_PageIndexChanging"
                                                            meta:resourcekey="gvCarsResource1">
                                                            <Columns>
                                                                <asp:BoundField>
                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="BOOK_NO_POLICY" HeaderText="Book No" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundSumInsuredResource1">
                                                                    <ItemStyle Width="6%"></ItemStyle>
                                                                    <HeaderStyle Width="6%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="BOOK_NO_ENDORSEMENT" HeaderText="End No" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundEndNoResource1">
                                                                    <ItemStyle Width="4%"></ItemStyle>
                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:TemplateField HeaderText="Policy No" meta:resourcekey="TemplateFieldIsActiveResource">
                                                                    <ItemStyle Width="6%" VerticalAlign="Middle" />
                                                                    <HeaderStyle Width="6%" />
                                                                    <ItemTemplate>
                                                                        <asp:LinkButton runat="server" ID="btnGoPolicy" Text='<%# (Eval("POLICY_SEGMENT_CODE"))%>'
                                                                            OnClick="btnGoPolicy_Click" CommandArgument='<%# (Eval("GPD_PLC_ID"))%>'>
                                                                        </asp:LinkButton>
                                                                    </ItemTemplate>
                                                                </asp:TemplateField>
                                                                <asp:BoundField DataField="AGENT_NAME" HeaderText="Agent Name" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundAGENT_NAMEResource1">
                                                                    <ItemStyle Width="6%"></ItemStyle>
                                                                    <HeaderStyle Width="6%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="OFFICE_NAME" HeaderText="Office Name" meta:resourcekey="BoundOFFICE_NAMEResource1">
                                                                    <ItemStyle Width="4%"></ItemStyle>
                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="ISSUE_DATE" HeaderText="Issue Date" DataFormatString="{0:dd-MM-yyyy}"
                                                                    meta:resourcekey="BoundVehicleMakeResource">
                                                                    <ItemStyle Width="4%"></ItemStyle>
                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="EFFECTIVE_DATE" HeaderText="Effective Date" DataFormatString="{0:dd-MM-yyyy}"
                                                                    meta:resourcekey="BoundEFFECTIVE_DATEResource">
                                                                    <ItemStyle Width="4%"></ItemStyle>
                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="EXPIRY_DATE" HeaderText="Expiry Date" DataFormatString="{0:dd-MM-yyyy}"
                                                                    meta:resourcekey="BoundEXPIRY_DATEResource">
                                                                    <ItemStyle Width="4%"></ItemStyle>
                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="ENDORSEMENT_TYPE" HeaderText="Endorsement Type" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundENDORSEMENT_TYPEResource">
                                                                    <ItemStyle Width="5%"></ItemStyle>
                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="VEHICLE_TYPE_NAME" HeaderText="Vehicle Type" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundVEHICLE_TYPE_NAMEResource">
                                                                    <ItemStyle Width="5%"></ItemStyle>
                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="MT_ENGINE_SIZE" HeaderText="Engine Capacity" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundMT_ENGINE_SIZEResource">
                                                                    <ItemStyle Width="5%"></ItemStyle>
                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="MT_LOAD" HeaderText="Vehicle Weigth" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundMT_LOADResource">
                                                                    <ItemStyle Width="5%"></ItemStyle>
                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="MT_SEATS_NO" HeaderText="No of Seats" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundMT_SEATS_NOResource">
                                                                    <ItemStyle Width="5%"></ItemStyle>
                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="MT_ENGINE_NO" HeaderText="Engine No" ConvertEmptyStringToNull="False"
                                                                    meta:resourcekey="BoundMT_ENGINE_NOResource">
                                                                    <ItemStyle Width="4%"></ItemStyle>
                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="MT_CHASSIS_NO" HeaderText="Chassis No" meta:resourcekey="BoundChassisNoResource">
                                                                    <ItemStyle Width="4%"></ItemStyle>
                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="INSURED_NAME" HeaderText="Insured Name" meta:resourcekey="BoundInsuredNameResource">
                                                                    <ItemStyle Width="5%"></ItemStyle>
                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="BASIC_COVER_PREM" HeaderText="Basic Cover Premium" meta:resourcekey="BoundCoverPremiumResource">
                                                                    <ItemStyle Width="5%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="PROPORTIONAL_STAMP" HeaderText="Proportional stamp" meta:resourcekey="BoundPlateNoResource">
                                                                    <ItemStyle Width="3%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="3%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="DIMENSIONAL_STAMP" HeaderText="Dimensional stamp" meta:resourcekey="BoundDIMENSIONAL_STAMPResource">
                                                                    <ItemStyle Width="3%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="3%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="SUPERVISION_FEES" HeaderText="Supervision  Fees" meta:resourcekey="BoundSupervisionFeesResource">
                                                                    <ItemStyle Width="3%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="3%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="ISSUING_FEES" HeaderText="Issuing Fees" meta:resourcekey="BoundIssuingFeesResource">
                                                                    <ItemStyle Width="4%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                </asp:BoundField>
                                                                <asp:BoundField DataField="TOTAL_PREMIUM" HeaderText="Total Premium" meta:resourcekey="BoundTotalPremiumResource">
                                                                    <ItemStyle Width="4%" HorizontalAlign="Right"></ItemStyle>
                                                                    <HeaderStyle Width="4%"></HeaderStyle>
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
                <asp:PostBackTrigger ControlID="ImgBtnExportPolicy" />
            </Triggers>
        </asp:UpdatePanel>
    </div>
</asp:Content>
