using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;


public partial class Customer_VoterId : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\civilregistration\App_Data\civilregistration.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(VoterRegid)from VoterID";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtvoterregid.Text = n.ToString();
            cn.Close();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select max(VoterRegid)from VoterID";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtvoterregid.Text = y.ToString();
            cn.Close();
        }

        txtdisabilitytyper.Visible = false;
    }

    protected void btnsave_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "insert into VoterId values("+txtvoterregid.Text+",'"+txtnmofparliment.Text+"','"+txtname.Text+"',"+txtmobileno.Text+",@p1,'"+txtdateofbirth.Text+"','"+txtdisabilitytyper.Text+"','"+txtreligion.Text+"','"+drpstate.Text+"','"+drpdistrict.Text+"','"+txttaluka.Text+"','"+txtvillage.Text+"','"+txtstatus.Text+"','"+txtregdate.Text+"',"+txtnoofparliment.Text+",'"+txtfname.Text+"','"+txtemail.Text+"',"+txtaadharno.Text+","+txtage.Text+",'"+txtdisabilitytyper.Text+"','"+txtpincode.Text+"','"+Image3.ImageUrl+"','"+drpidprooflist.Text+"','"+TextBox1.Text+"','"+drpaddressproflist.Text+"','"+TextBox2.Text+"')";
        if (rdmale.Checked == true)
            cmd.Parameters.AddWithValue("@p1", rdmale.Text);
        else if (rdfemale.Checked == true)
            cmd.Parameters.AddWithValue("@p1", rdfemale.Text);
        else
            cmd.Parameters.AddWithValue("@p1", rdother.Text);
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        //ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('You are Registered!!!')</script>");
        Session["applid"] = txtvoterregid.Text;
        Session["certificatetype"] = "Voter ID";
        Session["fees"] = "100";
        Response.Redirect("~/Customer/Payment.aspx");
    }

    protected void btnuploadimage_Click(object sender, EventArgs e)
    {
        if (FileUpload3.HasFile)
        {
            FileUpload3.SaveAs(Server.MapPath("~//Image//" + FileUpload3.FileName));
            Image3.ImageUrl = "~//Image//" + FileUpload3.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnidproof_Click(object sender, EventArgs e)
    {
        if (FileUpload2.HasFile)
        {
            FileUpload2.SaveAs(Server.MapPath("~//Image//" + FileUpload2.FileName));
            TextBox1.Text = "~//Image//" + FileUpload2.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnaddressproof_Click(object sender, EventArgs e)
    {
        if (FileUpload1.HasFile)
        {
            FileUpload1.SaveAs(Server.MapPath("~//Image//" + FileUpload1.FileName));
            TextBox2.Text = "~//Image//" + FileUpload1.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void drpdisability_SelectedIndexChanged(object sender, EventArgs e)
    {
        if(drpdisability.Text == "Yes")
        {
            txtdisabilitytyper.Visible = true;
        }
    }
}