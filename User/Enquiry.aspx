<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Enquiry.aspx.cs" Inherits="User_Enquiry" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
    .auto-style2 {
     
     
      
    }
        .auto-style18 {
         
            text-align: right;
        }
        .auto-style19 {
            text-align: left;
        }
        .auto-style20 {
            font-size: large;
        }
        .auto-style24 {
            font-size: large;
        }
        .auto-style25 {
            
        }
        .auto-style30 {
            text-align: right;
        }
        .auto-style32 {
            height: 107px;
        }
        .auto-style34 {
            text-align: left;
            width: 1%;
            height: 85px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Image ID="Image6" runat="server" Height="208px" ImageUrl="~/Image/Enquiry.jpeg" Width="100%" EnableViewState="False" />
<br />
    <table cellpadding="5" cellspacing="0" width="70%" align="center" >
    <tr>
        <td colspan="2" style="text-align: center; color: #000000; font-size: x-large" class="auto-style32">
            <div class="">
            <span class="auto-style20">
                <br />
                Enter your details to begin a smooth and professional civil documentation process designed for accuracy,clarity,and citizen convenience</span></div>
            <hr />
        </td>
    </tr>
    <tr>
        <td class="text-center">Name:-</td>
        <td class="auto-style19">
            <asp:TextBox ID="txtname" runat="server" CssClass="form-control" Height="35px" Width="500px"></asp:TextBox>
                &nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtname" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
    </tr>
    <tr>
        <td class="text-center">Email:-</td>
        <td class="auto-style19">
            <asp:TextBox ID="txtemail" runat="server" Height="35px" Width="500px" CssClass="form-control"></asp:TextBox>
            &nbsp;&nbsp;
            <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtemail" ErrorMessage="Enter Email" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
        </td>
    </tr>
    <tr>
        <td class="text-center">Subject:-</td>
        <td class="auto-style19">
            <asp:TextBox ID="txtsubject" runat="server" Height="35px" Width="500px" CssClass="form-control"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td class="text-center">Message:-</td>
        <td class="auto-style34">
            <asp:TextBox ID="txtmessage" runat="server" Height="77px" TextMode="MultiLine" Width="500px" CssClass="form-control"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td colspan="2" style="text-align: center">
            <asp:Button ID="btnsubmit" runat="server" class="btn btn-outline-warning" Height="35px" Text="Submit" Width="150px" style="border-radius:15px;" OnClick="btnsubmit_Click" Font-Size="Medium" />
&nbsp;&nbsp;&nbsp;
            <asp:Button ID="btnreset" runat="server" class="btn btn-outline-warning"  Height="35px" Text="Reset" Width="150px" style="border-radius :15px;" OnClick="btnreset_Click" Font-Size="Medium" />
            <br />
            <br />
        </td>
    </tr>
</table>
</asp:Content>

