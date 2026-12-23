<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="Payment.aspx.cs" Inherits="Customer_Payment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style38 {
            width: 266px;
        }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="7" cellspacing="0" class="">
        <tr>
            <td colspan="2" class="text-center"><strong>PAYMENT DETAILS</strong></td>
        </tr>
        <tr>
            <td class="">&nbsp;Payment Id</td>
            <td class="auto-style38">
                <asp:TextBox ID="txtpaymentid" runat="server" Height="35px" Width="350px" Enabled="False"></asp:TextBox>
            &nbsp;</td>
        </tr>
        <tr>
            <td class="">Date</td>
            <td class="auto-style38">
                <asp:TextBox ID="txtdate" runat="server" Height="35px" TextMode="Date" Width="350px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="">Application id</td>
            <td class="auto-style38">
                <asp:TextBox ID="txtapplicationid" runat="server" Height="35px" Width="350px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="">Certificate Type</td>
            <td class="auto-style38">
                <asp:TextBox ID="txtcertificatetype" runat="server" Height="35px" Width="350px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="">Fees</td>
            <td class="auto-style38">&nbsp;<asp:TextBox ID="txtfees" runat="server" Height="35px" Width="350px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="">Payment Mode</td>
            <td class="auto-style38">
                <asp:RadioButton ID="rdonlinepayment" runat="server" GroupName="v" Text="Online Payment" CssClass="auto-style3" OnCheckedChanged="rdonlinepayment_CheckedChanged" />
&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:RadioButton ID="rdup" runat="server" GroupName="v" Text="UPI" CssClass="auto-style3" OnCheckedChanged="rdup_CheckedChanged" />
            &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style12">&nbsp;</td>
            <td class="auto-style38">
                <asp:Image ID="Image6" runat="server" Height="150px" ImageUrl="~/Image/Scanner.jpeg" Width="150px" />
            </td>
        </tr>
        <tr>
            <td class="auto-style7" colspan="2">
                <asp:Button ID="btnmakepayment" runat="server" class="btn btn-outline-warning" Height="35px" OnClick="btnmakepayment_Click" Text="Make Payment" Width="150px" />
            </td>
        </tr>
        <tr>
            <td class="auto-style12">&nbsp;</td>
            <td class="auto-style38">&nbsp;</td>
        </tr>
    </table>
</asp:Content>

