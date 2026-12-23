<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.master" AutoEventWireup="true" CodeFile="District.aspx.cs" Inherits="Admin_District" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
    .auto-style2 {
        text-align: center;
    }
        .auto-style18 {
            text-align: center;
            font-size: xx-large;
        }
        .auto-style22 {
            text-align: right;
            width: 254px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table cellpadding="7" cellspacing="0" class="">
    <tr>
        <td class="auto-style18" colspan="2">District</td>
    </tr>
    <tr>
        <td class="auto-style22">District Id</td>
        <td class="">
            <asp:TextBox ID="txtdistrictid" runat="server" Enabled="False" Height="35px" Width="250px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style22">State</td>
        <td>
            <div class="">
            <asp:DropDownList ID="drpstate" runat="server" DataSourceID="SqlDataSource1" DataTextField="statename" DataValueField="statename" Height="35px" Width="250px">
            </asp:DropDownList>
            </div>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT [statename] FROM [State]"></asp:SqlDataSource>
        </td>
    </tr>
    <tr>
        <td class="auto-style22">District Name</td>
        <td class="">
            <asp:TextBox ID="txtdistrictname" runat="server" Height="35px" Width="250px"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="auto-style8" colspan="2">
            <asp:Button ID="btnaddnew" runat="server" BackColor="#FF9900" ForeColor="Black" Height="35px" OnClick="btnaddnew_Click" Text="Add New" Width="150px" BorderStyle="None" />
&nbsp;&nbsp;
            <asp:Button ID="btnsave" runat="server" BackColor="#FF9900" ForeColor="Black" Height="35px" OnClick="btnsave_Click" Text="Save" Width="150px" BorderStyle="None" />
&nbsp;&nbsp;
            <asp:Button ID="btnupdate" runat="server" BackColor="#FF9900" ForeColor="Black" Height="35px" Text="Update" Width="150px" OnClick="btnupdate_Click" />
&nbsp;&nbsp;
            <asp:Button ID="btndelete" runat="server" BackColor="#FF9900" ForeColor="Black" Height="35px" Text="Delete" Width="150px" OnClick="btndelete_Click" BorderStyle="None" />
&nbsp;&nbsp;
            <asp:Button ID="btncancel" runat="server" BackColor="#FF9900" ForeColor="Black" Height="35px" OnClick="btncancel_Click" Text="Cancel" Width="150px" BorderStyle="None" />
        </td>
    </tr>
    <tr>
        <td colspan="2">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="districtid" DataSourceID="SqlDataSource2">
                <Columns>
                    <asp:CommandField ShowSelectButton="True" />
                    <asp:BoundField DataField="districtid" HeaderText="districtid" ReadOnly="True" SortExpression="districtid" />
                    <asp:BoundField DataField="state" HeaderText="state" SortExpression="state" />
                    <asp:BoundField DataField="districtname" HeaderText="districtname" SortExpression="districtname" />
                </Columns>
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT * FROM [District]"></asp:SqlDataSource>
        </td>
    </tr>
</table>
</asp:Content>

