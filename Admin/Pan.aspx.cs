using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Configuration;

public partial class Admin_Pan : System.Web.UI.Page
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
        if (rdapprove.Checked==true)
        {
            Panel1.Enabled = false;
            Random rand = new Random();
            string panNo = "";
            int randValue;
            string str = "";
            char letter;
            for (int i=0;i<4;i++)
            {
                randValue = rand.Next(0, 26);
                letter = Convert.ToChar(randValue + 65);
                str = str + letter;
            }
            string name = txtapplicantname.Text;
            char a = char.ToUpper(name[4]);
            int _min = 1000;
            int _max = 9999;
            Random _ran = new Random();
            int id = _ran.Next(_min, _max);
            char ch = (char)rand.Next('A', 'Z' + 1);
            panNo = str + a + id + ch;
            lblpanno.Text = panNo;
            Panel1.Visible = false;
        }
        else
        {
            lblpanno.Text = "0";
            Panel1.Visible = false;
        }
    }

    protected void btnupload_Click(object sender, EventArgs e)
    {
        string type = "Pan Card";
        cn.Open();
        cmd.CommandText = "insert into ApproveCertificate values(" + txtapplicantid.Text + ",'" + txtapplicantname.Text + "',@p1,'" + txtreasonofdecline.Text + "','"+type+"','"+lblpanno.Text+"')";
        if (rdapprove.Checked == true)
            cmd.Parameters.AddWithValue("@p1", rdapprove.Text);
        else
            cmd.Parameters.AddWithValue("@p1", rddecline.Text);
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();

        cn.Open();
        cmd.CommandText = "update PanCard set status=@p2 where panregid="+txtapplicantid.Text+"";
        if(rdapprove.Checked==true)
        {
            cmd.Parameters.AddWithValue ("@p2", rdapprove.Text);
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
        mail.Subject = "Regarding Your Pan Application";
        mail.Body = "Hiii "+txtapplicantname.Text+"\n \n Your pan application is Approved......  \n\n Thank You for using our site";

        smtp_client.Port = 587;
        smtp_client.Credentials = new System.Net.NetworkCredential(username, password);
        smtp_client.EnableSsl = true;
        smtp_client.Send(mail);

        Clear();

        ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('!!!')</script>");
    }

    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        txtapplicantid.Text = GridView1.SelectedRow.Cells[1].Text;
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
        if (rddecline.Checked)
        {
            Panel1.Visible = true;
            txtreasonofdecline.Enabled = true;
        }
        else
            Panel1.Visible = false;
    }
}