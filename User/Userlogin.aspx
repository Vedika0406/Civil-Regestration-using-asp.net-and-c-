<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Userlogin.aspx.cs" Inherits="User_Userlogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style24 {
     
       
    }
    .auto-style25 {

   
    }
        .auto-style30 {
      ;
         
        }
        .auto-style31 {
           
        }
    .auto-style41 {
        font-size: xx-large;
        text-align: center;
    }
        .auto-style42 {
            font-size: medium;
            text-align: center;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Image ID="Image6" runat="server" Height="208px" ImageUrl="~/Image/User Login.jpeg" Width="100%" />
    <br />
<br />
<br />
<br />
<table align="center" cellpadding="5" cellspacing="5">
        <tr>
            <td class="auto-style42" colspan="2" style="font-family: 'Microsoft YaHei UI'"><strong>User Login Form</strong></td>
        </tr>
        <tr>
            <td>User Name:-</td>
            <td class="auto-style31">
                <asp:TextBox ID="txtusername" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Password:-</td>
            <td class="auto-style31">
                <asp:TextBox ID="txtpassword" runat="server" Height="35px" TextMode="Password" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2" colspan="2">
                <asp:Button ID="btnlogin" runat="server" class="btn btn-outline-warning" Height="35px" OnClick="btnlogin_Click" style="border-radius:15px;"  Text="Login" Width="150px" Font-Bold="True" />
&nbsp;&nbsp;
                <asp:Button ID="btnreset" runat="server" class="btn btn-outline-warning" Height="35px" OnClick="btnreset_Click" style="border-radius:15px;" Text="Reset" Width="150px" Font-Bold="True" />
                <br />
                <asp:HyperLink ID="HyperLink8" runat="server" NavigateUrl="~/User/Registration.aspx">Create New Account</asp:HyperLink>
            </td>
        </tr>
    </table>
    <br />
    <br />
</asp:Content>

