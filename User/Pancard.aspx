<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Pancard.aspx.cs" Inherits="User_Pancard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style3 {
            font-size: xx-large;
        }
        .newStyle4 {
    }
    .auto-style6 {
        font-size: large;
    }
    .auto-style7 {
        font-size: x-large;
        text-align: center;
    }
        .auto-style28 {
            text-align: center;
            font-size: x-large;
            margin-left: 0px;
        }
        .auto-style29 {
            width: 11%;
        }
        .auto-style5 {
            font-size: large;
        }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="5" cellspacing="5" class="auto-style1">
        <tr>
            <td class="auto-style29" rowspan="2" style="vertical-align:top;">
                <asp:Image ID="Image7" runat="server" ImageUrl="~/Image/Pan.png" />
            </td>
            <td style="font-family: 'Microsoft YaHei UI'"><span class="auto-style28"><strong>Criteria for Pan Card registration<br />
                <hr />
                <br />
                </strong></span><span class="auto-style5">Indian Citizenship: You need to be an Indian resident to apply for an Aadhaar card. </span>
                <br class="auto-style5" />
                <span class="auto-style5">Age: There is no age limit for PAN Registration</span></td>
        </tr>
        <tr>
            <td><strong><span class="auto-style28">
                <hr />
                Documents Required</span><span class="auto-style3"><br />
                <hr />
                </span>
                </strong><span class="newStyle4"><strong><span class="auto-style6">Proof of Identity</span></strong><br class="auto-style6" />
                <span class="auto-style6">Aadhaar card
                </span>
                <br class="auto-style6" />
                <span>Voter&#39;s ID card
                </span>
                <br class="auto-style6" />
                <span class="auto-style6">Passport
                </span>
                <br class="auto-style6" />
                <span class="auto-style6">Driving License
                </span>
                <br class="auto-style6" />
                <span class="auto-style6">Photo identity card issued by the Central Government, State Government, or a Public Sector Undertaking (PSU)</span><br class="auto-style6" />
                <br class="auto-style6" />
                <strong><span class="auto-style6">Proof of Address</span></strong><br class="auto-style6" />
                <span class="auto-style6">Aadhaar card
                </span>
                <br class="auto-style6" />
                <span class="auto-style6">Voter ID card
                </span>
                <br class="auto-style6" />
                <span class="auto-style6">Passport
                </span>
                <br class="auto-style6" />
                <span class="auto-style6">Bank account statement Post office passbook Utility bills (electricity, landline, water) Certificate of domicile Marriage certificate</span><br class="auto-style6" />
                <br class="auto-style6" />
                <strong><span class="auto-style6">Proof of Date of Birth </span> </strong>
                <br class="auto-style6" />
                <span class="auto-style6">Birth certificate issued by a municipal authority</span><br class="auto-style6" />
                <span class="auto-style6">Aadhaar card
                </span>
                <br class="auto-style6" />
                <span class="auto-style6">Passport
                </span>
                <br class="auto-style6" />
                <span class="auto-style6">Driving Licence</span></span></td>
        </tr>
        <tr>
            <td class="auto-style29">&nbsp;</td>
            <td>
                <br />
                <asp:Button ID="Button1" runat="server" class="btn btn-outline-warning" Text="Apply for Pan Card" OnClick="Button1_Click" style="border-radius:15px;" Height="35px" Width="200px" />
                <br />
                <br />
            </td>
        </tr>
    </table>
</asp:Content>

