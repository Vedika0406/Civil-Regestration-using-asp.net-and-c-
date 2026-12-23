<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Adminlogin.aspx.cs" Inherits="Admin_Adminlogin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        
        
        .auto-style1 {
            text-align: center;
        }
        
        
        .auto-style2 {
            color: #FFFFFF;
        }
        .auto-style3 {
            text-align: center;
            color: #FFFFFF;
            font-size: x-large;
        }
        
        
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
    
        <asp:Panel ID="Panel1" runat="server" style="background-repeat:no-repeat" BackImageUrl="~/Image/Admin Login.png" Height="650px" Width="100%">
            <div>
                <br />
                <br />
                <table align="center" cellpadding="5" cellspacing="5" class="">
                    <tr>
                        <td class="auto-style3" colspan="2"><strong>Admin Login</strong></td>
                    </tr>
                    <tr>
                        <td class="auto-style2"><strong>User Name:-</strong></td>
                        <td class="auto-style4">
                            <asp:TextBox ID="txtusername" runat="server" Height="35px" Width="250px"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style2"><strong>Password:-</strong></td>
                        <td class="auto-style4">
                            <asp:TextBox ID="txtpassword" runat="server" Height="35px" TextMode="Password" Width="250px"></asp:TextBox>
                        </td>
                    </tr>
                    <tr>
                        <td class="auto-style1" colspan="2">
                            <br />
                            <asp:Button ID="btnlogin" runat="server" BackColor="#FF9900" BorderStyle="None" ForeColor="Black" Height="35px" OnClick="btnlogin_Click" style="border-radius:15px;" Text="Login" Width="150px" />
                            &nbsp;&nbsp;&nbsp;
                            <asp:Button ID="btncancel" runat="server" BackColor="#FF9900" BorderStyle="None" ForeColor="Black" Height="35px" OnClick="btncancel_Click" style="border-radius:15px;" Text="Cancel" Width="150px" />
                        </td>
                    </tr>
                </table>
                <br />
                <br />
            </div>
        </asp:Panel>
    
    </div>
    </form>
</body>
</html>
