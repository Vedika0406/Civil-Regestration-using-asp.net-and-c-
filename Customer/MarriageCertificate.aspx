<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="MarriageCertificate.aspx.cs" Inherits="Customer_Marriage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style2 {
            text-align: center;
        }
        .auto-style3 {
            height: 33px;
        }
        .auto-style13 {
            width: 607px;
            font-size: x-large;
        }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="7" class="auto-style1">
        <tr>
        <td colspan="6" class="" style="background-color: #00254A; color: #FFFFFF">APPLICATION FORM FOR MARRIAGE CERTIFICATE</td>
        </tr>
        <tr>
            <td>Marrriage Regid</td>
            <td>
                <asp:TextBox ID="txtmarrriageregid" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtmarrriageregid" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>&nbsp;</td>
            <td>RegDate</td>
            <td>
                <asp:TextBox ID="txtregdate" runat="server" Height="35px" Width="250px" TextMode="Date" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Place Of Marriage</td>
            <td>
                <asp:TextBox ID="txtplaceofmarriage" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>Marriage Date</td>
            <td>
                <asp:TextBox ID="txtmarriagedate" runat="server" Height="35px" Width="250px" TextMode="Date" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtmarriagedate" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td colspan="3">Husband Details</td>
            <td colspan="3">Wife Deatails</td>
        </tr>
        <tr>
            <td>&nbsp;Husband Name</td>
            <td>
                <asp:TextBox ID="txthusbandname" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txthusbandname" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style7">
                <asp:Image ID="Image2" runat="server" Height="150px" Width="150px" />
            </td>
            <td>Wife Name</td>
            <td>
                <asp:TextBox ID="txtwifename" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td class="auto-style7">
                <asp:Image ID="Image3" runat="server" Height="150px" Width="150px" />
            </td>
        </tr>
        <tr>
            <td>Husband Address</td>
            <td>
                <asp:TextBox ID="txthusbandaddress" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td class="auto-style7">
                <asp:FileUpload ID="FileUpload13" runat="server" />
            </td>
            <td>Wife Address</td>
            <td>
                <asp:TextBox ID="txtwifeaddress" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td class="auto-style7">
                <asp:FileUpload ID="FileUpload14" runat="server" />
            </td>
        </tr>
        <tr>
            <td>Husband Religion</td>
            <td>
                <asp:TextBox ID="txthusbandreligion" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td class="auto-style7">
                <asp:Button ID="btnuploadH" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload " Width="150px" OnClick="btnuploadH_Click" />
            </td>
            <td>Wife Religion</td>
            <td>
                <asp:TextBox ID="txtwifereligion" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td class="auto-style7">
                <asp:Button ID="btnuploadW" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload " Width="150px" OnClick="btnuploadW_Click" />
            </td>
        </tr>
        <tr>
            <td>Father name</td>
            <td>
                <asp:TextBox ID="txtfathernameH" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>Father Name</td>
            <td>
                <asp:TextBox ID="txtfathernameW" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Husband Age at Marriage</td>
            <td>
                <asp:TextBox ID="txthusbandageatmarriage" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                &nbsp;</td>
            <td>Wife Age at Marriage</td>
            <td>
                <asp:TextBox ID="txtwifeageatmarriage" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td>
                &nbsp;</td>
            <td>
                &nbsp;</td>
            <td>
                <asp:Image ID="Image4" runat="server" Height="150px" Width="150px" />
            </td>
            <td>
                Wife Status</td>
            <td>
                <asp:TextBox ID="txtwifestatus" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:Image ID="Image5" runat="server" Height="150px" Width="150px" />
            </td>
        </tr>
        <tr>
            <td>
                <asp:FileUpload ID="FileUpload1" runat="server" />
            </td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
            </td>
            <td>
                <asp:FileUpload ID="FileUpload11" runat="server" />
            </td>
            <td>
                <asp:FileUpload ID="FileUpload2" runat="server" />
            </td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
            </td>
            <td>
                <asp:FileUpload ID="FileUpload12" runat="server" />
            </td>
        </tr>
        <tr>
            <td class="auto-style7">
                <asp:Button ID="btnuploadaadharH" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Aadhar" Width="150px" OnClick="btnuploadaadharH_Click" />
            </td>
            <td>
                &nbsp;</td>
            <td class="auto-style7">
                <asp:Button ID="btnuploadsign3" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Sign" Width="150px" OnClick="btnuploadsign3_Click" />
            </td>
            <td class="auto-style7">
                <asp:Button ID="btnuploadaadharW" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Aadhar" Width="150px" OnClick="btnuploadaadharW_Click" />
            </td>
            <td>
                &nbsp;</td>
            <td>
                <asp:Button ID="btnuploadsign4" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Sign" Width="200px" OnClick="btnuploadsign4_Click" />
            </td>
        </tr>
        <tr>
            <td>Witness Details</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td rowspan="4">
                <asp:Image ID="Image6" runat="server" Height="150px" Width="150px" />
            </td>
            <td>Name</td>
            <td>
                <asp:TextBox ID="txtname1" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td rowspan="4">
                <asp:Image ID="Image8" runat="server" Height="150px" Width="150px" />
            </td>
            <td>Name</td>
            <td>
                <asp:TextBox ID="txtname2" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Address</td>
            <td>
                <asp:TextBox ID="txtaddress1" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Address</td>
            <td>
                <asp:TextBox ID="txtaddress2" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>Relataion</td>
            <td>
                <asp:TextBox ID="txtrelation1" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Relation</td>
            <td>
                <asp:TextBox ID="txtrelation2" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>
                <asp:Image ID="Image7" runat="server" Height="150px" Width="150px" />
            </td>
            <td>
                <asp:FileUpload ID="FileUpload9" runat="server" />
            </td>
            <td>
                <asp:Image ID="Image9" runat="server" Height="150px" Width="150px" />
            </td>
            <td>
                <asp:FileUpload ID="FileUpload10" runat="server" />
            </td>
        </tr>
        <tr>
            <td>
                <asp:FileUpload ID="FileUpload3" runat="server" />
            </td>
            <td>
                <asp:FileUpload ID="FileUpload4" runat="server" />
            </td>
            <td>
                <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:FileUpload ID="FileUpload5" runat="server" />
            </td>
            <td>
                <asp:FileUpload ID="FileUpload6" runat="server" />
            </td>
            <td>&nbsp;
                <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>
                <asp:Button ID="btnupload1" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload " Width="150px" OnClick="btnupload1_Click" />
            </td>
            <td class="auto-style7">
                <asp:Button ID="btnuploadsign1" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Sign" Width="150px" OnClick="btnuploadsign1_Click" />
            </td>
            <td class="auto-style7">
                <asp:Button ID="btnuploadaadhar1" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Aadhar" Width="150px" OnClick="btnuploadaadhar1_Click" />
            </td>
            <td class="auto-style7">
                <asp:Button ID="btnupload2" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload " Width="150px" OnClick="btnupload2_Click" />
            </td>
            <td class="auto-style7">
                <asp:Button ID="btnuploadsign2" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Sign" Width="150px" OnClick="btnuploadsign2_Click" />
            </td>
            <td>
                <asp:Button ID="btnuploadaadhar2" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Aadhar" Width="200px" OnClick="btnuploadaadhar2_Click" />
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                &nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>
                &nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:FileUpload ID="FileUpload7" runat="server" />
            </td>
            <td>
                <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox>
            </td>
            <td class="auto-style3"></td>
            <td>
                <asp:FileUpload ID="FileUpload8" runat="server" />
            </td>
            <td>
                <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
            </td>
            <td class="auto-style3"></td>
        </tr>
        <tr>
            <td>
                <asp:Button ID="btnuploadaffidabite1" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Affidabite" Width="150px" OnClick="btnuploadaffidabite1_Click"  />
            </td>
            <td class="auto-style2">
                &nbsp;</td>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="btnuploadaffidabite2" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Affidabite" Width="150px" OnClick="btnuploadaffidabite2_Click" />
            </td>
            <td class="auto-style2">
                &nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style2">
                &nbsp;</td>
            <td class="auto-style2">
                &nbsp;</td>
            <td class="auto-style2">
                &nbsp;</td>
            <td class="auto-style2">
                &nbsp;</td>
            <td class="auto-style2">
                &nbsp;</td>
            <td class="auto-style2">
                &nbsp;</td>
        </tr>
        <tr>
            <td colspan="6">
                <asp:Button ID="btnsave" runat="server" class="btn btn-outline-warning" Height="35px" Text="Save &amp; Next" Width="150px" OnClick="btnsave_Click" />
            </td>
        </tr>
    </table>
</asp:Content>

