<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="Pan.aspx.cs" Inherits="Admin_Pan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="left" cellpadding="7">
        <tr>
            <td colspan="5">APPROVE PAN APPLICATION </td>
        </tr>
        <tr>
            <td>Applicant Id:</td>
            <td>
                <asp:TextBox ID="txtapplicantid" runat="server" Enabled="False" Height="35px" Width="250px"></asp:TextBox>
            </td>
            <td>Applicant Name:</td>
            <td>
                <asp:TextBox ID="txtapplicantname" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:Label ID="lblpanno" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td>Change Status:</td>
            <td>
                <asp:RadioButton ID="rdapprove" runat="server" AutoPostBack="True" GroupName="a" OnCheckedChanged="rdapprove_CheckedChanged" Text="Approve" />
&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:RadioButton ID="rddecline" runat="server" AutoPostBack="True" GroupName="a" Text="Decline" OnCheckedChanged="rddecline_CheckedChanged" />
            </td>
            <td colspan="2">
                <asp:Panel ID="Panel1" runat="server" Visible="False">
                    Reason of Decline&nbsp;
                    <asp:TextBox ID="txtreasonofdecline" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                </asp:Panel>
            </td>
            <td>
                <asp:Button ID="btnupload" runat="server" class="btn btn-outline-warning" Height="35px" OnClick="btnupload_Click" Text="Update" Width="150px" />
            </td>
        </tr>
        <tr>
            <td colspan="5">
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [panregid], [name], [dateofbirth], [gender], [status], [pincode], [state], [fname], [age], [district], [taluka], [village] FROM [PanCard]"></asp:SqlDataSource>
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
                <div class="text-center">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="panregid" DataSourceID="SqlDataSource1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="panregid" HeaderText="panregid" ReadOnly="True" SortExpression="panregid" />
                        <asp:BoundField DataField="name" HeaderText="name" SortExpression="name" />
                        <asp:BoundField DataField="dateofbirth" HeaderText="dateofbirth" SortExpression="dateofbirth" />
                        <asp:BoundField DataField="gender" HeaderText="gender" SortExpression="gender" />
                        <asp:BoundField DataField="status" HeaderText="status" SortExpression="status" />
                        <asp:BoundField DataField="pincode" HeaderText="pincode" SortExpression="pincode" />
                        <asp:BoundField DataField="state" HeaderText="state" SortExpression="state" />
                        <asp:BoundField DataField="fname" HeaderText="fname" SortExpression="fname" />
                        <asp:BoundField DataField="age" HeaderText="age" SortExpression="age" />
                        <asp:BoundField DataField="district" HeaderText="district" SortExpression="district" />
                        <asp:BoundField DataField="taluka" HeaderText="taluka" SortExpression="taluka" />
                        <asp:BoundField DataField="village" HeaderText="village" SortExpression="village" />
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

