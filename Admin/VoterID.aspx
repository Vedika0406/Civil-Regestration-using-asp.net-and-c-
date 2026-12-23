<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="VoterID.aspx.cs" Inherits="Admin_VoterID" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="left" cellpadding="7">
        <tr>
            <td colspan="5" class="auto-style16">APPROVE VOTERID APPLICATION </td>
        </tr>
        <tr>
            <td class="auto-style16">Applicant Id:</td>
            <td class="auto-style16">
                <asp:TextBox ID="txtapplicantid" runat="server" Enabled="False" Height="35px" Width="250px"></asp:TextBox>
            </td>
            <td class="auto-style16">Applicant Name:</td>
            <td>
                <asp:TextBox ID="txtapplicantname" runat="server" Height="35px" Width="250px" AutoPostBack="True" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:Label ID="lblvoterno" runat="server" Text="Label"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style16">Change Status:</td>
            <td class="auto-style16">
                <asp:RadioButton ID="rdapprove" runat="server" AutoPostBack="True" GroupName="a" OnCheckedChanged="rdapprove_CheckedChanged" Text="Approve" />
&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:RadioButton ID="rddecline" runat="server" AutoPostBack="True" GroupName="a" Text="Decline" OnCheckedChanged="rddecline_CheckedChanged" />
            </td>
            <td colspan="2" class="auto-style16">
                <asp:Panel ID="Panel1" runat="server">
                    Reason of Decline&nbsp;
                    <asp:TextBox ID="txtreasonofdecline" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                </asp:Panel>
            </td>
            <td>
                <asp:Button ID="btnupload" runat="server" class="btn btn-outline-warning" Height="35px" OnClick="btnupload_Click" Text="Update" Width="150px" />
            </td>
        </tr>
        <tr>
            <td colspan="5" class="auto-style16">
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [nmofparliment], [name], [status], [fname], [gender], [VoterRegid], [dateofbirth], [age], [noofparliment], [regdate], [pincode], [state], [district], [taluka], [village] FROM [VoterID]"></asp:SqlDataSource>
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
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="VoterRegid" DataSourceID="SqlDataSource1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="nmofparliment" HeaderText="nmofparliment" SortExpression="nmofparliment" />
                        <asp:BoundField DataField="name" HeaderText="name" SortExpression="name" />
                        <asp:BoundField DataField="status" HeaderText="status" SortExpression="status" />
                        <asp:BoundField DataField="fname" HeaderText="fname" SortExpression="fname" />
                        <asp:BoundField DataField="gender" HeaderText="gender" SortExpression="gender" />
                        <asp:BoundField DataField="VoterRegid" HeaderText="VoterRegid" SortExpression="VoterRegid" ReadOnly="True" />
                        <asp:BoundField DataField="dateofbirth" HeaderText="dateofbirth" SortExpression="dateofbirth" />
                        <asp:BoundField DataField="age" HeaderText="age" SortExpression="age" />
                        <asp:BoundField DataField="noofparliment" HeaderText="noofparliment" SortExpression="noofparliment" />
                        <asp:BoundField DataField="regdate" HeaderText="regdate" SortExpression="regdate" />
                        <asp:BoundField DataField="pincode" HeaderText="pincode" SortExpression="pincode" />
                        <asp:BoundField DataField="state" HeaderText="state" SortExpression="state" />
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

