using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class User_Registration : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\civilregistration\App_Data\civilregistration.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "insert into Registration values(" + txtid.Text+ ",'" + txtname.Text + "','"+txtemail.Text+"','" + txtaddress.Text + "',"+txtcontactno.Text+",@p1,"+txtage.Text+",'"+txtusername.Text+"','"+txtpassword.Text+"')";
        if (rdmale.Checked == true)
            cmd.Parameters.AddWithValue("@p1", rdmale.Text);
        else
            cmd.Parameters.AddWithValue("@p1", rdfemale.Text);
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        ClientScript.RegisterStartupScript(Page.GetType(), "submit", "<script language='javascript'>alert('You are Registered!!!')</script>");
    }

    protected void btnreset_Click(object sender, EventArgs e)
    {
        txtid.Text = "";
        txtname.Text = "";
        txtemail.Text = "";
        txtaddress.Text = "";
        txtcontactno.Text = "";
        rdmale.Checked = false;
        rdfemale.Checked = false;
        txtage.Text = "";
        txtusername.Text = "";
        txtpassword.Text = "";

    }


}