<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="BirthCertificate.aspx.cs" Inherits="Customer_BirthCertificate" %>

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
        <td colspan="6" class="" style="background-color: #00254A; color: #FFFFFF">APPLICATION FORM FOR BIRTH CERTIFICATE</td>
    </tr>
    <tr>
        <td>Birthregid</td>
        <td>
            <asp:TextBox ID="txtbirthregid" runat="server" Height="35px" Width="250px" Enabled="False" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtbirthregid" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>Date of Registration</td>
        <td>
            <asp:TextBox ID="txtdateofreg" runat="server" Height="35px" Width="250px" TextMode="Date" CssClass="form-control"></asp:TextBox>
        </td>
        <td>Informer Name</td>
        <td>
            <asp:TextBox ID="txtinformername" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td>Name</td>
        <td>
            <asp:TextBox ID="txtname" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtname" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>Place of Birth</td>
        <td>
            <asp:TextBox ID="txtplaceofbirth" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtplaceofbirth" ErrorMessage="Enter Place of Birth" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>Informer Address</td>
        <td>
            <asp:TextBox ID="txtinformeraddress" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td>Birth Date</td>
        <td>
            <asp:TextBox ID="txtbirthdate" runat="server" Height="35px" Width="250px" TextMode="Date" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtbirthdate" ErrorMessage="Enter Birth Date" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>Father Name</td>
        <td>
            <asp:TextBox ID="txtfname" runat="server" Height="35px" Width="250px" CssClass="form-control" Enabled="False"></asp:TextBox>
            <br />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtfname" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>Delivery Type</td>
        <td>
            <asp:TextBox ID="txtdeliverytype" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td>Gender</td>
        <td>
            <asp:RadioButton ID="rdmale" runat="server" Height="30px" Text="Male" Width="80px" GroupName="a" />
&nbsp;&nbsp;&nbsp;&nbsp;
            <asp:RadioButton ID="rdfemale" runat="server" Height="30px" Text="Female" Width="80px" GroupName="a" />
        </td>
        <td>Father Qualification</td>
        <td>
            <asp:TextBox ID="txtfqualification" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
        <td>Age of mother when baby born </td>
        <td>
            <asp:TextBox ID="txtageofmotherbabyborn" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="txtageofmotherbabyborn" ErrorMessage="invalid age" ForeColor="Red" MaximumValue="40" MinimumValue="18" CssClass="form-control"></asp:RangeValidator>
        </td>
    </tr>
    <tr>
        <td>Permanent Address</td>
        <td>
            <asp:TextBox ID="txtpermannentaddress" runat="server" Height="35px" TextMode="MultiLine" Width="250px"></asp:TextBox>
        </td>
        <td>Father Occupation</td>
        <td>
            <asp:TextBox ID="txtfoccupation" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
        <td>Pregnancy Period in Weeks</td>
        <td>
            <asp:TextBox ID="txtpregnancyperiodweeks" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td>State</td>
        <td>
            <asp:DropDownList ID="drpstate" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="statename" DataValueField="statename" Height="35px" Width="250px">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT [statename] FROM [State]"></asp:SqlDataSource>
        </td>
        <td>Mother Name</td>
        <td>
            <asp:TextBox ID="txtmname" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            <br />
                <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtmname" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
        </td>
        <td>No of Child born in Mother Womb</td>
        <td>
            <asp:TextBox ID="txtnoofchildrensborninthemotherwomb" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td>District</td>
        <td>
            <asp:DropDownList ID="drpdistrict" runat="server" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="districtname" DataValueField="districtname" Height="35px" Width="250px">
            </asp:DropDownList>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT [districtname] FROM [District] WHERE ([state] = @state)">
                <SelectParameters>
                    <asp:ControlParameter ControlID="drpstate" Name="state" PropertyName="SelectedValue" Type="String" />
                </SelectParameters>
            </asp:SqlDataSource>
        </td>
        <td>Mother Qualification</td>
        <td>
            <asp:TextBox ID="txtmqualification" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
        <td>Baby weight at birth</td>
        <td>
            <asp:TextBox ID="txtbabyweightatbirth" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td>Taluka</td>
        <td>
            <asp:TextBox ID="txttaluka" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
        <td>Religion</td>
        <td>
            <asp:TextBox ID="txtreligion" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
        <td>Status</td>
        <td>
            <asp:TextBox ID="txtstatus" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
    </tr>
    <tr>
        <td>Village</td>
        <td>
            <asp:TextBox ID="txtvillage" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
        </td>
        <td><strong>Documents:</strong></td>
        <td>
            &nbsp;</td>
        <td>&nbsp;</td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>
            &nbsp;</td>
        <td>
            <asp:FileUpload ID="FileUpload1" runat="server" />
        </td>
        <td>
            <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
        </td>
        <td>
            &nbsp;</td>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td class="auto-style7">
            <asp:Button ID="btnubirth" runat="server" Height="30px" Text="Upload Birth" Width="150px" OnClick="btnubirth_Click" CssClass="btn btn-outline-warning" />
        </td>
        <td>&nbsp;</td>
        <td class="auto-style7">
            &nbsp;</td>
    </tr>
    <tr>
        <td colspan="6">
            <asp:Button ID="btnsave" runat="server" Height="35px" OnClick="btnsave_Click" Text="Save &amp; Next" Width="150px" CssClass="btn btn-outline-warning" />
        </td>
    </tr>
    <tr>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
        <td>&nbsp;</td>
    </tr>
</table>
</asp:Content>

