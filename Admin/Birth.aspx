<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="Birth.aspx.cs" Inherits="Admin_Birth" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style17 {
            width: 174px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="left" cellpadding="7">
        <tr>
            <td colspan="5">APPROVE BIRTH APPLICATION </td>
        </tr>
        <tr>
            <td>Applicant Id:</td>
            <td>
                <asp:TextBox ID="txtapplicantid" runat="server" Enabled="False" Height="35px" Width="250px"></asp:TextBox>
            </td>
            <td>Applicant Name:</td>
            <td class="auto-style17">
                <asp:TextBox ID="txtapplicantname" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:Label ID="lblemail" runat="server" Text="Label" Visible="False"></asp:Label>
            </td>
        </tr>
        <tr>
            <td>Change Status:</td>
            <td>
                <asp:RadioButton ID="rdapprove" runat="server" AutoPostBack="True" GroupName="a" Text="Approve" />
&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:RadioButton ID="rddecline" runat="server" AutoPostBack="True" GroupName="a" Text="Decline" OnCheckedChanged="rddecline_CheckedChanged" />
            </td>
            <td colspan="2">
                <asp:Panel ID="Panel1" runat="server">
                    Reason of Decline:
                    <asp:TextBox ID="txtreasonofdecline" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                </asp:Panel>
            </td>
            <td>
                <asp:Button ID="btnupload" runat="server" class="btn btn-outline-warning" Height="30px" OnClick="btnupload_Click" Text="Update" Width="150px" />
            </td>
        </tr>
        <tr>
            <td colspan="5">
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [birthregid], [name], [birthdate], [gender], [placeofbirth], [mname], [fname], [deliverytype], [status] FROM [BirthCertificate]"></asp:SqlDataSource>
            </td>
        </tr>
    </table>
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
    <br />
                <div class="text-center">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="birthregid" DataSourceID="SqlDataSource1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="birthregid" HeaderText="birthregid" ReadOnly="True" SortExpression="birthregid" />
                        <asp:BoundField DataField="name" HeaderText="name" SortExpression="name" />
                        <asp:BoundField DataField="birthdate" HeaderText="birthdate" SortExpression="birthdate" />
                        <asp:BoundField DataField="gender" HeaderText="gender" SortExpression="gender" />
                        <asp:BoundField DataField="placeofbirth" HeaderText="placeofbirth" SortExpression="placeofbirth" />
                        <asp:BoundField DataField="mname" HeaderText="mname" SortExpression="mname" />
                        <asp:BoundField DataField="fname" HeaderText="fname" SortExpression="fname" />
                        <asp:BoundField DataField="deliverytype" HeaderText="deliverytype" SortExpression="deliverytype" />
                        <asp:BoundField DataField="status" HeaderText="status" SortExpression="status" />
                    </Columns>
                    <FooterStyle BackColor="White" ForeColor="#000066" />
                    <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                    <RowStyle ForeColor="#000066" />
                    <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#F1F1F1" />
                    <SortedAscendingHeaderStyle BackColor="#007DBB" />
                    <SortedDescendingCellStyle BackColor="#CAC9C9" />
                    <SortedDescendingHeaderStyle BackColor="#00547E" />
                </asp:GridView>
                </div>
                </asp:Content>

