<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Registration.aspx.cs" Inherits="User_Registration" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        
        .auto-style42 {
            font-size: medium;
        }
        .auto-style43 {
            font-size: large;
        }
        
        .auto-style45 {
            font-size: medium;
        }
        
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <br />
    <table align="center" cellpadding="5" cellspacing="3" class="">
        <tr>
            <td class="auto-style42" colspan="2">
                <div class="text-center">
                    <strong>Registration Form</strong></div>
                <hr />
            </td>
        </tr>
        <tr>
            <td class="auto-style43">ID:-</td>
            <td class="">
                <asp:TextBox ID="txtid" runat="server" Height="35px" Width="350px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtid" ErrorMessage="*" ForeColor="Red" CssClass="auto-style41"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style43">Name:-</td>
            <td class="">
                <asp:TextBox ID="txtname" runat="server" Height="35px" Width="350px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtname" ErrorMessage="*" ForeColor="Red" CssClass="auto-style41"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style43">Email:-</td>
            <td class="">
                <asp:TextBox ID="txtemail" runat="server" Height="35px" TextMode="Email" Width="350px" CssClass="form-control"></asp:TextBox>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtemail" ErrorMessage="Enter Email" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" CssClass="auto-style41"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style43">Address:-</td>
            <td class="">
                <asp:TextBox ID="txtaddress" runat="server" Height="35px" TextMode="MultiLine" Width="350px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style43" style="color: #000000">Contact no:-</td>
            <td class="">
                <asp:TextBox ID="txtcontactno" runat="server" Height="35px" Width="350px" CssClass="form-control"></asp:TextBox>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtcontactno" ErrorMessage="Invalid mobile number" ForeColor="Red" ValidationExpression="[0-9]{10}" CssClass="auto-style41"></asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style43">Gender:-</td>
            <td class="">
                <asp:RadioButton ID="rdmale" runat="server" GroupName="a" Text="Male" Width="100px" CssClass="auto-style45" />
                <span class="auto-style41">&nbsp;&nbsp;
                </span>
                <asp:RadioButton ID="rdfemale" runat="server" GroupName="a" Text="Female" Width="100px" CssClass="auto-style45" />
            </td>
        </tr>
        <tr>
            <td class="auto-style43">Age:-</td>
            <td class="">
                <asp:TextBox ID="txtage" runat="server" Height="35px" Width="350px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style43">UserName:-</td>
            <td class="">
                <asp:TextBox ID="txtusername" runat="server" Height="35px" Width="350px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style43">Password:-</td>
            <td class="">
                <asp:TextBox ID="txtpassword" runat="server" Height="35px" TextMode="Password" Width="350px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="auto-style2" colspan="2">
                <asp:Button ID="btnsubmit" runat="server" class="btn btn-outline-warning" Height="35px" OnClick="btnsubmit_Click" style="border-radius:15px;" Text="Submit" Width="150px" />
&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnreset" runat="server" class="btn btn-outline-warning" Height="35px" Text="Reset" Width="150px" OnClick="btnreset_Click" style="border-radius:15px;" />
                <br />
                <asp:HyperLink ID="HyperLink8" runat="server" NavigateUrl="~/User/Userlogin.aspx">Login Now</asp:HyperLink>
                <br />
            </td>
        </tr>
    </table>
</asp:Content>

