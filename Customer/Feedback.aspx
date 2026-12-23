<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="Feedback.aspx.cs" Inherits="User_Feedback" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
         {
          
        }
        
        }
        .auto-style11 {
            font-size: medium;
        }
        .auto-style12 {
        text-align: center;
        font-size: medium;
    }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <asp:Image ID="Image6" runat="server" Height="150px" ImageUrl="~/Image/feedback.jpeg" Width="100%" BorderStyle="None" />
    <br />
    <table align="center" width="80%">
        <tr>
            <td class="text-center" colspan="2"><strong>Please Complete the Following from and help us improve our services</strong></td>
        </tr>
        <tr>
            <td colspan="2" class="">
                <table cellpadding="5"cellspacing="5" align="center">
                    <tr>
                        <td colspan="5">How satisfied are you with our Service?</td>
                    </tr>
                    <tr>
                        <td class="text-center">
                            <asp:RadioButton ID="rdverydis1" runat="server" Text="Very dissatified " GroupName="b" AutoPostBack="True" />
                        </td>
                        <td class="text-center">
                            <asp:RadioButton ID="rddis1" runat="server" Text="Dissatisified" GroupName="b" AutoPostBack="True" />
                        </td>
                        <td class="text-center">
                            <asp:RadioButton ID="rdok1" runat="server" Text="Ok" GroupName="b" AutoPostBack="True" />
                        </td>
                        <td class="text-center">
                            <asp:RadioButton ID="rdsat1" runat="server" Text="Satisfied" GroupName="b" AutoPostBack="True" />
                        </td>
                        <td class="text-center">
                            <asp:RadioButton ID="rdverysat1" runat="server" Text="Very Satisfied" GroupName="b" AutoPostBack="True" />
                        </td>
                    </tr>
                    <tr>
                        <td class="" colspan="5">How satisfied are you overall?</td>
                    </tr>
                    <tr>
                        <td class="text-center">
                            <asp:RadioButton ID="rdverydis2" runat="server" Text="Very dissatified" GroupName="c" AutoPostBack="True" />
                        </td>
                        <td class="text-center">
                            <asp:RadioButton ID="rddis2" runat="server" Text="Dissatisfied" GroupName="c" AutoPostBack="True" />
                        </td>
                        <td class="text-center">
                            <asp:RadioButton ID="rdok2" runat="server" Text="Ok" GroupName="c" AutoPostBack="True" />
                        </td>
                        <td class="text-center">
                            <asp:RadioButton ID="rdsat2" runat="server" Text="Satisfied" GroupName="c" AutoPostBack="True" />
                        </td>
                        <td class="text-center">
                            <asp:RadioButton ID="rdverysat2" runat="server" Text="Very Satisfied" GroupName="c" AutoPostBack="True" />
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
        <tr>
            <td colspan="2" class="text-center">Tell us how we can improve</td>
        </tr>
        <tr>
            <td colspan="2" class="text-center">
                <asp:TextBox ID="txttell" runat="server" TextMode="MultiLine" Width="600px"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td colspan="2" class="text-center">Would you like a represntative to contact you?</td>
        </tr>
        <tr>
            <td colspan="2" class="text-center">
                <asp:RadioButton ID="rdyes" runat="server" Text="Yes" GroupName="d" AutoPostBack="True" CssClass="auto-style11" />
            
                <asp:RadioButton ID="rdno" runat="server" Text="No" GroupName="d" AutoPostBack="True" CssClass="auto-style11" />
            </td>
        </tr>
        <tr>
            <td class="text-end">Name 
                <asp:TextBox ID="txt1" runat="server"></asp:TextBox>
                </td>
            <td class="text-start">
                
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                
                <asp:TextBox ID="txtlast0" runat="server"></asp:TextBox>
                </td>
        </tr>
        <tr>
            <td class="text-end">Email <asp:TextBox ID="txtemail0" runat="server"></asp:TextBox>
            </td>
            <td class="text-start">
                Phone <asp:TextBox ID="txtphone0" runat="server" TextMode="Number"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td class="text-end">
                Rating</td>
            <td>
                <asp:ImageButton ID="ImageButton2" runat="server" Height="40px" ImageUrl="~/Image/Star.gif" OnClick="ImageButton2_Click" Width="40px" />
                <asp:ImageButton ID="ImageButton3" runat="server" Height="40px" ImageUrl="~/Image/Star.gif" Width="40px" OnClick="ImageButton3_Click" />
                <asp:ImageButton ID="ImageButton4" runat="server" Height="40px" ImageUrl="~/Image/Star.gif" OnClick="ImageButton4_Click" />
                <asp:ImageButton ID="ImageButton5" runat="server" Height="40px" ImageUrl="~/Image/Star.gif" Width="40px" OnClick="ImageButton5_Click" />
                <asp:ImageButton ID="ImageButton6" runat="server" Height="40px" ImageUrl="~/Image/Star.gif" Width="40px" OnClick="ImageButton6_Click" />
                <asp:Label ID="Label1" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="text-center" colspan="2">
                <asp:Button ID="btnfeedback" runat="server" class="btn btn-outline-warning" Height="35px" Text="Submit Feedback" Width="150px" style="border-radius:15px;" OnClick="btnfeedback_Click"  />
                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnclear" runat="server" class="btn btn-outline-warning" Text="Clear"  Height="35px" Width="150px" style="border-radius:15px;"  OnClick="btnclear_Click1" />
                <br />
                <br />
                <br />
            </td>
        </tr>
    </table>
</asp:Content>

