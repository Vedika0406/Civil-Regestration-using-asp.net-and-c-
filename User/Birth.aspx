<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Birth.aspx.cs" Inherits="User_Birth" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        
        .auto-style42 {
            font-size: x-large;
        }
        
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="7" cellspacing="0" class="auto-style1" style="font-family: 'Microsoft YaHei UI'">
        <tr>
            <td class="auto-style5" rowspan="2" style="vertical-align:top;">
                <asp:Image ID="Image1" runat="server" Height="418px" ImageUrl="~/Image/WhatsApp Image 2025-09-02 at 9.40.48 AM.jpeg" CssClass="auto-style7" Width="248px" />
            </td>
            <td class=""><strong><span class="newStyle4"><span class="auto-style42">Re</span></span><span class="newStyle5"><span class="auto-style42">gistering a Birth</span><br />
                <hr />
                <br />
                </span>
                </strong><span class="newStyle5">Register a birth within 21 days under the Registration of Births.<br />
                Registering after this period payment of a late fee,with different fees and authorization levels depending on how late the registration is.<br />
                </span><span class="newStyle4">
                <br />
                <strong>If the baby was born at home:-</strong><br />
                A family member must report the birth to the concerned Registrar in whose jurisdiction the birth occurred.</span></td>
        </tr>
        <tr>
            <td class="" style="font-family: 'Microsoft YaHei UI'">
                <hr />
                <strong><span class="newStyle6"><span class="newStyle8"><span class="auto-style42">Documents Required</span></span></span></strong><span class="newStyle6"><span class="newStyle8"><hr />
                </span></span><span class="newStyle8">
                <br />
                </span><span class="newStyle6"><span class="newStyle8">Mother&#39;s Aadhaar Card<br />
                Father&#39;s Aadhaar Card<br />
                Applicant&#39;s Aadhaar Card<br />
                Discharge Card<br />
                <br />
                <strong>If the Birth occurred at home:</strong><br />
                Mother&#39;s Aadhaar Card<br />
                Father&#39;s Aadhaar Card<br />
                Ration Card<br />
                Affidavit of the person who delivered the baby at home<br />
                Photocopy of the immunization card signed by the Medical Officer of the nearest Primary Health Center,along with the signature of the ASHA worker or Anganwadi Swvika</span></span></td>
        </tr>
        <tr>
            <td class="auto-style5">&nbsp;</td>
            <td class="auto-style41">
                <asp:Button ID="Button1" runat="server" class="btn btn-outline-warning" Height="35px" Text="Apply for Birth Certificate" OnClick="Button1_Click" style="border-radius:15px;" Width="250px" />
                <br />
                <br />
            </td>
        </tr>
    </table>
</asp:Content>

