<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="MarriageOutput.aspx.cs" Inherits="Customer_MarriageOutput" %>

<%@ Register assembly="CrystalDecisions.Web, Version=13.0.4000.0, Culture=neutral, PublicKeyToken=692fbea5521e1304" namespace="CrystalDecisions.Web" tagprefix="CR" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style10 {
            width: 60%;
        }
        .auto-style29 {
            font-size: x-large;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" class="auto-style10">
        <tr>
            <td class="text-center">
                <asp:Label ID="lblstatus" runat="server" ForeColor="#FFCC00" Text="Approve Pending" CssClass="auto-style29"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="text-center">
                <asp:Label ID="lblnoapplication" runat="server" ForeColor="Red" Text="Not Applied" CssClass="auto-style29"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="text-center">
                <div class="text-center">
                <asp:Button ID="btngenerateReport" runat="server" Height="35px" OnClick="btngenerateReport_Click" Text="Get Certificate" Width="250px" CssClass="btn btn-outline-warning" style="font-size: x-large"/>
                </div>
                <CR:CrystalReportViewer ID="CrystalReportViewer1" runat="server" AutoDataBind="true" />
            </td>
        </tr>
    </table>
</asp:Content>

