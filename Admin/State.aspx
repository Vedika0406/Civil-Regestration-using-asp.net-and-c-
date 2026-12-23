<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="State.aspx.cs" Inherits="Admin_State" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style2 {
            text-align: center;
        }
        .auto-style15 {
            font-size: xx-large;
            text-align: center;
        }
        .auto-style17 {
            width: 621px;
            text-align: right;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="7" cellspacing="0" class="auto-style1">
        <tr>
            <td class="auto-style15" colspan="2"><strong>State</strong></td>
        </tr>
        <tr>
            <td class="auto-style17">State Id</td>
            <td>
                <asp:TextBox ID="txtstateid" runat="server" Enabled="False" Height="35px" Width="250px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style17">State Name</td>
            <td>
                <asp:TextBox ID="txtstatename" runat="server" Height="35px" Width="250px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style8" colspan="2">
                <asp:Button ID="btnaddnew" runat="server" BackColor="#FF9900" ForeColor="Black" Height="35px" OnClick="btnaddnew_Click" Text="Add New" Width="150px" BorderStyle="None" />
&nbsp;&nbsp;
                <asp:Button ID="btnsave" runat="server" BackColor="#FF9900" ForeColor="Black" Height="35px" OnClick="btnsave_Click" Text="Save" Width="150px" BorderStyle="None" />
&nbsp;&nbsp;
                <asp:Button ID="btncancel" runat="server" BackColor="#FF9900" ForeColor="Black" Height="35px" Text="Cancel" Width="150px" BorderStyle="None"/>
            </td>
        </tr>
        <tr>
            <td colspan="2">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="stateid" DataSourceID="SqlDataSource1">
                    <Columns>
                        <asp:BoundField DataField="stateid" HeaderText="stateid" ReadOnly="True" SortExpression="stateid" />
                        <asp:BoundField DataField="statename" HeaderText="statename" SortExpression="statename" />
                        <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                    </Columns>
                </asp:GridView>
               <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [State]"
                    UpdateCommand=""
                    DeleteCommand=""></asp:SqlDataSource>
            </td>
        </tr>
    </table>
</asp:Content>

