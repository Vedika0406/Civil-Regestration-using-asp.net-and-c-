<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="Pancard.aspx.cs" Inherits="Customer_Pancard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style10 {
            height: 174px;
        }
        .auto-style11 {
            width: 607px;
            font-size: medium;
        }
        .auto-style13 {
            width: 607px;
            font-size: x-large;
            color: #FFFFFF;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="7" cellspacing="0" class="auto-style1">
        <tr>
        <td colspan="6" class="" style="background-color: #00254A; color: #FFFFFF">APPLICATION FORM FOR PAN CARD</td>
        </tr>
        <tr>
            <td>Pan Regid</td>
            <td>
                <asp:TextBox ID="txtpanregid" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtpanregid" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td class="auto-style10">Reg Date</td>
            <td>
                <asp:TextBox ID="txtregdate" runat="server" Height="35px" Width="250px" TextMode="Date" CssClass="form-control"></asp:TextBox>
            </td>
            <td class="auto-style10"></td>
            <td class="auto-style10">
                <asp:Image ID="Image2" runat="server" Height="150px" Width="150px" />
            </td>
        </tr>
        <tr>
            <td>Name</td>
            <td>
                <asp:TextBox ID="txtname" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtname" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>Mobile Number</td>
            <td>
                <asp:TextBox ID="txtmobileno" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtmobileno" ErrorMessage="Invalid mobile number" ForeColor="Red" ValidationExpression="[0-9]{10}"></asp:RegularExpressionValidator>
            </td>
            <td>&nbsp;</td>
            <td>
                <asp:FileUpload ID="FileUpload3" runat="server" />
            </td>
        </tr>
        <tr>
            <td>Date of Birth</td>
            <td>
                <asp:TextBox ID="txtdateofbirth" runat="server" Height="35px" Width="250px" TextMode="Date" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtdateofbirth" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>Age</td>
            <td>
                <asp:TextBox ID="txtage" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td class="auto-style7">
                <asp:Button ID="btnimage" runat="server" Text="Upload Image" class="btn btn-outline-warning" Height="35px" Width="150px" OnClick="btnimage_Click" />
            </td>
        </tr>
        <tr>
            <td>Gender</td>
            <td>
                <asp:RadioButton ID="rdmale" runat="server" Text="Male" />
&nbsp;&nbsp;
                <asp:RadioButton ID="rdfemale" runat="server" Text="Female" />
&nbsp;&nbsp;<asp:RadioButton ID="rdother" runat="server" Text="Other" />
            </td>
            <td>Email Id</td>
            <td>
                <asp:TextBox ID="txtemail" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtemail" ErrorMessage="Enter Valid Email" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
            </td>
            <td>&nbsp;</td>
            <td>
                <asp:Image ID="Image3" runat="server" Height="150px" Width="150px" />
            </td>
        </tr>
        <tr>
            <td>Place</td>
            <td>
                <asp:TextBox ID="txtplace" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Father Name</td>
            <td>
                <asp:TextBox ID="txtfname" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtfname" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>&nbsp;</td>
            <td>
                <asp:FileUpload ID="FileUpload2" runat="server" />
            </td>
        </tr>
        <tr>
            <td>State</td>
            <td>
                <asp:DropDownList ID="drpstate" runat="server" Height="35px" Width="250px" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="statename" DataValueField="statename">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT [statename] FROM [State]"></asp:SqlDataSource>
            </td>
            <td>Pincode</td>
            <td>
                <asp:TextBox ID="txtpincode" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="btnsign" runat="server" Text="Upload Sign" class="btn btn-outline-warning" Height="35px" Width="150px" OnClick="btnsign_Click" />
            </td>
        </tr>
        <tr>
            <td>District</td>
            <td>
                <asp:DropDownList ID="drpdistrict" runat="server" Height="35px" Width="250px" AutoPostBack="True" DataSourceID="SqlDataSource2" DataTextField="districtname" DataValueField="districtname">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT [districtname] FROM [District] WHERE ([state] = @state)">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="drpstate" Name="state" PropertyName="SelectedValue" Type="String" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
            <td>&nbsp;</td>
            <td>
                &nbsp;</td>
            <td>
                <asp:DropDownList ID="drpidprooflist" runat="server" Height="35px" Width="250px">
                    <asp:ListItem>Aadhaar Card</asp:ListItem>
                    <asp:ListItem>Driving Licence</asp:ListItem>
                    <asp:ListItem>Voter Id</asp:ListItem>
                    <asp:ListItem>Ration Card</asp:ListItem>
                    <asp:ListItem>Passport</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Taluka</td>
            <td>
                <asp:TextBox ID="txttaluka" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:FileUpload ID="FileUpload4" runat="server" />
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Village</td>
            <td>
                <asp:TextBox ID="txtvillage" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>
                &nbsp;</td>
            <td class="auto-style7">
                <asp:Button ID="btnidproof" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Idproof Doc" Width="200px" OnClick="btnidproof_Click" />
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Status</td>
            <td>
                <asp:TextBox ID="txtstatus" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>
                <asp:DropDownList ID="drpaddressproflist" runat="server" Height="35px" Width="250px">
                    <asp:ListItem>Aadhaar Card</asp:ListItem>
                    <asp:ListItem>Driving Licence</asp:ListItem>
                    <asp:ListItem>Electricity Bill</asp:ListItem>
                    <asp:ListItem>Water Bill</asp:ListItem>
                    <asp:ListItem>Voter Id</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>
                &nbsp;</td>
            <td>
                <asp:Button ID="btnsave" runat="server" Text="Save &amp; Next" class="btn btn-outline-warning" Height="35px" Width="150px" OnClick="btnsave_Click" />
            </td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:FileUpload ID="FileUpload5" runat="server" />
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="btnaddressproof" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload AddressProof Doc" Width="200px" OnClick="btnaddressproof_Click" />
            </td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>

