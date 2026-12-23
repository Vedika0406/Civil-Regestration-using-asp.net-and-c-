using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class Customer_Payment : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\civilregistration\App_Data\civilregistration.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(payid)from Payment";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtpaymentid.Text = n.ToString();
            cn.Close();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select max(payid)from Payment";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtpaymentid.Text = y.ToString();
            cn.Close();
        }
        txtapplicationid.Text = Session["applid"].ToString();
        txtcertificatetype.Text = Session["certificatetype"].ToString();
        txtfees.Text = Session["fees"].ToString();
    }

    protected void btnmakepayment_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "insert into Payment values(" + txtpaymentid.Text + "," + txtapplicationid.Text + ",'" + txtdate.Text + "','" + txtcertificatetype.Text + "'," + txtfees.Text + ",@p1)";
        if (rdonlinepayment.Checked == true)
            cmd.Parameters.AddWithValue("@p1", rdonlinepayment.Text);
        else
            cmd.Parameters.AddWithValue("@p1", rdup.Text);
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('Your Payment is Done!!!')</script>");
    }

    protected void rdup_CheckedChanged(object sender, EventArgs e)
    {
        if(rdup.Checked)
        {
            Image6.Visible = true;
        }
    }

    protected void rdonlinepayment_CheckedChanged(object sender, EventArgs e)
    {
        if(rdonlinepayment.Checked)
        {
            Image6.Visible = true;
        }
    }
}