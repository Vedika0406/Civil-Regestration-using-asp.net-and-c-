using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Configuration;


public partial class Admin_VoterID : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\civilregistration\App_Data\civilregistration.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    private int generatedid;
    string email;
    protected void Page_Load(object sender, EventArgs e)
    {
        Panel1.Visible = false;
    }

    protected void rdapprove_CheckedChanged(object sender, EventArgs e)
    {
        if(rdapprove.Checked==true)
        { 
        Panel1.Enabled = false;
        Random rand = new Random();
        string voterNo = "";
        int randValue;
        string str = "";
        char letter;
        for (int i = 0; i < 3; i++)
        {
            randValue = rand.Next(0, 26);
            letter = Convert.ToChar(randValue + 65);
            str = str + letter;
        }
        
        int _min = 1111111;
        int _max = 9999999;
        Random _ran = new Random();
        int id = _ran.Next(_min, _max);
        voterNo = str + id;
        lblvoterno.Text = voterNo;
        Panel1.Visible = false;
    }
        else
        {
            lblvoterno.Text = "0";
        }
    }


    protected void btnupload_Click(object sender, EventArgs e)
    {
        string type = "VoterID Card";
        cn.Open();
        cmd.CommandText = "insert into ApproveCertificate values(" + txtapplicantid.Text + ",'" + txtapplicantname.Text + "',@p1,'" + txtreasonofdecline.Text + "','" + type + "','" + lblvoterno.Text + "')";
        if (rdapprove.Checked == true)
            cmd.Parameters.AddWithValue("@p1", rdapprove.Text);
        else
            cmd.Parameters.AddWithValue("@p1", rddecline.Text);
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();

        cn.Open();
        cmd.CommandText = "update VoterID set status=@p2 where VoterRegid=" + txtapplicantid.Text + "";
        if (rdapprove.Checked == true)
        {
            cmd.Parameters.Add("@p2", rdapprove.Text);
        }
        else
            cmd.Parameters.AddWithValue("@p2", rddecline.Text);
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        GridView1.DataBind();
        

        cn.Open();
        cmd.CommandText = "select email from Registration where name='" + txtapplicantname.Text + "'";
        cmd.Connection = cn;
        email = cmd.ExecuteScalar().ToString();
        cn.Close();
       

        MailMessage mail = new MailMessage();
        SmtpClient smtp_client = new SmtpClient(ConfigurationManager.AppSettings["smtpClient"]);

        string username = ConfigurationManager.AppSettings["smtpUsername"];
        string password = ConfigurationManager.AppSettings["smtpPassword"];

        mail.From = new MailAddress(username);
        mail.To.Add(email);
        mail.Subject = "Regarding Your Voter Application";
        mail.Body = "Hiii " + txtapplicantname.Text + "\n \n Your Voter application is Approved......  \n\n Thank You for using our site";

        smtp_client.Port = 587;
        smtp_client.Credentials = new System.Net.NetworkCredential(username, password);
        smtp_client.EnableSsl = true;
        smtp_client.Send(mail);

        Clear();

        ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('Certificate Approved!!!')</script>");
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtapplicantid.Text = GridView1.SelectedRow.Cells[6].Text;
        txtapplicantname.Text = GridView1.SelectedRow.Cells[2].Text;
    }
    protected void Clear()
    {
        txtapplicantid.Text = "";
        txtapplicantname.Text = "";
        txtreasonofdecline.Text = "";
    }

    protected void rddecline_CheckedChanged(object sender, EventArgs e)
    {
        if(rddecline.Checked)
        {
            Panel1.Visible = true;
        }
    }
}
