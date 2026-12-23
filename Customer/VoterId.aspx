<%@ Page Title="" Language="C#" MasterPageFile="~/Customer/Customer.master" AutoEventWireup="true" CodeFile="VoterId.aspx.cs" Inherits="Customer_VoterId" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <style type="text/css">
        .auto-style2 {
            text-align: center;
        }
        .auto-style13 {
            color: #FFFFFF;
            font-size: x-large;
        }
        </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <table align="center" cellpadding="7" cellspacing="0" class="auto-style1">
        <tr>
        <td colspan="5" class="" style="background-color: #00254A; color: #FFFFFF">APPLICATION FORM FOR VOTERID</td>
        </tr>
        <tr>
            <td>Voter Regid</td>
            <td>
                <asp:TextBox ID="txtvoterregid" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Reg Date</td>
            <td>
                <asp:TextBox ID="txtregdate" runat="server" Height="35px" Width="250px" TextMode="Date" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td>Name of Parliment</td>
            <td>
                <asp:TextBox ID="txtnmofparliment" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Number of Parliment</td>
            <td>
                <asp:TextBox ID="txtnoofparliment" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td>Name</td>
            <td>
                <asp:TextBox ID="txtname" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Father Name</td>
            <td>
                <asp:TextBox ID="txtfname" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td class="auto-style7">
                <asp:Image ID="Image3" runat="server" Height="150px" Width="150px" />
            </td>
        </tr>
        <tr>
            <td>Mobile No</td>
            <td>
                <asp:TextBox ID="txtmobileno" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Email Id</td>
            <td>
                <asp:TextBox ID="txtemail" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td class="auto-style7">
                <asp:FileUpload ID="FileUpload3" runat="server" />
            </td>
        </tr>
        <tr>
            <td>Gender</td>
            <td>
                <asp:RadioButton ID="rdmale" runat="server" GroupName="a" Text="Male" />
&nbsp;&nbsp;
                <asp:RadioButton ID="rdfemale" runat="server" GroupName="a" Text="Female" />
&nbsp;&nbsp;
                <asp:RadioButton ID="rdother" runat="server" GroupName="a" Text="Other" />
            </td>
            <td>Aadhar No</td>
            <td>
                <asp:TextBox ID="txtaadharno" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td class="auto-style7">
                <asp:Button ID="btnuploadimage" runat="server"  Height="35px" Text="Upload Image" Width="150px" OnClick="btnuploadimage_Click" class="btn btn-outline-warning"/>
            </td>
        </tr>
        <tr>
            <td>Date of Birth</td>
            <td>
                <asp:TextBox ID="txtdateofbirth" runat="server" Height="35px" Width="250px" TextMode="Date" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Age</td>
            <td>
                <asp:TextBox ID="txtage" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Disability</td>
            <td>
                <asp:DropDownList ID="drpdisability" runat="server" Height="35px" Width="250px" AutoPostBack="True" OnSelectedIndexChanged="drpdisability_SelectedIndexChanged">
                    <asp:ListItem>Yes</asp:ListItem>
                    <asp:ListItem>No</asp:ListItem>
                </asp:DropDownList>
            </td>
            <td>Disability Typer</td>
            <td>
                <asp:TextBox ID="txtdisabilitytyper" runat="server" Height="35px" Width="250px" placeholder="Disability Typer" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Religion</td>
            <td>
                <asp:TextBox ID="txtreligion" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>Pincode</td>
            <td>
                <asp:TextBox ID="txtpincode" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:DropDownList ID="drpidprooflist" runat="server" Height="35px" Width="250px">
                    <asp:ListItem>Aadhaar Card</asp:ListItem>
                    <asp:ListItem>Driving Licence</asp:ListItem>
                    <asp:ListItem>PAN Card</asp:ListItem>
                    <asp:ListItem>Birth Certificate</asp:ListItem>
                    <asp:ListItem>Passport</asp:ListItem>
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td>State</td>
            <td>
                <asp:DropDownList ID="drpstate" runat="server" Height="35px" Width="250px" AutoPostBack="True" DataSourceID="SqlDataSource1" DataTextField="statename" DataValueField="statename">
                </asp:DropDownList>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>" SelectCommand="SELECT DISTINCT [statename] FROM [State]"></asp:SqlDataSource>
            </td>
            <td>&nbsp;</td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:FileUpload ID="FileUpload2" runat="server" />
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
            <td class="auto-style7">
                <asp:Button ID="btnidproof" runat="server"  Height="35px" Text="Upload Idproof Doc" Width="150px" OnClick="btnidproof_Click" class="btn btn-outline-warning" />
            </td>
        </tr>
        <tr>
            <td>Taluka</td>
            <td>
                <asp:TextBox ID="txttaluka" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>
                <asp:DropDownList ID="drpaddressproflist" runat="server" Height="35px" Width="250px">
                    <asp:ListItem>Aadhaar Card</asp:ListItem>
                    <asp:ListItem>Driving Licence</asp:ListItem>
                    <asp:ListItem>Electricity Bill</asp:ListItem>
                    <asp:ListItem>Water Bill</asp:ListItem>
                    <asp:ListItem>Ration Card</asp:ListItem>
                </asp:DropDownList>
            </td>
        </tr>
        <tr>
            <td>
                Village</td>
            <td>
                <asp:TextBox ID="txtvillage" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control"></asp:TextBox>
            </td>
            <td>
                <asp:FileUpload ID="FileUpload1" runat="server" />
            </td>
        </tr>
        <tr>
            <td>
                Status</td>
            <td>
                <asp:TextBox ID="txtstatus" runat="server" Height="35px" Width="250px" CssClass="form-control"></asp:TextBox>
            </td>
            <td>&nbsp;</td>
            <td>
                &nbsp;</td>
            <td class="auto-style7">
                <asp:Button ID="btnaddressproof" runat="server"  Height="35px" Text="Upload Address Proof Doc" Width="150px" OnClick="btnaddressproof_Click" class="btn btn-outline-warning"/>
            </td>
        </tr>
        <tr>
            <td colspan="5">
                <asp:Button ID="btnsave" runat="server"  Height="35px" Text="Save &amp; Next" Width="150px" OnClick="btnsave_Click"  class="btn btn-outline-warning"/>
            </td>
        </tr>
    </table>
</asp:Content>

