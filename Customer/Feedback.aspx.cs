using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class User_Feedback : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\civilregistration\App_Data\civilregistration.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {

    }



    protected void btnfeedback_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "insert into Feedback values(@pb,@pc,'" + txt1.Text + "','"+txtlast0.Text+"','" + txtemail0.Text + "'," + txtphone0.Text + ",'"+Label1.Text+"','" + txttell.Text +"',@pd)";
        {
            if (rdverydis1.Checked == true)
                cmd.Parameters.AddWithValue("@pb", rdverydis1.Text);
            else if (rddis1.Checked == true)
                cmd.Parameters.AddWithValue("@pb", rddis1.Text);
            else if (rdok1.Checked == true)
                cmd.Parameters.AddWithValue("@pb", rdok1.Text);
            else if (rdsat1.Checked == true)
                cmd.Parameters.AddWithValue("@pb", rdsat1.Text);
            else
                cmd.Parameters.AddWithValue("@pb", rdverysat1.Text);
        }
        {
            if (rdverydis2.Checked == true)
                cmd.Parameters.AddWithValue("@pc", rdverydis2.Text);
            else if (rddis2.Checked == true)
                cmd.Parameters.AddWithValue("@pc", rddis2.Text);
            else if (rdok2.Checked == true)
                cmd.Parameters.AddWithValue("@pc", rdok2.Text);
            else if (rdsat2.Checked == true)
                cmd.Parameters.AddWithValue("@pc", rdsat2.Text);
            else
                cmd.Parameters.AddWithValue("@pc", rdverysat2.Text);
        }
        {
            if (rdyes.Checked == true)
                cmd.Parameters.AddWithValue("@pd", rdyes.Text);
            else
                cmd.Parameters.AddWithValue("@pd", rdno.Text);
        }
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        ClientScript.RegisterStartupScript(Page.GetType(), "submit", "<script language='javascript'>alert('Feedback submited...!!')</script>");
    }

    protected void ImageButton2_Click(object sender, ImageClickEventArgs e)
    {
        ImageButton2.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton3.ImageUrl = "~/Image/Star.gif";
        ImageButton4.ImageUrl = "~/Image/Star.gif";
        ImageButton5.ImageUrl = "~/Image/Star.gif";
        ImageButton6.ImageUrl = "~/Image/Star.gif";

        Label1.Text = "1 Star";

    }

    protected void ImageButton3_Click(object sender, ImageClickEventArgs e)
    {
        ImageButton2.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton3.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton4.ImageUrl = "~/Image/Star.gif";
        ImageButton5.ImageUrl = "~/Image/Star.gif";
        ImageButton6.ImageUrl = "~/Image/Star.gif";

        Label1.Text = "2 Star";
    }

    protected void ImageButton4_Click(object sender, ImageClickEventArgs e)
    {
        ImageButton2.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton3.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton4.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton5.ImageUrl = "~/Image/Star.gif";
        ImageButton6.ImageUrl = "~/Image/Star.gif";

        Label1.Text = "3 Star";
    }

    protected void ImageButton5_Click(object sender, ImageClickEventArgs e)
    {
        ImageButton2.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton3.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton4.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton5.ImageUrl = "~/Image/FiledStar.gif";
        ImageButton6.ImageUrl = "~/Image/Star.gif";

        Label1.Text = "4 Star";
    }

    protected void ImageButton6_Click(object sender, ImageClickEventArgs e)
    {
        ImageButton2.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton3.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton4.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton5.ImageUrl = "~/Image/FilledStar.gif";
        ImageButton6.ImageUrl = "~/Image/FilledStar.gif";

        Label1.Text = "5 Star";
    }


    protected void btnclear_Click1(object sender, EventArgs e)
    {
        txt1.Text = "";
        txtlast0.Text = "";
        txtemail0.Text = "";
        txttell.Text = "";
        txtphone0.Text = "";
        ImageButton2.ImageUrl = "~/Image/Star.gif";
        ImageButton3.ImageUrl = "~/Image/Star.gif";
        ImageButton4.ImageUrl = "~/Image/Star.gif";
        ImageButton5.ImageUrl = "~/Image/Star.gif";
        ImageButton6.ImageUrl = "~/Image/Star.gif";
        Label1.Text = "";
        rddis1.Checked = false;
        rdverydis1.Checked = false;
        rdsat1.Checked = false;
        rdverydis1.Checked = false;
        rdok1.Checked = false;
        rddis2.Checked = false;
        rdverydis2.Checked = false;
        rdsat2.Checked = false;
        rdverydis2.Checked = false;
        rdok2.Checked = false;
        rdyes.Checked = false;
        rdno.Checked = false;
    }
}