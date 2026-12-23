<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="DeathCertificate.aspx.cs" Inherits="Customer_DeathCertificate" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style9 {
            font-size: x-large;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="7" cellspacing="0" class="auto-style1">
        <tr>
            <td colspan="6" class="" style="background-color: #00254A; color: #FFFFFF">APPLICATION FORM FOR DEATH CERTIFICATE</td>
        </tr>
        <tr>
            <td>Death regid</td>
            <td>
                <asp:TextBox ID="txtdeathregid" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtdeathregid" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>Date of reg</td>
            <td>
                <asp:TextBox ID="txtdateofreg" runat="server" Height="35px" Width="250px" TextMode="Date" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Permanent Address</td>
            <td>
                <asp:TextBox ID="txtpermanentaddress" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Death Date</td>
            <td>
                <asp:TextBox ID="txtdeathdate" runat="server" Height="35px" Width="250px" TextMode="Date" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtdeathdate" ErrorMessage="Enter Death Date" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>Date of Birth</td>
            <td>
                <asp:TextBox ID="txtdateofbirth" runat="server" Height="35px" Width="250px" TextMode="Date" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtdateofbirth" ErrorMessage="Enter Date of Birth" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>Informer Name</td>
            <td>
                <asp:TextBox ID="txtinformername" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtinformername" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td>Name</td>
            <td>
                <asp:TextBox ID="txtname" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtname" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>Age</td>
            <td>
                <asp:TextBox ID="txtage" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Informer Address</td>
            <td>
                <asp:TextBox ID="txtinformeraddress" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Gender</td>
            <td>
                <asp:RadioButton ID="rdmale" runat="server" Text="Male" />
&nbsp;&nbsp;
                <asp:RadioButton ID="rdfemale" runat="server" GroupName="v" Text="Female" />
&nbsp;&nbsp;
                <asp:RadioButton ID="rdother" runat="server" GroupName="v" Text="Other" />
            </td>
            <td>Mother Name</td>
            <td>
                <asp:TextBox ID="txtmothername" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Place of Death</td>
            <td>
                <asp:TextBox ID="txtplaceofdeath" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Death Person occupation</td>
            <td>
                <asp:TextBox ID="txtdeathpersonoccupation" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Father/Husband Name</td>
            <td>
                <asp:TextBox ID="txtfathername" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Medical Service Taken befor&nbsp; death</td>
            <td>
                <asp:TextBox ID="txtmedicalservicetakenbefordeath" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtmedicalservicetakenbefordeath" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td>Addressprooflist</td>
            <td>
                <asp:DropDownList ID="drpaddressprooflist" runat="server" Height="35px" Width="250px">
                    <asp:ListItem>Aadhaar Card</asp:ListItem>
                    <asp:ListItem>Ration Card</asp:ListItem>
                    <asp:ListItem>Electricity Bill</asp:ListItem>
                    <asp:ListItem>Water Bill</asp:ListItem>
                    <asp:ListItem>Voter ID</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>Death Reason</td>
            <td>
                <asp:TextBox ID="txtdeathreason" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtdeathreason" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>Is the Person is Addicted<br />
                (Tobaco/Cigaretee/Alchol)</td>
            <td>
                <asp:TextBox ID="txtisthepersonisaddicted" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Addressproofdoc</td>
            <td>
                <asp:FileUpload ID="FileUpload1" runat="server" />
            </td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                &nbsp;</td>
            <td>Status</td>
            <td>
                <asp:TextBox ID="txtstatus" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="btnuploadaddress" runat="server" class="btn btn-outline-warning" Height="30px" Text="Upload Address" Width="150px" OnClick="btnuploadaddress_Click"  />
            </td>
            <td>
                &nbsp;</td>
            <td>
                &nbsp;</td>
            <td>User Name</td>
            <td>
                <asp:TextBox ID="txtusername" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>
                Doc list</td>
            <td>
                <asp:DropDownList ID="drpdoclist" runat="server" Height="35px" Width="250px">
                    <asp:ListItem>Hospital Death Report</asp:ListItem>
                    <asp:ListItem>Medical Certificate of Cause of Death</asp:ListItem>
                    <asp:ListItem>Postmortem Report</asp:ListItem>
                    <asp:ListItem>Police Inquest Report</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>
                &nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                Document</td>
            <td>
                <asp:FileUpload ID="FileUpload2" runat="server" />
            </td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                &nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="btnuploaddoc" runat="server" class="btn btn-outline-warning" Height="30px" Text="Upload Doc" Width="150px" OnClick="btnuploaddoc_Click"  />
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td colspan="6">
                <asp:Button ID="btnsavenext" runat="server" class="btn btn-outline-warning" Height="30px" OnClick="btnsavenext_Click" Text="Save &amp; Next" Width="150px"  />
            </td>
        </tr>
    </table>
</asp:Content>

