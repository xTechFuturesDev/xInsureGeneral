<%@ Page Language="C#" MasterPageFile="~/GeneralMasterPage.master" AutoEventWireup="true"
    Inherits="Production_GUI_Policies_FrmSubjects" Culture="auto" meta:resourcekey="PageResource1"
    UICulture="auto" CodeBehind="FrmSubjects.aspx.cs" %>

<%@ Register Src="../../../Controls/Subjects/Engineering.ascx" TagName="Engineering"
    TagPrefix="uc1" %>
<%@ Register Src="../../../Controls/Subjects/GeneralAccidents.ascx" TagName="GeneralAccidents"
    TagPrefix="uc2" %>
<%@ Register Src="../../../Controls/Subjects/MarineCargo.ascx" TagName="MarineCargo"
    TagPrefix="uc3" %>
<%@ Register Src="../../../Controls/Subjects/MarineHull.ascx" TagName="MarineHull"
    TagPrefix="uc4" %>
<%@ Register Src="../../../Controls/Subjects/Motor.ascx" TagName="Motor" TagPrefix="uc5" %>
<%@ Register Src="../../../Controls/Subjects/Property.ascx" TagName="Property" TagPrefix="uc6" %>
<%@ Register Src="../../../Controls/Subjects/Credit.ascx" TagName="Cridet" TagPrefix="uc7" %>
<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="AJAX" %>
<%@ Register Assembly="EskaControls" Namespace="Eska.Controls" TagPrefix="eska" %>
<%@ Register Src="../../../Controls/NajmProperty.ascx" TagName="NajmProperty" TagPrefix="uc8" %>

<asp:Content ID="headerContent" ContentPlaceHolderID="headerContentPlaceHolder" runat="server">
    <meta http-equiv="X-UA-Compatible" content="IE=10" />
