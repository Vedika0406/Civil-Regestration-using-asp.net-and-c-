<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Marriage.aspx.cs" Inherits="User_Marriage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        
        .auto-style42 {
            font-size: x-large;
        }
        
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="0" cellspacing="0" class="auto-style1">
        <tr>
            <td rowspan="2" class="auto-style28">
                <asp:Image ID="Image1" runat="server" Height="400px" ImageUrl="~/Image/Marriage.jpeg" Width="400px" />
            </td>
            <td style="font-family: 'Microsoft YaHei UI'"><strong><span class="newStyle7"><span class="auto-style42" style="font-family: 'Microsoft YaHei UI'">Marriage Registration</span></span></strong><hr />
                <span class="newStyle5">
                <br />
                </span><span class="newStyle8" style="font-family: 'Microsoft YaHei UI'">Age: The groom must be at least 21 years old, and the bride must be at least 18 years old. 
                <br class="auto-style3" />
                Mental Soundness: Both individuals must be of sound mind and capable of providing valid consent. 
                <br class="auto-style3" />
                Marital Status: Neither party should have a living spouse at the time of marriage.<br class="auto-style3" />
                Prohibited Relationship: The couple must not fall within the &quot;degrees of prohibited relationship&quot; as defined by law.<br class="auto-style3" />
                Residency: At least one party should have resided in the district of registration for a minimum of 30 days.</span></td>
        </tr>
        <tr>
            <td class="" style="font-family: 'Microsoft YaHei UI'"><strong>
                <hr />
                </strong><span class="" style="font-family: 'Microsoft YaHei UI'"><span class="auto-style42"><strong>Documents Required</strong></span></span><span><strong><br class="auto-style31" />
                <hr />
                </strong>
                <br />
                Application Form: A form signed by both the bride and the groom. 
                <br class="auto-style3" />
                Proof of Age: Birth certificate, matriculation certificate, or passport. 
                <br class="auto-style3" />
                Proof of Residence: A ration card, electricity bill, or passport. 
                <br class="auto-style3" />
                Photographs: Passport-sized photos of both the bride and groom. 
                <br class="auto-style3" />
                Affidavit: A self-attested affidavit from both parties confirming their date of birth, marital status, and that they are not in a prohibited relationship.</span></td>
        </tr>
        <tr>
            <td class="auto-style28">&nbsp;</td>
            <td>
                <br />
                <asp:Button ID="Button1" runat="server" class="btn btn-outline-warning" Height="35px" Text="Apply for Marriage Certificate" OnClick="Button1_Click" style="border-radius:15px;" Width="250px" />
                <br />
                <br />
            </td>
        </tr>
    </table>
</asp:Content>

