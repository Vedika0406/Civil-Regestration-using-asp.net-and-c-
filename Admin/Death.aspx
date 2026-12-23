<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="Death.aspx.cs" Inherits="Admin_Death" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table cellpadding="7">
        <tr>
            <td colspan="5">APPROVE DEATH APPLICATION </td>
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
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Change Status:</td>
            <td>
                <asp:RadioButton ID="rdapprove" runat="server" GroupName="a" Text="Approve" AutoPostBack="True" />
&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:RadioButton ID="rddecline" runat="server" GroupName="a" Text="Decline" OnCheckedChanged="rddecline_CheckedChanged" AutoPostBack="True" />
            </td>
            <td colspan="2">
                <asp:Panel ID="Panel1" runat="server">
                    Reason of Decline:&nbsp;
                    <asp:TextBox ID="txtreasonofdecline" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                </asp:Panel>
            </td>
            <td>
                <asp:Button ID="btnupload" runat="server" class="btn btn-outline-warning" Height="30px" Text="Update" Width="150px" OnClick="btnupload_Click" />
            </td>
        </tr>
        <tr>
            <td colspan="5">
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [deathregid], [deathdate], [name], [gender], [dataofreg], [dateofbirth], [age], [status], [permanentaddress], [informername], [placeofbith], [informeraddress] FROM [DeathCertificate]"></asp:SqlDataSource>
            </td>
        </tr>
    </table>
    <br />
                <div class="text-center">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="deathregid" DataSourceID="SqlDataSource1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="deathregid" HeaderText="deathregid" ReadOnly="True" SortExpression="deathregid" />
                        <asp:BoundField DataField="deathdate" HeaderText="deathdate" SortExpression="deathdate" />
                        <asp:BoundField DataField="name" HeaderText="name" SortExpression="name" />
                        <asp:BoundField DataField="gender" HeaderText="gender" SortExpression="gender" />
                        <asp:BoundField DataField="dataofreg" HeaderText="dataofreg" SortExpression="dataofreg" />
                        <asp:BoundField DataField="dateofbirth" HeaderText="dateofbirth" SortExpression="dateofbirth" />
                        <asp:BoundField DataField="age" HeaderText="age" SortExpression="age" />
                        <asp:BoundField DataField="status" HeaderText="status" SortExpression="status" />
                        <asp:BoundField DataField="permanentaddress" HeaderText="permanentaddress" SortExpression="permanentaddress" />
                        <asp:BoundField DataField="informername" HeaderText="informername" SortExpression="informername" />
                        <asp:BoundField DataField="placeofbith" HeaderText="placeofbith" SortExpression="placeofbith" />
                        <asp:BoundField DataField="informeraddress" HeaderText="informeraddress" SortExpression="informeraddress" />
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

