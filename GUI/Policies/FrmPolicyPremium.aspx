<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/GeneralMasterPage.master"
    Inherits="GUI_Policies_FrmPolicyPremium" Culture="auto" meta:resourcekey="PageResource1"
    UICulture="auto" CodeBehind="FrmPolicyPremium.aspx.cs" %>

<%@ Register Src="../../../Controls/Currency.ascx" TagName="Currency" TagPrefix="uc1" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="eska" %>
<%@ Register Src="../../../Controls/BallonToolTip.ascx" TagName="BallonToolTip" TagPrefix="uc5" %>
<asp:Content ID="Content1" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">

    <script type="text/javascript">
        function ProcessRate() {
            ClearPremiums();
            var txtRate = document.getElementById("<%=txtPremiumRate.ClientID%>");
            if (txtRate.value) {
                var RateValue = ESKA_parseFloat(txtRate.value);
                if (RateValue > 0) {
                    var txtMaualPremium = document.getElementById("<%=txtManualPremium.ClientID%>");
                    var txtMaualPremiumLC = document.getElementById("<%=txtManualPremiumLC.ClientID%>");
                    txtMaualPremium.value = "";
                    txtMaualPremiumLC.value = "";
                }
            }
        }
        function ProcessManualPremium() {
            ClearPremiums();
            var txtMaualPremium = document.getElementById("<%=txtManualPremium.ClientID%>");
            var txtMaualPremiumLC = document.getElementById("<%=txtManualPremiumLC.ClientID%>");
            var ExrateValue = ESKA_parseFloat(document.getElementById("<%=curExRate.ExrateTextBox.ClientID%>").value);
            if (txtMaualPremium.value) {
                var MaualPremium = ESKA_parseFloat(txtMaualPremium.value);
                txtMaualPremiumLC.value = FormatFloat(MaualPremium * ExrateValue);
                if (MaualPremium > 0) {
                    var txtRate = document.getElementById("<%=txtPremiumRate.ClientID%>");
                    txtRate.value = "0";
                }
            } else {
                txtMaualPremiumLC.value = "";
            }
        }
        function ProcessDiscountPer() {
            ClearPremiums();
            var txtDiscountPer = document.getElementById("<%=txtDiscountPercentage.ClientID%>");
            if (txtDiscountPer.value) {
                var DiscountPer = ESKA_parseFloat(txtDiscountPer.value);
                if (DiscountPer > 0) {
                    var txtDiscountAmount = document.getElementById("<%=txtDiscountAmount.ClientID%>");
                    var txtDiscountAmountLC = document.getElementById("<%=txtDiscountAmountLC.ClientID%>");
                    txtDiscountAmount.value = "";
                    txtDiscountAmountLC.value = "";
                }
            }
        }
        function ProcessDiscountAmount() {
            ClearPremiums();
            var txtDiscountAmount = document.getElementById("<%=txtDiscountAmount.ClientID%>");
            var txtDiscountAmountLC = document.getElementById("<%=txtDiscountAmountLC.ClientID%>");
            var ExrateValue = ESKA_parseFloat(document.getElementById("<%=curExRate.ExrateTextBox.ClientID%>").value);
            if (txtDiscountAmount.value) {
                var DiscountAmount = ESKA_parseFloat(txtDiscountAmount.value);
                txtDiscountAmountLC.value = FormatFloat(DiscountAmount * ExrateValue);
                if (DiscountAmount > 0) {
                    var txtDiscountPer = document.getElementById("<%=txtDiscountPercentage.ClientID%>");
                    txtDiscountPer.value = "";
                }
            } else {
                txtDiscountAmountLC.value = "";
            }
        }
        function ProcessLoadingPer() {
            ClearPremiums();
            var txtLoadingPer = document.getElementById("<%=txtLoadingPer.ClientID%>");
            if (txtLoadingPer.value) {
                var txtLoadingPer = ESKA_parseFloat(txtLoadingPer.value);
                if (txtLoadingPer > 0) {
                    var txtLoadingAmount = document.getElementById("<%=txtLoadingAmount.ClientID%>");
                    var txtLoadingAmountLC = document.getElementById("<%=txtLoadingAmountLC.ClientID%>");
                    txtLoadingAmount.value = "";
                    txtLoadingAmountLC.value = "";
                }
            }
        }
        function ProcessLoadingAmount() {
            ClearPremiums();
            var txtLoadingAmount = document.getElementById("<%=txtLoadingAmount.ClientID%>");
            var txtLoadingAmountLC = document.getElementById("<%=txtLoadingAmountLC.ClientID%>");
            var ExrateValue = ESKA_parseFloat(document.getElementById("<%=curExRate.ExrateTextBox.ClientID%>").value);
            if (txtLoadingAmount.value) {
                var LoadingAmount = ESKA_parseFloat(txtLoadingAmount.value);
                txtLoadingAmountLC.value = FormatFloat(LoadingAmount * ExrateValue);
                if (LoadingAmount > 0) {
                    var txtLoadingPer = document.getElementById("<%=txtLoadingPer.ClientID%>");
                    txtLoadingPer.value = "";
                }
            } else {
                txtLoadingAmountLC.value = "";
            }
        }
        function ClearPremiums() {
            var txtPremiumAmount = document.getElementById("<%=txtPremiumAmount.ClientID%>");
            var txtPremiumAmountLC = document.getElementById("<%=txtPremiumAmountLC.ClientID%>");
            var txtNetPremium = document.getElementById("<%=txtNetPremium.ClientID%>");
            var txtNetPremiumLC = document.getElementById("<%=txtNetPremiumLC.ClientID%>");
            if (txtPremiumAmount)
                txtPremiumAmount.value = "";
            if (txtPremiumAmountLC)
                txtPremiumAmountLC.value = "";
            if (txtNetPremium)
                txtNetPremium.value = "";
            if (txtNetPremiumLC)
                txtNetPremiumLC.value = "";
        }
        function CalcLatestLatestPremium(hfLatestSumInsured, txtLatestSumInsured, txtSumInsured) {
            var LatestSumInsured = document.getElementById(hfLatestSumInsured).value;
            var SumInsured = document.getElementById(txtSumInsured).value;
            if (SumInsured) {
                document.getElementById(txtLatestSumInsured).value = FormatFloat(ESKA_parseFloat(LatestSumInsured) + ESKA_parseFloat(SumInsured));
            }
            else {
                document.getElementById(txtLatestSumInsured).value = FormatFloat(ESKA_parseFloat(LatestSumInsured));
            }
        }

        function CalculateSIAmountLC() {

            var txtSIAmount = document.getElementById("<%=txtSumInsured.ClientID%>");
            var ExrateValue = ESKA_parseFloat(document.getElementById("<%=curExRate.ExrateTextBox.ClientID%>").value);
            if (txtSIAmount.value) {
                var SIAmount = ESKA_parseFloat(txtSIAmount.value);
                document.getElementById("<%=txtSumInsuredLC.ClientID%>").value = FormatFloat(SIAmount * ExrateValue);
            }
            else {
                document.getElementById("<%=txtSumInsuredLC.ClientID%>").value = "0";
            }
        }

        function DocumentFeesValidation(Type) {
            var _Amount = document.getElementById("<%=txtFeeAmountEntry.ClientID %>");
            var _FeePercent = document.getElementById("<%= txtFeePercentEntry.ClientID %>");
            var _AnnualAmount = document.getElementById("<%=txtAnnoualFeeAmountEntry.ClientID %>");
            if (Type == 1) {
                _FeePercent.value = "0";
                _AnnualAmount.value = FormatFloat(0);
                document.getElementById("<%=hfAnnualAmount.ClientID %>").value = "0";
            }
            else if (Type == 2) {
                _Amount.value = FormatFloat(0);
                _AnnualAmount.value = FormatFloat(0);
            }
            else if (Type == 3) {
                _Amount.value = FormatFloat(0);
                document.getElementById("<%=txtAnnoualFeeAmountEntry.ClientID %>").value = FormatFloat(0);
                document.getElementById("<%=hfAnnualAmount.ClientID %>").value = "0";
            }
            else {
                _Amount.value = FormatFloat(0);
                _FeePercent.value = "0";
                document.getElementById("<%=txtAnnoualFeeAmountEntry.ClientID %>").value = FormatFloat(0);

            }
}
function CompareMinDeductibleWithMax(source, args) {
    //  alert(source.MinValue);
    var Max = args.Value;
    var Min = document.getElementById("<%=txtMinExcessAmount.ClientID %>");
    var _MinResult = 0;
    if (Min) {

        if (Min.value != '' && source.MinValue == "True") {
            _MinResult = ESKA_parseFloat(Min.value) - 1;
        }
        else {
            _MinResult = ESKA_parseFloat(Min.value);
        }
    }
    if (_MinResult > ESKA_parseFloat(Max)) {
        args.IsValid = false;
    }
    else {
        args.IsValid = true;
    }
}
function ValidateCaseLimit(source, args) {

    args.IsValid = true;
    var dCaseLimit = args.Value;
    var dSumInsured = document.getElementById("<%=txtSumInsured.ClientID %>").value;
    if (dCaseLimit != '' && dSumInsured != '') {
        args.IsValid = ESKA_parseFloat(dCaseLimit) <= ESKA_parseFloat(dSumInsured);
    }
}