</asp:Content>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">

    <script language="javascript" type="text/javascript">
        function CheckAll(SubjectsGridClientID, CheckBoxName, sErrorMessageDeleteAll) {
            var SubjectsGrid = document.getElementById(SubjectsGridClientID);
            var SubjectsGridCheckBoxes = document.getElementsByTagName('input');
            var nCheckBoxCount = 0;
            nCheckBoxCount = SubjectsGridCheckBoxes.length;
            for (i = 0; i < nCheckBoxCount; i++) {
                SubjectsGridCheckBoxes[i].checked = true;
            }
            var rdoSubjectView = document.getElementById('<%= rdbSubjectsView.ClientID %>');
            var radio = rdoSubjectView.getElementsByTagName('input');
            radio[0].checked = true;
            return HandleUserSelection(CheckBoxName, sErrorMessageDeleteAll, "");
        }
    </script>

    <script src="../../../Scripts/Controls/GoogleMap.js" type="text/javascript"></script>

    <div id="content">
        <asp:UpdatePanel runat="server" ID="upPolicyInfo" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title"><span>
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
                                                <asp:TextBox ID="txtCompany" runat="server" CssClass="form-control form-des" ReadOnly="True"
                                                    meta:resourcekey="txtCompanyResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBranch" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBranchResource1">Branch</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBranch" runat="server" CssClass="form-control form-des" ReadOnly="True"
                                                    meta:resourcekey="txtBranchResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblBusinessType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblBusinessTypeResource1">Business Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtBusinesType" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtBusinesTypeResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblProduct" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblProductResource1">Product</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtProduct" runat="server" CssClass="form-control form-des" ReadOnly="True"
                                                    meta:resourcekey="txtProductResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsuranceClass" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblInsuranceClassResource1">Insurance Class</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInsuranceClass" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtInsuranceClassResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyType" runat="server" class="control-label col-sm-5 col-xs-12" meta:resourcekey="lblPolicyTypeResource1">Policy Type</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyType" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtPolicyTypeResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicyNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblQuotationNoResource1">Policy No</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicyNo" runat="server" CssClass="form-control form-des" ReadOnly="True"
                                                    meta:resourcekey="txtPolicyNoResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblEffectiveDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblEffectiveDateResource1">Effective Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtEffectiveDate" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtEffectiveDateResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblExpiryDate" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblExpiryDateResource1">Expiry Date</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtExpiryDate" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtExpiryDateResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                                <div class="row form-row">
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblInsured" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuredResource1">Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtInsured" runat="server" CssClass="form-control form-des" ReadOnly="True"
                                                    meta:resourcekey="txtInsuredResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblPolicySumInsured" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lbllQuotationSumInsuredResource1">Sum Insured</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtPolicySumInsured" runat="server" CssClass="form-control form-des"
                                                    ReadOnly="True" meta:resourcekey="txtPolicySumInsuredResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                    <div class="form-group col-md-4">
                                        <asp:Label ID="lblUWYear" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblUWYearResource1">UW Year</asp:Label>
                                        <ul class="input-group col-sm-7 col-xs-12">
                                            <li>
                                                <asp:TextBox ID="txtUWYear" runat="server" CssClass="form-control form-des" ReadOnly="True"
                                                    meta:resourcekey="txtUWYearResource1"></asp:TextBox>
                                            </li>
                                        </ul>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel ID="upMotorSearchPanel" runat="server" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel runat="server" ID="pnlMotorSearch" meta:resourcekey="pnlMotorSearchResource1">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">
                                    <h3 class="box-title">
                                        <span>
                                            <asp:Label ID="lblMotorSearch" runat="server" meta:resourcekey="lblMotorSearchResource1">Search</asp:Label>
                                        </span>
                                    </h3>
                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <asp:UpdatePanel runat="server" ID="upMotorSearch" RenderMode="Inline" UpdateMode="Conditional">
                                    <ContentTemplate>
                                        <div class="box-body">
                                            <div class="row form-row">
                                                <div class="form-group col-md-4">
                                                    <asp:Label ID="lblSubjectType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSubjectTypeResource1">Interest Type</asp:Label>
                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                        <li>
                                                            <eska:DropDownList ID="ddlSubjectType" runat="server" AutoPostBack="True" CssClass="form-control form"
                                                                meta:resourcekey="ddlSubjectTypeResource1">
                                                            </eska:DropDownList>
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="form-group col-md-4">
                                                    <asp:Label ID="lblInterestName" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInterestNameResource1">Interest Name</asp:Label>
                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                        <li>
                                                            <eska:SuggestTextBox runat="server" ID="sggPolicyInterests" CssClass="form-control ajax-form"
                                                                Source="StoredProcedure" DataTextField="NAME" DataValueField="Serial"
                                                                FilterMode="AnyWhere" AutoPostBack="false" />
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="form-group col-md-4">
                                                    <div id="tdlblPlateNo" runat="server">

                                                        <asp:Label ID="lblPlateNo" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblPlateNoResource1">Plate No.</asp:Label>
                                                    </div>

                                                    <div runat="server" id="tdPlate">
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                
                                                                <asp:TextBox ID="txtPlateNo" Visible="true" runat="server" CssClass="form-control form"
                                                                    MaxLength="80" meta:resourcekey="txtPlateNoResource1">
                                                                </asp:TextBox>
                                                                    <li class="col-xs-3" runat="server" id="litxtPlatePartNo">
                                                                 <eska:IntegerField ID="txtPlatePartNo" Visible="false" runat="server" CssClass="form-control form"
                                                                    IntegerMaxLength="4" FieldType="None">
                                                                </eska:IntegerField>
                                                                        </li>
                                                                <li class="col-xs-3" runat="server" id="liddlFirstChar">
                                                                <eska:DropDownList Visible="false" ID="ddlFirstChar" runat="server" AddEmptyItem="True"
                                                                    CssClass="form-control form">
                                                                    <asp:ListItem></asp:ListItem>
                                                                    <asp:ListItem Value="1">ا</asp:ListItem>
                                                                    <asp:ListItem Value="2">ب</asp:ListItem>
                                                                    <asp:ListItem Value="3">د</asp:ListItem>
                                                                    <asp:ListItem Value="4">ح</asp:ListItem>
                                                                    <asp:ListItem Value="5">هـ</asp:ListItem>
                                                                    <asp:ListItem Value="6">ع</asp:ListItem>
                                                                    <asp:ListItem Value="7">ق</asp:ListItem>
                                                                    <asp:ListItem Value="8">ص</asp:ListItem>
                                                                    <asp:ListItem Value="9">ط</asp:ListItem>
                                                                    <asp:ListItem Value="10">ك</asp:ListItem>
                                                                    <asp:ListItem Value="11">م</asp:ListItem>
                                                                    <asp:ListItem Value="12">ن</asp:ListItem>
                                                                    <asp:ListItem Value="13">ل</asp:ListItem>
                                                                    <asp:ListItem Value="14">ى</asp:ListItem>
                                                                    <asp:ListItem Value="15">س</asp:ListItem>
                                                                    <asp:ListItem Value="16">و</asp:ListItem>
                                                                    <asp:ListItem Value="17">ر</asp:ListItem>
                                                                    <asp:ListItem Value="18" Enabled="false">ج</asp:ListItem>
                                                                    <asp:ListItem Value="19" Enabled="false">ف</asp:ListItem>
                                                                    <asp:ListItem Value="20" Enabled="false">ت</asp:ListItem>
                                                                    <asp:ListItem Value="21" Enabled="false">غ</asp:ListItem>
                                                                    <asp:ListItem Value="22" Enabled="false">ث</asp:ListItem>
                                                                    <asp:ListItem Value="23" Enabled="false">ذ</asp:ListItem>
                                                                    <asp:ListItem Value="24" Enabled="false">ز</asp:ListItem>
                                                                    <asp:ListItem Value="25" Enabled="false">ش</asp:ListItem>
                                                                    <asp:ListItem Value="26" Enabled="false">ض</asp:ListItem>
                                                                    <asp:ListItem Value="27" Enabled="false">ظ</asp:ListItem>
                                                                </eska:DropDownList>
                                                                    </li>
                                                                <li class="col-xs-3" runat="server" id="liddlSecondChar">
                                                                <eska:DropDownList Visible="false" ID="ddlSecondChar" runat="server" AddEmptyItem="True"
                                                                    CssClass="form-control form">
                                                                    <asp:ListItem></asp:ListItem>
                                                                    <asp:ListItem Value="1">ا</asp:ListItem>
                                                                    <asp:ListItem Value="2">ب</asp:ListItem>
                                                                    <asp:ListItem Value="3">د</asp:ListItem>
                                                                    <asp:ListItem Value="4">ح</asp:ListItem>
                                                                    <asp:ListItem Value="5">هـ</asp:ListItem>
                                                                    <asp:ListItem Value="6">ع</asp:ListItem>
                                                                    <asp:ListItem Value="7">ق</asp:ListItem>
                                                                    <asp:ListItem Value="8">ص</asp:ListItem>
                                                                    <asp:ListItem Value="9">ط</asp:ListItem>
                                                                    <asp:ListItem Value="10">ك</asp:ListItem>
                                                                    <asp:ListItem Value="11">م</asp:ListItem>
                                                                    <asp:ListItem Value="12">ن</asp:ListItem>
                                                                    <asp:ListItem Value="13">ل</asp:ListItem>
                                                                    <asp:ListItem Value="14">ى</asp:ListItem>
                                                                    <asp:ListItem Value="15">س</asp:ListItem>
                                                                    <asp:ListItem Value="16">و</asp:ListItem>
                                                                    <asp:ListItem Value="17">ر</asp:ListItem>
                                                                    <asp:ListItem Value="18" Enabled="false">ج</asp:ListItem>
                                                                    <asp:ListItem Value="19" Enabled="false">ف</asp:ListItem>
                                                                    <asp:ListItem Value="20" Enabled="false">ت</asp:ListItem>
                                                                    <asp:ListItem Value="21" Enabled="false">غ</asp:ListItem>
                                                                    <asp:ListItem Value="22" Enabled="false">ث</asp:ListItem>
                                                                    <asp:ListItem Value="23" Enabled="false">ذ</asp:ListItem>
                                                                    <asp:ListItem Value="24" Enabled="false">ز</asp:ListItem>
                                                                    <asp:ListItem Value="25" Enabled="false">ش</asp:ListItem>
                                                                    <asp:ListItem Value="26" Enabled="false">ض</asp:ListItem>
                                                                    <asp:ListItem Value="27" Enabled="false">ظ</asp:ListItem>
                                                                </eska:DropDownList>
                                                                    </li>
                                                                <li class="col-xs-3" runat="server" id="liddlThirdchar">
                                                                <eska:DropDownList Visible="false" ID="ddlThirdChar" runat="server" AddEmptyItem="True"
                                                                    CssClass="form-control form">
                                                                    <asp:ListItem></asp:ListItem>
                                                                    <asp:ListItem Value="1">ا</asp:ListItem>
                                                                    <asp:ListItem Value="2">ب</asp:ListItem>
                                                                    <asp:ListItem Value="3">د</asp:ListItem>
                                                                    <asp:ListItem Value="4">ح</asp:ListItem>
                                                                    <asp:ListItem Value="5">هـ</asp:ListItem>
                                                                    <asp:ListItem Value="6">ع</asp:ListItem>
                                                                    <asp:ListItem Value="7">ق</asp:ListItem>
                                                                    <asp:ListItem Value="8">ص</asp:ListItem>
                                                                    <asp:ListItem Value="9">ط</asp:ListItem>
                                                                    <asp:ListItem Value="10">ك</asp:ListItem>
                                                                    <asp:ListItem Value="11">م</asp:ListItem>
                                                                    <asp:ListItem Value="12">ن</asp:ListItem>
                                                                    <asp:ListItem Value="13">ل</asp:ListItem>
                                                                    <asp:ListItem Value="14">ى</asp:ListItem>
                                                                    <asp:ListItem Value="15">س</asp:ListItem>
                                                                    <asp:ListItem Value="16">و</asp:ListItem>
                                                                    <asp:ListItem Value="17">ر</asp:ListItem>
                                                                    <asp:ListItem Value="18" Enabled="false">ج</asp:ListItem>
                                                                    <asp:ListItem Value="19" Enabled="false">ف</asp:ListItem>
                                                                    <asp:ListItem Value="20" Enabled="false">ت</asp:ListItem>
                                                                    <asp:ListItem Value="21" Enabled="false">غ</asp:ListItem>
                                                                    <asp:ListItem Value="22" Enabled="false">ث</asp:ListItem>
                                                                    <asp:ListItem Value="23" Enabled="false">ذ</asp:ListItem>
                                                                    <asp:ListItem Value="24" Enabled="false">ز</asp:ListItem>
                                                                    <asp:ListItem Value="25" Enabled="false">ش</asp:ListItem>
                                                                    <asp:ListItem Value="26" Enabled="false">ض</asp:ListItem>
                                                                    <asp:ListItem Value="27" Enabled="false">ظ</asp:ListItem>
                                                                </eska:DropDownList>
                                                                    </li>
                                                            </li>
                                                        </ul>
                                                      <%--  <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                               
                                                            </li>
                                                        </ul>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                
                                                            </li>
                                                        </ul>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                
                                                            </li>
                                                        </ul>
                                                        <ul class="input-group col-sm-7 col-xs-12">
                                                            <li>
                                                                
                                                            </li>
                                                        </ul>--%>
                                                    </div>
                                                </div>
                                            </div>
                                            <div id="trEngineering" class="row form-row" runat="server" visible="false">
                                                <div class="form-group col-md-4">
                                                    <asp:Label ID="lblMachineSerialNumber" class="control-label col-sm-5 col-xs-12" runat="server"> Machine Serial No.</asp:Label>
                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                        <li>
                                                            <eska:SuggestTextBox ID="sggMachineSerialNumber" runat="server" CssClass="ajax-form"
                                                                Source="StoredProcedure">
                                                            </eska:SuggestTextBox>
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="form-group col-md-4">
                                                    <asp:Label ID="lblChassis" class="control-label col-sm-5 col-xs-12" runat="server">Chassis Number</asp:Label>
                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                        <li>
                                                            <eska:SuggestTextBox ID="sggChassis" runat="server" CssClass="ajax-form"
                                                                Source="StoredProcedure">
                                                            </eska:SuggestTextBox>
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="form-group col-md-4">
                                                    <asp:Label ID="lblPlateNumber" class="control-label col-sm-5 col-xs-12" runat="server"> Plate Number</asp:Label>
                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                        <li>
                                                            <eska:SuggestTextBox ID="sggPlateNumber" runat="server" CssClass="ajax-form"
                                                                Source="StoredProcedure">
                                                            </eska:SuggestTextBox>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                            <div id="trMotorFields" class="row form-row" runat="server">
                                                <div class="form-group col-md-4">
                                                    <asp:Label ID="lblChassisNo" class="control-label col-sm-5 col-xs-12" runat="server" Text="Chassis No." meta:resourcekey="lblChassisNoResource"></asp:Label>
                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                        <li>
                                                            <asp:TextBox ID="txtChassisNo" runat="server" CssClass="form-control form" MaxLength="80"></asp:TextBox>
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="form-group col-md-4">
                                                    <div id="tdCustomID" runat="server">
                                                        <asp:Label ID="lblCustomIDEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblCustomIDEntryResource">Custom ID</asp:Label>
                                                    </div>
                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                        <li>
                                                            <eska:IntegerField ID="txtCustomIDEntry" runat="server" CssClass="form-control form" MaxLength="12"></eska:IntegerField>
                                                        </li>
                                                    </ul>
                                                </div>
                                                <div class="form-group col-md-4">
                                                    <div id="tdSequence" runat="server">
                                                        <asp:Label ID="lblSequenceNoEntry" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblSequenceNoEntryResource">Sequence No.</asp:Label>
                                                    </div>
                                                    <ul class="input-group col-sm-7 col-xs-12">
                                                        <li>
                                                            <eska:IntegerField ID="txtSequenceNoEntry" runat="server" CssClass="form-control form"
                                                                MaxLength="12"></eska:IntegerField>
                                                        </li>
                                                    </ul>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="box-footer">
                                            <asp:Button ID="btnSearchMotors" runat="server" Text="Search" CssClass="btn btn-primary btn-xs pull-right" OnClick="btnSearchMotors_Click"
                                                meta:resourcekey="btnSearchMotorsResource1" />
                                        </div>
                                    </ContentTemplate>
                                </asp:UpdatePanel>
                            </div>
                            <!-- /.box -->
                        </div>
                    </div>
                </asp:Panel>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upRiskSubjectsSearch" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box-body">
                            <div class="row form-row">
                                <div class="form-group col-md-4">
                                    <asp:Label ID="lblInsuranceClasses" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblInsuranceClassesResource1">Insurance Class</asp:Label>
                                    <ul class="input-group col-sm-7 col-xs-12">
                                        <li>
                                            <asp:DropDownList ID="ddlInsuranceClass" runat="server" AutoPostBack="True" CssClass="form-control form"
                                                OnSelectedIndexChanged="ddlInsuranceClass_SelectedIndexChanged"
                                                meta:resourcekey="ddlInsuranceClassResource1">
                                            </asp:DropDownList>
                                        </li>
                                    </ul>
                                </div>
                                <div class="form-group col-md-4">
                                    <ul class="input-group col-sm-7 col-xs-12">
                                        <li>
                                            <asp:RadioButtonList ID="rdbSubjectsView" runat="server" AutoPostBack="True" OnSelectedIndexChanged="rdbSubjectsView_SelectedIndexChanged"
                                                RepeatDirection="Horizontal" CellPadding="0" CellSpacing="0" ForeColor="Black"
                                                meta:resourcekey="rdbSubjectsViewResource1" CssClass="lst-radio">
                                                <asp:ListItem Text="Tabular View" Value="grid" Selected="True" meta:resourcekey="ListItemResource1"></asp:ListItem>
                                                <asp:ListItem Text="Tree View" Value="tree" meta:resourcekey="ListItemResource2"></asp:ListItem>
                                            </asp:RadioButtonList>

                                        </li>
                                    </ul>
                                </div>
                                <div class="form-group col-md-4">                                    
                                    <asp:Button ID="btnImportSubjectsCSV" OnClick="btnImportSubjectsCSV_Click"
                                        runat="server" Text="Import Interests CSV" Visible="false" CssClass="btn btn-primary btn-xs pull-right" CausesValidation="False"></asp:Button>
                                    <asp:Button ID="btnUpdateVehicle" OnClick="btnUpdateVehicle_Click"
                                        runat="server" Text="Update All to NAJM" Visible="false" CssClass="btn btn-primary btn-xs pull-right" CausesValidation="False"></asp:Button>
                                    <asp:Button ID="btnImportSubjects" OnClick="btnImportSubjects_Click" runat="server"
                                        Text="Import Interests" CssClass="btn btn-primary btn-xs pull-right" CausesValidation="False" meta:resourcekey="btnImportSubjectsResource1"></asp:Button>
                                    <asp:Button ID="btnNajmProperty" OnClick="btnNajmProperty_Click" runat="server" Visible="false"
                                        Text="Najm Property" CssClass="btn btn-primary btn-xs pull-right" CausesValidation="False" meta:resourcekey="btnNajmPropertyResource1"></asp:Button>
                                    </li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <asp:Button ID="btnShowNajmProperty" runat="server" Style="display: none" />
                <AJAX:ModalPopupExtender ID="mpeNajmProperty" runat="server" 
                    PopupControlID="pnlNajmProperty" TargetControlID="btnShowNajmProperty"
                    BackgroundCssClass="ModalPopupBackground" CancelControlID="btnCancel" PopupDragHandleControlID="pnlNajmProperty">
                </AJAX:ModalPopupExtender>
                <asp:Panel ID="pnlNajmProperty" runat="server" Style="display: none" Width="50%"
                    meta:resourcekey="pnlNajmPropertyResource1">
                    <div class="popup-wrapper">
                        <div class="modal">
                            <div class="modal-dialog modal-lg">
                                <div class="modal-content">
                                    <div class="row">
                                        <div class="col-md-12">
                                            <div class="box box-blue box-solid">
                                                <div class="box-header with-border">
                                                    <h3 class="box-title"><span>
                                                        <asp:Label ID="lblNajmPropertyService" runat="server" meta:resourcekey="lblNajmPropertyServiceResource1">Najm Property Service</asp:Label>
                                                    </span>
                                                    </h3>
                                                    <div class="box-tools pull-right">
                                                    </div>
                                                </div>
                                                <div class="box-body">
                                                    <div class="row form-row">
                                                        <div class="form-group col-md-12">
                                                            <uc8:NajmProperty ID="ucNajmProperty" runat="server" />
                                                        </div>
                                                    </div>
                                                </div>
                                                <div class="box-footer">
                                                    <asp:Button ID="btnCancel" runat="server" CssClass="btn btn-primary btn-xs pull-right" Text="Cancel" CausesValidation="False" meta:resourcekey="btnCancelResource1" />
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
                <asp:PostBackTrigger ControlID="ddlInsuranceClass" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upRiskSubjectsList" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <div class="row">
                    <div class="col-md-12">
                        <div class="box box-blue box-solid">
                            <div class="box-header with-border">
                                <h3 class="box-title">
                                    <span style="cursor: hand" onclick="showhide(tdRiskSubjectsList);">
                                        <asp:Label ID="lblRiskSubjectsList" runat="server" meta:resourcekey="lblRiskSubjectsListResource1">Risk Interests List</asp:Label>
                                    </span>
                                </h3>
                                <%--<div class="icn_btn">
                                                 

                                            </div>--%>
                                <div class="box-tools pull-right">
                                    <asp:LinkButton ID="ImgbtnGridSubjectDelete" OnClick="ImgbtnGridSubjectDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnSubjectAdd" OnClick="ImgbtnSubjectAdd_Click" AccessKey="n" ToolTip="Add" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-file-text-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnTreeSubjectDelete" OnClick="ImgbtnTreeSubjectDelete_Click" AccessKey="d" ToolTip="Delete" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-trash-o"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnGridSubjectDeleteAll" OnClick="ImgbtnGridSubjectDeleteAll_Click" AccessKey="d" ToolTip="[Alt+D+A]" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-eraser"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgbtnSubjectPrint" OnClick="ImgbtnSubjectPrint_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" CssClass="btn btn-box-tool" runat="server"> <i class="fa fa-print"></i></asp:LinkButton>
                                    <asp:LinkButton ID="ImgBtnExportPolicy" OnClick="ImgBtnExportPolicy_Click" AccessKey="p" ToolTip="Print" CausesValidation="False" class="btn btn-box-tool" runat="server"> <i class="fa fa-eye"></i></asp:LinkButton>
                                    
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridRiskSubjectsList,30);"><i class="fa fa-plus-square-o" ></i></button>
                                    <button type="button" class="btn btn-box-tool" onclick="IncreaseDecrease(gridRiskSubjectsList,-30);"><i class="fa fa-minus-square-o" ></i></button>
                                    <button type="button" class="btn btn-box-tool" data-widget="collapse"><i class="fa fa-minus"></i></button>
                                </div>
                                <!-- /.box-tools -->
                            </div>
                            <!-- /.box-header -->
                            <div class="box-body">
                                <div class="dataTables_wrapper">
                                    <div class="row">
                                        <div class="col-sm-12 table-responsive">
                                            <div id="tdRiskSubjectsList">
                                                <div id="gridRiskSubjectsList" class="grid-container3" onscroll="GetTreeScrollPosition('gridRiskSubjectsList')">
                                                    <eska:GridView ID="gvSubjects" runat="server" CssClass="new-grid" OnPageIndexChanging="gvSubjects_PageIndexChanging"
                                                        DataKeyNames="SERIAL" OnSelectedIndexChanging="gvSubjects_SelectedIndexChanging" AllowCustomPaging="true"
                                                        AutoGenerateColumns="False" RowHoverTitle="click Interest to edit" RowHoverCssClass="HoverRow"
                                                        OnRowDataBound="gvSubjects_RowDataBound" GridContainer="tdRiskSubjectsList" ShowCheckBox="True"
                                                        AllowPaging="True" ShowFooter="true" meta:resourcekey="gvSubjectsResource1">
                                                         <FooterStyle CssClass="new-grid" />
                                                        <Columns>
                                                             <asp:BoundField>
                                                                    <HeaderStyle Width="2%" />
                                                                    <ItemStyle Width="2%" /> 
                                                                  <FooterStyle Width="2%"></FooterStyle> 
                                                                </asp:BoundField>
                                                            <asp:BoundField DataField="SERIAL" HeaderText="Serial" meta:resourcekey="BoundSerial">
                                                                <HeaderStyle Width="5%"></HeaderStyle>
                                                                <ItemStyle Width="5%"></ItemStyle>
                                                                <FooterStyle Width="5%" />
                                                            </asp:BoundField>
                                                            <asp:BoundField HeaderText="Interest" DataField="SubjectPath" meta:resourcekey="BoundInterest">
                                                                <HeaderStyle Width="32%"></HeaderStyle>
                                                                <ItemStyle Width="32%"></ItemStyle>
                                                                <FooterStyle Width="32%" />
                                                            </asp:BoundField>
                                                            <asp:TemplateField HeaderText="Class" meta:resourcekey="TemplateFieldResource1">
                                                                <ItemTemplate>
                                                                    <%#Eval("Class."+this.GetName) %>
                                                                </ItemTemplate>
                                                                <HeaderStyle Width="10%"></HeaderStyle>
                                                                <ItemStyle Width="10%"></ItemStyle>
                                                                <FooterStyle Width="10%" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="Policy Type" meta:resourcekey="TemplateFieldResource2">
                                                                <ItemTemplate>
                                                                    <%#Eval("PolicyType."+this.GetName)%>
                                                                </ItemTemplate>
                                                                <HeaderStyle Width="15%"></HeaderStyle>
                                                                <ItemStyle Width="15%"></ItemStyle>
                                                                <FooterStyle Width="15%" />
                                                            </asp:TemplateField>
                                                            <asp:BoundField HtmlEncode="False" DataFormatString="{0:dd-MM-yyyy}" DataField="EFFECTIVE_DATE"
                                                                HeaderText="Effective Date" meta:resourcekey="BoundEffectiveDate">
                                                                <HeaderStyle Width="8%"></HeaderStyle>
                                                                <ItemStyle Width="8%"></ItemStyle>
                                                                <FooterStyle Width="8%" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="CRG_CUR_CODE" HeaderText="Currency" meta:resourcekey="BoundCurrency">
                                                                <HeaderStyle Width="6%"></HeaderStyle>
                                                                <ItemStyle Width="6%"></ItemStyle>
                                                                <FooterStyle Width="6%" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="SumInsuredFormatted" HeaderText="Sum Insured" meta:resourcekey="BoundSumInsured">
                                                                <HeaderStyle Width="11%"></HeaderStyle>
                                                                <ItemStyle Width="11%" HorizontalAlign="Right"></ItemStyle>
                                                                <FooterStyle Width="11%" HorizontalAlign="Right" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="GrossPremiumFormatted" HeaderText="Premium" meta:resourcekey="BoundPremium">
                                                                <HeaderStyle Width="11%"></HeaderStyle>
                                                                <ItemStyle Width="11%" HorizontalAlign="Right"></ItemStyle>
                                                                <FooterStyle Width="11%" HorizontalAlign="Right" />
                                                            </asp:BoundField>
                                                           
                                                        </Columns>
                                                        <SelectedRowStyle CssClass="SelectedRow"></SelectedRowStyle>
                                                    </eska:GridView>
                                                    <eska:TreeView ID="tvSubjects" runat="server" CssClass="tree" ShowLines="True" PopulateNodesFromClient="False"
                                                        OnTreeNodePopulate="tvSubjects_TreeNodePopulate" OnSelectedNodeChanged="tvSubjects_SelectedNodeChanged"
                                                        EnableClientScript="False" TreeContainer="gridRiskSubjectsList" meta:resourcekey="tvSubjectsResource1">
                                                        <SelectedNodeStyle BackColor="#FFE0C0"></SelectedNodeStyle>
                                                    </eska:TreeView>
                                                    <asp:HiddenField runat="server" ID="hdInterestCount" />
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
                <asp:PostBackTrigger ControlID="ImgBtnExportPolicy" />
            </Triggers>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upEndorsementTypes" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <asp:Panel ID="pnlEndorsementTypes" runat="server" Visible="False" meta:resourcekey="pnlEndorsementTypesResource1">
                    <div class="row">
                        <div class="col-md-12">
                            <div class="box box-blue box-solid">
                                <div class="box-header with-border">

                                    <div class="box-tools pull-right">
                                    </div>
                                    <!-- /.box-tools -->
                                </div>
                                <!-- /.box-header -->
                                <div class="box-body">
                                    <div class="row form-row">
                                        <div class="form-group col-md-4">
                                            <asp:Label ID="lblEndorsementType" class="control-label col-sm-5 col-xs-12" runat="server" meta:resourcekey="lblEndorsementTypeResource1">Interest Endorsement Type</asp:Label>
                                            <ul class="input-group col-sm-7 col-xs-12">
                                                <li>
                                                    <asp:DropDownList ID="ddlEndorsementTypes" runat="server" AutoPostBack="True" CssClass="form-control form"
                                                        OnSelectedIndexChanged="ddlEndorsementTypes_SelectedIndexChanged"
                                                        meta:resourcekey="ddlEndorsementTypesResource1">
                                                        <asp:ListItem Text="Add New Interest" Value="1" meta:resourcekey="ListItemResource3" />
                                                        <asp:ListItem Text="Modify Policy Interest" Value="2" meta:resourcekey="ListItemResource4" />
                                                        <asp:ListItem Text="Delete Policy Interest" Value="3" meta:resourcekey="ListItemResource5" />
                                                    </asp:DropDownList>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </asp:Panel>
            </ContentTemplate>
        </asp:UpdatePanel>
        <asp:UpdatePanel runat="server" ID="upSubjectsEntry" RenderMode="Inline" UpdateMode="Conditional">
            <ContentTemplate>
                <uc1:Engineering ID="ccEngineering" runat="server" Visible="False" />
                <uc2:GeneralAccidents ID="ccGeneralAccidents" runat="server" Visible="False" />
                <uc3:MarineCargo ID="ccMarineCargo" runat="server" Visible="False" />
                <uc4:MarineHull ID="ccMarineHull" runat="server" Visible="False" />
                <uc5:Motor ID="ccMotor" runat="server" Visible="False" />
                <uc6:Property ID="ccProperty" runat="server" Visible="False" />
                <uc7:Cridet ID="ccCridet" runat="server" Visible="False" />
            </ContentTemplate>
        </asp:UpdatePanel>

        

        <br />
        <br />

    </div>
</asp:Content>
