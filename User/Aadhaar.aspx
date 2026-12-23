<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Aadhaar.aspx.cs" Inherits="User_Aadhaar" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
       
        .auto-style42 {
            font-size: x-large;
        }
        .auto-style43 {
            text-align: center;
            font-size: x-large;
        }
       
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="0" cellspacing="0" class="auto-style1">
        <tr>
            <td class="auto-style28" rowspan="2" style="vertical-align:top;">
                <asp:Image ID="Image1" runat="server" Height="325px" ImageUrl="~/Image/Aadhaar.jpeg" Width="336px" ImageAlign="Top" />
            </td>
            <td style="font-family: 'Microsoft YaHei UI'"><span class="auto-style2"><strong><span class="auto-style42">Criteria For Aadhar Registration</span><br />
                <hr />
                <br />
                </strong></span><span class="auto-style5">Indian Citizenship: You need to be an Indian resident to apply for an Aadhaar card. </span>
                <br class="auto-style5" />
                <span class="auto-style5">Age: There is no age limit; a newborn baby can also be enrolled.</span></td>
        </tr>
        <tr>
            <td style="font-family: 'Microsoft YaHei UI'"><strong>
                <hr />
                <span class="auto-style43">Documents Required</span><hr />
                <br />
                <span class="auto-style5">Proof of Identity (PoI):</span></strong><br class="auto-style5" />
                <span class="auto-style5">Passport</span><br class="auto-style5" />
                <span class="auto-style5">PAN Card </span>
                <br class="auto-style5" />
                <span class="auto-style5">Voter ID </span>
                <br class="auto-style5" />
                <span class="auto-style5">Driving License</span><br class="auto-style5" />
                <span class="auto-style5">Ration Card</span><br class="auto-style5" />
                <strong><span class="auto-style5">Proof of Address (PoA):</span></strong><br class="auto-style5" />
                <span class="auto-style5">Utility Bills (Electricity, Water, Telephone) from the last three months </span>
                <br class="auto-style5" />
                <span class="auto-style5">Bank Statement or Passbook Passport (spouse&#39;s or your own) </span>
                <br class="auto-style5" />
                <span class="auto-style5">Ration Card </span>
                <br class="auto-style5" />
                <strong><span class="auto-style5">Proof of Date of Birth (PDB): </span></strong>
                <br class="auto-style5" />
                <span class="auto-style5">Birth Certificate</span><br class="auto-style5" />
                <span class="auto-style5">Passport </span>
                <br class="auto-style5" />
                <span class="auto-style5">SSLC Certificate/Book </span>
                <br class="auto-style5" />
                <span class="auto-style5">PAN Card </span>
                <br class="auto-style5" />
                <span class="auto-style5"><strong>Proof of Relationship (PoR):
                <br />
                </strong>Passport of Parents(for minors)<br />
                Ration Card</span><br />
            </td>
        </tr>
        <tr>
            <td class="auto-style28">&nbsp;</td>
            <td>
                <br />
                <asp:Button ID="Button1" runat="server" class="btn btn-outline-warning" Text="Apply for Aadhar Card" OnClick="Button1_Click" Height="35px" Width="200px" style="border-radius:15px;" />
                <br />
                <br />
            </td>
        </tr>
    </table>
</asp:Content>

