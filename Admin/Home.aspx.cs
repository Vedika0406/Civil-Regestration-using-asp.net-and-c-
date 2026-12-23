using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

public partial class Admin_Home : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\civilregistration\App_Data\civilregistration.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(*) from Registration";
        cmd.Connection = cn;
        lblregistration.Text = cmd.ExecuteScalar().ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select count(*) from Enquiry";
        cmd.Connection = cn;
        lblenquiry.Text = cmd.ExecuteScalar().ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select count(*) from Feedback";
        cmd.Connection = cn;
        lblfeedback.Text = cmd.ExecuteScalar().ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select count(*) from AadharCard";
        cmd.Connection = cn;
        lblAadhar.Text = cmd.ExecuteScalar().ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select count(*) from PanCard";
        cmd.Connection = cn;
        lblpan.Text = cmd.ExecuteScalar().ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select count(*) from VoterID";
        cmd.Connection = cn;
        lblvoter.Text = cmd.ExecuteScalar().ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select count(*) from BirthCertificate";
        cmd.Connection = cn;
        lblbirth.Text = cmd.ExecuteScalar().ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select count(*) from DeathCertificate";
        cmd.Connection = cn;
        lbldeath.Text = cmd.ExecuteScalar().ToString();
        cn.Close();

        cn.Open();
        cmd.CommandText = "select count(*) from MarriageCertificate";
        cmd.Connection = cn;
        lblmarriage.Text = cmd.ExecuteScalar().ToString();
        cn.Close();
    }
}