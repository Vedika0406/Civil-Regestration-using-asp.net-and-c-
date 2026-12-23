using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class Customer_DeathCertificate : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\civilregistration\App_Data\civilregistration.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(deathregid)from DeathCertificate";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtdeathregid.Text = n.ToString();
            cn.Close();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select max(deathregid)from DeathCertificate";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtdeathregid.Text = y.ToString();
            cn.Close();
        }
    }

    protected void btnsavenext_Click(object sender, EventArgs e)
    {
        string username = Session["user"].ToString();
        string status = "Pending";
        cn.Open();
        cmd.CommandText = "insert into DeathCertificate values("+txtdeathregid.Text+",'"+txtdeathdate.Text+"','"+txtname.Text+"',@p1,'"+txtdeathpersonoccupation.Text+"','"+drpaddressprooflist.Text+"','"+TextBox1.Text+"','"+drpdoclist.Text+"','"+TextBox2.Text+"','"+txtdateofreg.Text+"','"+txtdateofbirth.Text+"',"+txtage.Text+",'"+txtmothername.Text+"','"+txtfathername.Text+"','"+txtdeathreason.Text+"','"+status+"','"+txtpermanentaddress.Text+"','"+txtinformername.Text+"','"+txtinformeraddress.Text+"','"+txtplaceofdeath.Text+"','"+txtdeathpersonoccupation.Text+"','"+txtisthepersonisaddicted.Text+"','"+username+"')";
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
        Session["applid"] = txtdeathregid.Text;
        Session["certificatetype"] = "Death Certificate";
        Session["fees"]= "100";
        Response.Redirect("~/Customer/Payment.aspx");
    }

    protected void btnuploadaddress_Click(object sender, EventArgs e)
    {
        {
            if (FileUpload1.HasFile)
            {
                FileUpload1.SaveAs(Server.MapPath("~//Image//" + FileUpload1.FileName));
                TextBox1.Text = "~//Image//" + FileUpload1.FileName;
            }
            else
            {
                ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
            }
        }
    }

    protected void btnuploaddoc_Click(object sender, EventArgs e)
    {
        {
            if (FileUpload2.HasFile)
            {
                FileUpload2.SaveAs(Server.MapPath("~//Image//" + FileUpload2.FileName));
                TextBox2.Text = "~//Image//" + FileUpload2.FileName;
            }
            else
            {
                ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
            }
        }
    }
}