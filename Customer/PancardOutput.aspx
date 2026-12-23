<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="PancardOutput.aspx.cs" Inherits="Customer_PancardOutput" %>

<%@ Register assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" namespace="CrystalDecisions.Web" tagprefix="CR" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style10 {
            width: 60%;
        }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" class="auto-style10">
        <tr>
            <td class="text-center">
                <asp:Label ID="lblstatus" runat="server" ForeColor="#FFCC00" Text="Approve Pending"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="text-center">
                <asp:Label ID="lblnoapplication" runat="server" ForeColor="Red" Text="Not Applied"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="text-center">
                <div class="text-center">
                <asp:Button ID="btngenerateReport" runat="server"  Height="30px" OnClick="btngenerateReport_Click" Text="Get Certificate" Width="150px" CssClass="btn btn-outline-warning" />
                </div>
                <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true"  />
            </td>
        </tr>
    </table>
</asp:Content>

