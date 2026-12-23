<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Admin_Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table class="auto-style1">
        <tr>
            <td>
                <table align="center" class="auto-style1">
                    <tr>
                        <td class="auto-style8">User</td>
                    </tr>
                    <tr>
                        <td class="auto-style8">
                            <strong>
                            <asp:Label ID="lblregistration" runat="server" Text="Label"></asp:Label>
                            </strong>
                        </td>
                    </tr>
                </table>
            </td>
            <td>
                <table align="center" class="auto-style1">
                    <tr>
                        <td class="auto-style8">&nbsp;Enquiry</td>
                    </tr>
                    <tr>
                        <td class="auto-style8">
                            <strong>
                            <asp:Label ID="lblenquiry" runat="server" Text="Label"></asp:Label>
                            </strong>
                        </td>
                    </tr>
                </table>
            </td>
            <td>
                <table align="center" class="auto-style1">
                    <tr>
                        <td class="auto-style8">Feedback</td>
                    </tr>
                    <tr>
                        <td class="auto-style8">
                            <strong>
                            <asp:Label ID="lblfeedback" runat="server" Text="Label"></asp:Label>
                            </strong>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td colspan="3">&nbsp;</td>
        </tr>
        <tr>
            <td>
                <table align="center" class="auto-style1">
                    <tr>
                        <td class="auto-style8">Applied Aadhar</td>
                    </tr>
                    <tr>
                        <td class="auto-style8">
                            <strong>
                            <asp:Label ID="lblAadhar" runat="server" Text="Label"></asp:Label>
                            </strong>
                        </td>
                    </tr>
                </table>
            </td>
            <td>
                <table align="center" class="auto-style1">
                    <tr>
                        <td class="auto-style8">Applied Pan</td>
                    </tr>
                    <tr>
                        <td class="auto-style8">
                            <strong>
                            <asp:Label ID="lblpan" runat="server" Text="Label"></asp:Label>
                            </strong>
                        </td>
                    </tr>
                </table>
            </td>
            <td>
                <table align="center" class="auto-style1">
                    <tr>
                        <td class="auto-style8">Applied Voter ID</td>
                    </tr>
                    <tr>
                        <td class="auto-style8">
                            <strong>
                            <asp:Label ID="lblvoter" runat="server" Text="Label"></asp:Label>
                            </strong>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td colspan="3">&nbsp;</td>
        </tr>
        <tr>
            <td>
                <table align="center" class="auto-style1">
                    <tr>
                        <td class="auto-style8">Applied Birth Certificate</td>
                    </tr>
                    <tr>
                        <td class="auto-style8">
                            <strong>
                            <asp:Label ID="lblbirth" runat="server" Text="Label"></asp:Label>
                            </strong>
                        </td>
                    </tr>
                </table>
            </td>
            <td>
                <table align="center" class="auto-style1">
                    <tr>
                        <td class="auto-style8">Applied Death Certificate</td>
                    </tr>
                    <tr>
                        <td class="auto-style8">
                            <strong>
                            <asp:Label ID="lbldeath" runat="server" Text="Label"></asp:Label>
                            </strong>
                        </td>
                    </tr>
                </table>
            </td>
            <td>
                <table align="center" class="auto-style1">
                    <tr>
                        <td class="auto-style8">Applied Marriage Certificate</td>
                    </tr>
                    <tr>
                        <td class="auto-style8">
                            <strong>
                            <asp:Label ID="lblmarriage" runat="server" Text="Label"></asp:Label>
                            </strong>
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
</asp:Content>

