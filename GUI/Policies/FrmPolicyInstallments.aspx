<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" AutoEventWireup="true"
    Inherits="Production_GUI_Policies_FrmPolicyInstallments" Culture="auto" meta:resourcekey="PageResource1"
    UICulture="auto" CodeBehind="FrmPolicyInstallments.aspx.cs" %>

<%@ Register Src="../../../Controls/Date.ascx" TagName="Date" TagPrefix="uc2" %>
<%@ Register Src="../../../Controls/Currency.ascx" TagName="Currency" TagPrefix="uc1" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="eska" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script type="text/javascript">

        function CalcCoinsuranceAmountLC(Exrate, txtFeexAmount) {
            var FeesAmount = ESKA_parseFloat(document.getElementById(txtFeexAmount).value);
            var FeesAmountLC = document.getElementById("<%=txtFeeAmountLCCoinsurance.ClientID%>");
            var TotalAmountLC = FeesAmount * Exrate;
            FeesAmountLC.value = FormatFloat(TotalAmountLC);
        }

        function CalcCoinsuranceFeesAmount(txtFeesPercesnt, txtFeexAmount, txtPremium) {

            var vrCalculateOn = document.getElementById("<%=hfCalculateOn.ClientID%>").value;
            var FeesPercesnt = document.getElementById(txtFeesPercesnt).value;
            var Amount = document.getElementById(txtPremium).value;
            if (vrCalculateOn == "2") {
                Amount = document.getElementById("<%=hfCommissionAmount.ClientID%>").value;
            }
            var FeesAmountLC = (FeesPercesnt * Amount) / 100;
            var FeesAmount = document.getElementById(txtFeexAmount);
            FeesAmount.value = FormatFloat(FeesAmountLC);
        }
        function CalcCoinsruancesFeesPercent(txtFeesPercesnt, txtFeexAmount, txtPremium) {
            var vrCalculateOn = document.getElementById("<%=hfCalculateOn.ClientID%>").value;

            var FeesPercesnt = document.getElementById(txtFeesPercesnt);
            var FeesAmount = document.getElementById(txtFeexAmount).value;
            var Amount = ESKA_parseFloat(document.getElementById(txtPremium).value);
            if (vrCalculateOn == "2") {
                Amount = document.getElementById("<%=hfCommissionAmount.ClientID%>").value;
            }
            var PercentTotal;
            if (Amount != 0) {
                PercentTotal = (FeesAmount / Amount) * 100;
                FeesPercesnt.value = ESKA_parseFloat(PercentTotal);
            }
            else {
                FeesPercesnt.value = FormatFloat(0);
            }
        }

        function CalcLatestFees() {
            var LatestFeesAmount = ESKA_parseFloat(document.getElementById("<%=hfFeesAmountLatest.ClientID%>").value);
            var txtFeesAmount = document.getElementById("<%=txtFeesAmount.ClientID%>");
            var txtLatestFeesAmount = document.getElementById("<%=txtFeesAmountLatest.ClientID%>");
            if (txtFeesAmount.value) {
                LatestFeesAmount = LatestFeesAmount + ESKA_parseFloat(txtFeesAmount.value);
            }
            txtLatestFeesAmount.value = FormatFloat(LatestFeesAmount);
        }
        function CalclateFeesAmount(txtFees, hfinstallmentAmount, bflag) {

            var FeesPer = document.getElementById(txtFees).value;
            var txtFeesAmount = document.getElementById("<%=txtFeesAmount.ClientID%>");
            var InstallmentAmount = document.getElementById(hfinstallmentAmount).value;
            if (FeesPer) {
                var nfeetype = '1';
                if (bflag) {

                    nfeetype = document.getElementById(bflag).value;
                }

                txtFeesAmount.value = FormatFloat((FeesPer * nfeetype * InstallmentAmount) / 100);
            }
        }
        function CalculateFeesPer(txtFeesAmount, hfinstallmentAmount) {
            var FeesAmount = document.getElementById(txtFeesAmount).value;
            var txtFeesPers = document.getElementById("<%=txtFeesPercentage.ClientID%>");
            var InstallmentAmount = document.getElementById(hfinstallmentAmount).value;
            if (FeesAmount.length != 0 && InstallmentAmount.length != 0) {
                if (FormatFloat(InstallmentAmount) > FormatFloat(0)) {

                    txtFeesPers.value = (ESKA_parseFloat(FeesAmount) / ESKA_parseFloat(InstallmentAmount)) * 100;
                }
                else {
                    txtFeesPers.value = FormatFloat(0);
                }
            }
            else {
                txtFeesPers.value = FormatFloat(0);
            }
        }

        function CalculateCommissionPer(txtCommAmount, txtCommissionPercent, hfInstalmentsCom, hfInstalmentsComGross, hfInstalmentsCommCalc) {
            var CommAmount = document.getElementById(txtCommAmount).value;
            var InstallmentAmount = document.getElementById(hfInstalmentsCom).value;
            var InstallmentAmountGross = document.getElementById(hfInstalmentsComGross).value;
            var CommissionCalc = document.getElementById(hfInstalmentsCommCalc).value;
            if (CommissionCalc != 1) {
                if (CommAmount.length != 0 && InstallmentAmount.length != 0) {
                    if (FormatFloat(InstallmentAmount) != FormatFloat(0)) {
                        if (txtCommissionPercent == 'ctl00_ContentPlaceHolder1_tcInstallments_tpInwardCharges_txtChargesPercent')
                            document.getElementById(txtCommissionPercent).value = FormatFloat(0);
                        else
                            document.getElementById(txtCommissionPercent).value = FormatFloat((Math.abs(CommAmount / InstallmentAmount)) * 100);
                    }
                    else {
                        document.getElementById(txtCommissionPercent).value = FormatFloat(0);
                    }
                }
                else {
                    document.getElementById(txtCommissionPercent).value = FormatFloat(0);
                }
            }
            else {
                if (CommAmount.length != 0 && InstallmentAmount.length != 0) {
                    if (FormatFloat(InstallmentAmountGross) != FormatFloat(0)) {
                        if (txtCommissionPercent == 'ctl00_ContentPlaceHolder1_tcInstallments_tpInwardCharges_txtChargesPercent')
                            document.getElementById(txtCommissionPercent).value = FormatFloat(0);
                        else
                            document.getElementById(txtCommissionPercent).value = (Math.abs(ESKA_parseFloat(CommAmount) / ESKA_parseFloat(InstallmentAmountGross))) * 100;
                    }
                    else {
                        document.getElementById(txtCommissionPercent).value = FormatFloat(0);
                    }
                }
                else {
                    document.getElementById(txtCommissionPercent).value = FormatFloat(0);
                }
            }
        }
        function CalclateCommissionAmount(txtCommissionPer, txtCommissionAmount, hfInstalmentsCom, hfInstalmentsComGross, hfInstalmentsCommCalc) {
            var CommPer = document.getElementById(txtCommissionPer).value;
            var InstallmentAmount = document.getElementById(hfInstalmentsCom).value;
            var InstallmentAmountGross = document.getElementById(hfInstalmentsComGross).value;
            var CommissionCalc = document.getElementById(hfInstalmentsCommCalc).value;

            var ChargeAmount = 0;
            if (document.getElementById('<%=hfChargeAmount.ClientID%>') != null)
                ChargeAmount = document.getElementById('<%=hfChargeAmount.ClientID%>').value;

            if (CommPer) {
                if (CommissionCalc != 1) {
                    document.getElementById(txtCommissionAmount).value = FormatFloat(((CommPer * InstallmentAmount) / 100) + ESKA_parseFloat(ChargeAmount));
                }
                else {
                    document.getElementById(txtCommissionAmount).value = FormatFloat(((CommPer * InstallmentAmountGross) / 100) + ESKA_parseFloat(ChargeAmount));
                }

            }
        }
    </script>

    <div id="content">
        <div class="row" id="tblCities">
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
                    <asp:UpdatePanel runat="server" ID="upPolicyInfo" RenderMode="Inline" UpdateMode="Conditional">
                        <ContentTemplate>
                            <div class="box-body">
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblCompany_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCompany_PolicyInfoResource1">Company</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtCompany" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtCompanyResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBranch_PolicyInfoResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBranch" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtBranchResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblBusinessType_PolicyInfoResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBusinesType" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtBusinesTypeResource1"></asp:TextBox>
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
                                                    ReadOnly="True" meta:resourcekey="txtProductResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClass_PolicyInfoResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInsuranceClass" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtInsuranceClassResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyType_PolicyInfoResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyType" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtPolicyTypeResource1"></asp:TextBox>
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
                                                    ReadOnly="True" meta:resourcekey="txtPolicyNoResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEffectiveDate_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblEffectiveDate_PolicyInfoResource1">Effective Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtEffectiveDate" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtEffectiveDateResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExpiryDate_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblExpiryDate_PolicyInfoResource1">Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtExpiryDate" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtExpiryDateResource1"></asp:TextBox>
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
                                                    ReadOnly="True" meta:resourcekey="txtInsuredResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicySumInsured_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicySumInsured_PolicyInfoResource1">Policy Sum Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicySumInsured" TabIndex="-1" runat="server" CssClass="form-control form-des" ReadOnly="True" meta:resourcekey="txtPolicySumInsuredResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblUWYear_PolicyInfo" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblUWYear_PolicyInfoResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtUWYear" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtUWYearResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                            <asp:HiddenField ID="hfExrate" runat="server"></asp:HiddenField>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
            </div>
            <!-- /.box -->
        </div>
        <asp:UpdatePanel runat="server" ID="upPolicyshares" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblShares" runat="server" meta:resourcekey="lblSharesResource1">Shares</asp:Label>
                                    </span>
                                </h3>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="imgExportSharesMain" OnClick="imgExportSharesMain_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyShares,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyShares,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdPolicyShares">
                                                <div id="gridPolicyShares" class="grid-container3">
                                                    <eska:GridView ID="gvPolicyShares" runat="server" CssClass="new-grid" AllowPaging="True"
                                                        GridContainer="tdPolicyShares" RowHoverCssClass="HoverRow" RowHoverTitle="clickcover to edit"
                                                        ShowFooter="false" LinkableRows="false" OnPageIndexChanging="gvPolicyShares_PageIndexChanging"
                                                        AutoGenerateColumns="False" DataKeyNames="ID" meta:resourcekey="gvPolicySharesResource1">
                                                        <PagerSettings LastPageImageUrl="~/App_Themes/Images/last.gif" PreviousPageImageUrl="~/App_Themes/Images/last.gif"
                                                            FirstPageImageUrl="~/App_Themes/Images/First.gif" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                            Mode="NextPreviousFirstLast"></PagerSettings>
                                                        <Columns>
                                                          <%--  <asp:BoundField>
                                                                <ItemStyle Width="2%"></ItemStyle>
                                                                <HeaderStyle Width="2%"></HeaderStyle>
                                                            </asp:BoundField>--%>
                                                            <asp:BoundField DataField="RoleType" HeaderText="Role Type" meta:resourcekey="BoundRoleTypeResource">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Name" meta:resourcekey="BoundCustomerNameResource1">
                                                                <ItemTemplate>
                                                                    <%# Eval("Customer"+this.GetName)%>
                                                                </ItemTemplate>
                                                                <ItemStyle Width="18%"></ItemStyle>
                                                                <HeaderStyle Width="18%"></HeaderStyle>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="CurrencyBoundFieldResource6">
                                                                <HeaderStyle Width="6%"></HeaderStyle>
                                                                <ItemStyle Width="6%" HorizontalAlign="left"></ItemStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SHARE_PER" HeaderText="Share%" meta:resourcekey="BoundSharePercentageFormatedResource">
                                                                <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="COMM_PER" HeaderText="Commission%" meta:resourcekey="BoundCommissionResource2">
                                                                <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="8%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="AmountFormated" HeaderText="Amount" meta:resourcekey="BoundAmountPSResource">
                                                                <ItemStyle Width="9%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="9%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="AmountLCFormated" HeaderText="Amount LC" meta:resourcekey="BoundAmountLCFormatedPSResource">
                                                                <ItemStyle Width="9%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="9%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="NET_PRM_AFTER_INW_COMM" HeaderText="Net Inward Premium"
                                                                meta:resourcekey="BoundNET_PRM_AFTER_INW_COMMPSResource">
                                                                <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="MARKETING_COST" HeaderText="Marketing Cost"
                                                                meta:resourcekey="BoundMARKETING_COSTResource">
                                                                <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="VATAMOUNT" HeaderText="Vat Amount" meta:resourcekey="BoundVatAmountResource">
                                                                <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="8%"></HeaderStyle>
                                                            </asp:BoundField>
                                                        </Columns>
                                                        <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                    </eska:GridView>
                                                    <asp:HiddenField ID="hfPlcTotalAmount" runat="server"></asp:HiddenField>
                                                    <asp:HiddenField ID="hfPlcTotalAmountLC" runat="server"></asp:HiddenField>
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
                <asp:PostBackTrigger ControlID="imgExportSharesMain" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upPolicyInstallmentsList" RenderMode="Inline"
            UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span>
                                        <asp:Label ID="lblInstallments" runat="server" meta:resourcekey="lblInstallmentsResource1">Installments</asp:Label></h1>
                                    </span>
                                </h3>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgBtnExportInstallments" OnClick="ImgBtnExportInstallments_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyInstallments,30);"><i class="fa fa-plus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyInstallments,-30);"><i class="fa fa-minus-square-o"></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdPolicyInstallments">
                                                <div id="gridPolicyInstallments" class="grid-container3">
                                                    <!-- Edit DataGrid RowHoverCssClass="HoverRow"-->
                                                    <eska:GridView ID="gvPolicyInstallments" runat="server" CssClass="new-grid" FooterStyle-CssClass="new-grid" DataKeyNames="ID,PAYMENT_METHOD"
                                                        AutoGenerateColumns="False" OnSelectedIndexChanging="gvPolicyInstallments_SelectedIndexChanging"
                                                        OnRowDataBound="gvPolicyInstallments_RowDataBound" OnPageIndexChanging="gvPolicyInstallments_PageIndexChanging"
                                                        ShowFooter="True" LinkableRows="false" GridContainer="tdPolicyInstallments" meta:resourcekey="gvPolicyInstallmentsResource1">
                                                        <Columns>
                                                            <asp:BoundField Visible="false">
                                                                <ItemStyle Width="2%"></ItemStyle>
                                                                <HeaderStyle Width="2%"></HeaderStyle>
                                                                <FooterStyle Width="2%"></FooterStyle>
                                                            </asp:BoundField>

                                                            <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="CurrencyBoundFieldResource9">
                                                                <ItemStyle Width="6%"></ItemStyle>
                                                                <HeaderStyle Width="6%"></HeaderStyle>
                                                                <FooterStyle Width="6%"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="GrossPremiumFormated" HeaderText="Gross Premium" meta:resourcekey="BoundGrossPremiumFormatedResource">
                                                                <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                                <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Percentage" meta:resourcekey="BoundPercentageResource">
                                                                <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                                <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                                <ItemTemplate>
                                                                    <eska:IntegerField runat="server" CssClass="form-control form-req" ID="txt_Percentage"
                                                                        FieldType="Percent" Text='<%# Eval("INS_PERCENT")%>'></eska:IntegerField>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:BoundField DataField="InstallmentFeesFormated" HeaderText="Fees" meta:resourcekey="BoundFeesResource">
                                                                <ItemStyle Width="6%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="6%"></HeaderStyle>
                                                                <FooterStyle Width="6%" HorizontalAlign="Right"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="InstallmentAmountFormated" HeaderText="Installment Premium"
                                                                meta:resourcekey="BoundInstallmentResource">
                                                                <ItemStyle Width="12%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="12%"></HeaderStyle>
                                                                <FooterStyle Width="12%" HorizontalAlign="Right"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="OutStandingPremiumFormated" HeaderText="OS Premium" meta:resourcekey="BoundOSPremiumResource">
                                                                <ItemStyle Width="8%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="8%"></HeaderStyle>
                                                                <FooterStyle Width="8%" HorizontalAlign="Right"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="InstallmentCommFormated" HeaderText="Commission" meta:resourcekey="BoundCommissionResource">
                                                                <ItemStyle Width="6%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="6%"></HeaderStyle>
                                                                <FooterStyle Width="6%" HorizontalAlign="Right"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="OutStandingCommissionFormated" HeaderText="OS Commission"
                                                                meta:resourcekey="BoundOSCommResource">
                                                                <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                                <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Due Date" meta:resourcekey="BoundDueDateResource1">
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                                <FooterStyle Width="10%"></FooterStyle>
                                                                <ItemTemplate>
                                                                    <div class="form-date-time">
                                                                        <uc2:Date ID="gv_DueDate" CalendarDate='<%# Convert.ToDateTime(Eval("DUE_DATE"))%>'
                                                                            runat="server" CssClass="form-control form-req " />
                                                                    </div>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Pay Method" meta:resourcekey="bfPaymentMethod">
                                                                <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                                <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                                <ItemTemplate>
                                                                    <eska:DropDownList ID="ddlPaymentMethod" AddEmptyItem="true" runat="server" CssClass="form-control form">
                                                                    </eska:DropDownList>
                                                                </ItemTemplate>
                                                            </asp:TemplateField>
                                                            <asp:TemplateField>
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                                <FooterStyle Width="10%" HorizontalAlign="Left"></FooterStyle>
                                                                <ItemTemplate>
                                                                    <asp:Button CommandName="btn_Viewinfo" OnClick="btn_Viewinfo_Click"
                                                                        CssClass="btn btn-primary btn-xs" runat="server" ID="btn_Viewinfo" Text="Select" meta:resourcekey="btn_ViewinfoResource" />
                                                                </ItemTemplate>
                                                                <FooterTemplate>
                                                                    <asp:Button ID="btnUpdateInstallment" CausesValidation="true" runat="server" CssClass="btn btn-primary btn-xs"
                                                                        Text="Update" ValidationGroup="btnUpdate" meta:resourcekey="btnUpdateInstallmentResource1"
                                                                        OnClick="btnUpdateInstallment_Click" />
                                                                </FooterTemplate>
                                                            </asp:TemplateField>
                                                        </Columns>
                                                        <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                    </eska:GridView>
                                                </div>
                                            </div>
                                            <asp:HiddenField ID="hfTotalInstallment" runat="server"></asp:HiddenField>
                                            <asp:HiddenField ID="hfTotalPercentage" runat="server"></asp:HiddenField>
                                            <asp:HiddenField ID="hfTotalInstFees" runat="server"></asp:HiddenField>
                                            <asp:HiddenField ID="hfTotalInstComm" runat="server"></asp:HiddenField>
                                            <asp:HiddenField ID="hfTotalGrossPremium" runat="server"></asp:HiddenField>
                                            <asp:HiddenField ID="hfOutstandingPremium" runat="server"></asp:HiddenField>
                                            <asp:HiddenField ID="hfOutstandingCommission" runat="server"></asp:HiddenField>
                                            <asp:HiddenField ID="hfInstalmentsCom" runat="server" />
                                            <asp:HiddenField ID="hfInstalmentsComGross" runat="server" />
                                            <asp:HiddenField ID="hfInstalmentsChargeGross" runat="server" />
                                            <asp:HiddenField ID="hfInstalmentsCommCalc" runat="server" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
            <Triggers>
                <asp:PostBackTrigger ControlID="ImgBtnExportInstallments" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="UpdatePanel1" RenderMode="Inline"
            UpdateMode="Conditional">
            <ContentTemplate>
                <AJAX:TabContainer runat="server" ID="tcPolicyInstallmentDetails" ActiveTabIndex="0">
                    <AJAX:TabPanel ID="tpPolicyInstallmentDetails" runat="server" HeaderText="Installment Modifications"
                        TabIndex="0" meta:resourcekey="tpPolicyInstallmentDetailsResource">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upPolicyInstallmentDetails" RenderMode="Inline"
                                UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Panel ID="pnlPolicyInstallmentDetails" runat="server" meta:resourcekey="pnlPolicyInstallmentDetailsResource1">
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblInstallmentModifications" runat="server" meta:resourcekey="lblInstallmentModificationsResource1">Installment Modifications</asp:Label>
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
                                                                <asp:Label ID="lblDueDate_InstallmentModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDueDate_InstallmentModificationsResource1">Due Date</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li class="form-date-time">
                                                                        <uc2:Date ReadOnly="true" ID="dpDueDate" runat="server" CssClass="form-control form-des" />
                                                                        <AJAX:ValidatorCalloutExtender ID="vceDueDate" runat="server" TargetControlID="rfvDueDate"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator ID="rfvDueDate" runat="server" ControlToValidate="dpDueDate"
                                                                            ErrorMessage="Due Date is required" ValidationGroup="updateinstallment" meta:resourcekey="rfvDueDateResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblGrossPremium_InstallmentModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblGrossPremium_InstallmentModificationsResource1">Gross Premium</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtGrossPremium" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                            ReadOnly="True" meta:resourcekey="txtGrossPremiumResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblGrossPremiumLC_InstallmentModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblGrossPremiumLC_InstallmentModificationsResource1">Gross Premium LC</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtGrossPremiumLC" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                            ReadOnly="True" meta:resourcekey="txtGrossPremiumLCResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblInstAmount_InstallmentModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInstAmount_InstallmentModificationsResource1">Inst Amount</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtInstAmount" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                            ReadOnly="True" meta:resourcekey="txtInstAmountResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblExrate_InstallmentModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblExrate_InstallmentModificationsResource1">Ex-Rate</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <uc1:Currency ID="cExrate" runat="server" CssClass="form-control form-des" ReadOnly="true"></uc1:Currency>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblInstAmountLC_InstallmentModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInstAmountLC_InstallmentModificationsResource1">Inst Amount LC</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtInstAmountLC" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                            ReadOnly="True" meta:resourcekey="txtInstAmountLCResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblFeesAmount_InstallmentModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFeesAmount_InstallmentModificationsResource1">Fees Amount</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtInstFeesAmount" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                            ReadOnly="True" meta:resourcekey="txtInstFeesAmountResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblFeesAmountLC_InstallmentModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFeesAmountLC_InstallmentModificationsResource1">Fees Amount LC</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtInstFeesAmountLC" TabIndex="-1" runat="server" CssClass="form-control form-des" ReadOnly="True" meta:resourcekey="txtInstFeesAmountLCResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblCommission_InstallmentModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCommission_InstallmentModificationsResource1">Commission</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtCommission" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                            ReadOnly="True" meta:resourcekey="txtCommissionResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblCommissionLC_InstallmentModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCommissionLC_InstallmentModificationsResource1">Commission LC</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtCommissionLC" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                            ReadOnly="True" meta:resourcekey="txtCommissionLCResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblPercentage_InstallmentModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPercentage_InstallmentModificationsResource1">Percentage</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField ReadOnly="true" ID="txtInsPercentage" runat="server" CssClass="form-control form-des"
                                                                            AcceptDecimalPoint="True" FieldType="Percent" meta:resourcekey="txtInsPercentageResource1"></eska:IntegerField>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblOsPremiumLC" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblOsPremiumResource1">OS Premium</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtOsPremiumLC" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                            ReadOnly="True"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblOsCommissionLC" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblOsCommissionResource1">OS Commission</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtOsCommissionLC" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                            ReadOnly="True"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblInwardCommision" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInwardCommisionResource1">Inward Commission</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtInwardCommisionAmount" TabIndex="-1" runat="server" CssClass="form-control form-des" ReadOnly="True"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblInwardCommisionAmount" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInwardCommisionAmountResource1">Premium after Commission</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtInwardNetCommisionAmount" TabIndex="-1" runat="server" CssClass="form-control form-des" ReadOnly="True"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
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
                    <AJAX:TabPanel ID="tpPaymentMethod" runat="server" HeaderText="Payment Method"
                        TabIndex="1" meta:resourcekey="tpPaymentMethodResource" Visible="false">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upPaymentMethod" RenderMode="Inline"
                                UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Panel ID="pnlPaymentMethod" runat="server" meta:resourcekey="pnlPaymentMethodResource1">
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblPaymentMethodheader" runat="server" meta:resourcekey="lblPaymentMethodheader">Payment Method</asp:Label>
                                                            </span>
                                                        </h3>
                                                        <div class="box-tools pull-right">
                                                            <asp:LinkButton ID="btnDeletePaymentMethod" OnClick="btnDeletePaymentMethod_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                        </div>
                                                        <!-- /.box-tools -->
                                                    </div>
                                                    <!-- /.box-header -->
                                                    <div class="box-body">
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblPaymentMethodEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPaymentMethodEntryResource1">Payment Method</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:DropDownList ID="ddlPaymentMethodEntry" runat="server" CssClass="form-control form-req"
                                                                            AutoPostBack="true" meta:resourcekey="ddlPaymentMethodEntryResource1" OnSelectedIndexChanged="ddlPaymentMethodEntry_SelectedIndexChanged">
                                                                        </eska:DropDownList>
                                                                        <AJAX:ValidatorCalloutExtender ID="vcePaymentMethodEntry" runat="server" TargetControlID="rfvPaymentMethodEntry" Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator ID="rfvPaymentMethodEntry" runat="server" ErrorMessage="Payment Method is required"
                                                                            ControlToValidate="ddlPaymentMethodEntry" ValidationGroup="SavePaymentMethod" CssClass="error-control" meta:resourcekey="rfvPaymentMethodEntryResource1"></asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblCashierEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCashierEntryResource1">Cashier</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox ID="sggCashierEntry" runat="server" AutoPostBack="true" CssClass="form-control ajax-form-req"
                                                                            DataTable="" DataTextField="" DataValueField="ID" FilterBy="NAME" FilterMode="AnyWhere"
                                                                            OnChange="" OrderBy="" Source="StoredProcedure"
                                                                            SQLQuery="">
                                                                        </eska:SuggestTextBox>
                                                                        <AJAX:ValidatorCalloutExtender ID="vcCashierEntry" runat="server" Enabled="True" TargetControlID="rfvCashierEntry">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator ID="rfvCashierEntry" runat="server" ControlToValidate="sggCashierEntry" Enabled="True"
                                                                            ErrorMessage="Cashier is required" ValidationGroup="SavePaymentMethod" meta:resourceKey="rfvCashierEntryResoruce1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblAmountEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAmountEntryResource1">Amount</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtAmountEntry" TabIndex="-1" runat="server" CssClass="form-control form-des"
                                                                            ReadOnly="True" meta:resourcekey="txtAmountEntryResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblAmountLcEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAmountLcEntryResource1">Amount LC</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtAmountLcEntry" runat="server" ReadOnly="True" CssClass="form-control form-des"
                                                                            MaxLength="80" TabIndex="-1" meta:resourcekey="txtAmountLcEntryResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblExrateEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblExrateEntryResource1">Exrate</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <uc1:Currency ID="cExrateEntry" runat="server" CurrencyRequired="true" ValidationGroup="save" CssClass="form-control"
                                                                            ReadOnly="true"></uc1:Currency>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4" id="lblBankNameField" runat="server" visible="false">
                                                                <asp:Label ID="lblCardHolderBankEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCardHolderBankEntryResource1" >Card Holder Bank</asp:Label>
                                                                <asp:Label ID="lblDraweeBankEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblDraweeBankEntryResource1">Drawee Bank</asp:Label>
                                                                <asp:Label ID="lblBankNameEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBankNameEntryResource1">Bank</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox ID="sggBankNameEntry" runat="server" CssClass="form-control ajax-form-req"
                                                                            DataTextField="NAME" DataValueField="CODE" Source="StoredProcedure"
                                                                            DataTable="" AutoPostBack="true" FilterMode="AnyWhere" SQLQuery="" OnTextChange="sggBankNameEntry_TextChange">
                                                                        </eska:SuggestTextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvBankNameEntry" runat="server" ErrorMessage="Bank Name is required"
                                                                            ControlToValidate="sggBankNameEntry" ValidationGroup="SavePaymentMethod" SetFocusOnError="True"
                                                                            meta:resourcekey="rfvBankNameEntryResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceBankNameEntry" runat="server" TargetControlID="rfvBankNameEntry"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row" id="CreditCardRow" runat="server" Visible="false">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblCreditCardType" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCreditCardTypeResource1">Credit Card Type</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:DropDownList ID="ddlCreditCardType" runat="server" CssClass="form-control form-req"
                                                                            AutoPostBack="true" meta:resourcekey="dddlCreditCardTypeResource1">
                                                                        </eska:DropDownList>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceCreditCardType" runat="server" TargetControlID="rfvCreditCardType" Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator ID="rfvCreditCardType" runat="server" ErrorMessage="Credit Card Type is required"
                                                                            ControlToValidate="ddlCreditCardType" ValidationGroup="SavePaymentMethod" CssClass="error-control" meta:resourcekey="rfvCreditCardTypeResource1"></asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblDepositeDateEntry" CssClass="control-label col-sm-5 col-xs-12" meta:Resourcekey="lblDepositeDateEntryResource1">Deposite Date
                                                                </asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li class="form-date-time">
                                                                        <uc2:Date ID="dpDepositeDateEntry" runat="server" AcceptTime="false" CssClass="form-control  form-req" />
                                                                        <asp:RequiredFieldValidator ID="rfvDepositeDateEntry" runat="server" ErrorMessage="Deposite Date is required"
                                                                            ValidationGroup="SavePaymentMethod" CssClass="error-control" ControlToValidate="dpDepositeDateEntry" meta:resourcekey="rfvDepositeDateEntryResource1">* </asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceDepositeDateEntry" runat="server" Enabled="True" TargetControlID="rfvDepositeDateEntry">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblApprovalNoEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblApprovalNoEntryResource1">Approval Number</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtApprovalNoEntry" runat="server" CssClass="form-control form-req"
                                                                            MaxLength="200" meta:resourcekey="txtApprovalNoEntryResource1"></asp:TextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvApprovalNoEntry" runat="server" ErrorMessage="Approval Number is required"
                                                                            ControlToValidate="txtApprovalNoEntry" ValidationGroup="SavePaymentMethod" SetFocusOnError="True"
                                                                            meta:resourcekey="rfvApprovalNoEntryResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceApprovalNoEntry" runat="server" TargetControlID="rfvApprovalNoEntry"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row" id="BankTransferRow" runat="server" Visible="false">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblBankBranchEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBankBranchEntryResource1">Bank Branch</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox ID="sggBankBranchEntry" runat="server" CssClass="form-control ajax-form-req"
                                                                            DataTextField="NAME" DataValueField="CODE" Source="StoredProcedure"
                                                                            DataTable="" AutoPostBack="true" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggBankBranchEntryResource1"
                                                                            OnChange="" OrderBy="" SQLQuery="">
                                                                        </eska:SuggestTextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvBankBranchEntry" runat="server" ErrorMessage="Bank Branch Name is required"
                                                                            ControlToValidate="sggBankBranchEntry" ValidationGroup="SavePaymentMethod" SetFocusOnError="True"
                                                                            meta:resourcekey="rfvsggBankBranchEntryResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceBankBranchEntry" runat="server" TargetControlID="rfvBankBranchEntry"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblTransferDateEntry" CssClass="control-label col-sm-5 col-xs-12" meta:Resourcekey="lblTransferDateEntryResource1">Transfer Date
                                                                </asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li class="form-date-time">
                                                                        <uc2:Date ID="dpTransferDateEntry" runat="server" AcceptTime="false" CssClass="form-control form-req" />
                                                                        <asp:RequiredFieldValidator ID="rfvTransferDateEntry" runat="server" ErrorMessage="Transfer Date is required"
                                                                            ValidationGroup="SavePaymentMethod" CssClass="error-control" ControlToValidate="dpTransferDateEntry" meta:resourcekey="rfvTransferDateEntryResource1">* </asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceTransferDateEntry" runat="server" Enabled="True" TargetControlID="rfvTransferDateEntry">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblBankReferenceEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBankReferenceEntryResource1">Bank Reference</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtBankReference" runat="server" CssClass="form-control form-req"
                                                                            MaxLength="200" meta:resourcekey="txtBankReferenceResource1"></asp:TextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvBankReference" runat="server" ErrorMessage="Bank Reference is required"
                                                                            ControlToValidate="txtBankReference" ValidationGroup="SavePaymentMethod" SetFocusOnError="True"
                                                                            meta:resourcekey="rfvBankReferenceResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceBankReference" runat="server" TargetControlID="rfvBankReference"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row" id="ChequeRow" runat="server" Visible="false">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblDraweeNameEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblDraweeNameEntryResource1">Drawee Name</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtDraweeNameEntry" runat="server" CssClass="form-control form-req"
                                                                            MaxLength="200" meta:resourcekey="txtDraweeNameEntryResource1"></asp:TextBox>
                                                                            <asp:RequiredFieldValidator ID="rfvDraweeNameEntry" runat="server" ErrorMessage="Drawee Name is required"
                                                                            ControlToValidate="txtDraweeNameEntry" ValidationGroup="SavePaymentMethod" SetFocusOnError="True"
                                                                            meta:resourcekey="rfvDraweeNameEntryResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceDraweeNameEntry" runat="server" TargetControlID="rfvDraweeNameEntry"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblChequeNoEntry" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblChequeNoEntryResource1">Cheque No</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField runat="server" CssClass="form-control form-req" ID="txtChequeNoEntry"
                                                                            FieldType="Integer" meta:resourcekey="txtChequeNoEntryResource1"></eska:IntegerField>
                                                                        <asp:RequiredFieldValidator ID="rfvChequeNoEntry" runat="server" ErrorMessage="Cheque No is required"
                                                                            ControlToValidate="txtChequeNoEntry" ValidationGroup="SavePaymentMethod" SetFocusOnError="True"
                                                                            meta:resourcekey="rfvChequeNoEntryResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceChequeNoEntry" runat="server" TargetControlID="rfvChequeNoEntry"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblDueDateEntry" CssClass="control-label col-sm-5 col-xs-12" meta:Resourcekey="lblDueDateEntryResource1">Due Date
                                                                </asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li class="form-date-time">
                                                                        <uc2:Date ID="dpDueDateEntry" runat="server" AcceptTime="false" CssClass="form-control form-req" />
                                                                        <asp:RequiredFieldValidator ID="rfvDueDateEntry" runat="server" ErrorMessage="Due Date is required"
                                                                            ValidationGroup="SavePaymentMethod" CssClass="error-control" ControlToValidate="dpDueDateEntry" meta:resourcekey="rfvDueDateEntryResource1">* </asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceDueDateEntry" runat="server" Enabled="True" TargetControlID="rfvDueDateEntry">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row" id="DepositeBankRow" runat="server" Visible="false">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblDepositeBankEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblDepositeBankEntryResource1">Deposite Bank</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox ID="sggDepositeBankEntry" runat="server" CssClass="form-control ajax-form-req"
                                                                            DataTextField="NAME" DataValueField="CODE" Source="StoredProcedure"
                                                                            DataTable="" AutoPostBack="true" FilterMode="AnyWhere" SQLQuery="" OnTextChange="sggDepositeBankEntry_TextChange">
                                                                        </eska:SuggestTextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvDepositeBankEntry" runat="server" ErrorMessage="Deposite Bank is required"
                                                                            ControlToValidate="sggDepositeBankEntry" ValidationGroup="SavePaymentMethod" SetFocusOnError="True"
                                                                            meta:resourcekey="rfvDepositeBankEntryResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceDepositeBankEntry" runat="server" TargetControlID="rfvDepositeBankEntry"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblDepositeBankBranchEntry" CssClass="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblDepositeBankBranchEntryResource1">Deposite Bank Branch</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox ID="sggDepositeBankBranchEntry" runat="server" CssClass="form-control ajax-form-req"
                                                                            DataTextField="NAME" DataValueField="CODE" Source="StoredProcedure"
                                                                            DataTable="" AutoPostBack="true" FilterBy="" FilterMode="AnyWhere" meta:resourcekey="sggDepositeBankBranchEntryResource1"
                                                                            OnChange="" OrderBy="" SQLQuery="">
                                                                        </eska:SuggestTextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvDepositeBankBranchEntry" runat="server" ErrorMessage="Deposite Bank Branch Name is required"
                                                                            ControlToValidate="sggDepositeBankBranchEntry" ValidationGroup="SavePaymentMethod" SetFocusOnError="True"
                                                                            meta:resourcekey="rfvDepositeBankBranchEntryResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceDepositeBankBranchEntry" runat="server" TargetControlID="rfvDepositeBankBranchEntry"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <ul class="input-group col-sm-12 col-xs-12">
                                                                    <li>
                                                                        <asp:CheckBox ID="cbPDC" runat="server" Text="PDC" meta:resourcekey="lblcbPDCResource1"
                                                                            CssClass="lst-check" AutoPostBack="true" OnCheckedChanged="cbPDC_CheckedChanged"></asp:CheckBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="box-footer">
                                                        <asp:Button ID="btnPaymentMethodSave" OnClick="btnPaymentMethodSave_Click"
                                                            runat="server" CssClass="btn btn-primary btn-xs pull-right" ValidationGroup="SavePaymentMethod" Text="Save" meta:resourcekey="btnPaymentMethodSaveResource1"></asp:Button>
                                                        <asp:Button ID="btnPaymentMethodUpdate" Visible="false" OnClick="btnPaymentMethodUpdate_Click"
                                                            runat="server" CssClass="btn btn-primary btn-xs pull-right" meta:resourceKey="btnPaymentMethodUpdateResource1"
                                                            ValidationGroup="SavePaymentMethod" Text="Update"></asp:Button>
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
        <asp:UpdatePanel runat="server" ID="upInstallmentsCoinsurer" RenderMode="Inline"
            UpdateMode="Conditional">
            <ContentTemplate>
                <AJAX:TabContainer runat="server" ID="tcInstallments" ActiveTabIndex="0">
                    <AJAX:TabPanel ID="tpInstallmentFeesDetails" runat="server" HeaderText="Installment Fees Details"
                        TabIndex="0" meta:resourcekey="tpInstallmentFeesDetailsResource">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upInstallmentFeesDetails" RenderMode="Inline"
                                UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblInstallmentFeesDetails" runat="server" meta:resourcekey="lblInstallmentFeesDetailsResource1">Installment Fees Details</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <asp:LinkButton ID="imgbtnDeleteFees" OnClick="imgbtnDeleteFees_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" Visible="false" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                        <asp:LinkButton ID="imgbtnAddFees" OnClick="imgbtnAddFees_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" Visible="false" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                        <asp:LinkButton ID="ImgBtnExportFeesDetails" OnClick="ImgBtnExportFeesDetails_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridInstallmentFeesDetails,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridInstallmentFeesDetails,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdInstallmentFeesDetails">
                                                                    <div id="gridInstallmentFeesDetails" class="grid-container3">
                                                                        <!-- Edit DataGrid -->
                                                                        <eska:GridView ID="gvInstallmentFeesDetails" runat="server" AllowPaging="True" AutoGenerateColumns="False"
                                                                            CssClass="new-grid" DataKeyNames="ID" LinkableRows="false" GridContainer="tdInstallmentFeesDetails"
                                                                            meta:resourcekey="gvInstallmentFeesDetailsResource1" OnPageIndexChanging="gvInstallmentFeesDetails_PageIndexChanging"
                                                                            OnRowDataBound="gvInstallmentFeesDetails_RowDataBound" OnSelectedIndexChanging="gvInstallmentFeesDetails_SelectedIndexChanging"
                                                                            RowHoverCssClass="HoverRow" ShowCheckBox="true" ShowFooter="True">
                                                                            <PagerSettings FirstPageImageUrl="~/App_Themes/Images/First.gif" LastPageImageUrl="~/App_Themes/Images/last.gif"
                                                                                Mode="NextPreviousFirstLast" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                                                PreviousPageImageUrl="~/App_Themes/Images/last.gif" />
                                                                            <Columns>
                                                                                <asp:BoundField>
                                                                                    <ItemStyle Width="2%" />
                                                                                    <HeaderStyle Width="2%" />
                                                                                    <FooterStyle Width="2%" />
                                                                                </asp:BoundField>
                                                                                <asp:TemplateField HeaderText="Fee Name" meta:resourcekey="TemplateFieldResource1">
                                                                                    <ItemStyle Width="20%" />
                                                                                    <HeaderStyle Width="20%" />
                                                                                    <ItemTemplate>
                                                                                        <%# Eval("FeeType."+this.GetName) %>
                                                                                    </ItemTemplate>
                                                                                    <FooterStyle Width="20%" />
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Policy Fees Type" meta:resourcekey="POLICY_TYPE_NAMEResource6">
                                                                                    <ItemStyle Width="20%" />
                                                                                    <HeaderStyle Width="20%" />
                                                                                    <ItemTemplate>
                                                                                        <%# GetPolicyTypeName(Convert.ToInt32(Eval("ID")))%>
                                                                                    </ItemTemplate>
                                                                                    <FooterStyle Width="20%" />
                                                                                </asp:TemplateField>
                                                                                <asp:TemplateField HeaderText="Cover Type" meta:resourcekey="CoverTypeResource1">
                                                                                    <ItemStyle Width="14%" />
                                                                                    <HeaderStyle Width="14%" />
                                                                                    <ItemTemplate>
                                                                                        <%# Eval("CoverType." + this.GetName)%>
                                                                                    </ItemTemplate>
                                                                                    <FooterStyle Width="14%" />
                                                                                </asp:TemplateField>
                                                                                <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="FeesCurrencyBoundFieldResource6">
                                                                                    <HeaderStyle Width="14%"></HeaderStyle>
                                                                                    <ItemStyle Width="14%" HorizontalAlign="left"></ItemStyle>
                                                                                    <FooterStyle Width="14%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="FEE_PERCENT" HeaderText="Fees%" meta:resourceKey="FeesDataBoundResoruce1">
                                                                                    <ItemStyle Width="15%" HorizontalAlign="Right" />
                                                                                    <HeaderStyle Width="15%" />
                                                                                    <FooterStyle Width="15%" HorizontalAlign="Right" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="FeeAmountFormated" HeaderText="Amount" meta:resourcekey="BoundAmountResource">
                                                                                    <ItemStyle Width="15%" HorizontalAlign="Right" />
                                                                                    <HeaderStyle Width="15%" />
                                                                                    <FooterStyle Width="15%" HorizontalAlign="Right" />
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
                                    <asp:HiddenField ID="hfTotalFees" runat="server"></asp:HiddenField>
                                </ContentTemplate>
                                <Triggers>
                                    <asp:PostBackTrigger ControlID="ImgBtnExportFeesDetails" />
                                </Triggers>
                            </asp:UpdatePanel>
                            <asp:UpdatePanel runat="server" ID="upFeesModifications" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Panel ID="pnlFeesModifications" runat="server" UpdateMode="Conditional" RenderMode="Inline"
                                        meta:resourcekey="pnlFeesModificationsResource1" Visible="false">
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblFeesModifications" runat="server" meta:resourcekey="lblFeesModificationsResource1">Fees Modifications</asp:Label>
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
                                                                <asp:Label ID="lblFeesType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourceKey="lblFeesTyperesource1">Fees Type</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox ID="sggFeesType" runat="server" AutoPostBack="true" CssClass="form-control ajax-form-req"
                                                                            DataTable="" DataTextField="" DataValueField="ID" FilterBy="NAME" FilterMode="AnyWhere"
                                                                            OnChange="" OnTextChange="sggFeesType_TextChange" OrderBy="" Source="StoredProcedure"
                                                                            SQLQuery="">
                                                                        </eska:SuggestTextBox>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceFeesType" runat="server" Enabled="True" TargetControlID="rfvFeesType">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator ID="rfvFeesType" runat="server" ControlToValidate="sggFeesType"
                                                                            ErrorMessage="Fees Type is required" ValidationGroup="SAVE" meta:resourceKey="rfvFeesTyperesoruce1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblPolicyFeesType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourceKey="lblPolicyFeesTypeResoruce1">Policy Fees Type</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox ID="sggPolicyFeesType" runat="server" AutoPostBack="true" CssClass="form-control ajax-form-req"
                                                                            DataTable="" DataTextField="ID" DataValueField="NAME" FilterBy="" FilterMode="AnyWhere"
                                                                            OnChange="" OnTextChange="sggPolicyFeesType_TextChange" OrderBy="" Source="StoredProcedure"
                                                                            SQLQuery="">
                                                                        </eska:SuggestTextBox>
                                                                        <AJAX:ValidatorCalloutExtender ID="vcePolicyFeesType" runat="server" Enabled="True"
                                                                            TargetControlID="rfvPolicyFeesType">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator ID="rfvPolicyFeesType" runat="server" ControlToValidate="sggPolicyFeesType"
                                                                            ErrorMessage="Policy Fees Type is required" ValidationGroup="SAVE" meta:resourceKey="rfvPolicyFeesTypeResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblFees_FeesModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFees_FeesModificationsResource1">Fees %</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:HiddenField ID="hfInstalmmentAmount" runat="server" />
                                                                        <eska:IntegerField ID="txtFeesPercentage" runat="server" AcceptDecimalPoint="false"
                                                                            AutoFormat="True" CssClass="form-control form" FieldType="Percent" meta:resourcekey="txtFeesPercentageResource1"></eska:IntegerField>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblFeesAmount_FeesModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFeesAmount_FeesModificationsResource1">Fees Amount</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:HiddenField ID="hfFeeType" runat="server" />
                                                                        <eska:IntegerField ID="txtFeesAmount" runat="server" AcceptDecimalPoint="True" AcceptNegative="True"
                                                                            AutoFormat="True" CssClass="form-control form" DecimalMaxLength="3" FieldType="None" IntegerMaxLength="15"
                                                                            meta:resourcekey="txtFeesAmountResource1"></eska:IntegerField>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblFeesAmountLC_FeesModifications" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFeesAmountLC_FeesModificationsResource1">Fees Amount LC</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtFeesAmountLC" runat="server" CssClass="form-control form-des" meta:resourcekey="txtFeesAmountLCResource1"
                                                                            ReadOnly="True" TabIndex="-1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblFeesAmountLatest" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourceKey="lblFeesAmountLatestResource1">Latest Fees Amount</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:HiddenField ID="hfFeesAmountLatest" runat="server" />
                                                                        <asp:TextBox ID="txtFeesAmountLatest" runat="server" CssClass="form-control form-des" ReadOnly="True"
                                                                            TabIndex="-1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="box-footer">
                                                        <asp:Button ID="btnUpdateFee" runat="server" CssClass="btn btn-primary btn-xs pull-right" meta:resourcekey="btnUpdateFeeResource1"
                                                            OnClick="btnUpdateFee_Click" Text="Update" ValidationGroup="SAVE" />
                                                        <asp:Button ID="btnSaveFees" runat="server" CssClass="btn btn-primary btn-xs pull-right" OnClick="btnSaveFees_Click"
                                                            meta:resourceKey="btnSaveFeesResource1" Text="Save" ValidationGroup="SAVE" />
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
                    <AJAX:TabPanel ID="tpInstallmentDiscounts" runat="server" HeaderText="Installment Discounts Details"
                        TabIndex="0" meta:resourcekey="tpInstallmentDiscountDetailsResource">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upInstallmentDiscountDetails" RenderMode="Inline"
                                UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblInstallmentDiscountsDetails" runat="server" meta:resourcekey="lblInstallmentDiscountsDetailsResource1">Installment Discounts Details</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <asp:LinkButton ID="ImgBtnExportDiscountsDetails" OnClick="ImgBtnExportDiscountsDetails_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridInstallmentDiscountsDetails,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridInstallmentDiscountsDetails,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdInstallmentDiscountDetails">
                                                                    <div id="gridInstallmentDiscountsDetails" class="grid-container3">
                                                                        <!-- Edit DataGrid -->
                                                                        <eska:GridView ID="gvInstallmentDiscountsDetails" runat="server" AllowPaging="True"
                                                                            AutoGenerateColumns="False" CssClass="new-grid" DataKeyNames="ID" LinkableRows="false"
                                                                            GridContainer="tdInstallmentDiscountDetails" meta:resourcekey="gvInstallmentFeesDetailsResource1"
                                                                            OnPageIndexChanging="gvInstallmentDiscountsDetails_PageIndexChanging" OnRowDataBound="gvInstallmentDiscountsDetails_RowDataBound"
                                                                            RowHoverCssClass="HoverRow" ShowCheckBox="true" ShowFooter="True">
                                                                            <PagerSettings FirstPageImageUrl="~/App_Themes/Images/First.gif" LastPageImageUrl="~/App_Themes/Images/last.gif"
                                                                                Mode="NextPreviousFirstLast" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                                                PreviousPageImageUrl="~/App_Themes/Images/last.gif" />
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
                                                                                <asp:BoundField DataField="DISCOUNT_AMOUNT" HeaderText="Discount Amount" meta:resourcekey="BoundDISCOUNT_AMOUNTResource">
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
                                    <asp:HiddenField ID="hfTotalDiscounts" runat="server"></asp:HiddenField>
                                </ContentTemplate>
                                <Triggers>
                                    <asp:PostBackTrigger ControlID="ImgBtnExportDiscountsDetails" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </ContentTemplate>
                    </AJAX:TabPanel>
                    <AJAX:TabPanel ID="tpInwardCommission" Enabled="false" runat="server" HeaderText="Commissions"
                        TabIndex="1" meta:resourcekey="tpInwardCommissionResource1">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upPolicyInwardCommissionList" RenderMode="Inline"
                                UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Panel ID="pnlPolicyInwardCommissionList" runat="server">
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblInwardCommissions" runat="server" meta:resourcekey="lblInwardCommissionsResource1">Commissions</asp:Label>
                                                            </span>
                                                        </h3>
                                                        <div class="box-tools pull-right">
                                                            <asp:CheckBox ID="cbDeleteAllCommission" CssClass="lst-check checkbox-inline" runat="server" Text="Apply to all"
                                                                ToolTip="Delete the selected Commissions in all Installments" meta:resourcekey="cbDeleteAllCommissionResource1" />
                                                            <asp:LinkButton ID="imgbtnInwardCommisionDelete" OnClick="imgbtnInwardCommisionDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="imgbtnInwardCommisionAdd" OnClick="imgbtnInwardCommisionAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="imgExportCommission" OnClick="imgExportCommission_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                            <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyInwardCommission,30);"><i class="fa fa-plus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyInwardCommission,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                        </div>
                                                    </div>
                                                    <!-- /.box-header -->
                                                    <div class="box-body">
                                                        <div class="dataTables_wrapper">
                                                            <div class="row">
                                                                <div class="col-sm-12 table-responsive">
                                                                    <div id="tdPolicyInwardCommission">
                                                                        <div id="gridPolicyInwardCommission" class="grid-container3">
                                                                            <!-- Edit DataGrid -->
                                                                            <eska:GridView ID="gvPolicyInwardCommission" runat="server" CssClass="new-grid" RowHoverCssClass="HoverRow"
                                                                                GridContainer="tdPolicyInwardCommission" AllowPaging="True" DataKeyNames="ID"
                                                                                ShowCheckBox="true" AutoGenerateColumns="False" ShowFooter="True" OnPageIndexChanging="gvPolicyInwardCommission_PageIndexChanging"
                                                                                OnRowDataBound="gvPolicyInwardCommission_RowDataBound" OnSelectedIndexChanging="gvPolicyInwardCommission_SelectedIndexChanging"
                                                                                meta:resourcekey="gvPolicyInwardCommissionResource1">
                                                                                <PagerSettings LastPageImageUrl="~/App_Themes/Images/last.gif" PreviousPageImageUrl="~/App_Themes/Images/prev.gif"
                                                                                    FirstPageImageUrl="~/App_Themes/Images/First.gif" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                                                    Mode="NextPreviousFirstLast"></PagerSettings>
                                                                                <Columns>
                                                                                    <asp:BoundField>
                                                                                        <ItemStyle Width="2%"></ItemStyle>
                                                                                        <HeaderStyle Width="2%"></HeaderStyle>
                                                                                        <FooterStyle Width="2%"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="Commission Type" meta:resourcekey="TemplateFieldResource7">
                                                                                        <ItemStyle Width="20%"></ItemStyle>
                                                                                        <HeaderStyle Width="20%"></HeaderStyle>
                                                                                        <ItemTemplate>
                                                                                            <%#Eval("CommissionType."+this.GetName) %>
                                                                                        </ItemTemplate>
                                                                                        <FooterStyle Width="20%"></FooterStyle>
                                                                                    </asp:TemplateField>
                                                                                    <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="InwardCurrencyBoundFieldResource6">
                                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                                        <ItemStyle Width="7%" HorizontalAlign="left"></ItemStyle>
                                                                                        <FooterStyle Width="7%"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="COMM_PERCENT" HeaderText="Commission %" meta:resourcekey="BoundCOMM_PERCENTResource">
                                                                                        <ItemStyle Width="9%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="9%"></HeaderStyle>
                                                                                        <FooterStyle Width="9%" HorizontalAlign="Right"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="CommissionAmountFormated" HeaderText="Commission Amount"
                                                                                        meta:resourcekey="BoundCommissionAmountResource">
                                                                                        <ItemStyle Width="16%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="16%"></HeaderStyle>
                                                                                        <FooterStyle Width="16%" HorizontalAlign="Right"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="Customer Name" meta:resourcekey="TemplateFieldCustomerResource7">
                                                                                        <ItemStyle Width="22%"></ItemStyle>
                                                                                        <HeaderStyle Width="22%"></HeaderStyle>
                                                                                        <ItemTemplate>
                                                                                            <%#Eval("Customer.SEGMENT_CODE")%>
                                                                                            <%#Eval("Customer."+this.GetName)%>
                                                                                        </ItemTemplate>
                                                                                        <FooterStyle Width="22%"></FooterStyle>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Account Name" meta:resourcekey="TemplateFieldAccountResource7">
                                                                                        <ItemStyle Width="24%"></ItemStyle>
                                                                                        <HeaderStyle Width="24%"></HeaderStyle>
                                                                                        <ItemTemplate>
                                                                                            <%#Eval("Account.SEGMENT_CODE")%>
                                                                                            <%#Eval("Account."+this.GetName) %>
                                                                                        </ItemTemplate>
                                                                                        <FooterStyle Width="24%"></FooterStyle>
                                                                                    </asp:TemplateField>
                                                                                </Columns>
                                                                                <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                            </eska:GridView>
                                                                            <asp:HiddenField ID="hfTotalInwardCommission" runat="server"></asp:HiddenField>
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
                                    <asp:PostBackTrigger ControlID="imgExportCommission" />
                                </Triggers>
                            </asp:UpdatePanel>
                            <asp:UpdatePanel runat="server" ID="upPolicyInwardCommissionEntry" RenderMode="Inline"
                                UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Panel ID="pnlPolicyInwardCommissionEntry" runat="server" meta:resourcekey="pnlPolicyInwardCommissionEntryResource1">
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblInwardCommissionModification" runat="server" meta:resourcekey="lblInwardCommissionModificationResource1">Commissions Modification</asp:Label>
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
                                                                <asp:Label ID="lblCommissionType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCommissionTypeResource1">Commission Type</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox ID="sggCommissionType" runat="server" CssClass="form-control ajax-form-req"
                                                                            Source="StoredProcedure" DataTable="" AutoPostBack="True" DataTextField="" DataValueField="ID"
                                                                            FilterBy="NAME" FilterMode="AnyWhere" OnTextChange="sggCommissionType_TextChange">
                                                                        </eska:SuggestTextBox>
                                                                        <asp:RequiredFieldValidator runat="server" ID="rfvCommissionType" ControlToValidate="sggCommissionType"
                                                                            Enabled="true" ValidationGroup="updatecommission" ErrorMessage="Commission percent is required" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceCommissionType" runat="server" TargetControlID="rfvCommissionType"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblCommission" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCommissionResource1">Commission %</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField ID="txtCommissionPercent" runat="server" CssClass="form-control form-req"
                                                                            AcceptDecimalPoint="True" DecimalMaxLength="5" IntegerMaxLength="5" FieldType="None"
                                                                            meta:resourcekey="txtCommissionPercentResource1"></eska:IntegerField><AJAX:ValidatorCalloutExtender
                                                                                ID="vceCommissionPercent" runat="server" TargetControlID="rfvCommissionPercent"
                                                                                Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator
                                                                            ID="rfvCommissionPercent" runat="server" ValidationGroup="updatecommission" ControlToValidate="txtCommissionPercent"
                                                                            ErrorMessage="Commission Percent is required" meta:resourcekey="rfvCommissionPercentResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblCommAmount" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCommAmountResource1">Comm. Amount</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField ID="txtCommissionAmount" runat="server" CssClass="form-control form-req"
                                                                            AcceptDecimalPoint="True" AutoFormat="True" DecimalMaxLength="3" IntegerMaxLength="15"
                                                                            FieldType="None" meta:resourcekey="txtCommissionAmountResource1"></eska:IntegerField><AJAX:ValidatorCalloutExtender
                                                                                ID="vceCommissionAmount" runat="server" TargetControlID="rfvCommissionAmount"
                                                                                Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator
                                                                            ID="rfvCommissionAmount" runat="server" ValidationGroup="updatecommission" ControlToValidate="txtCommissionAmount"
                                                                            ErrorMessage="Commission Amount is required" meta:resourcekey="rfvCommissionAmountResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblExrate" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblExrateResource1">Currency / Exrate</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <uc1:Currency ID="cCommissionExrate" runat="server" CurrencyRequired="true" ValidationGroup="updatecommission" CssClass="form-control"
                                                                            ReadOnly="true"></uc1:Currency>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblCommAmountLC" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCommAmountLCResource1">Comm. Amount LC</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtCommissionAmountLC" runat="server" ReadOnly="True" CssClass="form-control form-des"
                                                                            MaxLength="80" TabIndex="-1" meta:resourcekey="txtCommissionAmountLCResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblCustomerEntry" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCustomerEntryResource">Customer</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox runat="server" ID="sggCustomerEntry" CssClass="form-control ajax-form-req"
                                                                            Source="StoredProcedure" OnTextChange="sggCustomerEntry_TextChange" AutoPostBack="true">
                                                                        </eska:SuggestTextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvCustomerEntry" runat="server" SetFocusOnError="True"
                                                                            ControlToValidate="sggCustomerEntry" ErrorMessage="Customer is Required" Enabled="true"
                                                                            ValidationGroup="updatecommission" meta:resourcekey="rfvCustomerEntryResource" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceCustomerEntry" runat="server" TargetControlID="rfvCustomerEntry"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblAccountEntry" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAccountEntryResource">Account</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox runat="server" ID="sggAccountEntry" CssClass="form-control ajax-form-req"
                                                                            Source="StoredProcedure">
                                                                        </eska:SuggestTextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvAccountEntry" runat="server" SetFocusOnError="True"
                                                                            ControlToValidate="sggAccountEntry" ErrorMessage="Account is Required" Enabled="true"
                                                                            ValidationGroup="updatecommission" meta:resourcekey="rfvAccountEntryResource" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceAccountEntry" runat="server" TargetControlID="rfvAccountEntry"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:CheckBox ID="chkApplyToAll" runat="server" Text="Apply To All Installments" CssClass="lst-check checkbox-inline"
                                                                    meta:resourcekey="chkApplyToAllResource1" AutoPostBack="false" Checked="true"
                                                                    Style="direction: ltr"></asp:CheckBox>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="box-footer">
                                                        <asp:Button ID="btnUpdateCommission" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Update"
                                                            ValidationGroup="updatecommission" OnClick="btnUpdateCommission_Click" meta:resourcekey="btnUpdateCommissionResource1"></asp:Button>
                                                        <asp:Button ID="btnSaveCommission" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Save"
                                                            ValidationGroup="updatecommission" meta:resourcekey="btnSaveCommissionResource1"
                                                            OnClick="btnSaveCommission_Click"></asp:Button>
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
                    <AJAX:TabPanel ID="tpInwardCharges" Enabled="false" runat="server" HeaderText="Charges"
                        TabIndex="1" meta:resourcekey="tpInwardChargesResource1">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upPolicyInwardChargesList" RenderMode="Inline"
                                UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Panel ID="pnlPolicyInwardChargesList" runat="server">
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblInwardCharges" runat="server" meta:resourcekey="lblInwardChargesResource1">Charges</asp:Label></h1>
                                                            </span>
                                                        </h3>
                                                        <div class="box-tools pull-right">
                                                            <asp:CheckBox ID="cbDeleteAllCharges" CssClass="lst-check checkbox-inline" runat="server" Text="Apply to all"
                                                                ToolTip="Delete the selected Charges in all Installments" meta:resourcekey="cbDeleteAllDiscountsResource1" />
                                                            <asp:LinkButton ID="imgbtnInwardChargesDelete" OnClick="imgbtnInwardChargesDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="imgbtnInwardChargesAdd" OnClick="imgbtnInwardChargesAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                            <asp:LinkButton ID="imgExportCharges" OnClick="imgExportCharges_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                            <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyInwardCharges,30);"><i class="fa fa-plus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyInwardCharges,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                            <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                        </div>
                                                    </div>
                                                    <!-- /.box-header -->
                                                    <div class="box-body">
                                                        <div class="dataTables_wrapper">
                                                            <div class="row">
                                                                <div class="col-sm-12 table-responsive">
                                                                    <div id="tdPolicyInwardCharges">
                                                                        <div id="gridPolicyInwardCharges" class="grid-container3">
                                                                            <!-- Edit DataGrid -->
                                                                            <eska:GridView ID="gvPolicyInwardCharges" runat="server" CssClass="new-grid" RowHoverCssClass="HoverRow"
                                                                                GridContainer="tdPolicyInwardCharges" AllowPaging="True" DataKeyNames="ID" ShowCheckBox="true"
                                                                                AutoGenerateColumns="False" ShowFooter="True" OnPageIndexChanging="gvPolicyInwardCharges_PageIndexChanging"
                                                                                OnRowDataBound="gvPolicyInwardCharges_RowDataBound" OnSelectedIndexChanging="gvPolicyInwardCharges_SelectedIndexChanging"
                                                                                meta:resourcekey="gvPolicyInwardChargesResource1">
                                                                                <PagerSettings LastPageImageUrl="~/App_Themes/Images/last.gif" PreviousPageImageUrl="~/App_Themes/Images/prev.gif"
                                                                                    FirstPageImageUrl="~/App_Themes/Images/First.gif" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                                                    Mode="NextPreviousFirstLast"></PagerSettings>
                                                                                <Columns>
                                                                                    <asp:BoundField>
                                                                                        <ItemStyle Width="2%"></ItemStyle>
                                                                                        <HeaderStyle Width="2%"></HeaderStyle>
                                                                                        <FooterStyle Width="2%"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="Charge Type" meta:resourcekey="TemplateFieldChargesResource7">
                                                                                        <ItemStyle Width="20%"></ItemStyle>
                                                                                        <HeaderStyle Width="20%"></HeaderStyle>
                                                                                        <ItemTemplate>
                                                                                            <%#Eval("CommissionType."+this.GetName) %>
                                                                                        </ItemTemplate>
                                                                                        <FooterStyle Width="20%"></FooterStyle>
                                                                                    </asp:TemplateField>
                                                                                    <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="InwardCurrencyBoundFieldResource6">
                                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                                        <ItemStyle Width="7%" HorizontalAlign="left"></ItemStyle>
                                                                                        <FooterStyle Width="7%"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="COMM_PERCENT" HeaderText="Charge %" meta:resourcekey="BoundCharges_PERCENTResource">
                                                                                        <ItemStyle Width="7%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="7%"></HeaderStyle>
                                                                                        <FooterStyle Width="7%" HorizontalAlign="Right"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:BoundField DataField="CommissionAmountFormated" HeaderText="Charges Amount"
                                                                                        meta:resourcekey="BoundCommissionAmountResource">
                                                                                        <ItemStyle Width="18%" HorizontalAlign="Right"></ItemStyle>
                                                                                        <HeaderStyle Width="18%"></HeaderStyle>
                                                                                        <FooterStyle Width="18%" HorizontalAlign="Right"></FooterStyle>
                                                                                    </asp:BoundField>
                                                                                    <asp:TemplateField HeaderText="Customer Name" meta:resourcekey="TemplateFieldCustomerResource71">
                                                                                        <ItemStyle Width="22%"></ItemStyle>
                                                                                        <HeaderStyle Width="22%"></HeaderStyle>
                                                                                        <ItemTemplate>
                                                                                            <%#Eval("Customer.SEGMENT_CODE")%>
                                                                                            <%#Eval("Customer."+this.GetName)%>
                                                                                        </ItemTemplate>
                                                                                        <FooterStyle Width="22%"></FooterStyle>
                                                                                    </asp:TemplateField>
                                                                                    <asp:TemplateField HeaderText="Account Name" meta:resourcekey="TemplateFieldAccountResource71">
                                                                                        <ItemStyle Width="24%"></ItemStyle>
                                                                                        <HeaderStyle Width="24%"></HeaderStyle>
                                                                                        <ItemTemplate>
                                                                                            <%#Eval("Account.SEGMENT_CODE")%>
                                                                                            <%#Eval("Account."+this.GetName) %>
                                                                                        </ItemTemplate>
                                                                                        <FooterStyle Width="24%"></FooterStyle>
                                                                                    </asp:TemplateField>
                                                                                </Columns>
                                                                                <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                            </eska:GridView>
                                                                            <asp:HiddenField ID="hfTotalInwardCharges" runat="server"></asp:HiddenField>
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
                                    <asp:PostBackTrigger ControlID="imgExportCharges" />
                                </Triggers>
                            </asp:UpdatePanel>
                            <asp:UpdatePanel runat="server" ID="upPolicyInwardChargesEntry" RenderMode="Inline"
                                UpdateMode="Conditional">
                                <ContentTemplate>
                                    <asp:Panel ID="pnlPolicyInwardChargesEntry" runat="server" meta:resourcekey="pnlPolicyInwardChargesEntryResource1">
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblInwardChargesModification" runat="server" meta:resourcekey="lblInwardChargesModificationResource1">Charges Modification</asp:Label>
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
                                                                <asp:Label ID="lblChargesType" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblChargesTypeResource1">Charge Type</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox ID="sggChargesType" runat="server" CssClass="form-control ajax-form-req"
                                                                            Source="StoredProcedure" DataTable="" AutoPostBack="True" DataTextField="" DataValueField="ID"
                                                                            FilterBy="NAME" FilterMode="AnyWhere" OnTextChange="sggChargesType_TextChange">
                                                                        </eska:SuggestTextBox>
                                                                        <asp:RequiredFieldValidator runat="server" ID="rfvChargesType" ControlToValidate="sggChargesType"
                                                                            Enabled="true" ValidationGroup="updateCharges" ErrorMessage="Charge Type is required"
                                                                            meta:resourcekey="rfvChargesTypeResource" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceChargesType" runat="server" TargetControlID="rfvChargesType"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblCharges" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblChargesResource1">Charge %</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField ID="txtChargesPercent" runat="server" CssClass="form-control form-req"
                                                                            AcceptDecimalPoint="True" DecimalMaxLength="5" IntegerMaxLength="5" FieldType="None"
                                                                            meta:resourcekey="txtChargesPercentResource1"></eska:IntegerField><AJAX:ValidatorCalloutExtender
                                                                                ID="vceChargesPercent" runat="server" TargetControlID="rfvChargesPercent" Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator
                                                                            ID="rfvChargesPercent" runat="server" ValidationGroup="updateCharges" ControlToValidate="txtChargesPercent"
                                                                            ErrorMessage="Charge Percent is required" meta:resourcekey="rfvChargesPercentResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblChargesAmount" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblChargesAmountResource1">Charge Amount</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField ID="txtChargesAmount" runat="server" CssClass="form-control form-req"
                                                                            AcceptDecimalPoint="True" AutoFormat="True" DecimalMaxLength="3" IntegerMaxLength="15"
                                                                            FieldType="None" meta:resourcekey="txtChargesAmountResource1"></eska:IntegerField><AJAX:ValidatorCalloutExtender
                                                                                ID="vceChargesAmount" runat="server" TargetControlID="rfvChargesAmount" Enabled="True">
                                                                            </AJAX:ValidatorCalloutExtender>
                                                                        <asp:HiddenField ID="hfChargeAmount" runat="server" Value="0"></asp:HiddenField>
                                                                        <asp:RequiredFieldValidator
                                                                            ID="rfvChargesAmount" runat="server" ValidationGroup="updateCharges" ControlToValidate="txtChargesAmount"
                                                                            ErrorMessage="Charge Amount is required" meta:resourcekey="rfvChargesAmountResource1" CssClass="error-control">*</asp:RequiredFieldValidator>

                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblExrateCharges" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblExrateChargesResource1">Currency / Exrate</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <uc1:Currency ID="cChargesExrate" runat="server" ReadOnly="true" CssClass="form-control"></uc1:Currency>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblChargesAmountLC" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblChargesAmountLCResource1">Charge Amount LC</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox ID="txtChargesAmountLC" runat="server" ReadOnly="True" CssClass="form-control form-des"
                                                                            MaxLength="80" TabIndex="-1" meta:resourcekey="txtChargesAmountLCResource1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblCustomerCharges" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblCustomerChargesResource">Customer</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox runat="server" ID="sggCustomerCharges" CssClass="form-control ajax-form-req"
                                                                            Source="StoredProcedure" OnTextChange="sggCustomerCharges_TextChange" AutoPostBack="true">
                                                                        </eska:SuggestTextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvCustomerCharges" runat="server" SetFocusOnError="True"
                                                                            ControlToValidate="sggCustomerCharges" ErrorMessage="Customer is Required" Enabled="true"
                                                                            ValidationGroup="updateCharges" meta:resourcekey="rfvCustomerChargesResource" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceCustomerCharges" runat="server" TargetControlID="rfvCustomerCharges"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblAccountCharges" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblAccountChargesResource">Account</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox runat="server" ID="sggAccountCharges" Width="196px" CssClass="ajax-form-req"
                                                                            Source="StoredProcedure">
                                                                        </eska:SuggestTextBox>
                                                                        <asp:RequiredFieldValidator ID="rfvAccountCharges" runat="server" SetFocusOnError="True"
                                                                            ControlToValidate="sggAccountCharges" ErrorMessage="Account is Required" Enabled="true"
                                                                            ValidationGroup="updateCharges" meta:resourcekey="rfvAccountChargesResource">*</asp:RequiredFieldValidator>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceAccountCharges" runat="server" TargetControlID="rfvAccountCharges"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:CheckBox ID="chkApplyChargesToAll" runat="server" Text="Apply To All Installments"
                                                                    meta:resourcekey="chkApplyToAllChargesResource1" AutoPostBack="false" Checked="true"
                                                                    Style="direction: ltr" CssClass="lst-check checkbox-inline"></asp:CheckBox>
                                                                <asp:HiddenField ID="hfInstalmentsCharge" runat="server" />
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="box-footer">
                                                        <asp:Button ID="btnUpdateCharges" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Update"
                                                            ValidationGroup="updateCharges" OnClick="btnUpdateCharges_Click" meta:resourcekey="btnUpdateChargesResource1"></asp:Button>
                                                        <asp:Button ID="btnSaveCharges" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Save"
                                                            ValidationGroup="updateCharges" meta:resourcekey="btnSaveChargesResource1" OnClick="btnSaveCharges_Click"></asp:Button>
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
                    <AJAX:TabPanel ID="tpsharesInstallments" HeaderText="Shares Installments" runat="server"
                        TabIndex="2" meta:ResourceKey="tpsharesInstallmentsResource">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upSharesInstallments" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="Label33" runat="server" meta:resourcekey="Label33Resource1">Shares Installments</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <asp:LinkButton ID="imgExportShares" OnClick="imgExportShares_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridSharesInstallments,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridSharesInstallments,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdSharesInstallments">
                                                                    <div id="gridSharesInstallments" class="grid-container3">
                                                                        <!-- Edit DataGrid -->
                                                                        <eska:GridView ID="gvSharesInstallments" runat="server" CssClass="new-grid" AllowPaging="True"
                                                                            GridContainer="tdSharesInstallments" RowHoverCssClass="HoverRow" RowHoverTitle="clickcover to edit"
                                                                            ShowFooter="True" OnPageIndexChanging="gvSharesInstallments_PageIndexChanging"
                                                                            OnRowDataBound="gvSharesInstallments_RowDataBound" OnSelectedIndexChanging="gvSharesInstallments_SelectedIndexChanging"
                                                                            AutoGenerateColumns="False" DataKeyNames="ID" LinkableRows="False" meta:resourcekey="gvSharesInstallmentsResource1">
                                                                            <PagerSettings LastPageImageUrl="~/App_Themes/Images/last.gif" PreviousPageImageUrl="~/App_Themes/Images/prev.gif"
                                                                                FirstPageImageUrl="~/App_Themes/Images/First.gif" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                                                Mode="NextPreviousFirstLast"></PagerSettings>
                                                                            <Columns>
                                                                                <asp:BoundField>
                                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                                    <FooterStyle Width="2%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="RoleType" HeaderText="Role Type" meta:resourcekey="BoundRoleTypeResource1">
                                                                                    <ItemStyle Width="12%"></ItemStyle>
                                                                                    <HeaderStyle Width="12%"></HeaderStyle>
                                                                                    <FooterStyle Width="12%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:TemplateField HeaderText="Name" meta:resourcekey="BoundCustomerNameResource">
                                                                                    <ItemTemplate>
                                                                                        <%#  Eval("Customer"+this.GetName)%>
                                                                                    </ItemTemplate>
                                                                                    <ItemStyle Width="29%"></ItemStyle>
                                                                                    <HeaderStyle Width="29%"></HeaderStyle>
                                                                                    <FooterStyle Width="29%"></FooterStyle>
                                                                                </asp:TemplateField>
                                                                                <asp:BoundField HtmlEncode="False" DataField="DueDate" HeaderText="Due Date" meta:resourcekey="BoundDueDateResource">
                                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <FooterStyle Width="10%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="sharesCurrencyBoundFieldResource6">
                                                                                    <HeaderStyle Width="7%"></HeaderStyle>
                                                                                    <ItemStyle Width="7%" HorizontalAlign="left"></ItemStyle>
                                                                                    <FooterStyle Width="7%" HorizontalAlign="Left"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="COMM_SHARE_PER" HeaderText="Share %" meta:resourcekey="BoundShareResource1">
                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="InstallmentAmountFormated" HeaderText="Installment" meta:resourcekey="BoundInstallmentResource1">
                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="COMM_TAX_AMOUNT" HeaderText="Tax Amount" meta:resourcekey="BoundInstallmentTaxAmountResource1">
                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="COMM_TAX_PER" HeaderText="Tax %" meta:resourcekey="BoundTaxPercResource1">
                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <FooterStyle Width="10%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                            </Columns>
                                                                            <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                        </eska:GridView>
                                                                        <asp:HiddenField ID="hfTotalInstallmentShr" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hfTaxAmount" runat="server"></asp:HiddenField>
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
                                    <asp:PostBackTrigger ControlID="imgExportShares" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </ContentTemplate>
                    </AJAX:TabPanel>
                    <AJAX:TabPanel ID="tpInstallmentsPremiums" runat="server" HeaderText="Installment Cover Premiums"
                        TabIndex="3" meta:resourcekey="tpInstallmentsPremiumsResource">
                        <ContentTemplate>
                            <asp:UpdatePanel runat="server" ID="upPolicyInstallmentPremiums" RenderMode="Inline"
                                UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="Label30" runat="server" meta:resourcekey="Label30Resource1">Installment Cover Premiums</asp:Label></h1>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <asp:LinkButton ID="imgExportPremium" OnClick="imgExportPremium_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyInstallmentPremiums,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridPolicyInstallmentPremiums,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdPolicyInstallmentPremiums">
                                                                    <div id="gridPolicyInstallmentPremiums" class="grid-container3">
                                                                        <!-- Edit DataGrid -->
                                                                        <eska:GridView ID="gvPolicyInstallmentPremiums" runat="server" CssClass="new-grid"
                                                                            AllowPaging="True" GridContainer="tdPolicyInstallmentPremiums" RowHoverCssClass="HoverRow"
                                                                            RowHoverTitle="clickcover to edit" ShowFooter="True" OnPageIndexChanging="gvPolicyInstallmentPremiums_PageIndexChanging"
                                                                            OnRowDataBound="gvPolicyInstallmentPremiums_RowDataBound" OnSelectedIndexChanging="gvPolicyInstallmentPremiums_SelectedIndexChanging"
                                                                            AutoGenerateColumns="False" DataKeyNames="ID" LinkableRows="False" meta:resourcekey="gvPolicyInstallmentPremiumsResource1">
                                                                            <PagerSettings LastPageImageUrl="~/App_Themes/Images/last.gif" PreviousPageImageUrl="~/App_Themes/Images/prev.gif"
                                                                                FirstPageImageUrl="~/App_Themes/Images/First.gif" NextPageImageUrl="~/App_Themes/Images/Next.gif"
                                                                                Mode="NextPreviousFirstLast"></PagerSettings>
                                                                            <Columns>
                                                                                <asp:BoundField>
                                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                                    <FooterStyle Width="2%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="CoverType" HeaderText="Cover Type" meta:resourcekey="BoundCoverTypeResource">
                                                                                    <ItemStyle Width="61%"></ItemStyle>
                                                                                    <HeaderStyle Width="61%"></HeaderStyle>
                                                                                    <FooterStyle Width="61%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="PremiumCurrencyBoundFieldResource6">
                                                                                    <HeaderStyle Width="7%"></HeaderStyle>
                                                                                    <ItemStyle Width="7%" HorizontalAlign="left"></ItemStyle>
                                                                                    <FooterStyle Width="7%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="AmountFormated" HeaderText="Amount" meta:resourcekey="BoundAmountFormatedResource">
                                                                                    <ItemStyle Width="15%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="15%"></HeaderStyle>
                                                                                    <FooterStyle Width="15%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="AmountLCFormated" HeaderText="Amount LC" meta:resourcekey="BoundAmountLCFormatedResource">
                                                                                    <ItemStyle Width="15%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="15%"></HeaderStyle>
                                                                                    <FooterStyle Width="15%" HorizontalAlign="Right"></FooterStyle>
                                                                                </asp:BoundField>
                                                                            </Columns>
                                                                            <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                        </eska:GridView>
                                                                        <asp:HiddenField ID="hfTotalAmountPrm" runat="server"></asp:HiddenField>
                                                                        <asp:HiddenField ID="hfTotalAmountLCPrm" runat="server"></asp:HiddenField>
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
                                    <asp:PostBackTrigger ControlID="imgExportPremium" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </ContentTemplate>
                    </AJAX:TabPanel>
                    <AJAX:TabPanel ID="tpinsCoinsurance" runat="server" HeaderText="Coinsurance Companies"
                        TabIndex="4" meta:resourcekey="tpinsCoinsuranceResource">
                        <ContentTemplate>
                            <asp:UpdatePanel ID="upinsCoinsurer" runat="server" RenderMode="Inline" UpdateMode="Conditional">
                                <ContentTemplate>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblCoinsurer" runat="server" meta:resourcekey="lblCoinsurerResource1">Coinsurer</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <asp:LinkButton ID="imgCoinsruanceCompanies" OnClick="imgCoinsruanceCompanies_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(dvCoinsurer,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(dvCoinsurer,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdPolicyCoinsurer">
                                                                    <div id="dvCoinsurer" class="grid-container3">
                                                                        <!-- Edit DataGrid -->
                                                                        <eska:GridView ID="gvCoinsurer" runat="server" CssClass="new-grid" RowHoverTitle="click Coinsurer to view"
                                                                            RowHoverCssClass="HoverRow" OnSelectedIndexChanging="gvCoinsurer_SelectedIndexChanging"
                                                                            OnPageIndexChanging="gvCoinsurer_PageIndexChanging" DataKeyNames="ID,COIN_FCS_CST_ID"
                                                                            OnRowDataBound="gvCoinsurer_RowDataBound" ShowFooter="true" AutoGenerateColumns="False"
                                                                            GridContainer="tdPolicyCoinsurer" AllowPaging="True" LinkableRows="true" meta:resourcekey="gvCoinsurerResource1">
                                                                            <Columns>
                                                                                <asp:BoundField>
                                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                                    <FooterStyle Width="2%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="COINSURANCE_NAME" HeaderText="Coinsurance Company" meta:resourceKey="CoinsurerCompanyNameResource1">
                                                                                    <ItemStyle Width="18.5%"></ItemStyle>
                                                                                    <HeaderStyle Width="18.5%"></HeaderStyle>
                                                                                    <FooterStyle Width="18.5%" HorizontalAlign="Left" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Curr." meta:resourcekey="CoinCurrencyBoundFieldResource6">
                                                                                    <HeaderStyle Width="5%"></HeaderStyle>
                                                                                    <ItemStyle Width="5%" HorizontalAlign="left"></ItemStyle>
                                                                                    <FooterStyle Width="5%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="COIN_COMM_PER" HeaderText="servicing fees%" meta:resourceKey="CommPerResource1">
                                                                                    <ItemStyle Width="10.5%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10.5%"></HeaderStyle>
                                                                                    <FooterStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="COIN_COMM_AMOUNT" HeaderText="servicing fees Amount" meta:resourceKey="CommAmountResource1">
                                                                                    <ItemStyle Width="10.5%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10.5%"></HeaderStyle>
                                                                                    <FooterStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="COIN_SHARE_PER" HeaderText="Share%" meta:resourceKey="ShareResource1">
                                                                                    <ItemStyle Width="10.5%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10.5%"></HeaderStyle>
                                                                                    <FooterStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="PREMIUM_AMOUNT" HeaderText="Premium" meta:resourcekey="PremiumResource1">
                                                                                    <ItemStyle Width="10.5%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10.5%"></HeaderStyle>
                                                                                    <FooterStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="COIN_SUMINSURED" HeaderText="Sum insured" meta:resourcekey="SuminsuredResource1">
                                                                                    <ItemStyle Width="10.5%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10.5%"></HeaderStyle>
                                                                                    <FooterStyle Width="10.5%" HorizontalAlign="Right" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="TOTAL_FEE" HeaderText="Total Fees" meta:resourcekey="TotalFeesResource1">
                                                                                    <ItemStyle Width="11%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="11%"></HeaderStyle>
                                                                                    <FooterStyle Width="11%" HorizontalAlign="Right" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="NET_PREMIUM" HeaderText="Net Premium" meta:resourcekey="NetPremiumResource1">
                                                                                    <ItemStyle Width="11%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="11%"></HeaderStyle>
                                                                                    <FooterStyle Width="11%" HorizontalAlign="Right" />
                                                                                </asp:BoundField>
                                                                            </Columns>
                                                                            <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                        </eska:GridView>
                                                                    </div>
                                                                    <asp:HiddenField ID="hfCommissionAmount" runat="server"></asp:HiddenField>
                                                                    <asp:HiddenField ID="hfShare" runat="server"></asp:HiddenField>
                                                                    <asp:HiddenField ID="hfPremium" runat="server"></asp:HiddenField>
                                                                    <asp:HiddenField ID="hfSuminsured" runat="server"></asp:HiddenField>
                                                                    <asp:HiddenField ID="hfNetPremium" runat="server"></asp:HiddenField>
                                                                </div>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title">
                                                        <span>
                                                            <asp:Label ID="lblCoinsurerFees" runat="server" meta:resourcekey="lblCoinsurerFeesResource1">Coinsurer Fees</asp:Label>
                                                        </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                        <asp:LinkButton ID="imgCoinsuranceFeesDelete" OnClick="imgCoinsuranceFeesDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                                        <asp:LinkButton ID="imgCoinsuranceFeesAdd" OnClick="imgCoinsuranceFeesAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                                        <asp:LinkButton ID="imgExportCoinsurerFees" OnClick="imgExportCoinsurerFees_Click" AccessKey="p" ToolTip="Export results to excel" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(dvCoinsurerFees,30);"><i class="fa fa-plus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(dvCoinsurerFees,-30);"><i class="fa fa-minus-square-o"></i></button>
                                                        <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                                    </div>
                                                </div>
                                                <!-- /.box-header -->
                                                <div class="box-body">
                                                    <div class="dataTables_wrapper">
                                                        <div class="row">
                                                            <div class="col-sm-12 table-responsive">
                                                                <div id="tdCoinsurerFees">
                                                                    <div id="dvCoinsurerFees" class="grid-container3">
                                                                        <!-- Edit DataGrid -->
                                                                        <eska:GridView ID="gvCoinsurerFees" runat="server" CssClass="new-grid" RowHoverTitle="click Coinsurer Fees to view"
                                                                            RowHoverCssClass="HoverRow" OnPageIndexChanging="gvCoinsurerFees_PageIndexChanging"
                                                                            OnSelectedIndexChanging="gvCoinsurerFees_SelectedIndexChanging" DataKeyNames="ID"
                                                                            ShowFooter="true" ShowCheckBox="true" AutoGenerateColumns="False" OnRowDataBound="gvCoinsurerFees_RowDataBound"
                                                                            GridContainer="tdCoinsurerFees" AllowPaging="True" LinkableRows="true" meta:resourcekey="gvCoinsurerFeesResource1">
                                                                            <Columns>
                                                                                <asp:BoundField>
                                                                                    <ItemStyle Width="2%"></ItemStyle>
                                                                                    <HeaderStyle Width="2%"></HeaderStyle>
                                                                                    <FooterStyle Width="2%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="FEE_TYPE" HeaderText="Fee Type" meta:resourcekey="FeeTypeResource1">
                                                                                    <ItemStyle Width="31%"></ItemStyle>
                                                                                    <HeaderStyle Width="31%"></HeaderStyle>
                                                                                    <FooterStyle Width="31%" HorizontalAlign="Left" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="CoinFeesCurrencyBoundFieldResource6">
                                                                                    <HeaderStyle Width="17%"></HeaderStyle>
                                                                                    <ItemStyle Width="17%" HorizontalAlign="left"></ItemStyle>
                                                                                    <FooterStyle Width="17%" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="CALCULATE_ON_NAME" HeaderText="Calculate On" meta:resourcekey="BoundCalculateOnResource1">
                                                                                    <ItemStyle Width="20%"></ItemStyle>
                                                                                    <HeaderStyle Width="20%"></HeaderStyle>
                                                                                    <FooterStyle Width="20%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="TAX_CODE_NAME" HeaderText="Tax Code" meta:resourcekey="BoundTaxCodeResource1">
                                                                                    <ItemStyle Width="10%"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <FooterStyle Width="10%"></FooterStyle>
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="FEE_PERCENT" HeaderText="Fees %" meta:resourcekey="FeesResource1">
                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <FooterStyle Width="10%" HorizontalAlign="Right" />
                                                                                </asp:BoundField>
                                                                                <asp:BoundField DataField="FEE_AMOUNT" HeaderText="Fees Amount" meta:resourcekey="FeesAmountResource1">
                                                                                    <ItemStyle Width="10%" HorizontalAlign="Right"></ItemStyle>
                                                                                    <HeaderStyle Width="10%"></HeaderStyle>
                                                                                    <FooterStyle Width="10%" HorizontalAlign="Right" />
                                                                                </asp:BoundField>
                                                                            </Columns>
                                                                            <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                                        </eska:GridView>
                                                                    </div>
                                                                </div>
                                                                <asp:HiddenField ID="hfFeePercentTotal" runat="server"></asp:HiddenField>
                                                                <asp:HiddenField ID="hfFeeAmountTotal" runat="server"></asp:HiddenField>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                    <asp:Panel ID="pnlCoinsuranceFeesEntry" Visible="false" runat="server" UpdateMode="Conditional"
                                        RenderMode="Inline" meta:resourcekey="pnlCoinsuranceFeesEntryResource1">
                                        <div class="row">
                                            <div class="col-md-12">
                                                <div class="box box-blue box-solid">
                                                    <div class="box-header with-border">
                                                        <h3 class="box-title">
                                                            <span>
                                                                <asp:Label ID="lblCOinFees" runat="server" meta:resourcekey="lblCOinFeesResource1">Coinsurance Fees</asp:Label></h1>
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
                                                                <asp:Label ID="lblFeesCoinsurerName" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFeesCoinsurerNameResource1">Coinsurer Name</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <asp:TextBox runat="server" ID="txtCoinsurerFeesName" CssClass="form-control form-des"
                                                                            ReadOnly="true" TabIndex="-1"></asp:TextBox>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblFeeTypeCoinsurance" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFeeTypeCoinsuranceResource1">Fee Type</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:SuggestTextBox ID="sggFeeTypeCoinsurance" runat="server" CssClass="form-control ajax-form-req"
                                                                            Source="StoredProcedure" DataTable="" DataTextField="ID" DataValueField="NAME" AutoPostBack="true"
                                                                            FilterBy="" OnTextChange="sggFeeTypeCoinsurance_TextChange" FilterMode="AnyWhere"
                                                                            OnChange="" OrderBy="" SQLQuery="">
                                                                        </eska:SuggestTextBox>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceFeeTypeCoinsurance" runat="server" TargetControlID="rfvFeeTypeCoinsurance"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:HiddenField ID="hfCalculateOn" runat="server" Value="1"></asp:HiddenField>
                                                                        <asp:RequiredFieldValidator ID="rfvFeeTypeCoinsurance" runat="server" ErrorMessage="Fees Type is required"
                                                                            ControlToValidate="sggFeeTypeCoinsurance" ValidationGroup="SaveFees" meta:resourcekey="rfvFeeTypeCoinsuranceResource1" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblFeescoinsurance" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFeescoinsuranceResource1">Fees %</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField ID="txtFeesCoinsurance" runat="server" CssClass="form-control form"
                                                                            FieldType="Percent" AutoFormat="True"></eska:IntegerField>
                                                                        <AJAX:ValidatorCalloutExtender CalloutPosition="Left" ID="vceFeesCoinsurance" runat="server"
                                                                            TargetControlID="cvFeesPercent" Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:CompareValidator runat="server" ID="cvFeesPercent" ControlToValidate="txtFeesCoinsurance"
                                                                            Text="*" meta:resourcekey="cvFeesPercentResource1" Display="Dynamic" ErrorMessage="Fees % can't be more than 100%"
                                                                            Operator="LessThanEqual" SetFocusOnError="true" Type="Double" ValueToCompare="100"
                                                                            ValidationGroup="SaveFees" CssClass="error-control">
                                                                        </asp:CompareValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                        <div class="row form-row">
                                                            <div class="form-group col-md-4">
                                                                <asp:Label runat="server" ID="lblFEEAMOUNT" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFEEAMOUNTResource1">Fees Amount</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField ID="txtFeeAmount" runat="server" CssClass="form-control form-req"
                                                                            AcceptDecimalPoint="True" AutoFormat="True" DecimalMaxLength="3" IntegerMaxLength="15"
                                                                            AcceptNegative="True" FieldType="None"></eska:IntegerField>
                                                                        <AJAX:ValidatorCalloutExtender ID="vceFEEAMOUNT" runat="server" TargetControlID="rfvlblFEEAMOUNT"
                                                                            Enabled="True">
                                                                        </AJAX:ValidatorCalloutExtender>
                                                                        <asp:RequiredFieldValidator ID="rfvlblFEEAMOUNT" runat="server" ErrorMessage="Fees Amount is required"
                                                                            ControlToValidate="txtFeeAmount" meta:resourcekey="rfvlblFEEAMOUNTResource1"
                                                                            ValidationGroup="SaveFees" CssClass="error-control">*</asp:RequiredFieldValidator>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                            <div class="form-group col-md-4">
                                                                <asp:Label ID="lblFeeAmountLCCoin" runat="server" CssClass="control-label col-sm-5 col-xs-12" meta:resourcekey="lblFeeAmountLCCoinResource1">Fees Amount LC</asp:Label>
                                                                <ul class="input-group col-sm-7 col-xs-12">
                                                                    <li>
                                                                        <eska:IntegerField ID="txtFeeAmountLCCoinsurance" TabIndex="-1" ReadOnly="true" runat="server"
                                                                            CssClass="form-control form-des" AcceptDecimalPoint="True" AutoFormat="True"
                                                                            DecimalMaxLength="3" IntegerMaxLength="15" AcceptNegative="True" FieldType="Currency"></eska:IntegerField>
                                                                    </li>
                                                                </ul>
                                                            </div>
                                                        </div>
                                                    </div>
                                                    <div class="box-footer">
                                                        <asp:Button ID="btnFeeAmountCoinsuranceSave" OnClick="btnFeeAmountCoinsuranceSave_Click"
                                                            runat="server" CssClass="btn btn-primary btn-xs pull-right" ValidationGroup="SaveFees" Text="Save" meta:resourcekey="btnFeeAmountCoinsuranceSaveResource1"></asp:Button>
                                                        <asp:Button ID="btnFeeAmountCoinsuranceUpdate" Visible="false" OnClick="btnFeeAmountCoinsuranceUpdate_Click"
                                                            runat="server" CssClass="btn btn-primary btn-xs pull-right" meta:resourceKey="btnFeeAmountCoinsuranceUpdateResource1"
                                                            ValidationGroup="SaveFees" Text="Update"></asp:Button>
                                                    </div>
                                                </div>
                                            </div>
                                            <!-- /.box -->
                                        </div>
                                    </asp:Panel>
                                </ContentTemplate>
                                <Triggers>
                                    <asp:PostBackTrigger ControlID="imgCoinsruanceCompanies" />
                                    <asp:PostBackTrigger ControlID="imgExportCoinsurerFees" />
                                </Triggers>
                            </asp:UpdatePanel>
                        </ContentTemplate>
                    </AJAX:TabPanel>
                </AJAX:TabContainer>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>
</asp:Content>