function HandelAgnetCommValues(IsPercent) {
    if (IsPercent == "True") {
        document.getElementById("<%=txtAgentCommAmount.ClientID%>").value = "0";
        document.getElementById("<%=txtAgentCommAmountLC.ClientID%>").value = "0";
    }
    else {
        var AgentCommAmount = document.getElementById("<%=txtAgentCommAmount.ClientID%>");
        document.getElementById("<%=txtAgentCommPercent.ClientID%>").value = "0";
        var ExrateValue = ESKA_parseFloat(document.getElementById("<%=curExRate.ExrateTextBox.ClientID%>").value);
        if (AgentCommAmount.value) {
            document.getElementById("<%=txtAgentCommAmountLC.ClientID%>").value = FormatFloat(ESKA_parseFloat(AgentCommAmount.value) * ExrateValue);
        }
        else {
            document.getElementById("<%=txtAgentCommAmountLC.ClientID%>").value = "0";
        }
    }
}
    </script>

    <div id="content">
        <asp:UpdatePanel runat="server" ID="upPolicyInfo" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblPolicyInfo" runat="server" meta:resourcekey="lblPolicyInfoResource1">Policy Info</asp:Label>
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
                                        <asp:Label ID="lblCompany_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCompany_PolicyInfoResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCompany" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranch_PolicyInfoResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBranch" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessType_PolicyInfoResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBusinesType" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblProduct_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblProduct_PolicyInfoResource1">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtProduct" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClass_PolicyInfoResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInsuranceClass" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyType_PolicyInfoResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyType" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyNo_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyNo_PolicyInfoResource1">Policy No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyNo" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEffectiveDate_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEffectiveDate_PolicyInfoResource1">Effective Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtEffectiveDate" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExpiryDate_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblExpiryDate_PolicyInfoResource1">Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtExpiryDate" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsured_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsured_PolicyInfoResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInsured" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblSumInsured_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSumInsured_PolicyInfoResource1">Sum Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicySumInsured" TabIndex="-1" runat="server" CssClass="form-control form-des" ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblUWYear_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblUWYear_PolicyInfoResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtUWYear" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <asp:HiddenField ID="hfExrate" runat="server"></asp:HiddenField>
                            </div>
                        </div>
                        <div class="box-footer">

                            <asp:RadioButtonList ID="rdbSubjectsView" runat="server" AutoPostBack="True" CellPadding="0" CssClass="lst-radio pull-left"
                                CellSpacing="0" OnSelectedIndexChanged="rdbSubjectsView_SelectedIndexChanged"
                                RepeatDirection="Horizontal" meta:resourcekey="rdbSubjectsViewResource1">
                                <asp:ListItem Selected="True" Text="Tabular View" Value="grid" meta:resourcekey="TabularR"></asp:ListItem>
                                <asp:ListItem Text="Tree View" Value="tree" meta:resourcekey="TreeR"></asp:ListItem>
                            </asp:RadioButtonList>

                            <asp:Button ID="btnCalculatePolicy" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Calculate Premium"
                                OnClick="btnCalculatePolicy_Click" meta:resourcekey="btnCalculatePolicyResource1" />
                            <asp:Button ID="btnShowAllCover" runat="server" CssClass="btn btn-primary btn-xs pull-right" OnClick="btnShowAllCover_Click"
                                Text="Show All Covers" Visible="False" meta:resourcekey="btnShowAllCoverResource1" />
                            <asp:Button ID="btnGetDiscountsAutomatically" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Get Discounts Automatically"
                                OnClick="btnGetDiscountsAutomatically_Click" meta:resourcekey="btnGetDiscountsAutomaticallyResource1" />
                            <asp:Button ID="btnGetLoadingAutomatically" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Get Loading Automatically"
                                OnClick="btnGetLoadingAutomatically_Click" meta:resourcekey="btnGetLoadingAutomaticallyResource1" />
                            <asp:Button ID="btnGetSubjectCovers" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Get Covers Automatically"
                                OnClick="btnGetSubjectCovers_Click" meta:resourcekey="btnGetSubjectCoversresource" />
                        </div>
                        <eska:BallonToolTip runat="server" ID="BallonExt" TargetControlID="btnCalculatePolicy"
                            ShowToolTip="false">
                        </eska:BallonToolTip>
                    </div>
                    <!-- /.box -->
                </div>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="btnCalculatePolicy" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel ID="upPolicyDetails" runat="server" RenderMode="Inline" UpdateMode="Always">
            <ContentTemplate>
                <AJAX:TabContainer runat="server" ID="tcSubjectsAndShares" AutoPostBack="true" OnActiveTabChanged="tcSubjectsAndShares_OnActiveTabChanged">
                    <AJAX:TabPanel ID="tpPolicyShares" runat="server" HeaderText="Agents" TabIndex="0">
                        <HeaderTemplate>
                            Agents
                        </HeaderTemplate>
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upPolicyShares" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblPolicyShares" runat="server" meta:resourcekey="lbllblPolicySharesResource1">Agents</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(dvPolicyShares,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(dvPolicyShares,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive grid-container3-showfooter">
                                                                <div id="tdPolicyShares">
                                                                    <div id="dvPolicyShares" class="grid-container3">
                                                                        <eska:GridView ID="gvPolicyShares" runat="server" AllowPaging="True" AutoGenerateColumns="False"
                                                                            CssClass="new-grid" DataKeyNames="ID,GST_CLS_ID" GridContainer="tdPolicyShares" LinkableRows="false"
                                                                            meta:resourcekey="gvSubjectsResource1" OnPageIndexChanging="gvPolicyShares_PageIndexChanging"
                                                                            RowHoverCssClass="HoverRow" RowHoverTitle="click Interest to edit" ShowFooter="true"
                                                                            OnRowDataBound="gvPolicyShares_RowDataBound">
                                                                            <Columns>
                                                                                <asp:BoundField>
                                                                                    <ItemStyle Width="2%" />
                                                                                    <HeaderStyle Width="2%" />
                                                                                    <FooterStyle Width="2%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="AGENT_TYPE" HeaderText="Agent Type" meta:resourcekey="BoundAGENT_TYPEResource">
                                                                                    <ItemStyle Width="12%" />
                                                                                    <HeaderStyle Width="12%" />
                                                                                    <FooterStyle Width="12%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="CUSTOMER_NAME" HeaderText="Name" meta:resourcekey="BoundCUSTOMER_NAMEResource">
                                                                                    <ItemStyle Width="20%" />
                                                                                    <HeaderStyle Width="20%" />
                                                                                    <FooterStyle Width="20%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="insurance_class" HeaderText="Insurance class" meta:resourcekey="Boundinsurance_classResource">
                                                                                    <ItemStyle Width="11%" />
                                                                                    <HeaderStyle Width="11%" />
                                                                                    <FooterStyle Width="11%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="POLICY_TYPE" HeaderText="Policy type" meta:resourcekey="BoundPOLICY_TYPEResource">
                                                                                    <ItemStyle Width="19%" />
                                                                                    <HeaderStyle Width="19%" />
                                                                                    <FooterStyle Width="19%" />
                                                                                </asp:BoundField>
                                                                                <asp:TemplateField HeaderText="Comm %">
                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right" />
                                                                                    <HeaderStyle Width="10%" />
                                                                                    <FooterStyle Width="10%" HorizontalAlign="Right" />
                                                                                    <ItemTemplate>
                                                                                        <eska:IntegerField ID="txt_Percentage" runat="server" CssClass="form-control form-req" FieldType="Percent"
                                                                                            Text='<%# Eval("COMM_PER")%>'></eska:IntegerField>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:BoundField DataField="share_per" HeaderText="Share %" meta:resourcekey="Boundshare_perresource">
                                                                                    <ItemStyle Width="7%" HorizontalAlign="Right" />
                                                                                    <HeaderStyle Width="7%" />
                                                                                    <FooterStyle Width="7%" HorizontalAlign="Right" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="Amount" HeaderText="Amount" meta:resourcekey="BoundAmountresource">
                                                                                    <ItemStyle Width="8%" HorizontalAlign="Right" />
                                                                                    <HeaderStyle Width="8%" />
                                                                                    <FooterStyle Width="8%" HorizontalAlign="Right" />
                                                                                </asp:BoundField>
                                                                                <asp:TemplateField HeaderText="Amount LC">
                                                                                    <ItemStyle Width="11%" HorizontalAlign="Right" />
                                                                                    <HeaderStyle Width="11%" />
                                                                                    <FooterStyle Width="11%" HorizontalAlign="Right" />
                                                                                    <ItemTemplate>
                                                                                        <%#Eval("Amount_LC")%>
                                                                                    </ItemTemplate>
                                                                                    <FooterTemplate>
                                                                                        <asp:Button ID="btnUpdateShares" runat="server" CausesValidation="true" CssClass="btn btn-primary btn-xs"
                                                                                            meta:resourcekey="btnUpdateInstallmentResource1" OnClick="btnUpdateShares_Click"
                                                                                            Text="Update" ValidationGroup="btnUpdate" />
                                                                                    </FooterTemplate>
                                                                                </asp:TemplateField>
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
                            </asp:UpdatePanel>
                        </ContentTemplate>
                    </AJAX:TabPanel>
                    <AJAX:TabPanel runat="server" ID="TpRiskSubjects" HeaderText="Risk Interests" TabIndex="1"
                        meta:resourcekey="TpRiskSubjectsResource">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upRiskSubjectsList" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblRiskSubjectsList" runat="server" meta:resourcekey="lblRiskSubjectsListResource1">Risk Interests</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <asp:LinkButton ID="ImgBtnExport" OnClick="ImgBtnExport_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridSubjects,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridSubjects,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive grid-container3-showfooter">
                                                                <div id="tdSubjects">
                                                                    <div id="gridSubjects" class="grid-container3" onscroll="GetTreeScrollPosition('gridSubjects')">
                                                                        <eska:GridView ID="gvSubjects" runat="server" CssClass="new-grid" OnPageIndexChanging="gvSubjects_PageIndexChanging"
                                                                            OnSelectedIndexChanging="gvSubjects_SelectedIndexChanging" AutoGenerateColumns="False"
                                                                            OnRowDataBound="gvSubjects_RowDataBound" RowHoverTitle="click Interest to edit" AllowCustomPaging="true"
                                                                            RowHoverCssClass="HoverRow" GridContainer="tdSubjects" ShowFooter="true" AllowPaging="True"
                                                                            DataKeyNames="SERIAL" meta:resourcekey="gvSubjectsResource1">
                                                                            <PagerSettings LastPageImageUrl="~/App_Themes/Images/last.gif" PreviousPageImageUrl="~/App_Themes/Images/prev.gif"
                                                                                FirstPageImageUrl="~/App_Themes/Images/First.gif" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                                                Mode="NextPreviousFirstLast"></PagerSettings>
                                                                             <FooterStyle CssClass="new-grid" />
                                                                              <Columns>
                                                                                <asp:BoundField>
                                                                                    <ItemStyle Width="2%" />
                                                                                    <HeaderStyle Width="2%" />
                                                                                    <FooterStyle Width="2%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="SERIAL" HeaderText="Serial" meta:resourcekey="BoundSERIALResource">
                                                                                    <ItemStyle Width="5%"></ItemStyle>
                                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                                    <FooterStyle Width="5%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="SubjectPath" HeaderText="Interest" meta:resourcekey="BoundSubjectPathResource">
                                                                                    <ItemStyle Width="30%"></ItemStyle>
                                                                                    <HeaderStyle Width="30%"></HeaderStyle>
                                                                                    <FooterStyle Width="30%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:TemplateField HeaderText="CLASS" meta:resourcekey="TemplateFieldResource1">
                                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <ItemTemplate>
                                                                                        <%# Eval("Class." + this.GetName)%>
                                                                                    </ItemTemplate>
                                                                                    <FooterStyle Width="10%"></FooterStyle>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Policy Type" meta:resourcekey="TemplateFieldResource2">
                                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <ItemTemplate>
                                                                                        <%# Eval("PolicyType." + this.GetName) %>
                                                                                    </ItemTemplate>
                                                                                    <FooterStyle Width="10%"></FooterStyle>
                                                                                </asp:TemplateField>
                                                                                <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EFFECTIVE_DATE"
                                                                                    HeaderText="Effective Date" meta:resourcekey="BoundEFFECTIVE_DATEResource">
                                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                                    <FooterStyle Width="12%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="CurrencyBoundFieldResource">
                                                                                    <HeaderStyle Width="7%"></HeaderStyle>
                                                                                    <ItemStyle Width="7%"></ItemStyle>
                                                                                    <FooterStyle Width="7%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="SumInsuredFormatted" HeaderText="Sum Insured" meta:resourcekey="BoundSumInsuredFormattedResource">
                                                                                    <ItemStyle Width="12%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                                    <FooterStyle Width="12%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="GrossPremiumFormatted" HeaderText="Net Premium" meta:resourcekey="BoundGrossPremiumFormattedResource">
                                                                                    <ItemStyle Width="12%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                                    <FooterStyle Width="12%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                            </Columns>
                                                                            <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                        </eska:GridView>
                                                                        <eska:TreeView ID="tvSubjects" runat="server" CssClass="tree" ShowLines="True" PopulateNodesFromClient="False"
                                                                            OnTreeNodePopulate="tvSubjects_TreeNodePopulate" OnSelectedNodeChanged="tvSubjects_SelectedNodeChanged"
                                                                            EnableClientScript="False" TreeContainer="gridSubjects" meta:resourcekey="tvSubjectsResource1">
                                                                            <SelectedNodeStyle BackColor="#FFE0C0"></SelectedNodeStyle>
                                                                        </eska:TreeView>
                                                                        <asp:HiddenField ID="hfTotalSumInsured" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hfTotalPremium" runat="server"></asp:HiddenField>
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
                                    <asp:PostBackTrigger ControlID="ImgBtnExport" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </ContentTemplate>
                    </AJAX:TabPanel>
                    <AJAX:TabPanel runat="server" ID="TpDocumentFees" HeaderText="Document Fees" TabIndex="1"
                        meta:resourcekey="TpDocumentFeesResource">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upDocumentFees" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblDocumentFeesList" runat="server" meta:resourcekey="lblDocumentFeesListResource1">Document Fees</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <asp:LinkButton ID="imgDocumentFeesDelete" OnClick="imgDocumentFeesDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                        <asp:LinkButton ID="imgDocumentFeesAdd" OnClick="imgDocumentFeesAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridDocumentFees,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridDocumentFees,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdDocumentFees">
                                                                    <div id="gridDocumentFees" class="grid-container3" onscroll="GetTreeScrollPosition('gridSubjects')">
                                                                        <eska:GridView ID="gvDocumentFees" runat="server" OnSelectedIndexChanging="gvDocumentFees_SelectedIndexChanging"
                                                                            CssClass="new-grid" OnPageIndexChanging="gvDocumentFees_PageIndexChanging" AutoGenerateColumns="False"
                                                                            OnRowDataBound="gvDocumentFees_RowDataBound" RowHoverTitle="click Document Fees to edit"
                                                                            RowHoverCssClass="HoverRow" ShowCheckBox="true" GridContainer="tdDocumentFees"
                                                                            ShowFooter="true" AllowPaging="True" DataKeyNames="ID" meta:resourcekey="gvDocumentFeesResource1">
                                                                            <PagerSettings LastPageImageUrl="~/App_Themes/Images/last.gif" PreviousPageImageUrl="~/App_Themes/Images/prev.gif"
                                                                                FirstPageImageUrl="~/App_Themes/Images/First.gif" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                                                Mode="NextPreviousFirstLast"></PagerSettings>
                                                                            <FooterStyle CssClass="new-grid" />
                                                                            <Columns>
                                                                                <asp:BoundField>
                                                                                    <ItemStyle Width="2%" />
                                                                                    <HeaderStyle Width="2%" />
                                                                                    <FooterStyle Width="2%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="FEE_TYPE_NAME" HeaderText="Fee Type" meta:resourcekey="FEE_TYPE_NAMEResource">
                                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <FooterStyle Width="10%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="INSRUANCE_CLASS_NAME" HeaderText="Insurance Class" meta:resourcekey="INSRUANCE_CLASS_NAMEResource">
                                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <FooterStyle Width="10%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="POLICY_TYPE_NAME" HeaderText="Policy Type" meta:resourcekey="POLICY_TYPE_NAMEResource">
                                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                                    <FooterStyle Width="12%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="COVER_TYPE_NAME" HeaderText="Cover Type" meta:resourcekey="COVER_TYPE_NAMEResource">
                                                                                    <ItemStyle Width="13%"></ItemStyle>
                                                                                    <HeaderStyle Width="13%"></HeaderStyle>
                                                                                    <FooterStyle Width="13%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="APPLY_ON_NAME" HeaderText="Apply on" meta:resourcekey="APPLY_ON_NAMEResource">
                                                                                    <ItemStyle Width="6%"></ItemStyle>
                                                                                    <HeaderStyle Width="6%"></HeaderStyle>
                                                                                    <FooterStyle Width="6%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="CALCULATE_ON" HeaderText="Calculate On" meta:resourcekey="CALCULATE_ONResource">
                                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                                    <FooterStyle Width="8%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="FEE_CATEGORY" HeaderText="Fee Category" meta:resourcekey="FEE_CATEGORYResource">
                                                                                    <ItemStyle Width="11%"></ItemStyle>
                                                                                    <HeaderStyle Width="11%"></HeaderStyle>
                                                                                    <FooterStyle Width="11%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Curr." meta:resourcekey="CRG_CUR_CODEResource">
                                                                                    <ItemStyle Width="6%"></ItemStyle>
                                                                                    <HeaderStyle Width="6%"></HeaderStyle>
                                                                                    <FooterStyle Width="6%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="FEE_PERCENT" HeaderText="Percent" meta:resourcekey="FEE_PERCENTResource">
                                                                                    <ItemStyle Width="4%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                                    <FooterStyle Width="4%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="FEE_AMOUNT" HeaderText="Amount" meta:resourcekey="FEE_AMOUNT_LCResource">
                                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                                    <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="PREMIUM_AMOUNT" HeaderText="Premium" meta:resourcekey="PREMIUM_AMOUNTResource">
                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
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
                                    <asp:HiddenField ID="hfFeesAmount" runat="server" />
                                </ContentTemplate>
                                <%-- <Triggers>
                            <asp:PostBackTrigger ControlID="imgDocuemntFeesExport" />
                        </Triggers>--%>
                            </asp:UpdatePanel>
                            <asp:UpdatePanel runat="server" ID="upDocumentFeesEntry" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Panel ID="pnlDocumentFeesEntry" runat="server" meta:resourcekey="pnlPolicyPremiumModificationsResource1">
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblDocumentFeesEntry" runat="server" meta:resourcekey="lblDocumentFeesEntryResource1">Document Fees Entry</asp:Label>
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
                                                                <asp:Label runat="server" ID="lblInsuranceClassEntry" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClassEntryResource1">Insruance Class</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox runat="server" AutoPostBack="true" ID="sggInsuranceClassEntry"
                                                                            CssClass="form-control ajax-form-req" OnTextChange="sggInsuranceClassEntry_TextChange" Source="StoredProcedure">
                                                                        </eska:SuggestTextBox>
                                                                        <AJAX:ValidatorCalloutExtender runat="server" ID="vceInsuranceClassEntry" TargetControlID="rfvInsuranceClassEntry">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator runat="server" ID="rfvInsuranceClassEntry" ControlToValidate="sggInsuranceClassEntry"
                                                                            ErrorMessage="Insurance Class is required" ValidationGroup="DocumentFees" meta:resourcekey="rfvInsuranceClassResource1" CssClass="error-control">*
                                                                        </asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblPolicyTypeEntry" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyTypeEntryResource1">Policy Type</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox runat="server" AutoPostBack="true" ID="sggPolicyTypeEntry" CssClass="form-control ajax-form-req"
                                                                            Source="StoredProcedure" OnTextChange="sggPolicyTypeEntry_TextChange">
                                                                        </eska:SuggestTextBox>
                                                                        <AJAX:ValidatorCalloutExtender runat="server" ID="vcePolicyTypeEntry" TargetControlID="rfvPolicyTypeEntry">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator runat="server" ID="rfvPolicyTypeEntry" ControlToValidate="sggPolicyTypeEntry"
                                                                            ErrorMessage="Policy Type is required" ValidationGroup="DocumentFees" meta:resourcekey="rfvPolicyTypeResource1" CssClass="error-control">*
                                                                        </asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblFeeTypeEntry" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFeeTypeEntryResource1">Fee Type</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox runat="server" ID="sggFeeTypeEntry" CssClass="form-control ajax-form-req"
                                                                            Source="StoredProcedure" AutoPostBack="true" OnTextChange="sggFeeTypeEntry_TextChange">
                                                                        </eska:SuggestTextBox>
                                                                        <AJAX:ValidatorCalloutExtender runat="server" CalloutPosition="Left" ID="vceFeeType"
                                                                            TargetControlID="rfvFeeTypeEntry">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator runat="server" ID="rfvFeeTypeEntry" ControlToValidate="sggFeeTypeEntry"
                                                                            ErrorMessage="Fee Type is required" ValidationGroup="DocumentFees" meta:resourcekey="rfvFeeTypeEntryResource1" CssClass="error-control">*
                                                                        </asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblCoverTypeEntry" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCoverTypeEntryResource1">Cover Type</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox runat="server" ID="sggCoverTypeEntry" CssClass="form-control ajax-form" Source="StoredProcedure"
                                                                            Enabled="false" AutoPostBack="true" OnTextChange="sggCoverTypeEntry_TextChange">
                                                                        </eska:SuggestTextBox>
                                                                        <AJAX:ValidatorCalloutExtender runat="server" ID="vceCoverTypeEntry" TargetControlID="rfvCoverTypeEntry">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator runat="server" ID="rfvCoverTypeEntry" ControlToValidate="sggCoverTypeEntry"
                                                                            ErrorMessage="Cover type is required" Enabled="false" ValidationGroup="DocumentFees"
                                                                            meta:resourcekey="rfvCoverTypeEntryResource1" CssClass="error-control">*
                                                                        </asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblFeeAmountEntry" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFeeAmountEntryResource1">Fee Amount</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField runat="server" ID="txtFeeAmountEntry" FieldType="NegativeCurrency"
                                                                            CssClass="form-control form-req"></eska:IntegerField>
                                                                        <AJAX:ValidatorCalloutExtender runat="server" ID="vceFeeAmountEntry" TargetControlID="rfvFeeAmountEntry">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator runat="server" ValidationGroup="DocumentFees" ID="rfvFeeAmountEntry"
                                                                            ControlToValidate="txtFeeAmountEntry" ErrorMessage="Cover type is required" meta:resourcekey="rfvFeeAmountEntryResource1" CssClass="error-control">*
                                                                        </asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblFeePercentEntry" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFeePercentEntryResource1">Fee %</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField runat="server" ID="txtFeePercentEntry" FieldType="Percent" CssClass="form-control form"></eska:IntegerField>
                                                                        <eska:IntegerField runat="server" ID="txtFeePrecentEntryUPR" Visible="False" OnTextChanged="txtFeePrecentEntryUPR_TextChanged" FieldType="Percent"  CssClass="form-control form" AutoPostBack="true"></eska:IntegerField>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblAnnualFeeAmount" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAnnualFeeAmountResource1">Annual Fee Amount LC</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField runat="server" ID="txtAnnoualFeeAmountEntry" FieldType="NegativeCurrency"
                                                                            CssClass="form-control form-des" ReadOnly="true"></eska:IntegerField>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblFeeCategory" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFeeCategoryResource1">Fee Category</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox runat="server" ID="txtFeeCategory" CssClass="form-control form-des"
                                                                            ReadOnly="true"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="box-footer">
                                                        <asp:CheckBox runat="server" ID="chkManual" AutoPostBack="true" Text="Is Manual" CssClass="lst-check checkbox-inline"
                                                            OnCheckedChanged="chkManual_CheckedChanged" Checked="false" meta:resourcekey="chkManualResource1" />
                                                        <asp:Button ID="btnDocumentFeesSave" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Save"
                                                            ValidationGroup="DocumentFees" meta:resourcekey="btnDocumentFeesSaveResource1"
                                                            OnClick="btnDocumentFeesSave_Click"></asp:Button>
                                                        <asp:Button ID="btnDocumentFeesUpdate" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                                            Text="Update" ValidationGroup="DocumentFees" Visible="False" meta:resourcekey="btnDocumentFeesUpdateResource1"
                                                            OnClick="btnDocumentFeesUpdate_Click"></asp:Button>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- /.box -->
                                        </div>
                                    </asp:Panel>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </ContentTemplate>
                    </AJAX:TabPanel>
                </AJAX:TabContainer>
            </ContentTemplate>
        </asp:UpdatePanel>
        <br />
        <asp:UpdatePanel runat="server" ID="upSubjectCovers" UpdateMode="Always" RenderMode="Inline">
            <ContentTemplate>
                <AJAX:TabContainer runat="server" ID="tpSubjectCovers" ActiveTabIndex="0" AutoPostBack="true"
                    OnActiveTabChanged="tpSubjectCovers_OnActiveTabChanged">
                    <AJAX:TabPanel runat="server" ID="tpInterestCover" HeaderText="Interest Covers Premiums"
                        TabIndex="0" meta:resourcekey="tpInterestCoverResource">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upRiskSubjectsCoversList" RenderMode="Inline"
                                UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblInterestCoversPremiums" runat="server" meta:resourcekey="lblInterestCoversPremiumsResource1">Interest Covers Premiums</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <asp:CheckBox ID="cbDeleteAllPremiums" CssClass=" lst-check checkbox-inline" runat="server" Text="Apply to all"
                                                            ToolTip="Delete the selected Interest Premiums in all Interests having the same interest type"
                                                            meta:resourcekey="cbDeleteAllPremiumsResource" />
                                                        <asp:LinkButton ID="ImgBtnSubjectsCoversDelete" OnClick="ImgBtnSubjectsCoversDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                        <asp:LinkButton ID="ImgBtnSubjectsCoversAdd" OnClick="ImgBtnSubjectsCoversAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                        <asp:LinkButton ID="imgExportCoverPrem" OnClick="imgExportCoverPrem_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridSubjectsCovers,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridSubjectsCovers,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdSubjectsCovers">
                                                                    <div id="gridSubjectsCovers" class="grid-container3">
                                                                        <!-- Edit DataGrid -->
                                                                        <eska:GridView ID="gvSubjectsCovers" runat="server" CssClass="new-grid" DataKeyNames="ID"
                                                                            GridContainer="tdSubjectsCovers" RowHoverCssClass="HoverRow" RowHoverTitle="clickcover to edit"
                                                                            OnSelectedIndexChanging="gvSubjectsCovers_SelectedIndexChanging" OnPageIndexChanging="gvSubjectsCovers_PageIndexChanging"
                                                                            OnRowDataBound="gvSubjectsCovers_RowDataBound" ShowFooter="True" AllowPaging="false"
                                                                            AutoGenerateColumns="False" ShowCheckBox="true" meta:resourcekey="gvSubjectsCoversResource1"
                                                                        PageSize="100">
                                                                              <FooterStyle CssClass="new-grid" />

                                                                            <Columns>
                                                                                <asp:BoundField>
                                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                                    <FooterStyle Width="2%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="SERIAL" HeaderText="Serial" meta:resourcekey="BoundSERIALResource2">
                                                                                    <ItemStyle Width="3%"></ItemStyle>
                                                                                    <HeaderStyle Width="3%"></HeaderStyle>
                                                                                    <FooterStyle Width="3%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:TemplateField HeaderText="Interest Type" meta:resourcekey="TemplateFieldResource3">
                                                                                    <ItemStyle Width="7%"></ItemStyle>
                                                                                    <HeaderStyle Width="7%"></HeaderStyle>
                                                                                    <ItemTemplate>
                                                                                        <%#Eval("Subject.SubjectType."+this.GetName) %>
                                                                                    </ItemTemplate>
                                                                                    <FooterStyle Width="7%"></FooterStyle>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Interest" meta:resourcekey="TemplateFieldResource4">
                                                                                    <ItemStyle Width="13%"></ItemStyle>
                                                                                    <HeaderStyle Width="13%"></HeaderStyle>
                                                                                    <ItemTemplate>
                                                                                        <%#Eval("Subject.SubjectPath") %>
                                                                                    </ItemTemplate>
                                                                                    <FooterStyle Width="13%"></FooterStyle>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Cover Type" meta:resourcekey="TemplateFieldResource5">
                                                                                    <ItemStyle Width="6%"></ItemStyle>
                                                                                    <HeaderStyle Width="6%"></HeaderStyle>
                                                                                    <ItemTemplate>
                                                                                        <%#Eval("CoverType."+this.GetName) %>
                                                                                    </ItemTemplate>
                                                                                    <FooterStyle Width="6%"></FooterStyle>
                                                                                </asp:TemplateField>
                                                                                <asp:BoundField DataField="SubLimitFormated" HeaderText="Sub Limit" meta:resourcekey="BoundSubLimitFormatedResource">
                                                                                    <ItemStyle Width="4%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                                    <FooterStyle Width="4%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <%--  <asp:BoundField DataField="AggregateLimitFormated" HeaderText="Agg. Limit" meta:resourcekey="BoundAggregateLimitFormatedResource">
                                                                                    <ItemStyle Width="4%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                                    <FooterStyle Width="4%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>--%>                                                                                
                                                                                <asp:BoundField DataField="PREMIUM_RATE" HeaderText="Rate%" meta:resourcekey="BoundPREMIUM_RATEResource">
                                                                                    <ItemStyle Width="4%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                                    <FooterStyle Width="4%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="CoverCurrencyBoundFieldResource">
                                                                                    <HeaderStyle Width="5%" HorizontalAlign="Right"></HeaderStyle>
                                                                                    <ItemStyle Width="5%"></ItemStyle>
                                                                                    <FooterStyle Width="5%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="SuminsuredFormated" HeaderText="Suminsured" meta:resourcekey="BoundSuminsuredFormatedResource">
                                                                                    <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                                    <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="ManualPremiumFormated" HeaderText="Manual Premium" meta:resourcekey="ManualPremiumFormatedResource">
                                                                                    <ItemStyle Width="6%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="6%"></HeaderStyle>
                                                                                    <FooterStyle Width="6%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="PremiumAmountFormated" HeaderText="Gross Premium" meta:resourcekey="BoundPremiumAmountFormatedResource">
                                                                                    <ItemStyle Width="7%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="7%"></HeaderStyle>
                                                                                    <FooterStyle Width="7%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="NetPremiumFormated" HeaderText="Net Premium" meta:resourcekey="BoundNetPremiumFormatedResource">
                                                                                    <ItemStyle Width="7%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="7%"></HeaderStyle>
                                                                                    <FooterStyle Width="7%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="AGT_COMM_PER" HeaderText="Agent Comm %" meta:resourcekey="BoundAgentCommPercentResource">
                                                                                    <ItemStyle Width="4%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="4%"></HeaderStyle>
                                                                                    <FooterStyle Width="4%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="AGT_COMM_AMT" HeaderText="Agent Comm Amt" meta:resourcekey="BoundAgentCommAmountResource">
                                                                                    <ItemStyle Width="11%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="11%"></HeaderStyle>
                                                                                    <FooterStyle Width="11%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="EXCESS_PER" HeaderText="Ded. %" meta:resourcekey="BoundEXCESS_PER2Resource">
                                                                                    <ItemStyle Width="3%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="3%"></HeaderStyle>
                                                                                    <FooterStyle Width="3%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:TemplateField HeaderText="Min Ded. Amount" meta:resourcekey="BoundMIN_EXCESS_AMOTResource">
                                                                                    <ItemStyle Width="5%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                                    <ItemTemplate>
                                                                                        <%# Eval("MIN_EXCESS_AMT") != null ? Convert.ToDecimal(Eval("MIN_EXCESS_AMT")).ToString(CurrencyFormat) : string.Empty%>
                                                                                    </ItemTemplate>
                                                                                    <FooterStyle Width="5%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Max Ded. Amount" meta:resourcekey="BoundMAX_EXCESS_AMTResource">
                                                                                    <ItemStyle Width="5%" HorizontalAlign="center"></ItemStyle>
                                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                                    <ItemTemplate>
                                                                                        <%# Eval("MAX_EXCESS_AMT") != null ? Convert.ToDecimal( Eval("MAX_EXCESS_AMT")).ToString(CurrencyFormat) : string.Empty %>
                                                                                    </ItemTemplate>
                                                                                    <FooterStyle Width="5%" HorizontalAlign="center"></FooterStyle>
                                                                                </asp:TemplateField>
                                                                            </Columns>
                                                                            <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                        </eska:GridView>

                                                                        <asp:HiddenField ID="hfTotalManualPremium" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hfTotalGrossPremium" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hfTotalNetPremuim" runat="server" />
                                                                        <asp:HiddenField ID="hfAnnualAmount" runat="server" />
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
                                    <asp:PostBackTrigger ControlID="imgExportCoverPrem" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </ContentTemplate>
                    </AJAX:TabPanel>
                    <AJAX:TabPanel ID="tpDeductiblePremium" runat="server" HeaderText="Interest Non-Premium Covers"
                        TabIndex="1" meta:resourcekey="tpDeductiblePremiumResource">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upDeductiblePremium" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblInterestNonPremiumCovers" runat="server" meta:resourcekey="lblInterestNonPremiumCoversResource1">Interest Non-Premium Covers</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <asp:CheckBox ID="cbDeleteAllDeductibles" CssClass=" lst-check checkbox-inline" runat="server" Text="Apply to all"
                                                            ToolTip="Delete the selected Interest Deductibles in all Interests having the same interest type"
                                                            meta:resourcekey="cbDeleteAllDeductiblesResource1" />
                                                        <asp:LinkButton ID="ImgBtnDeductibleDelete" OnClick="ImgBtnDeductibleDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                        <asp:LinkButton ID="ImgBtnDeductibleAdd" OnClick="ImgBtnDeductibleAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                        <asp:LinkButton ID="imgBtnExportDeductibles" OnClick="imgBtnExportDeductibles_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divDeductibles,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divDeductibles,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdDeductibles">
                                                                    <div id="divDeductibles" class="grid-container3">
                                                                        <!-- Edit DataGrid -->
                                                                        <eska:GridView ID="gvDeductibles" runat="server" CssClass="new-grid" DataKeyNames="ID"
                                                                            AllowPaging="False" ShowCheckBox="True" GridContainer="tdDeductibles" RowHoverCssClass="HoverRow"
                                                                            RowHoverTitle="click Deductible to edit" OnPageIndexChanging="gvDeductibles_PageIndexChanging"
                                                                            OnSelectedIndexChanging="gvDeductibles_SelectedIndexChanging" AutoGenerateColumns="False"
                                                                            meta:resourcekey="gvDeductiblesResource1" PageSize="100">
                                                                            <Columns>
                                                                                <asp:BoundField>
                                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="SERIAL" HeaderText="Serial" meta:resourcekey="BoundSERIALResource">
                                                                                    <ItemStyle Width="8%"></ItemStyle>
                                                                                    <HeaderStyle Width="8%"></HeaderStyle>
                                                                                </asp:BoundField>
                                                                                <asp:TemplateField HeaderText="Interest Type" meta:resourcekey="TemplateFieldResource6">
                                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <ItemTemplate>
                                                                                        <%#Eval("Subject.SubjectType."+this.GetName) %>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Interest" meta:resourcekey="TemplateFieldResource7">
                                                                                    <ItemStyle Width="16%"></ItemStyle>
                                                                                    <HeaderStyle Width="16%"></HeaderStyle>
                                                                                    <ItemTemplate>
                                                                                        <%#Eval("Subject.SubjectPath") %>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Cover Type" meta:resourcekey="TemplateFieldResource8">
                                                                                    <ItemStyle Width="16%"></ItemStyle>
                                                                                    <HeaderStyle Width="16%"></HeaderStyle>
                                                                                    <ItemTemplate>
                                                                                        <%#Eval("CoverType."+this.GetName) %>
                                                                                    </ItemTemplate>
                                                                                </asp:TemplateField>
                                                                                <asp:BoundField DataField="EXCESS_PER" HeaderText="Deductible %" meta:resourcekey="BoundEXCESS_PERResource">
                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="MIN_EXCESS_AMT" HeaderText="Min Deductible Amount" meta:resourcekey="BoundMIN_EXCESS_AMTResource">
                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="MAX_EXCESS_AMT" HeaderText="Max Deductible Amount" meta:resourcekey="MaxDeductibleResource18">
                                                                                    <ItemStyle Width="9%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="9%"></HeaderStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="SubLimitFormated" HeaderText="Sub Limit" meta:resourcekey="BoundSubLimitFormatedResource">
                                                                                    <ItemStyle Width="9%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="9%"></HeaderStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="AggregateLimitFormated" HeaderText="Aggregate" meta:resourcekey="BoundAggregateLimitFormatedResource1">
                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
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
                                    <asp:PostBackTrigger ControlID="imgBtnExportDeductibles" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </ContentTemplate>
                    </AJAX:TabPanel>
                    <AJAX:TabPanel runat="server" ID="tpDiscounts" HeaderText="Interest Discounts" TabIndex="3"
                        meta:resourcekey="tpDiscountsResource">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upDiscounts" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblInterestDiscounts" runat="server" meta:resourcekey="lblInterestDiscountsResource1">Interest Discounts</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <asp:CheckBox ID="cbDeleteAllDiscounts" CssClass="lst-check checkbox-inline" runat="server" Text="Apply to all"
                                                            ToolTip="Delete the selected Interest Discounts in all Interests having the same interest type"
                                                            meta:resourcekey="cbDeleteAllDiscountsResource1" />
                                                        <asp:LinkButton ID="imgbtnDeleteDiscount" OnClick="imgbtnDeleteDiscount_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                        <asp:LinkButton ID="imgbtnAddDiscount" OnClick="imgbtnAddDiscount_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                        <asp:LinkButton ID="imgExportDiscount" OnClick="imgExportDiscount_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divDiscounts,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divDiscounts,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdDiscounts">
                                                                    <div id="divDiscounts" class="grid-container3">
                                                                        <asp:HiddenField ID="hfTotalDiscountAmount" runat="server" />
                                                                        <asp:HiddenField ID="hfTotalCalculatedAmount" runat="server"></asp:HiddenField>
                                                                        <eska:GridView ID="gvDiscounts" runat="server" CssClass="new-grid" AutoGenerateColumns="False"
                                                                            ShowCheckBox="True" RowHoverTitle="click Discounts to edit" RowHoverCssClass="HoverRow"
                                                                            GridContainer="tdDiscounts" AllowPaging="True" DataKeyNames="ID" ShowFooter="True"
                                                                            OnRowDataBound="gvDiscounts_RowDataBound" OnPageIndexChanging="gvDiscounts_PageIndexChanging"
                                                                            OnSelectedIndexChanging="gvDiscounts_SelectedIndexChanging" meta:resourcekey="gvDiscountsResource1">
                                                                            <Columns>
                                                                                <asp:BoundField>
                                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                                    <FooterStyle Width="2%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="DISCOUNT_TYPE_NAME" HeaderText="Discount Type" meta:resourcekey="BoundDISCOUNT_TYPE_NAMEResource">
                                                                                    <ItemStyle Width="25%"></ItemStyle>
                                                                                    <HeaderStyle Width="25%"></HeaderStyle>
                                                                                    <FooterStyle Width="25%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="SUBJECT_PATH" HeaderText="Interest" meta:resourcekey="BoundSUBJECT_PATHResource">
                                                                                    <ItemStyle Width="25%"></ItemStyle>
                                                                                    <HeaderStyle Width="25%"></HeaderStyle>
                                                                                    <FooterStyle Width="25%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="DiscountCurrencyBoundFieldResource">
                                                                                    <HeaderStyle Width="9%"></HeaderStyle>
                                                                                    <ItemStyle Width="9%" HorizontalAlign="left"></ItemStyle>
                                                                                    <FooterStyle Width="9%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="DISCOUNT_PERCENT" HeaderText="Discount %" meta:resourcekey="BoundDISCOUNT_PERCENTResource">
                                                                                    <ItemStyle Width="13%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="13%"></HeaderStyle>
                                                                                    <FooterStyle Width="13%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="DISCOUNT_AMOUNT" HeaderText="Discount Amount LC" meta:resourcekey="BoundDISCOUNT_AMOUNTResource">
                                                                                    <ItemStyle Width="13%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="13%"></HeaderStyle>
                                                                                    <FooterStyle Width="13%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="AMMOUNT" HeaderText="Calculated Amount" meta:resourcekey="BoundAMMOUNTResource">
                                                                                    <ItemStyle Width="13%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="13%"></HeaderStyle>
                                                                                    <FooterStyle Width="13%" HorizontalAlign="Right"></FooterStyle>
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
                                    <asp:PostBackTrigger ControlID="imgExportDiscount" />
                                </Triggers>
                            </asp:UpdatePanel>
                            <asp:UpdatePanel runat="server" ID="upDiscountEntry" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Panel ID="pnlDiscountEntry" runat="server" Visible="False" meta:resourcekey="pnlDiscountEntryResource1">
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblInterestDiscountsEntry" runat="server" meta:resourcekey="lblInterestDiscountsEntryResource1">Interest Discounts Entry</asp:Label>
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
                                                                <asp:Label ID="lblInterest_InterestDiscountsEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInterest_InterestDiscountsEntryResource1">Interest</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox ID="SggTxtDiscountSubject" runat="server" CssClass="form-control ajax-form-req"
                                                                            Source="StoredProcedure" DataValueField="SERIAL" DataTextField="SERIAL,NAME"
                                                                            AutoPostBack="True" OnTextChange="SggTxtDiscountSubject_TextChange" DataTable=""
                                                                            FilterBy="" FilterMode="AnyWhere" meta:resourcekey="SggTxtDiscountSubjectResource1"
                                                                            OnChange="" OrderBy="" SQLQuery="" />
                                                                        <asp:RequiredFieldValidator
                                                                            ID="rfvDiscountSubject" runat="server" ErrorMessage="Interest is required" ValidationGroup="DiscountEntry"
                                                                            ControlToValidate="SggTxtDiscountSubject" meta:resourcekey="rfvDiscountSubjectResource1" CssClass="error-control">*</asp:RequiredFieldValidator><AJAX:ValidatorCalloutExtender
                                                                                ID="vceDiscountSubject" runat="server" TargetControlID="rfvDiscountSubject" Enabled="True" />
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblDiscountType_InterestDiscountsEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDiscountType_InterestDiscountsEntryResource1">Discount Type</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox ID="SggTxtDiscountType" runat="server" CssClass="form-control ajax-form-req"
                                                                            Source="StoredProcedure" DataValueField="ID" DataTextField="ID,NAME" AutoPostBack="true" OnTextChange="SggTxtDiscountType_TextChange" DataTable=""
                                                                            FilterBy="" FilterMode="AnyWhere" meta:resourcekey="SggTxtDiscountTypeResource1"
                                                                            OnChange="" OrderBy="" SQLQuery="" />
                                                                        <asp:RequiredFieldValidator
                                                                            ID="rfvDiscountType" runat="server" ErrorMessage="Discount Type is required"
                                                                            ValidationGroup="DiscountEntry" ControlToValidate="SggTxtDiscountType" meta:resourcekey="rfvDiscountTypeResource1" CssClass="error-control">*</asp:RequiredFieldValidator><AJAX:ValidatorCalloutExtender
                                                                                ID="vceDiscountType" runat="server" TargetControlID="rfvDiscountType" Enabled="True" />

                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblDiscount_InterestDiscountsEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDiscount_InterestDiscountsEntryResource1">Discount %</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField ID="txtDiscountPer" FieldType="Percent" CssClass="form-control form"
                                                                            runat="server" meta:resourcekey="txtDiscountPerResource1"></eska:IntegerField>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblDiscountAmount" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDiscountAmountResource1">Discount Amount</asp:Label>
                                                                <asp:HiddenField ID="hfNetPremium" runat="server" />
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField ID="txtDiscountAmountEntry" FieldType="Currency" CssClass="form-control form"
                                                                            Text="0" runat="server" meta:resourcekey="txtDiscountAmountEntryResource1"></eska:IntegerField>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblCalculatedDiscountAmount" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCalculatedDiscountAmountResource1">Calculated Amount</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtCalculatedDiscountAmount" CssClass="form-control form-des" ReadOnly="True"
                                                                            TabIndex="-1" runat="server" meta:resourcekey="txtCalculatedDiscountAmountResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblCalculatedDiscountAmountLC" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCalculatedDiscountAmountLCResource1">Calculated Amount LC</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtCalculatedDiscountAmountLC" CssClass="form-control form-des" ReadOnly="True"
                                                                            TabIndex="-1" runat="server" meta:resourcekey="txtCalculatedDiscountAmountLCResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="box-footer">
                                                        <asp:CheckBox ID="cbApplyDiscountToAll" Text="Apply to all" ToolTip="Apply this change to all interests having the same interest type"
                                                            runat="server" meta:resourcekey="cbApplyDiscountToAllResource1" CssClass="lst-check checkbox-inline" />
                                                        <asp:Button ID="btnSaveDiscount" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Save"
                                                            ValidationGroup="DiscountEntry" OnClick="btnSaveDiscount_Click" meta:resourcekey="btnSaveDiscountResource1"></asp:Button>
                                                        <asp:Button ID="btnUpdateDiscount" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Update"
                                                            ValidationGroup="DiscountEntry" Visible="False" OnClick="btnUpdateDiscount_Click"
                                                            meta:resourcekey="btnUpdateDiscountResource1"></asp:Button>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- /.box -->
                                        </div>
                                    </asp:Panel>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </ContentTemplate>
                    </AJAX:TabPanel>
                    <AJAX:TabPanel runat="server" ID="tpInterestLoadingAndDiscount" HeaderText="Loading & Discount"
                        TabIndex="2" meta:resourcekey="tpInterestLoadingAndDiscountResource1">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upInterestLoadingAndDiscount" RenderMode="Inline"
                                UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <!-- /.box-header -->
                                            <div class="box-body">
                                                <div class="row form-row">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblIntrestName" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblIntrestNameResource1">Intrest Name</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtIntrestName" runat="server" CssClass="form-control form-des"
                                                                    ReadOnly="True"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblLoadingTypeResource1">Type</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:DropDownList ID="ddlType" runat="server" AutoPostBack="True" CssClass="form-control form-req"
                                                                    OnSelectedIndexChanged="ddlType_SelectedIndexChanged">
                                                                </asp:DropDownList>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4" id="tdApplyToAllInterest" runat="server">
                                                        <asp:CheckBox ID="chkApplyToAllInterest" Checked="false" CssClass="lst-check checkbox-inline"
                                                            runat="server" Text="Apply to all interest" resourcekey="chkApplyToAllInterestResource1" />
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- /.box -->
                                        </div>
                                    </div>
                                    <asp:Panel ID="pnlLoadingDetails" runat="server">
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblLoadingDetails" runat="server" meta:resourcekey="lblLoadingDetailsResource1">Loading & Discount Details</asp:Label>
                                                            </span>
                                                        </h3>
                                                        <div class="box-tools pull-right">
                                                            <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divLoadingDetails,30);"><i class="fa fa-plus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divLoadingDetails,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                        </div>
                                                    </div>
                                                    <!-- /.box-header -->
                                                    <div class="box-body">
                                                        <div class="dataTables_wrapper">
                                                            <div class="row">
                                                                <div class="col-sm-12 table-responsive">
                                                                    <div id="tdLoadingDetails">
                                                                        <div id="divLoadingDetails" class="grid-container3">
                                                                            <!-- Servey Details DataGrid -->
                                                                            <eska:GridView ID="gvLoadingDetails" runat="server" AutoGenerateColumns="False" CssClass="new-grid"
                                                                                DataKeyNames="ID,GST_ELM_ID" GridContainer="tdLoadingDetails" RowHoverCssClass="HoverRow"
                                                                                RowHoverTitle="Click to edit loading details" OnRowDataBound="gvLoadingDetails_RowDataBound" LinkableRows="false">
                                                                                <Columns>
                                                                                    <asp:BoundField>
                                                                                        <ItemStyle Width="2%"></ItemStyle>
                                                                                        <HeaderStyle Width="2%"></HeaderStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="Serial" meta:resourcekey="TFieldLoadingSerialResource">
                                                                                        <ItemTemplate>
                                                                                            <%#Eval("SURVEY_ORDER")%>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle Width="5%"></ItemStyle>
                                                                                        <HeaderStyle Width="5%"></HeaderStyle>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Element" meta:resourcekey="TFieldLoadingElementResource">
                                                                                        <ItemTemplate>
                                                                                            <%#Eval("ELEMENT_NAME")%>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle Width="25%"></ItemStyle>
                                                                                        <HeaderStyle Width="25%"></HeaderStyle>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Choice" meta:resourcekey="TFieldLoadingChoiceResource">
                                                                                        <ItemTemplate>
                                                                                            <eska:DropDownList runat="server" ID="ddlChoice" CssClass="form-control form"
                                                                                                AddEmptyItem="true" AutoPostBack="True" CauseValidation="false" OnSelectedIndexChanged="ddlChoice_SelectedIndexChanged">
                                                                                            </eska:DropDownList>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle Width="38%"></ItemStyle>
                                                                                        <HeaderStyle Width="38%"></HeaderStyle>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Factor" meta:resourcekey="TFieldLoadingFactorResource">
                                                                                        <ItemTemplate>
                                                                                            <%#Eval("ADJUST_RATE")%>
                                                                                        </ItemTemplate>
                                                                                        <ItemStyle Width="30%" HorizontalAlign="Center"></ItemStyle>
                                                                                        <HeaderStyle Width="30%" HorizontalAlign="Center"></HeaderStyle>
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
                                                    <div class="box-footer">
                                                        <asp:Button ID="btnSaveUpdate" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Save / Update"
                                                            OnClick="btnSaveUpdate_Click" meta:resourcekey="btnSaveUpdateResource" />
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </asp:Panel>
                                </ContentTemplate>
                            </asp:UpdatePanel>
                        </ContentTemplate>
                    </AJAX:TabPanel>
                    <AJAX:TabPanel runat="server" ID="tpLongTerm" HeaderText="Long Term Distribution"
                        TabIndex="4" Enabled="false" meta:resourcekey="tpLongTermResource">
                        <ContentTemplate>
                            <div id="TdLongTermPermiums">
                                <div class="row" id="tdMainLongTermsPremiums">
                                    <div class="col-md-12">
                                        <div class="box box-blue box-solid">
                                            <div class="box-header with-border">
                                                <h3 class="box-title">
                                                    <span>
                                                        <asp:Label ID="lblLongTermsPremiums" runat="server" meta:resourcekey="lblLongTermsPremiumsResource1">Long Terms Premiums</asp:Label></h1>
                                                    </span>
                                                </h3>
                                                <div class="box-tools pull-right">
                                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(DivLongTermsPremiums,30);"><i class="fa fa-plus-square-o"></i></button>
                                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(DivLongTermsPremiums,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                </div>
                                            </div>
                                            <!-- /.box-header -->
                                            <div class="box-body">
                                                <div class="dataTables_wrapper">
                                                    <div class="row">
                                                        <div class="col-sm-12 table-responsive">
                                                            <div id="tdLongTermsPremiums">
                                                                <asp:UpdatePanel runat="server" ID="upLongTermPremiums" UpdateMode="Always">
                                                                    <ContentTemplate>
                                                                        <div id="DivLongTermsPremiums" class="grid-container3">
                                                                            <eska:GridView ID="gvLongTermsPremiums" runat="server" CssClass="new-grid" LinkableRows="false"
                                                                                AutoGenerateColumns="False" ShowCheckBox="False" RowHoverCssClass="HoverRow"
                                                                                GridContainer="tdLongTermsPremiums" DataKeyNames="UW_YEAR" ShowFooter="True"
                                                                                OnRowDataBound="gvLongTermsPremiums_RowDataBound" meta:resourcekey="gvLongTermsPremiumsResource1">
                                                                                <Columns>
                                                                                    <asp:BoundField Visible="false">
                                                                                        <ItemStyle Width="2%"></ItemStyle>
                                                                                        <HeaderStyle Width="2%"></HeaderStyle>
                                                                                        <FooterStyle Width="2%"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="FROM_DATE" DataFormatString="{0:dd-MM-yyyy}" HeaderText="From Date"
                                                                                        meta:resourcekey="LongTermsPremiumsFROM_DATE">
                                                                                        <ItemStyle Width="18%"></ItemStyle>
                                                                                        <HeaderStyle Width="18%"></HeaderStyle>
                                                                                        <FooterStyle Width="18%"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="TO_DATE" DataFormatString="{0:dd-MM-yyyy}" HeaderText="To Date"
                                                                                        meta:resourcekey="LongTermsPremiumsTO_DATE">
                                                                                        <ItemStyle Width="15%"></ItemStyle>
                                                                                        <HeaderStyle Width="15%"></HeaderStyle>
                                                                                        <FooterStyle Width="15%"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="UW_YEAR" HeaderText="UW Year" meta:resourcekey="LongTermsPremiumsUW_YEAR">
                                                                                        <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="10%"></HeaderStyle>
                                                                                        <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="Premium" meta:resourcekey="LongTermsPremiumsPREMIUM_AMOUNT">
                                                                                        <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="10%"></HeaderStyle>
                                                                                        <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                                                        <ItemTemplate>
                                                                                            <eska:IntegerField runat="server" Width="100px" CssClass="form-req" ID="txt_PREMIUM_AMOUNT"
                                                                                                Text='<%# Eval("FORMATED_PREMIUM_AMOUNT")%>' FieldType="Currency" ReadOnly="true"
                                                                                                AutoPostBack="true" OnTextChanged="txt_PREMIUM_AMOUNT_textChanged"></eska:IntegerField>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Exrate" meta:resourcekey="LongTermsPremiumsExrate">
                                                                                        <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="10%"></HeaderStyle>
                                                                                        <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                                                        <ItemTemplate>
                                                                                            <asp:HiddenField runat="server" ID="hfExrate" Value='<%# Eval("EXRATE")%>' />
                                                                                            <%# Eval("EXRATE")%>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Premium LC" meta:resourcekey="LongTermsPremiumsPREMIUM_AMOUNT_LC">
                                                                                        <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="10%"></HeaderStyle>
                                                                                        <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                                                        <ItemTemplate>
                                                                                            <eska:IntegerField runat="server" Width="100px" CssClass="form-des" ID="txt_PREMIUM_AMOUNT_LC"
                                                                                                ReadOnly="true" FieldType="Percent" Text='<%# Eval("FORMATED_PREMIUM_AMOUNT_LC")%>'></eska:IntegerField>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Reinsured" meta:resourcekey="LongTermsPremiums">
                                                                                        <ItemStyle Width="10%"></ItemStyle>
                                                                                        <HeaderStyle Width="10%"></HeaderStyle>
                                                                                        <FooterStyle Width="10%"></FooterStyle>
                                                                                        <ItemTemplate>
                                                                                            <asp:CheckBox runat="server" Width="23px" Enabled="false" ID="cbIsReinsured" Checked='<%#Convert.ToBoolean(Eval("IS_REINSURED"))%>'></asp:CheckBox>
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField>
                                                                                        <ItemStyle Width="15%"></ItemStyle>
                                                                                        <HeaderStyle Width="15%"></HeaderStyle>
                                                                                        <FooterStyle Width="15%"></FooterStyle>
                                                                                        <ItemTemplate>
                                                                                            <asp:Button CommandName="btn_Viewinfo" OnClick="btn_Viewinfo_Click"
                                                                                                CssClass="btn btn-primary btn-xs" runat="server" ID="btn_Viewinfo" Text="Select" meta:resourcekey="btn_ViewinfoResource" />
                                                                                        </ItemTemplate>
                                                                                    </asp:TemplateField>
                                                                                </Columns>
                                                                                <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                            </eska:GridView>
                                                                            <asp:HiddenField ID="hfPremium_Amount_LC" runat="server"></asp:HiddenField>
                                                                            <asp:HiddenField ID="hfPremium_Amount" runat="server"></asp:HiddenField>
                                                                        </div>
                                                                    </ContentTemplate>
                                                                </asp:UpdatePanel>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="box-footer" id="tdUpdateManual" runat="server" visible="false">
                                                <asp:CheckBox ID="cbUpdateManual" runat="server" Text="Manual Distribution" AutoPostBack="true" CssClass="lst-check checkbox-inline"
                                                    OnCheckedChanged="cbUpdateManual_CheckedChanged" meta:resourcekey="cbUpdateManualResource1"></asp:CheckBox>
                                                <asp:Button ID="btnUpdateLongTermsPremiums" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                                    Text="Update" OnClick="btnUpdateLongTermsPremiums_Click" ValidationGroup="Save"
                                                    meta:resourcekey="btnUpdatePremiumResource1" />
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="row" id="LongTermDistribution">
                                    <div class="col-md-12">
                                        <div class="box box-blue box-solid">
                                            <div class="box-header with-border">
                                                <h3 class="box-title">
                                                    <span>
                                                        <asp:Label ID="lblLongTermDistribution" runat="server" meta:resourcekey="LongTermDistributionResource1">Long Term Distribution</asp:Label>
                                                    </span>
                                                </h3>
                                                <div class="box-tools pull-right">
                                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(DivLongTermDistribution,30);"><i class="fa fa-plus-square-o"></i></button>
                                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(DivLongTermDistribution,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                </div>
                                            </div>
                                            <!-- /.box-header -->
                                            <div class="box-body">
                                                <div class="dataTables_wrapper">
                                                    <div class="row">
                                                        <div class="col-sm-12 table-responsive">
                                                            <div id="tdLongTermDistribution">
                                                                <div id="DivLongTermDistribution" class="grid-container3">
                                                                    <eska:GridView ID="gvLongTermDistribution" runat="server" AutoGenerateColumns="False"
                                                                        OnRowDataBound="gvLongTermDistribution_RowDataBound" CssClass="new-grid" DataKeyNames="ID"
                                                                        GridContainer="tdLongTermDistribution" LinkableRows="false" meta:resourcekey="gvLongTermDistributionResource1"
                                                                        RowHoverCssClass="HoverRow" ShowFooter="true">
                                                                        <Columns>
                                                                            <asp:BoundField>
                                                                                <ItemStyle Width="2%"></ItemStyle>
                                                                                <HeaderStyle Width="2%"></HeaderStyle>
                                                                                <FooterStyle Width="2%"></FooterStyle>
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="COVER" HeaderText="Cover" meta:resourcekey="LongTermsPremiumsCOVER">
                                                                                <ItemStyle Width="30%"></ItemStyle>
                                                                                <HeaderStyle Width="30%"></HeaderStyle>
                                                                                <FooterStyle Width="30%"></FooterStyle>
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="FORMATED_NET_PREMIUM" HeaderText="Net Premium" meta:resourcekey="LongPremDetails_NetPremium">
                                                                                <ItemStyle Width="24%" HorizontalAlign="Right"></ItemStyle>
                                                                                <HeaderStyle Width="24%"></HeaderStyle>
                                                                                <FooterStyle Width="24%" HorizontalAlign="Right"></FooterStyle>
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="EXRATE" HeaderText="Ex-Rate" meta:resourcekey="LongPremDetails_EXRATE">
                                                                                <ItemStyle Width="20%" HorizontalAlign="Right"></ItemStyle>
                                                                                <HeaderStyle Width="20%"></HeaderStyle>
                                                                                <FooterStyle Width="20%" HorizontalAlign="Right"></FooterStyle>
                                                                            </asp:BoundField>
                                                                            <asp:BoundField DataField="FORMATED_NET_PREMIUM_LC" HeaderText="Net Premium LC" meta:resourcekey="LongPremDetails_NetPremiumLc">
                                                                                <ItemStyle Width="24%" HorizontalAlign="Right"></ItemStyle>
                                                                                <HeaderStyle Width="24%"></HeaderStyle>
                                                                                <FooterStyle Width="24%" HorizontalAlign="Right"></FooterStyle>
                                                                            </asp:BoundField>
                                                                        </Columns>
                                                                        <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                    </eska:GridView>
                                                                    <asp:HiddenField ID="hfDetailsNetPremium" runat="server"></asp:HiddenField>
                                                                    <asp:HiddenField ID="hfDetailsNetPremiumLC" runat="server"></asp:HiddenField>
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
                    </AJAX:TabPanel>
                </AJAX:TabContainer>
            </ContentTemplate>
        </asp:UpdatePanel>
        <br />
        <asp:UpdatePanel runat="server" ID="upPolicyPremiumModifications" RenderMode="Inline"
            UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnlPolicyPremiumModifications" runat="server" meta:resourcekey="pnlPolicyPremiumModificationsResource1">
                    <AJAX:TabContainer runat="server" ID="tcCoverEntryAndDiscount" ActiveTabIndex="0">
                        <AJAX:TabPanel ID="tpCoverEntry" HeaderText="Interest Covers Entry" TabIndex="0"
                            runat="server" meta:resourcekey="tpCoverEntrytResource">
                            <ContentTemplate>
                                <div class="row">
                                    <div class="col-md-12">
                                        <div class="box box-blue box-solid">
                                            <div class="box-header with-border">
                                                <h3 class="box-title">
                                                    <span>
                                                        <asp:Label ID="lbl_PremiumModifications" runat="server" meta:resourcekey="lbl_PremiumModificationsResource1">Interest Covers Entry</asp:Label>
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
                                                        <asp:Label ID="lblSerial_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSerial_PremiumModificationsResource1">Serial</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtSerial" TabIndex="-1" runat="server" ReadOnly="True" CssClass="form-control form-des"
                                                                    meta:resourcekey="txtSerialResource1"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblInterest" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInterestResource1">Interest</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtSubject" TabIndex="-1" runat="server" ReadOnly="True" CssClass="form-control form-des"
                                                                    meta:resourcekey="txtSubjectResource1"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblExRate_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblExRate_PremiumModificationsResource1">Ex - Rate</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <uc1:Currency ID="curExRate" runat="server" CurrencyRequired="false" CssClass="form-control form-des"
                                                                    ReadOnly="true" />
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblCoverType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCoverTypeResource1">Cover Type</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:DropDownList ID="ddlCoverType" runat="server" CssClass="form-control form-req"
                                                                    AutoPostBack="True" OnSelectedIndexChanged="ddlCoverType_SelectedIndexChanged"
                                                                    meta:resourcekey="ddlCoverTypeResource1">
                                                                </eska:DropDownList>
                                                                <AJAX:ValidatorCalloutExtender ID="vceCoverType" runat="server" TargetControlID="rfvCoverType"
                                                                    Enabled="True">
                                                                </AJAX:ValidatorCalloutExtender>
                                                                <asp:RequiredFieldValidator ID="rfvCoverType" runat="server" ErrorMessage="Cover Type is required"
                                                                    ControlToValidate="ddlCoverType" ValidationGroup="Save" meta:resourcekey="rfvCoverTypeResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblSubLimit" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSubLimitResource1">Sub Limit</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtAnyOneLoss" runat="server" CssClass="form-control form-req"
                                                                    AcceptDecimalPoint="True" AutoFormat="True" FieldType="NegativeCurrency" meta:resourcekey="txtAnyOneLossResource1"></eska:IntegerField>
                                                                <AJAX:ValidatorCalloutExtender ID="vceAnyOneLoss" runat="server" TargetControlID="rfvAnyOneLoss"
                                                                    Enabled="True">
                                                                </AJAX:ValidatorCalloutExtender>
                                                                <AJAX:ValidatorCalloutExtender ID="vcecvSubLimit" runat="server" TargetControlID="cvCaseLimit"
                                                                    Enabled="False" CalloutPosition="Right">
                                                                </AJAX:ValidatorCalloutExtender>
                                                                <asp:RequiredFieldValidator ID="rfvAnyOneLoss" runat="server" ControlToValidate="txtAnyOneLoss"
                                                                    ErrorMessage="Sub Limit is required" ValidationGroup="Save" meta:resourcekey="rfvAnyOneLossResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                <asp:CustomValidator runat="server" ID="cvCaseLimit" ControlToValidate="txtAnyOneLoss" Enabled="False"
                                                                    ErrorMessage="Sub limit must be less than or equal to the sum insured" ValidationGroup="Save"
                                                                    ClientValidationFunction="ValidateCaseLimit" meta:resourceKey="cvSubLimitSumInsuredResource" CssClass="error-control">*
                                                                </asp:CustomValidator>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label runat="server" ID="lblEXCESS_FROM" CssClass="control-label col-sm-5 col-xs-12" meta:resourceKey="lblEXCESS_FROMResource1">
                                                     Deductible From </asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:DropDownList runat="server" ID="ddlExcessFrom" CssClass="form-control form-req">
                                                                </eska:DropDownList>
                                                                <asp:RequiredFieldValidator ID="rfvExcessFrom" runat="server" ValidationGroup="Save"
                                                                    ControlToValidate="ddlExcessFrom" ErrorMessage="Deductible From is required"
                                                                    meta:resourcekey="rfvExcessFromResource" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                <AJAX:ValidatorCalloutExtender runat="server" CalloutPosition="Left" ID="vceExcessFrom"
                                                                    TargetControlID="rfvExcessFrom">
                                                                </AJAX:ValidatorCalloutExtender>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblDeductible" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDeductibleResource1">Deductible %</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtExcessPercentage" runat="server" CssClass="form-control form"
                                                                    AutoFormat="True" FieldType="Percent" meta:resourcekey="txtExcessPercentageResource1"></eska:IntegerField>
                                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceDedutible" TargetControlID="cvDeductible">
                                                                </AJAX:ValidatorCalloutExtender>
                                                                <asp:CompareValidator runat="server" ID="cvDeductible" ControlToValidate="txtExcessPercentage"
                                                                    ValueToCompare="100" Operator="LessThanEqual" ValidationGroup="Save" Type="Double"
                                                                    ErrorMessage="Deductible% can't be more than 100%" meta:resourcekey="cvDeductibleResource" CssClass="error-control">*
                                                                </asp:CompareValidator>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblDeductible_InterestCoversEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDeductible_InterestCoversEntryResource1">Min Deductible</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtMinExcessAmount" runat="server" CssClass="form-control form"
                                                                    AcceptDecimalPoint="True" AutoFormat="True" DecimalMaxLength="3" IntegerMaxLength="15"
                                                                    FieldType="None" meta:resourcekey="txtExcessAmountResource1"></eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblMaxExcessAmt" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblMaxExcessAmtResource1">Max Deductible</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtMaxExcessAmt" runat="server" CssClass="form-control form"
                                                                    AcceptDecimalPoint="True" AutoFormat="True" DecimalMaxLength="3" IntegerMaxLength="15"
                                                                    FieldType="None" meta:resourcekey="txtMaxExcessAmtResource1"></eska:IntegerField>
                                                                <asp:CustomValidator runat="server" ID="cvMinDeductibleWithMax" ControlToValidate="txtMaxExcessAmt"
                                                                    ErrorMessage="Min. Deductible should be less than Max. Deductible" Type="Integer"
                                                                    ValidationGroup="Save" ClientValidationFunction="CompareMinDeductibleWithMax"
                                                                    meta:resourceKey="cvCompareMinDeductibleWithMaxResource1" CssClass="error-control">*
                                                                </asp:CustomValidator>
                                                                <AJAX:ValidatorCalloutExtender runat="server" ID="vceCompareMinDeductibleWithMax"
                                                                    TargetControlID="cvMinDeductibleWithMax" CalloutPosition="Left" Enabled="true">
                                                                </AJAX:ValidatorCalloutExtender>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row">
                                                    <div class="form-group col-md-8" dir="ltr">
                                                        <asp:Label ID="lblNotes" runat="server" CssClass="control-label col-sm-2 col-xs-12" meta:resourcekey="lblNotesResource1">Notes</asp:Label>
                                                        <ul class="input-group col-sm-10 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtCoverNote" runat="server" CssClass="form-control form" meta:resourcekey="txtCoverNoteResource1"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblPrintOrder_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPrintOrder_PremiumModificationsResource1">Print Order</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtOrder" runat="server" CssClass="form-control form" IntegerMaxLength="10"
                                                                    FieldType="None"></eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblAggregateLimit" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAggregateLimitResource1">Aggregate Limit</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtAggregateLimit" runat="server" CssClass="form-control form"
                                                                    AcceptDecimalPoint="True" AutoFormat="True" DecimalMaxLength="3" IntegerMaxLength="15"
                                                                    FieldType="None" meta:resourcekey="txtAggregateLimitResource1"></eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblSumInsured_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSumInsured_PremiumModificationsResource1">Sum Insured</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtSumInsured" runat="server" CssClass="form-control form-req"
                                                                    AcceptDecimalPoint="True" AutoFormat="True" FieldType="NegativeCurrency"></eska:IntegerField>
                                                                <AJAX:ValidatorCalloutExtender ID="vceSubLimit" runat="server" TargetControlID="rfvSumInsured_PremiumModifications"
                                                                    Enabled="True" CalloutPosition="Right">
                                                                </AJAX:ValidatorCalloutExtender>
                                                                <asp:RequiredFieldValidator ID="rfvSumInsured_PremiumModifications" runat="server"
                                                                    ErrorMessage="Sum Insured is required" ControlToValidate="txtSumInsured" ValidationGroup="Save"
                                                                    meta:resourcekey="rfvSumInsured_PremiumModificationsResourc" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblSumInsuredLC_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSumInsuredLC_PremiumModificationsResource1">Sum Insured LC</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtSumInsuredLC" TabIndex="-1" runat="server" ReadOnly="True" CssClass="form-control form-des"
                                                                    meta:resourcekey="txtSumInsuredLCResource1"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row" runat="server" id="PremuimDataRow">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label runat="server" ID="lblLatestPremRate" CssClass="control-label col-sm-5 col-xs-12" meta:Resourcekey="lblLatestPremRateResoruce1">Latest Premium Rate</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txtLatestPremRate" TabIndex="-1" CssClass="form-control form-des"
                                                                    ReadOnly="true">
                                                                </asp:TextBox>
                                                                <asp:HiddenField ID="hfLatestPremRate" runat="server" />
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblManualPremium_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblManualPremium_PremiumModificationsResource1">Manual Premium</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtManualPremium" runat="server" CssClass="form-control form"
                                                                    FieldType="NegativeCurrency" onchange="ProcessManualPremium();" meta:resourcekey="txtManualPremiumResource1"></eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblManualPremiumLC_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblManualPremiumLC_PremiumModificationsResource1">Manual Premium LC</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtManualPremiumLC" TabIndex="-1" runat="server" ReadOnly="True"
                                                                    CssClass="form-control form-des" meta:resourcekey="txtManualPremiumLCResource1"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row" runat="server" id="PremuimDataRow1">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblPremiumRate_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPremiumRate_PremiumModificationsResource1">Premium Rate</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtPremiumRate" runat="server" CssClass="form-control form-req"
                                                                    FieldType="Percent" meta:resourcekey="txtPremiumRateResource1"></eska:IntegerField>
                                                                <AJAX:ValidatorCalloutExtender ID="vcePremiumRate" runat="server" TargetControlID="rfvPremiumRate"
                                                                    Enabled="True">
                                                                </AJAX:ValidatorCalloutExtender>
                                                                <AJAX:ValidatorCalloutExtender ID="vcePremiumRateLess" runat="server" TargetControlID="cvPremiumRate"
                                                                    Enabled="True">
                                                                </AJAX:ValidatorCalloutExtender>
                                                                <asp:RequiredFieldValidator ID="rfvPremiumRate" runat="server" ValidationGroup="Save"
                                                                    ControlToValidate="txtPremiumRate" ErrorMessage="Premium Rate is required" meta:resourcekey="rfvPremiumRateResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                <asp:CompareValidator runat="server" ID="cvPremiumRate" ControlToValidate="txtPremiumRate"
                                                                    ValueToCompare="100" Operator="LessThanEqual" ValidationGroup="Save" Type="Double"
                                                                    ErrorMessage="Premium Rate can't be more than 100%" CssClass="error-control">*
                                                                </asp:CompareValidator>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblPremiumAmount_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPremiumAmount_PremiumModificationsResource1">Premium Amount</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtPremiumAmount" runat="server" CssClass="form-control form-des"
                                                                    ReadOnly="True" TabIndex="-1" meta:resourcekey="txtPremiumAmountResource1"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblPremiumAmountLC_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPremiumAmountLC_PremiumModificationsResource1">Premium Amount LC</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtPremiumAmountLC" TabIndex="-1" runat="server" ReadOnly="True"
                                                                    CssClass="form-control form-des" meta:resourcekey="txtPremiumAmountLCResource1"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblDiscount_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDiscount_PremiumModificationsResource1">Discount %</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtDiscountPercentage" runat="server" CssClass="form-control form"
                                                                    FieldType="Percent" onchange="ProcessDiscountPer()" meta:resourcekey="txtDiscountPercentageResource1"></eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblDiscountAmount_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDiscountAmount_PremiumModificationsResource1">Discount Amount</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtDiscountAmount" runat="server" CssClass="form-control form"
                                                                    AcceptDecimalPoint="True" AutoFormat="True" DecimalMaxLength="3" IntegerMaxLength="15"
                                                                    AcceptNegative="True" onchange="ProcessDiscountAmount()" FieldType="Currency"
                                                                    meta:resourcekey="txtDiscountAmountResource1"></eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblDiscountAmountLC_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDiscountAmountLC_PremiumModificationsResource1">Discount Amount LC</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtDiscountAmountLC" TabIndex="-1" runat="server" ReadOnly="True"
                                                                    CssClass="form-control form-des" meta:resourcekey="txtDiscountAmountLCResource1"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblLoading_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblLoading_PremiumModificationsResource1">Loading %</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtLoadingPer" runat="server" CssClass="form-control form"
                                                                    FieldType="Percent" onchange="ProcessLoadingPer()" meta:resourcekey="txtLoadingPerResource1"></eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblLoadingAmount_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblLoadingAmount_PremiumModificationsResource1">Loading Amount</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtLoadingAmount" runat="server" CssClass="form-control form"
                                                                    FieldType="Currency" onchange="ProcessLoadingAmount()" meta:resourcekey="txtLoadingAmountResource1"></eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblLoadingAmountLC_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblLoadingAmountLC_PremiumModificationsResource1">Loading Amount LC</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtLoadingAmountLC" TabIndex="-1" runat="server" ReadOnly="True"
                                                                    CssClass="form-control form-des" meta:resourcekey="txtLoadingAmountLCResource1"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblRateFraction_Policy" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblRateFraction_PolicyResource1">Rate Fraction</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtRateFraction_policy" TabIndex="-1" runat="server" ReadOnly="True"
                                                                    CssClass="form-control form-des"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label runat="server" ID="lblAdjustmentrate" CssClass="control-label col-sm-5 col-xs-12" meta:ResourceKey="lblAdjustmentrateResource1">
                                                    Adjustment Rate</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtAdjustmentRate" runat="server" CssClass="form-control form-req"
                                                                    MaxLength="10" DecimalMaxLength="5" FieldType="Percent" meta:resourcekey="txtAdjustmentRateResource1">
                                                                </eska:IntegerField>
                                                                <asp:RequiredFieldValidator runat="server" ID="rfvAdjustmentRate" ControlToValidate="txtAdjustmentRate"
                                                                    ErrorMessage="Adjustment rate is required" ValidationGroup="Save" meta:resourceKey="rfvAdjustmentRateResource1" CssClass="error-control">*
                                                                </asp:RequiredFieldValidator>
                                                                <AJAX:ValidatorCalloutExtender ID="vceAdjustmentRate" runat="server" CalloutPosition="Right"
                                                                    TargetControlID="rfvAdjustmentRate">
                                                                </AJAX:ValidatorCalloutExtender>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label runat="server" ID="lblSurveyAdjustmentRate" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSurveyAdjustmentRateResource">Survey Rate</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtSurveyAdjustmentRate" runat="server" CssClass="form-control form-des"
                                                                    MaxLength="10" DecimalMaxLength="5" FieldType="NegativeCurrency"
                                                                    ReadOnly="true" TabIndex="-1">
                                                                </eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row" runat="server" id="PremuimDataRow2">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblNetPremium_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblNetPremium_PremiumModificationsResource1">Net Premium</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtNetPremium" TabIndex="-1" runat="server" ReadOnly="True" CssClass="form-control form-des" meta:resourcekey="txtNetPremiumResource1"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblNetPremiumLC_PremiumModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblNetPremiumLC_PremiumModificationsResource1">Net Premium LC</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox ID="txtNetPremiumLC" TabIndex="-1" runat="server" ReadOnly="True" CssClass="form-control form-des" meta:resourcekey="txtNetPremiumLCResource1"></asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label runat="server" ID="lblMinpremium" Text="Min Premium" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblMinpremiumresource1"></asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <%--<asp:TextBox ID="txtMinPremium" TabIndex="-1" runat="server" ReadOnly="True" CssClass="form-control form-des"></asp:TextBox>--%>
                                                                <eska:IntegerField ID="txtMinPremium" runat="server" CssClass="form-control" TabIndex="-1" MaxLength="10" DecimalMaxLength="5"                                                                    FieldType="NegativeCurrency">
                                                                </eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label runat="server" ID="lblSurveyAdjustAmount" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblSurveyAdjustAmountResource">Survey Amount</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtSurveyAdjustAmount" runat="server" CssClass="form-control form-des"
                                                                    ReadOnly="true" TabIndex="-1" MaxLength="10" DecimalMaxLength="5"
                                                                    FieldType="NegativeCurrency">
                                                                </eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label runat="server" ID="lblTariffType" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblTariffTypeResource">Tariff Type</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <asp:TextBox runat="server" ID="txtTariffType" TabIndex="-1" CssClass="form-control form-des"
                                                                    ReadOnly="true">
                                                                </asp:TextBox>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblActuaryRate" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblActuaryRateResource1">Actuary Rate</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="intActuaryRate" runat="server" CssClass="form form-control"
                                                                    AutoFormat="True" AcceptDecimalPoint="True" DecimalMaxLength="15" IntegerMaxLength="3"
                                                                    FieldType="Currency"></eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row" runat="server">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblBasicCover" runat="server" CssClass="Flag" meta:resourcekey="lblBasicCoverResource1">BASIC COVER</asp:Label>
                                                    </div>
                                                </div>
                                                <div class="row form-row" id="trMarketingCost" runat="server">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label runat="server" ID="lblMarketingCost" CssClass="control-label col-sm-5 col-xs-12" meta:resourceKey="lblMarketingCostReasource1"> Marketing Cost </asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtMarketingCost" FieldType="Currency" runat="server" CssClass="form-des"
                                                                    Width="196px" MaxLength="18" ReadOnly="true">
                                                                </eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-8">
                                                        <asp:Label runat="server" ID="lblMarketingCostLC" CssClass="control-label col-sm-2 col-xs-12" meta:resourceKey="lblMarketingCostLCReasource1"> Marketing Cost LC </asp:Label>
                                                        <ul class="input-group col-sm-10 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtMarketingCostLC" FieldType="Currency" runat="server" CssClass="form-des"
                                                                    ReadOnly="true" Width="196px" MaxLength="18">
                                                                </eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row" id="trAgentComm" runat="server" visible="false">
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblAgentCommPercent" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAgentCommPercentResource1">Agent Commission Percent</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtAgentCommPercent" AcceptDecimalPoint="true" runat="server" CssClass="form-control form"
                                                                    FieldType="Percent"></eska:IntegerField>
                                                                <AJAX:ValidatorCalloutExtender ID="vceAgentCommPercent" runat="server" TargetControlID="cvAgentCommPercent"
                                                                    Enabled="True">
                                                                </AJAX:ValidatorCalloutExtender>
                                                                <asp:CompareValidator runat="server" ID="cvAgentCommPercent" ControlToValidate="txtAgentCommPercent"
                                                                    ValueToCompare="100" Operator="LessThanEqual" ValidationGroup="Save" Type="Double"
                                                                    ErrorMessage="Agent Comm % can't be more than 100%" meta:resourcekey="cvAgentCommPercentResource" CssClass="error-control">*
                                                                </asp:CompareValidator>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblAgentCommAmount" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAgentCommAmountResource1">Agent Commission Amount</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtAgentCommAmount" FieldType="currency" AcceptDecimalPoint="true" runat="server" CssClass="form-control form"></eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                    <div class="form-group col-md-4">
                                                        <asp:Label ID="lblAgentCommAmountLC" AcceptDecimalPoint="true" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAgentCommAmountLCResource1">Agent Commission Amount LC</asp:Label>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                <eska:IntegerField ID="txtAgentCommAmountLC" FieldType="currency" TabIndex="-1" runat="server" Enabled="false"
                                                                    CssClass="form-control form-des"></eska:IntegerField>
                                                            </li>
                                                        </ul>
                                                    </div>
                                                </div>
                                                <div class="row form-row">
                                                    <div class="form-group col-md-12">
                                                        <asp:CheckBox ID="chkIncreaseSuminsured" runat="server" Text="Increase Sum Insured" CssClass="lst-check checkbox-inline"
                                                            meta:resourcekey="chkIncreaseSuminsuredResource1"></asp:CheckBox>
                                                        <asp:CheckBox ID="chkApplyPremium" runat="server" Text="Apply Premium" meta:resourcekey="chkApplyPremiumResource1" CssClass="lst-check checkbox-inline"></asp:CheckBox>
                                                        <asp:CheckBox ID="cbApplyComm" runat="server" Text="Apply Agent commission" meta:resourcekey="cbApplyCommResource1" Checked="true" CssClass="lst-check checkbox-inline"></asp:CheckBox>
                                                        <asp:CheckBox runat="server" ID="chkcancelCover" Text="Cancel Cover" ToolTip="Cancel Cover" CssClass="lst-check checkbox-inline"
                                                            AutoPostBack="true" OnCheckedChanged="chkcancelCover_CheckedChanged" meta:Resourcekey="chkcancelCoverResource1" />
                                                        <asp:CheckBox ID="cbApplyAll" Text="Apply to all" ToolTip="Apply this change to all interests having the same interest type" CssClass="lst-check checkbox-inline"
                                                            runat="server" meta:resourcekey="cbApplyAllResource1" />
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="box-footer">
                                                <asp:Button ID="btnSave" OnClick="btnSave_Click" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                                    Text="Save" ValidationGroup="Save" meta:resourcekey="btnSaveResource1"></asp:Button>
                                                <asp:Button ID="Update" OnClick="btnUpdatePremium_Click" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                                    Text="Update" ValidationGroup="Save" meta:resourcekey="btnUpdatePremiumResource1"></asp:Button>
                                            </div>
                                        </div>
                                    </div>
                                    <!-- /.box -->
                                </div>
                            </ContentTemplate>
                        </AJAX:TabPanel>
                        <AJAX:TabPanel ID="tpCoverDiscounts" HeaderText="Cover Discounts" TabIndex="1" runat="server"
                            meta:resourcekey="tpCoverDiscountsResource">
                            <ContentTemplate>
                                <asp:UpdatePanel runat="server" ID="upCoverDiscounts" RenderMode="Inline" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblCoverDiscounts" runat="server" meta:resourcekey="lblCoverDiscountsResource1">Cover Discounts</asp:Label></h1>
                                                            </span>
                                                        </h3>
                                                        <div class="box-tools pull-right">
                                                            <asp:CheckBox ID="cbDeleteAllCoverDiscounts" CssClass=" lst-check checkbox-inline" runat="server" Text="Apply to all"
                                                                ToolTip="Delete the selected Cover Discounts in all covers having the same cover type"
                                                                meta:resourcekey="cbDeleteAllCoverDiscountsResource1" />
                                                            <asp:LinkButton ID="imgbtnDeleteCoverDiscount" OnClick="imgbtnDeleteCoverDiscount_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="imgbtnAddCoverDiscount" OnClick="imgbtnAddCoverDiscount_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="imgExportCoverDiscounts" OnClick="imgExportCoverDiscounts_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                            <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divCoverDiscounts,30);"><i class="fa fa-plus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(divCoverDiscounts,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                        </div>
                                                    </div>
                                                    <!-- /.box-header -->
                                                    <div class="box-body">
                                                        <div class="dataTables_wrapper">
                                                            <div class="row">
                                                                <div class="col-sm-12 table-responsive">
                                                                    <div id="tdCoverDiscounts">
                                                                        <div id="divCoverDiscounts" class="grid-container3">
                                                                            <asp:HiddenField ID="hfTotalCoverDiscountAmount" runat="server" />
                                                                            <asp:HiddenField ID="hfTotalCalculatedCovDisAmount" runat="server"></asp:HiddenField>
                                                                            <eska:GridView ID="gvCoverDiscounts" runat="server" CssClass="new-grid" AutoGenerateColumns="False"
                                                                                ShowCheckBox="True" RowHoverTitle="click Cover Discounts to edit" RowHoverCssClass="HoverRow"
                                                                                GridContainer="tdCoverDiscounts" AllowPaging="True" DataKeyNames="ID" ShowFooter="True"
                                                                                OnRowDataBound="gvCoverDiscounts_RowDataBound" OnPageIndexChanging="gvCoverDiscounts_PageIndexChanging"
                                                                                OnSelectedIndexChanging="gvCoverDiscounts_SelectedIndexChanging" meta:resourcekey="gvCoverDiscountsResource1">
                                                                                <Columns>
                                                                                    <asp:BoundField>
                                                                                        <ItemStyle Width="2%"></ItemStyle>
                                                                                        <HeaderStyle Width="2%"></HeaderStyle>
                                                                                        <FooterStyle Width="2%"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="DISCOUNT_TYPE_NAME" HeaderText="Discount Type" meta:resourcekey="BoundDISCOUNT_TYPE_NAMEResource">
                                                                                        <ItemStyle Width="20%"></ItemStyle>
                                                                                        <HeaderStyle Width="20%"></HeaderStyle>
                                                                                        <FooterStyle Width="20%"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="SUBJECT_PATH" HeaderText="Interest" meta:resourcekey="BoundSUBJECT_PATHResource">
                                                                                        <ItemStyle Width="20%"></ItemStyle>
                                                                                        <HeaderStyle Width="20%"></HeaderStyle>
                                                                                        <FooterStyle Width="20%"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="COVER_TYPE_NAME" HeaderText="Cover Type" meta:resourcekey="COVER_TYPE_NAME_DISCResource">
                                                                                        <ItemStyle Width="19%"></ItemStyle>
                                                                                        <HeaderStyle Width="19%"></HeaderStyle>
                                                                                        <FooterStyle Width="19%"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="DiscountCurrencyBoundFieldResource">
                                                                                        <HeaderStyle Width="9%"></HeaderStyle>
                                                                                        <ItemStyle Width="9%" HorizontalAlign="left"></ItemStyle>
                                                                                        <FooterStyle Width="9%"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="DISCOUNT_PERCENT" HeaderText="Discount %" meta:resourcekey="BoundDISCOUNT_PERCENTResource">
                                                                                        <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="10%"></HeaderStyle>
                                                                                        <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="DISCOUNT_AMOUNT" HeaderText="Discount Amount LC" meta:resourcekey="BoundDISCOUNT_AMOUNTResource">
                                                                                        <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="10%"></HeaderStyle>
                                                                                        <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="AMMOUNT" HeaderText="Calculated Amount" meta:resourcekey="BoundAMMOUNTResource">
                                                                                        <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="10%"></HeaderStyle>
                                                                                        <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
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
                                        <asp:PostBackTrigger ControlID="imgExportCoverDiscounts" />
                                    </Triggers>
                                </asp:UpdatePanel>
                                <asp:UpdatePanel runat="server" ID="upCoverDiscountEntry" RenderMode="Inline" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <asp:Panel ID="pnlCoverDiscountEntry" runat="server" Visible="False" meta:resourcekey="pnlCoverDiscountEntryResource1">
                                            <div class="row">
                                                <div class="col-md-12">
                                                    <div class="box box-blue box-solid">
                                                        <div class="box-header with-border">
                                                            <h3 class="box-title">
                                                                <span>
                                                                    <asp:Label ID="lblCoverDiscountsEntry" runat="server" meta:resourcekey="lblCoverDiscountsEntryResource1">Cover Discounts Entry</asp:Label>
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
                                                                    <asp:Label ID="lblCoverCoverDiscountEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCoverCoverDiscountEntryResource1">Cover Type</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <asp:TextBox ID="txtCoverCoverDiscountEntry" runat="server" CssClass="form-control form-des" ReadOnly="True"
                                                                                TabIndex="-1"></asp:TextBox>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblDiscountTypeCoverDiscountTypeEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDiscountTypeCoverDiscountTypeEntryResource1">Discount Type</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <eska:SuggestTextBox ID="sggDiscountTypeCoverDiscountTypeEntry" runat="server"
                                                                                CssClass="form-control ajax-form-req" Source="StoredProcedure" DataValueField="ID" DataTextField="ID,NAME" AutoPostBack="true" OnTextChange="sggDiscountTypeCoverDiscountTypeEntry_TextChange"
                                                                                DataTable="" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggDiscountTypeCoverDiscountTypeEntryResource1"
                                                                                OnChange="" OrderBy="" SQLQuery="" />
                                                                            <asp:RequiredFieldValidator
                                                                                ID="rfvDiscountTypeCoverDiscountTypeEntry" runat="server" ErrorMessage="Discount Type is required"
                                                                                ValidationGroup="CoverDiscountEntry" ControlToValidate="sggDiscountTypeCoverDiscountTypeEntry"
                                                                                meta:resourcekey="rfvDiscountTypeCoverDiscountTypeEntryResource1" CssClass="error-control">*</asp:RequiredFieldValidator><AJAX:ValidatorCalloutExtender
                                                                                    ID="vceDiscountTypeCoverDiscountTypeEntry" runat="server" TargetControlID="rfvDiscountTypeCoverDiscountTypeEntry"
                                                                                    Enabled="True" />
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblDiscountPerCoverDiscountTypeEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDiscountPerCoverDiscountTypeEntryResource1">Discount %</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <eska:IntegerField ID="txtDiscountPerCoverDiscountTypeEntry" FieldType="Percent"
                                                                                CssClass="form-control form" runat="server" meta:resourcekey="txtDiscountPerCoverDiscountTypeEntryResource1"></eska:IntegerField>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                            <div class="row form-row">
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblDiscountAmountCoverDiscountTypeEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDiscountAmountCoverDiscountTypeEntryResource1">Discount Amount</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <eska:IntegerField ID="txtDiscountAmountCoverDiscountTypeEntry" FieldType="Currency"
                                                                                CssClass="form-control form" Text="0" runat="server" meta:resourcekey="txtDiscountAmountEntryResource1"></eska:IntegerField>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblCalculatedDiscountAmountCoverDiscountTypeEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12"
                                                                        meta:resourcekey="lblCalculatedDiscountAmountCoverDiscountTypeEntryResource1">Calculated Amount</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <asp:TextBox ID="txtCalculatedDiscountAmountCoverDiscountTypeEntry" CssClass="form-control form-des"
                                                                                ReadOnly="True" TabIndex="-1" runat="server" meta:resourcekey="txtCalculatedDiscountAmountCoverDiscountTypeEntryResource1"></asp:TextBox>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                                <div class="form-group col-md-4">
                                                                    <asp:Label ID="lblCalculatedDiscountAmountLCCoverDiscountTypeEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12"
                                                                        meta:resourcekey="lblCalculatedDiscountAmountLCCoverDiscountTypeEntryResource1">Calculated Amount LC</asp:Label>
                                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                                        <li>
                                                                            <asp:TextBox ID="txtCalculatedDiscountAmountLCCoverDiscountTypeEntry" CssClass="form-control form-des"
                                                                                ReadOnly="True" TabIndex="-1" runat="server" meta:resourcekey="txtCalculatedDiscountAmountLCResource1"></asp:TextBox>
                                                                        </li>
                                                                    </ul>
                                                                </div>
                                                            </div>
                                                        </div>
                                                        <div class="box-footer">
                                                            <asp:CheckBox ID="cbApplyDiscountToAllCoverDiscountTypeEntry" Text="Apply to all" CssClass="lst-check checkbox-inline"
                                                                ToolTip="Apply this change to all interests having the same interest type" runat="server"
                                                                meta:resourcekey="cbApplyDiscountToAllCoverDiscountTypeEntryResource1" />
                                                            <asp:Button ID="btnSaveDiscountCoverDiscountTypeEntry" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                                                Text="Save" ValidationGroup="CoverDiscountEntry" OnClick="btnSaveDiscountCoverDiscountTypeEntry_Click"
                                                                meta:resourcekey="btnSaveDiscountCoverDiscountTypeEntryResource1"></asp:Button>
                                                            <asp:Button ID="btnUpdateDiscountCoverDiscountTypeEntry" runat="server" CssClass="btn btn-primary btn-xs pull-right"
                                                                Text="Update" ValidationGroup="CoverDiscountEntry" Visible="False"
                                                                OnClick="btnUpdateDiscountCoverDiscountTypeEntry_Click" meta:resourcekey="btnUpdateDiscountCoverDiscountTypeEntryResource1"></asp:Button>
                                                        </div>
                                                    </div>
                                                </div>
                                                <!-- /.box -->
                                            </div>
                                        </asp:Panel>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </ContentTemplate>
                        </AJAX:TabPanel>
                    </AJAX:TabContainer>
                </asp:Panel>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
