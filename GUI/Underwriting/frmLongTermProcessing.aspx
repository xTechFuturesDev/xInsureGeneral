<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" AutoEventWireup="true" CodeBehind="FrmLongTermProcessing.aspx.cs" Inherits="GeneralInsurance.Production.GUI.Underwriting.FrmLongTermProcessing"
    Culture="auto" meta:resourcekey="PageResource1" UICulture="auto" %>

<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="eska" %>
<%@ Register Src="../../../Controls/Date.ascx" TagName="Date" TagPrefix="uc1" %>
<%@ Register Src="../../../Controls/PostToFinancial.ascx" TagName="PostToFinancial" TagPrefix="uc2" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <script type="text/javascript">
        function DocumentDate(source, args) {
            var strFromDate = document.getElementById("<%=dpLongTermSubTransactionDateFrom.ClientID%>").value;
            var strToDate = document.getElementById("<%=dpLongTermSubTransactionDateTo.ClientID%>").value;
            ValidateCalendarDate(source, args, strFromDate, strToDate);
        }
        function DocumentIssueDate(source, args) {
            var strFromDate = document.getElementById("<%=dpSearchIssueDateFrom.ClientID%>").value;
            var strToDate = document.getElementById("<%=dpSearchIssueDateTo.ClientID%>").value;
            ValidateCalendarDate(source, args, strFromDate, strToDate);
        }




        function collapseExpand(obj) {
            debugger;
            var divId = document.getElementById('div' + obj);
            var row = divId.getElementsByTagName("table");

            var tdId = document.getElementById('td' + obj);
            var imgId = document.getElementById('image' + obj);

            if (row.length > 0) {
                if (tdId.style.display == "none") {
                    console.log(this);
                    console.log(tdId);
                    //tdId.style.display = "";
                    $("#" + tdId.id).css("display", "block")
                    //  $("tdId").css("display", "block");
                    imgId.src = "../../../App_Themes/images/arrow_down.png";
                }
                else {

                    tdId.style.display = "none";
                    imgId.src = "../../../App_Themes/images/arrow_right.png";
                }
            }
            return false;
        }
    </script>
    <asp:UpdatePanel ID="upLongTermProcessing" runat="server" Visible="true">
        <ContentTemplate>
            <AJAX:TabContainer runat="server" ID="tcPolicies" AutoPostBack="true"
                ActiveTabIndex="0" Visible="true">
                <AJAX:TabPanel ID="tpLongTermPolicies" runat="server" HeaderText="Long Term Policies" TabIndex="0" Visible="true" Enabled="true" meta:resourcekey="tpLongTermProcessingResource">
                    <ContentTemplate>
                        <div id="content">

                            <asp:UpdatePanel runat="server" ID="upSearch" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblLongTermProcessingSearch" runat="server">Long Term Processing Search</asp:Label></span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                    </div>
                                                    <!-- /.box-tools -->
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="row form-row">
                                                        <div class="form-group col-md-4">
                                                            <asp:Label ID="lblInsuranceClassSearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblInsuranceClass" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <eska:DropDownList ID="ddlInsuranceClass" runat="server" CssClass="form-control form-req"
                                                                        OnSelectedIndexChanged="ddlInsuranceClass_SelectedIndexChanged" AutoPostBack="true">
                                                                    </eska:DropDownList>
                                                                    <asp:RequiredFieldValidator ID="rfvInsuranceClassSearch" runat="server" ErrorMessage="Inssurance class is required"
                                                                        ControlToValidate="ddlInsuranceClass" ValidationGroup="Search" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                                    <AJAX:ValidatorCalloutExtender ID="ValidatorCalloutExtender1" runat="server" TargetControlID="rfvInsuranceClassSearch"
                                                                        Enabled="True">
                                                                    </AJAX:ValidatorCalloutExtender>

                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-4">
                                                            <asp:Label ID="lblPolicyTypeSearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblPolicyType" meta:resourcekey="lblPolicyTypeResource1">Policy Type </asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <eska:DropDownList ID="ddlPolicyType" runat="server" CssClass="form-control"
                                                                        OnSelectedIndexChanged="ddlPolicyType_SelectedIndexChanged" AutoPostBack="true">
                                                                    </eska:DropDownList>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-4">
                                                            <asp:Label ID="lblPolicyUWYear" class="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblPolicyUWYear" meta:resourcekey="lblPolicyUWYearResource1">Policy UW Year</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12" runat="server" id="tdtxtSearchPolicyUWYear">
                                                                <li>
                                                                    <asp:TextBox runat="server" ID="txtSearchPolicyUWYear" CssClass="form form-control"
                                                                        meta:resourcekey="txtSearchPolicyUWYearResource" />
                                                                </li>
                                                            </ul>
                                                        </div>
                                                    </div>
                                                    <div class="row form-row">
                                                        <div class="form-group col-md-4">
                                                            <asp:Label ID="lblPolicyNo" class="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblPolicyNo" meta:resourcekey="lblPolicyNoResource1">Policy No</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li>
                                                                    <eska:SuggestTextBox ID="sggSearchPolicyNo" runat="server" CssClass="ajax-form form-control"
                                                                        Source="StoredProcedure" DataTable="" DataTextField="" DataValueField=""
                                                                        FilterBy="" FilterMode="AnyWhere"
                                                                        OnChange="" OrderBy="" SQLQuery="">
                                                                    </eska:SuggestTextBox>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-4">
                                                            <asp:Label ID="lblIssueDateFrom" class="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblIssueDateFrom" meta:resourcekey="lblIssueDateFromResource1">Issue Date From</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li class="form-date-time">
                                                                    <uc1:Date ID="dpSearchIssueDateFrom" runat="server" CssClass="form form-control" AcceptTime="false" />
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-4">
                                                            <asp:Label ID="lblIssueDateTo" runat="server" class="control-label col-sm-5 col-xs-12" resourcekey="lblIssueDateTo" meta:resourcekey="lblIssueDateToResource1">Issue Date To</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li class="form-date-time">
                                                                    <uc1:Date ID="dpSearchIssueDateTo" runat="server" CssClass="form form-control" AcceptTime="false" />
                                                                    <asp:CustomValidator ID="cvSearchIssueDateTo" runat="server" ErrorMessage="Issue date To should be greater than or equal to Issue date From"
                                                                        ControlToValidate="dpSearchIssueDateTo" ValidationGroup="Search" ClientValidationFunction="DocumentIssueDate" CssClass="error-control"></asp:CustomValidator>
                                                                    <AJAX:ValidatorCalloutExtender ID="vceSearchIssueDateTo" runat="server" CalloutPosition="Left"
                                                                        TargetControlID="cvSearchIssueDateTo" Enabled="True">
                                                                    </AJAX:ValidatorCalloutExtender>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                    </div>
                                                    <div class="row form-row">
                                                        <div class="form-group col-md-4">
                                                            <asp:Label ID="lblLongTermSubTransactionDateFrom" runat="server" class="control-label col-sm-5 col-xs-12" resourcekey="lblLongTermSubTransactionsDateFrom" meta:resourcekey="lblLongTermSubTransactionsDateFromResource1">Long Term Sub Transactions Date From</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li class="form-date-time">
                                                                    <uc1:Date ID="dpLongTermSubTransactionDateFrom" runat="server" CssClass="form form-control" AcceptTime="false" />
                                                                </li>
                                                            </ul>
                                                        </div>
                                                        <div class="form-group col-md-4">
                                                            <asp:Label ID="lblLongTermSubTransactionDateTo" runat="server" class="control-label col-sm-5 col-xs-12" resourcekey="lblLongTermSubTransactionsDateTo" meta:resourcekey="lblLongTermSubTransactionsDateToResource1">Long Term Sub Transactions Date To</asp:Label>
                                                            <ul class="input-group col-sm-7 col-xs-12">
                                                                <li class="form-date-time">
                                                                    <uc1:Date ID="dpLongTermSubTransactionDateTo" runat="server" CssClass="form form-control" AcceptTime="false" />
                                                                    <asp:CustomValidator ID="cvLongTermSubTransactionDateTo" runat="server" ErrorMessage="Subtransaction date To should be greater than or equal to subtransaction date From"
                                                                        ControlToValidate="dpLongTermSubTransactionDateTo" ValidationGroup="Search" ClientValidationFunction="DocumentDate" CssClass="error-control"></asp:CustomValidator>
                                                                    <AJAX:ValidatorCalloutExtender ID="vceLongTermSubTransactionDateTo" runat="server" CalloutPosition="Left"
                                                                        TargetControlID="cvLongTermSubTransactionDateTo" Enabled="True">
                                                                    </AJAX:ValidatorCalloutExtender>
                                                                </li>
                                                            </ul>
                                                        </div>
                                                    </div>


                                                    <div class="box-footer">
                                                        <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                                            Text="Search" OnClick="btnSearch_Click" ValidationGroup="Search" meta:resourcekey="btnSearchResource" />
                                                    </div>

                                                </div>
                                            </div>

                                        </div>
                                    </div>
                                </ContentTemplate>
                            </asp:UpdatePanel>

                            <asp:UpdatePanel ID="upLongTermPolicies" runat="server" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row multi-boxes">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblLongTermPoliciesList" runat="server" meta:resourcekey="lblLongTermPoliciesListResource">Long Term Policies List</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <asp:LinkButton ID="imgExportPolicies" OnClick="imgExportPolicies_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divLongTermPoliciesList,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divLongTermPoliciesList,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>

                                                    </div>
                                                    <!-- /.box-tools -->
                                                </div>

                                                <%--<div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdLongTermPolicies">
                                                                    <div id="divLongTermPolicies" class="grid-container3">
                                                                        <eska:GridView ID="gvLongTermPolicies" runat="server" AllowPaging="True" AutoGenerateColumns="False"
                                                                            CssClass="new-grid" DataKeyNames="ID" GridContainer="tdLongTermPolicies"
                                                                            RowHoverCssClass="HoverRow" RowHoverTitle="Click to edit" ShowCheckBox="True"
                                                                            Width="100%" OnPageIndexChanging="gvLongTermPolicies_PageIndexChanging" LinkableRows="true"
                                                                            OnSelectedIndexChanged="gvLongTermPolicies_SelectedIndexChanged" OnDataBound="gvLongTermPolicies_DataBound"
                                                                            OnRowDataBound="gvLongTermPolicies_RowDataBound" OnPreRender="gvLongTermPolicies_PreRender">
                                                                            <PagerSettings FirstPageImageUrl="~/App_Themes/Images/First.gif" LastPageImageUrl="~/App_Themes/Images/last.gif"
                                                                                Mode="NextPreviousFirstLast" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                                                PreviousPageImageUrl="~/App_Themes/Images/prev.gif" />
                                                                            <Columns>
                                                                                <asp:BoundField>
                                                                                    <HeaderStyle Width="2%" />
                                                                                    <ItemStyle Width="2%" />
                                                                                </asp:BoundField>

                                                                                <eska:EskaTemplateField>
                                                                                    <ItemTemplate>
                                                                                        <a onclick="return collapseExpand('ParentId-<%# Eval("ID") %>');">
                                                                                            <img id="imageParentId-<%# Eval("ID") %>" " " alt="" src="../../../App_Themes/images/arrow_right.png" style="border: 0px;" />
                                                                                        </a>
                                                                                    </ItemTemplate>
                                                                                    <ItemStyle Width="3%" HorizontalAlign="Center" />
                                                                                    <HeaderStyle Width="3%" />
                                                                                </eska:EskaTemplateField>



                                                                                <eska:EskaTemplateField DataField="SEGMENT_CODE" AccessibleHeaderText="EskaTemplateFieldResource1"
                                                                                    meta:resourcekey="EskaTemplateFieldResource1">
                                                                                    <HeaderTemplate>
                                                                                        Policy NO
                                                                                    </HeaderTemplate>
                                                                                    <ItemTemplate>
                                                                                        <%# DataBinder.Eval(Container, "DataItem.SEGMENT_CODE")%>
                                                                                    </ItemTemplate>
                                                                                    <ItemStyle Width="23%" HorizontalAlign="Center" />
                                                                                    <HeaderStyle Width="23%" />
                                                                                </eska:EskaTemplateField>

                                                                                <eska:EskaTemplateField DataField="" AccessibleHeaderText="EskaTemplateFieldResource2"
                                                                                    meta:resourcekey="EskaTemplateFieldResource2">
                                                                                    <HeaderTemplate>
                                                                                        From GWP to suspense status
                                                                                    </HeaderTemplate>
                                                                                    <ItemTemplate>
                                                                                        <asp:LinkButton runat="server" ID="viewVoucherbtn">View Voucher</asp:LinkButton>
                                                                                    </ItemTemplate>
                                                                                    <ItemStyle Width="12%" HorizontalAlign="Center" />
                                                                                    <HeaderStyle Width="12%" />
                                                                                </eska:EskaTemplateField>



                                                                                <eska:EskaTemplateField DataField="" AccessibleHeaderText="EskaTemplateFieldResource2"
                                                                                    meta:resourcekey="EskaTemplateFieldResource2">
                                                                                    <HeaderTemplate>
                                                                                        From suspense to GWP status
                                                                                    </HeaderTemplate>
                                                                                    <ItemTemplate>
                                                                                        <asp:LinkButton runat="server" ID="viewVoucherbtn2">View Voucher</asp:LinkButton>
                                                                                    </ItemTemplate>
                                                                                    <ItemStyle Width="12%" HorizontalAlign="Center" />
                                                                                    <HeaderStyle Width="12%" />
                                                                                </eska:EskaTemplateField>

                                                                                <eska:EskaTemplateField ItemStyle-CssClass="AuditDisplay" HeaderStyle-CssClass="AuditDisplay" >
                                                                                    <ItemTemplate>
                                                                                        <tr class="childRow">
                                                                                            <td colspan="100%" id="tdParentId-<%# Eval("ID") %>" style="display: none; padding-left: 0px; padding-right: 0px;">
                                                                                           
                                                                                                <div class="AuditdivMargin" id="divParentId-<%# Eval("ID") %>">
                                                                                                    <eska:GridView ID="gvMinorGrid" runat="server" AutoGenerateColumns="False" Width="99.9%"
                                                                                                        ShowCheckBox="true" LinkableRows="true" DataKeyNames="ID,PARENT_ID" CssClass="AuditGridBackground" >
                                                                                                        <Columns>
                                                                                                            <eska:EskaTemplateField>
                                                                                                                <ItemStyle Width="2.08%" />
                                                                                                                <HeaderStyle Width="2.08%" />
                                                                                                            </eska:EskaTemplateField>

                                                                                                            <eska:EskaTemplateField>
                                                                                                                <ItemTemplate>
                                                                                                                    <img id="imgShowHide2" alt="" width="14px" src="../../../App_Themes/EskaControls/img/TreeLineImages_En/dash.gif" />
                                                                                                                    <asp:HiddenField runat="server" ID="hfID" Value='<%#Eval("ID") %>' />
                                                                                                                </ItemTemplate>
                                                                                                                <ItemStyle Width="3.02%" HorizontalAlign="Center" />
                                                                                                                <HeaderStyle Width="3.02%" />
                                                                                                            </eska:EskaTemplateField>

                                                                                                        
                                                                                                            <eska:EskaTemplateField DataField="UW_YEAR" AccessibleHeaderText="EskaTemplateFieldResource2"
                                                                                                                meta:resourcekey="EskaTemplateFieldResource2">
                                                                                                                <HeaderTemplate>
                                                                                                                    UW Year
                                                                                                                </HeaderTemplate>
                                                                                                                <ItemTemplate>
                                                                                                                    <%# DataBinder.Eval(Container, "DataItem.UW_YEAR")%>
                                                                                                                </ItemTemplate>
                                                                                                                <ItemStyle Width="12%" HorizontalAlign="Center" />
                                                                                                                <HeaderStyle Width="12%" />
                                                                                                            </eska:EskaTemplateField>



                                                                                                            <eska:EskaTemplateField DataField="PREMIUM_AMOUNT" AccessibleHeaderText="EskaTemplateFieldResource4"
                                                                                                                meta:resourcekey="EskaTemplateFieldResource4">
                                                                                                                <HeaderTemplate>
                                                                                                                    Premuim
                                                                                                                </HeaderTemplate>
                                                                                                                <ItemTemplate>
                                                                                                                    <%# DataBinder.Eval(Container, "DataItem.PREMIUM_AMOUNT")%>
                                                                                                                </ItemTemplate>
                                                                                                                <ItemStyle Width="15%" HorizontalAlign="Center" />
                                                                                                                <HeaderStyle Width="15%" />
                                                                                                            </eska:EskaTemplateField>
                                                                                                            <eska:EskaTemplateField DataField="" AccessibleHeaderText="EskaTemplateFieldResource2"
                                                                                                                meta:resourcekey="EskaTemplateFieldResource2">
                                                                                                                <HeaderTemplate>
                                                                                                                    From GWP to suspense status
                                                                                                                </HeaderTemplate>
                                                                                                                <ItemTemplate>
                                                                                                                    <asp:LinkButton runat="server" ID="viewVoucherbtn">View Voucher</asp:LinkButton>
                                                                                                                </ItemTemplate>
                                                                                                                <ItemStyle Width="12%" HorizontalAlign="Center" />
                                                                                                                <HeaderStyle Width="12%" />
                                                                                                            </eska:EskaTemplateField>

                                                                                                         <eska:EskaTemplateField DataField="" AccessibleHeaderText="EskaTemplateFieldResource2"
                                                                                                                meta:resourcekey="EskaTemplateFieldResource2">
                                                                                                                <HeaderTemplate>
                                                                                                                    From suspense to GWP status
                                                                                                                </HeaderTemplate>
                                                                                                                <ItemTemplate>
                                                                                                                    <asp:LinkButton runat="server" ID="viewVoucherbtn2">View Voucher</asp:LinkButton>
                                                                                                                </ItemTemplate>
                                                                                                                <ItemStyle Width="12%" HorizontalAlign="Center" />
                                                                                                                <HeaderStyle Width="12%" />
                                                                                                            </eska:EskaTemplateField>






                                                                                                        </Columns>
                                                                                                    </eska:GridView>
                                                                                                </div>
                                                                                            </td>
                                                                                        </tr>
                                                                                    </ItemTemplate>
                                                                                </eska:EskaTemplateField>

                                                                            </Columns>
                                                                            <SelectedRowStyle CssClass="SelectedRow" />
                                                                        </eska:GridView>
                                                                    </div>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>--%>
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdLongTermPoliciesList">
                                                                    <div id="divLongTermPoliciesList" class="grid-container3">
                                                                        <eska:GridView ID="gvLongTermPoliciesList" runat="server" AutoGenerateColumns="False" ShowCheckBox="True"
                                                                            CssClass="new-grid" DataKeyNames="ID,PARENT_ID,POSTING_STATUS1,POSTING_STATUS2,PREMIUM_AMOUNT" GridContainer="tdLongTermPoliciesList" 
                                                                            OnPageIndexChanging="gvLongTermPoliciesList_PageIndexChanging"
                                                                            RowHoverCssClass="HoverRow" AllowPaging="True" RowHoverTitle="Click to see long term policies" OnSelectedIndexChanging="gvLongTermPoliciesList_SelectedIndexChanged"
                                                                            OnRowDataBound="gvLongTermPoliciesList_RowDataBound" OnRowCommand="gvLongTermPoliciesList_RowCommand" meta:resourcekey="gvLongTermPoliciesListResource1">
                                                                            <Columns>
                                                                                <asp:BoundField>
                                                                                    <HeaderStyle Width="2%" />
                                                                                    <ItemStyle Width="2%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="SEGMENT_CODE" HeaderText="Policy No" meta:resourcekey="BoundPolicyNumberResource">
                                                                                    <ItemStyle Width="17%"></ItemStyle>
                                                                                    <HeaderStyle Width="17%"></HeaderStyle>
                                                                                </asp:BoundField>
                                                                                 <asp:BoundField DataField="SERIAL" HeaderText="Serial" meta:resourcekey="BoundSerialResource" >
                                                                                <ItemStyle Width="14%"></ItemStyle>
                                                                                <HeaderStyle Width="14%"></HeaderStyle>
                                                                            </asp:BoundField>
                                                                                <asp:BoundField DataField="UW_YEAR_PLC" HeaderText="Policy UW Year" meta:resourcekey="BoundPolicyUWYearResource">
                                                                                    <ItemStyle Width="14%"></ItemStyle>
                                                                                    <HeaderStyle Width="14%"></HeaderStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="UW_YEAR" HeaderText="Sub Transaction UW Year" meta:resourcekey="BoundSubTransactionUWYearResource">
                                                                                    <ItemStyle Width="14%"></ItemStyle>
                                                                                    <HeaderStyle Width="14%"></HeaderStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="PREMIUM_AMOUNT" HeaderText="Premuim" meta:resourcekey="BoundPremuimAmountResource">
                                                                                    <ItemStyle Width="14%"></ItemStyle>
                                                                                    <HeaderStyle Width="14%"></HeaderStyle>
                                                                                </asp:BoundField>
                                                                                <eska:EskaTemplateField DataField="" AccessibleHeaderText="EskaTemplateFieldResource2"
                                                                                    meta:resourcekey="EskaTemplateFieldResource2">
                                                                                    <HeaderTemplate>
                                                                                        From GWP to suspense status
                                                                                    </HeaderTemplate>
                                                                                    <ItemTemplate>
                                                                                        <asp:LinkButton runat="server" ID="btnViewVoucherGWPToSuspense" Visible="false" CommandName="ViewVoucherGWPToSuspense"
                                                                                            CommandArgument="<%# ((GridViewRow) Container).RowIndex  %>">View Voucher</asp:LinkButton>
                                                                                        <asp:Label runat="server" ID="lblPostedGWPToSuspense" Text="Posted" Visible="false" meta:resourcekey="lblPostedGWPToSuspenseResource"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                    <ItemStyle Width="14%" HorizontalAlign="Center" />
                                                                                    <HeaderStyle Width="14%" />
                                                                                </eska:EskaTemplateField>
                                                                                <eska:EskaTemplateField DataField="" AccessibleHeaderText="EskaTemplateFieldResource2"
                                                                                    meta:resourcekey="EskaTemplateFieldResource2">
                                                                                    <HeaderTemplate>
                                                                                        From suspense to GWP status
                                                                                    </HeaderTemplate>
                                                                                    <ItemTemplate>
                                                                                        <asp:LinkButton runat="server" ID="btnViewVoucherSuspenseToGWP" Visible="false" CommandName="ViewVoucherSuspenseToGWP"
                                                                                            CommandArgument="<%# ((GridViewRow) Container).RowIndex  %>">View Voucher</asp:LinkButton>
                                                                                        <asp:Label runat="server" ID="lblPostedSuspenseToGWP" Text="Posted" Visible="false" meta:resourcekey="lblPostedSuspenseToGWPResource"></asp:Label>
                                                                                    </ItemTemplate>
                                                                                    <ItemStyle Width="14%" HorizontalAlign="Center" />
                                                                                    <HeaderStyle Width="14%" />
                                                                                </eska:EskaTemplateField>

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
                            </asp:UpdatePanel>

                            <asp:UpdatePanel ID="upPoliciesTransaction" runat="server" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblSubTransactionUWYear" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblSubTransactionUWYear" meta:resourcekey="lblSubTransactionUWYearResource1">Sub Transactions UW Year </asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <eska:DropDownList ID="ddlSubTransactionUWYear" runat="server" CssClass="form-control"
                                                        OnSelectedIndexChanged="ddlSubTransactionUWYear_SelectedIndexChanged">
                                                    </eska:DropDownList>
                                                </li>
                                            </ul>
                                        </div>

                                        <div class="form-group col-md-4">
                                            <asp:Button ID="btnCreateVoucher" runat="server" CssClass="btn btn-primary btn-xs"
                                                Text="Create Voucher" OnClick="btnCreateVoucher_Click" meta:resourcekey="btnCreateVoucherResource" />
                                        </div>
                                        <div class="form-group col-md-4">                                            
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:Label ID="lblResult" runat="server" Visible="false" ForeColor="Red"></asp:Label>
                                                    <asp:HyperLink ID="hlkLogFile" Text="View Messages" runat="server" Target="_blank"
                                                        Visible="False" ForeColor="Blue"></asp:HyperLink>
                                                    <uc2:PostToFinancial ID="ucPostTofinancial" runat="server" OnLoadDetailsComplete="ucPostTofinancial_LoadDetailsComplete"
                                                    OnPostComplete="ucPostTofinancial_PostComplete" OnUnPostComplete="ucPostTofinancial_UnPostComplete"></uc2:PostToFinancial>
                                                </li>
                                            </ul>
                                        </div>

                                    </div>


                                </ContentTemplate>
                            </asp:UpdatePanel>

                        </div>
                    </ContentTemplate>
                </AJAX:TabPanel>
                <AJAX:TabPanel ID="tpAccountsIntegrationSetup" runat="server" HeaderText="Accounts Integration Setup" TabIndex="1" Visible="true" Enabled="true" meta:resourcekey="tpAccountsIntegrationSetupResource">
                    <ContentTemplate>

                        <asp:UpdatePanel runat="server" ID="upSearchAccountsIntegrationSetup" RenderMode="Inline" UpdateMode="Conditional">
                            <ContentTemplate>
                                <div class="row">
                                    <div class="col-md-12">
                                        <div class="box box-blue box-solid">
                                            <div class="box-header with-border">
                                                <h3 class="box-title">
                                                    <span>
                                                        <asp:Label ID="lblAccountsSearch" runat="server">Accounts Search</asp:Label></span>
                                                </h3>
                                                <div class="box-tools pull-right">
                                                </div>
                                                <!-- /.box-tools -->
                                            </div>
                                            <!-- /.box-header -->
                                            <div class="box-body">
                                                <div class="row form-row">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblInsuranceClassAccountsSearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblInsuranceClassAccountsSearch" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:DropDownList ID="ddlInsuranceClassAccountsSearch" runat="server" CssClass="form-control form-req"
                                                                    OnSelectedIndexChanged="ddlInsuranceClassAccountsSearch_SelectedIndexChanged" AutoPostBack="true">
                                                                </eska:DropDownList>
                                                                <asp:RequiredFieldValidator ID="rfvInsuranceClassAccountsSearch" runat="server" ErrorMessage="Insurance Class is required"
                                                                    ControlToValidate="ddlInsuranceClassAccountsSearch" ValidationGroup="AccountSearch" meta:resourcekey="rfvInsuranceClassAccountsSearchResource1"
                                                                    CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                <AJAX:ValidatorCalloutExtender ID="vceInsuranceClassAccountsSearch" runat="server" TargetControlID="rfvInsuranceClassAccountsSearch"
                                                                    Enabled="True">
                                                                </AJAX:ValidatorCalloutExtender>

                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblPolicyTypeAccountsSearch" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblPolicyTypeAccountsSearch" meta:resourcekey="lblPolicyTypeResource1">Policy Type </asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:DropDownList ID="ddlPolicyTypeAccountsSearch" runat="server" CssClass="form-control"
                                                                    OnSelectedIndexChanged="ddlPolicyTypeAccountsSearch_SelectedIndexChanged" AutoPostBack="true">
                                                                </eska:DropDownList>
                                                            </li>
                                                        </ul>
                                                    </div>

                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblBusinessType" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblBusinessType" meta:resourcekey="lblBusinessTypeResource1">Business Type </asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:DropDownList ID="ddlBusinessType" runat="server" CssClass="form-control"
                                                                    OnSelectedIndexChanged="ddlBusinessType_SelectedIndexChanged" AutoPostBack="true">
                                                                </eska:DropDownList>
                                                            </li>
                                                        </ul>
                                                    </div>



                                                </div>

                                                <div class="row form-row">

                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblBranch" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblBranch" meta:resourcekey="lblBranchResource1">Branch </asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:DropDownList ID="ddlBranch" runat="server" CssClass="form-control"
                                                                    OnSelectedIndexChanged="ddlBranch_SelectedIndexChanged" AutoPostBack="true">
                                                                </eska:DropDownList>
                                                            </li>
                                                        </ul>
                                                    </div>

                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblCostCenter" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblCostCenter" meta:resourcekey="lblCostCenterResource1">Cost Center </asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:SuggestTextBox ID="sggCostCenter" runat="server" CssClass="ajax-form form-control"
                                                                    Source="StoredProcedure" DataTable="" DataTextField="" DataValueField=""
                                                                    FilterBy="" FilterMode="AnyWhere"
                                                                    OnChange="" OrderBy="" SQLQuery="">
                                                                </eska:SuggestTextBox>
                                                            </li>
                                                        </ul>
                                                    </div>

                                                </div>


                                                <div class="box-footer">
                                                    <asp:Button ID="btnLongTermIntegrationSearch" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                                        Text="Search" OnClick="btnLongTermIntegrationSearch_Click" ValidationGroup="AccountSearch" meta:resourcekey="btnSearchResource" />
                                                </div>

                                            </div>
                                        </div>

                                    </div>
                                </div>
                            </ContentTemplate>
                        </asp:UpdatePanel>

                        <asp:UpdatePanel runat="server" ID="upAccountsIntegrationList" RenderMode="Inline" UpdateMode="Conditional">
                            <ContentTemplate>
                                <div class="row">
                                    <div class="col-md-12">
                                        <div class="box box-blue box-solid">
                                            <div class="box-header with-border">
                                                <h3 class="box-title">
                                                    <span>
                                                        <asp:Label ID="lblAccountsIntegrationList" runat="server" meta:resourcekey="lblAccountsIntegrationListResource">Accounts Integration List </asp:Label>
                                                    </span>
                                                </h3>
                                                <div class="box-tools pull-right">
                                                    <asp:LinkButton ID="ImgBtnAccountDelete" OnClick="ImgBtnAccountDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                    <asp:LinkButton ID="ImgBtnAccountAdd" OnClick="ImgBtnAccountAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                    <asp:LinkButton ID="ImgBtnExportAccount" OnClick="imgExportAccount_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divLongTermIntegrationList,30);"><i class="fa fa-plus-square-o"></i></button>
                                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divLongTermIntegrationList,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>

                                                </div>
                                                <!-- /.box-tools -->
                                            </div>
                                            <!-- /.box-header -->
                                            <div class="box-body">
                                                <div class="dataTables_wrapper">
                                                    <div class="row">
                                                        <div class="col-sm-12 table-responsive">
                                                            <div id="tdLongTermIntegrationList">
                                                                <div id="divLongTermIntegrationList" class="grid-container3">
                                                                    <eska:GridView ID="gvLongTermIntegration" runat="server" AutoGenerateColumns="False" ShowCheckBox="True"
                                                                        CssClass="new-grid" DataKeyNames="ID" GridContainer="tdLongTermIntegrationList" OnPageIndexChanging="gvLongTermIntegration_PageIndexChanging"
                                                                        RowHoverCssClass="HoverRow" AllowPaging="True" RowHoverTitle="Click to see Integration" OnSelectedIndexChanging="gvLongTermIntegration_SelectedIndexChanged"
                                                                        meta:resourcekey="gvLongTermIntegrationResource1">
                                                                        <Columns>
                                                                            <asp:BoundField>
                                                                                <HeaderStyle Width="2%" />
                                                                                <ItemStyle Width="2%" />
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="CLASS_NAME" HeaderText="Insurance Class" meta:resourcekey="BoundCLASS_NAMEResource">
                                                                                <ItemStyle Width="14%"></ItemStyle>
                                                                                <HeaderStyle Width="14%"></HeaderStyle>
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="POLICY_TYPE_NAME" HeaderText="Policy Type" meta:resourcekey="BoundPOLICY_TYPE_NAMEResource">
                                                                                <ItemStyle Width="14%"></ItemStyle>
                                                                                <HeaderStyle Width="14%"></HeaderStyle>
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="BUSINESS_TYPE_NAME" HeaderText="Business Type" meta:resourcekey="BoundBusinessTypeResource">
                                                                                <ItemStyle Width="14%"></ItemStyle>
                                                                                <HeaderStyle Width="14%"></HeaderStyle>
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="BRANCH_NAME" HeaderText="Branch" meta:resourcekey="BoundBranchResource">
                                                                                <ItemStyle Width="14%"></ItemStyle>
                                                                                <HeaderStyle Width="14%"></HeaderStyle>
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="FGL_COA_NAME" HeaderText="Account Name" meta:resourcekey="BoundAccountNameResource">
                                                                                <ItemStyle Width="14%"></ItemStyle>
                                                                                <HeaderStyle Width="14%"></HeaderStyle>
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="FGL_COA_NAME2" HeaderText="DR/CR Other Side Account" meta:resourcekey="BoundOtherSideAccountResource">
                                                                                <ItemStyle Width="14%"></ItemStyle>
                                                                                <HeaderStyle Width="14%"></HeaderStyle>
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="COST_CENTER" HeaderText="Cost Center" meta:resourcekey="BoundCostCenterResource">
                                                                                <ItemStyle Width="14%"></ItemStyle>
                                                                                <HeaderStyle Width="14%"></HeaderStyle>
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
                            </ContentTemplate>
                        </asp:UpdatePanel>

                        <asp:UpdatePanel runat="server" ID="upAccountsIntegrationEntry" RenderMode="Inline" UpdateMode="Conditional">
                            <ContentTemplate>
                                <div class="row">
                                    <div class="col-md-12">
                                        <div class="box box-blue box-solid">
                                            <div class="box-header with-border">
                                                <h3 class="box-title">
                                                    <span>
                                                        <asp:Label ID="lblAccountsIntegrationEntry" runat="server">Accounts Integration Entry</asp:Label></span>
                                                </h3>
                                                <div class="box-tools pull-right">
                                                </div>
                                                <!-- /.box-tools -->
                                            </div>
                                            <!-- /.box-header -->
                                            <div class="box-body">
                                                <div class="row form-row">

                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblInsuranceClassEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblInsuranceClassEntry" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:DropDownList ID="ddlInsuranceClassEntry" runat="server" CssClass="form-control form-req"
                                                                    OnSelectedIndexChanged="ddlInsuranceClassEntry_SelectedIndexChanged" AutoPostBack="true">
                                                                </eska:DropDownList>
                                                                <asp:RequiredFieldValidator ID="rfvInsuranceClassEntry" runat="server" ErrorMessage="Inssurance class is required"
                                                                    ControlToValidate="ddlInsuranceClassEntry" ValidationGroup="Save" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                                <AJAX:ValidatorCalloutExtender ID="vceInsuranceClassEntry" runat="server" TargetControlID="rfvInsuranceClassEntry"
                                                                    Enabled="True">
                                                                </AJAX:ValidatorCalloutExtender>

                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblPolicyTypeEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblPolicyTypeEntry" meta:resourcekey="lblPolicyTypeResource1">Policy Type</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:DropDownList ID="ddlPolicyTypeEntry" runat="server" CssClass="form-control form-req"
                                                                    OnSelectedIndexChanged="ddlPolicyTypeEntry_SelectedIndexChanged" AutoPostBack="true">
                                                                </eska:DropDownList>
                                                                <asp:RequiredFieldValidator ID="rfvPolicyTypeEntry" runat="server" ErrorMessage="Policy Type is required"
                                                                    ControlToValidate="ddlPolicyTypeEntry" ValidationGroup="Save" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                                <AJAX:ValidatorCalloutExtender ID="vcePolicyTypeEntry" runat="server" TargetControlID="rfvPolicyTypeEntry"
                                                                    Enabled="True">
                                                                </AJAX:ValidatorCalloutExtender>

                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblBusinessTypeEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblBusinessTypeEntry" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:DropDownList ID="ddlBusinessTypeEntry" runat="server" CssClass="form-control form-req"
                                                                    OnSelectedIndexChanged="ddlBusinessTypeEntry_SelectedIndexChanged" AutoPostBack="true">
                                                                </eska:DropDownList>
                                                                <asp:RequiredFieldValidator ID="rfvBusinessTypeEntry" runat="server" ErrorMessage="Business Type is required"
                                                                    ControlToValidate="ddlBusinessTypeEntry" ValidationGroup="Save" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                                <AJAX:ValidatorCalloutExtender ID="vceBusinessTypeEntry" runat="server" TargetControlID="rfvBusinessTypeEntry"
                                                                    Enabled="True">
                                                                </AJAX:ValidatorCalloutExtender>

                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>

                                                <div class="row form-row">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblBranchEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblBranchEntry" meta:resourcekey="lblBranchResource1">Branch</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:DropDownList ID="ddlBranchEntry" runat="server" CssClass="form-control form-req"
                                                                    OnSelectedIndexChanged="ddlBranchEntry_SelectedIndexChanged" AutoPostBack="true">
                                                                </eska:DropDownList>
                                                                <asp:RequiredFieldValidator ID="rfvBranchEntry" runat="server" ErrorMessage="Branch is required"
                                                                    ControlToValidate="ddlBranchEntry" ValidationGroup="Save" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                                <AJAX:ValidatorCalloutExtender ID="vceBranchEntry" runat="server" TargetControlID="rfvBranchEntry"
                                                                    Enabled="True">
                                                                </AJAX:ValidatorCalloutExtender>

                                                            </li>
                                                        </ul>
                                                    </div>

                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblAccount" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblAccount" meta:resourcekey="lblAccountResource1">Account </asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:SuggestTextBox ID="sggAccount" runat="server" CssClass="ajax-form form-control form-req"
                                                                    Source="StoredProcedure" DataTable="" DataTextField="" DataValueField=""
                                                                    FilterBy="" FilterMode="AnyWhere"
                                                                    OnChange="" OrderBy="" SQLQuery="">
                                                                </eska:SuggestTextBox>
                                                                <asp:RequiredFieldValidator ID="rfvAccount" runat="server" ErrorMessage="Account is required"
                                                                    ControlToValidate="sggAccount" ValidationGroup="Save" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                                <AJAX:ValidatorCalloutExtender ID="vceAccount" runat="server" TargetControlID="rfvAccount"
                                                                    Enabled="True">
                                                                </AJAX:ValidatorCalloutExtender>

                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblCostCenterEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblCostCenterEntry" meta:resourcekey="lblCostCenterResource1">Cost Center </asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:SuggestTextBox ID="sggCostCenterEntry" runat="server" CssClass="ajax-form form-control"
                                                                    Source="StoredProcedure" DataTable="" DataTextField="" DataValueField=""
                                                                    FilterBy="" FilterMode="AnyWhere"
                                                                    OnChange="" OrderBy="" SQLQuery="">
                                                                </eska:SuggestTextBox>


                                                            </li>
                                                        </ul>
                                                    </div>

                                                </div>
                                                <div class="row form-row">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblOtherSideAccount" CssClass="control-label col-sm-5 col-xs-12" runat="server" resourcekey="lblOtherSideAccount" meta:resourcekey="lblOtherSideAccountResource1">DR/CR Other Side Account </asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>

                                                                <eska:SuggestTextBox ID="sggOtherSideAccount" runat="server" CssClass="ajax-form form-control form-req"
                                                                    Source="StoredProcedure" DataTable="" DataTextField="" DataValueField=""
                                                                    FilterBy="" FilterMode="AnyWhere"
                                                                    OnChange="" OrderBy="" SQLQuery="">
                                                                </eska:SuggestTextBox>

                                                                <asp:RequiredFieldValidator ID="rfvOtherSideAccount" runat="server" ErrorMessage="DR/CR other side account is required"
                                                                    ControlToValidate="sggOtherSideAccount" ValidationGroup="Save" CssClass="error-control">* </asp:RequiredFieldValidator>
                                                                <AJAX:ValidatorCalloutExtender ID="vceOtherSideAccount" runat="server" TargetControlID="rfvOtherSideAccount"
                                                                    Enabled="True">
                                                                </AJAX:ValidatorCalloutExtender>

                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>


                                                <div class="box-footer">
                                                    <asp:Button ID="btnSave" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                                        Text="Save" OnClick="btnSave_Click" ValidationGroup="Save" meta:resourcekey="btnSaveResource" />
                                                    <asp:Button ID="btnUpdate" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                                        Text="Update" OnClick="btnUpdate_Click" ValidationGroup="Save" meta:resourcekey="btnUpdateResource" />
                                                </div>

                                            </div>
                                        </div>

                                    </div>
                                </div>
                            </ContentTemplate>
                        </asp:UpdatePanel>


                    </ContentTemplate>
                </AJAX:TabPanel>
            </AJAX:TabContainer>
        </ContentTemplate>
    </asp:UpdatePanel>


</asp:Content>
