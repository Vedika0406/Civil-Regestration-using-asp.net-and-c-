<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.master" AutoEventWireup="true" CodeFile="Voter.aspx.cs" Inherits="User_Voter" %>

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
            <td class="auto-style28" rowspan="2" style="vertical-align:top;">
                <asp:Image ID="Image1" runat="server" Height="400px" ImageUrl="~/Image/Voter.jpeg" Width="400px" />
            </td>
            <td><strong><span class="auto-style6"><span class="auto-style42">Criteria for voter registration</span> </span>
                <br class="auto-style6" />
                <hr />
                </strong>
                <br />
                <span class="auto-style2">Citizenship: Be an Indian citizen. </span>
                <br class="auto-style2" />
                <span class="auto-style2">Age: Be at least 18 years old.</span><br class="auto-style2" />
                <span class="auto-style2">Residence: Be an ordinary resident of the constituency where you wish to be enrolled.</span><br class="auto-style2" />
                <span class="auto-style2">Disqualification: Not be disqualified from being enrolled as an elector.</span></td>
        </tr>
        <tr>
            <td><strong>
                <hr />
                <span class="auto-style42">Documents Required</span><hr />
                <span class="auto-style2">
                <br />
                Proof of Identity </span>
                </strong>
                <br class="auto-style2" />
                <span class="auto-style2">Aadhaar Card </span>
                <br class="auto-style2" />
                <span class="auto-style2">PAN Card </span>
                <br class="auto-style2" />
                <span class="auto-style2">Passport </span>
                <br class="auto-style2" />
                <span class="auto-style2">Driving License </span>
                <br class="auto-style2" />
                <strong><span class="auto-style2">Proof of Address </span></strong>
                <br class="auto-style2" />
                <span class="auto-style2">Current Bank/Kisan/Post Office passbook</span><br class="auto-style2" />
                <span class="auto-style2">Ration Card </span>
                <br class="auto-style2" />
                <span class="auto-style2">Driving License </span>
                <br class="auto-style2" />
                <span class="auto-style2">Indian Passport</span><br class="auto-style2" />
                <span class="auto-style2">Latest Rental Agreement </span>
                <br class="auto-style2" />
                <span class="auto-style2">Latest Utility Bill (Water/Telephone/Electricity/Gas connection) </span>
                <br class="auto-style2" />
                <strong><span class="auto-style2">Proof of Age </span></strong>
                <br class="auto-style2" />
                <span class="auto-style2">Aadhaar Card </span>
                <br class="auto-style2" />
                <span class="auto-style2">PAN Card </span>
                <br class="auto-style2" />
                <span class="auto-style2">Driving License </span>
                <br class="auto-style2" />
                <span class="auto-style2">Indian Passport </span>
                <br class="auto-style2" />
                <span class="auto-style2">Birth Certificate </span>
                <br class="auto-style2" />
                <span class="auto-style2">School leaving certificate</span></td>
        </tr>
        <tr>
            <td class="auto-style28">&nbsp;</td>
            <td>
                <br />
                <asp:Button ID="Button1" runat="server" Text="Apply for Voter Card" class="btn btn-outline-warning" OnClick="Button1_Click" style="border-radius:15px;" Height="35px" Width="200px" />
                <br />
                <br />
            </td>
        </tr>
    </table>
</asp:Content>

