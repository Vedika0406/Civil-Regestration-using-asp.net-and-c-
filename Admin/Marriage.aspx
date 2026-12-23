<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="Marriage.aspx.cs" Inherits="Admin_Marriage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="left" cellpadding="7">
        <tr>
            <td colspan="5">APPROVE MARRIAGE APPLICATION </td>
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
                &nbsp;</td>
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
                    Reason of Decline&nbsp;
                    <asp:TextBox ID="txtreasonofdecline" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                </asp:Panel>
            </td>
            <td>
                <asp:Button ID="btnupload" runat="server" class="btn btn-outline-warning" Height="35px" OnClick="btnupload_Click" Text="Update" Width="150px"  />
            </td>
        </tr>
        <tr>
            <td colspan="5">
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [regid], [regdate], [plcofmrg], [mrgdate], [hubname], [hubage], [hubaddress], [wifename], [wifestatus], [wifeaddress], [witness1name], [witness2name] FROM [MarriageCertificate]"></asp:SqlDataSource>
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
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="regid" DataSourceID="SqlDataSource1" OnSelectedIndexChanged="GridView1_SelectedIndexChanged" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" CellPadding="3">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="regid" HeaderText="regid" SortExpression="regid" ReadOnly="True" />
                        <asp:BoundField DataField="regdate" HeaderText="regdate" SortExpression="regdate" />
                        <asp:BoundField DataField="plcofmrg" HeaderText="plcofmrg" SortExpression="plcofmrg" />
                        <asp:BoundField DataField="mrgdate" HeaderText="mrgdate" SortExpression="mrgdate" />
                        <asp:BoundField DataField="hubname" HeaderText="hubname" SortExpression="hubname" />
                        <asp:BoundField DataField="hubage" HeaderText="hubage" SortExpression="hubage" />
                        <asp:BoundField DataField="hubaddress" HeaderText="hubaddress" SortExpression="hubaddress" />
                        <asp:BoundField DataField="wifename" HeaderText="wifename" SortExpression="wifename" />
                        <asp:BoundField DataField="wifestatus" HeaderText="wifestatus" SortExpression="wifestatus" />
                        <asp:BoundField DataField="wifeaddress" HeaderText="wifeaddress" SortExpression="wifeaddress" />
                        <asp:BoundField DataField="witness1name" HeaderText="witness1name" SortExpression="witness1name" />
                        <asp:BoundField DataField="witness2name" HeaderText="witness2name" SortExpression="witness2name" />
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

