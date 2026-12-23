<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="Aadhar.aspx.cs" Inherits="Customer_Aadhar" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style9 {
            font-size: x-large;
        }
        .auto-style23 {
            font-size: x-large;
            width: 4px;
            height: 41px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="5" cellspacing="5" class="auto-style1">
        <tr>
            <td colspan="5" style="background-color: #00254A; color: #FFFFFF;" class="">Application Form For Aadhar Card</td>
        </tr>
        <tr>
            <td>Aadhar Regid</td>
            <td>
                <asp:TextBox ID="txtadharregid" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtadharregid" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>State</td>
            <td>
                <asp:DropDownList ID="drpstate" runat="server" Height="35px" Width="250px" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="statename" DataValueField="statename">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT [statename] FROM [State]"></asp:SqlDataSource>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Name</td>
            <td>
                <asp:TextBox ID="txtname" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtname" ErrorMessage="*" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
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
            <td>
                <asp:Image ID="Image2" runat="server" Height="150px" Width="150px" />
            </td>
        </tr>
        <tr>
            <td>Age</td>
            <td>
                <asp:TextBox ID="txtage" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="txtage" ErrorMessage="invalid age" ForeColor="Red" MaximumValue="55" MinimumValue="1"></asp:RangeValidator>
            </td>
            <td>Village/City</td>
            <td>
                <asp:TextBox ID="txtvillagecity" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:FileUpload ID="FileUpload2" runat="server" />
            </td>
        </tr>
        <tr>
            <td>Gender</td>
            <td>
                <asp:RadioButton ID="rdmale" runat="server" GroupName="a" Text="Male" OnCheckedChanged="rdmale_CheckedChanged" />
&nbsp;&nbsp;
                <asp:RadioButton ID="rdfemale" runat="server" GroupName="a" Text="Female" />
&nbsp;&nbsp;
                <asp:RadioButton ID="rdother" runat="server" GroupName="a" Text="Other" />
            </td>
            <td>Area/Locality</td>
            <td>
                <asp:TextBox ID="txtarealocality" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:Button ID="btnimage" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Image" Width="150px" OnClick="btnimage_Click" BorderStyle="Notset" />
            </td>
        </tr>
        <tr>
            <td>Date of Birth </td>
            <td>
                <asp:TextBox ID="txtdateofbirth" runat="server" Height="35px" Width="250px" TextMode="Date" CssClass="form-control"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtdateofbirth" ErrorMessage="Enter Birth Date" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
            <td>Street/lane</td>
            <td>
                <asp:TextBox ID="txtstreetlane" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Mobile Number</td>
            <td>
                <asp:TextBox ID="txtmobilenumber" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Land Mark</td>
            <td>
                <asp:TextBox ID="txtlandmark" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:Image ID="Image3" runat="server" Height="150px" Width="150px" />
            </td>
        </tr>
        <tr>
            <td>Email Id </td>
            <td>
                <asp:TextBox ID="txtemail" runat="server" Height="35px" Width="250px" TextMode="Email" CssClass="form-control"></asp:TextBox>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="txtemail" ErrorMessage="Enter Valid Email" ForeColor="Red" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"></asp:RegularExpressionValidator>
            </td>
            <td>House No/Building</td>
            <td>
                <asp:TextBox ID="txthousebuildingno" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:FileUpload ID="FileUpload3" runat="server" />
            </td>
        </tr>
        <tr>
            <td>Guardian Name</td>
            <td>
                <asp:TextBox ID="txtguardianname" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Post Office</td>
            <td>
                <asp:TextBox ID="txtpostoffice" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:Button ID="btnsign" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Sign" Width="150px" OnClick="btnsign_Click" />
            </td>
        </tr>
        <tr>
            <td>Guardian aadhar</td>
            <td>
                <asp:TextBox ID="txtguardianaadhar" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="txtguardianaadhar" ErrorMessage="Invalid mobile number" ForeColor="Red" ValidationExpression="[0-9]{12}"></asp:RegularExpressionValidator>
            </td>
            <td>Doc list</td>
            <td>
                <asp:DropDownList ID="drpdoclist" runat="server" Height="35px" Width="250px">
                    <asp:ListItem>PAN Card</asp:ListItem>
                    <asp:ListItem>Driving Licence</asp:ListItem>
                    <asp:ListItem>Voter ID</asp:ListItem>
                    <asp:ListItem>Ration Card with photo</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Status</td>
            <td>
                <asp:TextBox ID="txtstatus" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Upload Document </td>
            <td>
                <asp:FileUpload ID="FileUpload4" runat="server" />
            </td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
            </td>
        </tr>
        <tr>
            <td>
                &nbsp;</td>
            <td>
                &nbsp;</td>
            <td>
                &nbsp;</td>
            <td>
                <asp:Button ID="btndocument" runat="server" class="btn btn-outline-warning" Height="35px" Text="Upload Document" Width="150px" OnClick="btndocument_Click" />
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>
                <asp:Button ID="btnsave" runat="server" class="btn btn-outline-warning" Height="35px" Text="Save &amp; Next" Width="150px" OnClick="btnsave_Click" />
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
</asp:Content>

