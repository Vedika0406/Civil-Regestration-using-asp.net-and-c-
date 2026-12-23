<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Death.aspx.cs" Inherits="User_Death" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        
    .auto-style42 {
        font-size: x-large;
    }
    .auto-style43 {
        font-size: large;
    }
        
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="0" cellspacing="0" class="auto-style1">
        <tr>
            <td rowspan="2" class="auto-style7" >
                <asp:Image ID="Image1" runat="server" Height="400px" ImageUrl="~/Image/Death.jpeg" Width="300px" CssClass="auto-style41" />
            </td>
            <td class="" style="font-family: 'Microsoft YaHei UI'"><strong><span class="auto-style42">Registering a Death</span><br />
                <hr />
                </strong><span style="font-family: 'Microsoft YaHei UI'">This is the standard process for registering a death that occurred within 21 days.
                <br />
                The death is registered by the concerned authority in the prescribed form.
                <br />
                The certificate is issued after proper verification.</span></td>
        </tr>
        <tr>
            <td class="" style="font-family: 'Microsoft YaHei UI'"><strong>
                <hr />
                <span class="auto-style42">Documents Required</span><br />
                <hr />
                <br />
                </strong><span class="auto-style3">Aadhaar card&nbsp; of the deceased person<br />
                Aadhaar card of the applicant<br />
                The application should be filled in both English and Marathi<br />
                <span class="auto-style6">
                <strong>
                <br />
                <span class="auto-style43">If the Death occurred at home:</span><br class="auto-style43" />
                <br />
                </strong>Death Report - Form No.2<br />
                Non-Hospital Report -Form No.4 A<br />
                Photocopy of Death Intimation/Notice<br />
                Aadhar Card of the deceased person<br />
                Photocopy of Aadhar Card of the infomant (the person providing information for registration)<br />
                Self-declaration affidavit showing relation with the deceased person</span></span></td>
        </tr>
        <tr>
            <td class="auto-style7">&nbsp;</td>
            <td>
                <br />
                <asp:Button ID="Button1" runat="server" class="btn btn-outline-warning" Height="35px" Text="Apply for Death Certificate" OnClick="Button1_Click" style="border-radius:15px;" Width="250px" />
                <br />
                <br />
            </td>
        </tr>
    </table>
</asp:Content>

