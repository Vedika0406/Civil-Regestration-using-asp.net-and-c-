using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class Customer_Marriage : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\civilregistration\App_Data\civilregistration.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(regid)from MarriageCertificate";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtmarrriageregid.Text = n.ToString();
            cn.Close();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select max(regid)from MarriageCertificate";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtmarrriageregid.Text = y.ToString();
            cn.Close();
        }
    }

    protected void btnsave_Click(object sender, EventArgs e)
    {
        {
            cn.Open();
            cmd.CommandText = "insert into MarriageCertificate values(" + txtmarrriageregid.Text + ",'" + txtregdate.Text + "','" + txtplaceofmarriage.Text + "','" +txtmarriagedate.Text + "','" + txthusbandname.Text + "','"+txthusbandreligion.Text+"',"+txthusbandageatmarriage.Text+",'"+txthusbandaddress.Text+"','"+Image4.ImageUrl+"','"+Image2.ImageUrl+"','"+TextBox1.Text+"','"+txtfathernameH.Text+"','"+txtwifename.Text+"','"+txtwifereligion.Text+"',"+txtwifeageatmarriage.Text+",'"+txtwifestatus.Text+"','"+txtwifeaddress.Text+"','"+Image5.ImageUrl+"','"+Image3.ImageUrl+"','"+TextBox2.Text+"','"+txtfathernameW.Text+"','"+txtname1.Text+"','"+txtaddress1.Text+"','"+txtrelation1.Text+"','"+Image6.ImageUrl+"','"+TextBox3.Text+"','"+Image7.ImageUrl+"','"+txtname2.Text+"','"+txtaddress2.Text+"','"+txtrelation2.Text+"','"+Image8.ImageUrl+"','"+TextBox4.Text+"','"+Image9.ImageUrl+"')";
            cmd.Connection = cn;
            cmd.ExecuteNonQuery();
            cn.Close();
            //ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('You are Registered!!!')</script>");
            Session["applid"] = txtmarrriageregid.Text;
            Session["certificatetype"] = "Marriage Certificate";
            Session["fees"] = "100";
            Response.Redirect("~/Customer/Payment.aspx");
        }
    }

    protected void btnuploadH_Click(object sender, EventArgs e)
    {
        if (FileUpload13.HasFile)
        {
            FileUpload13.SaveAs(Server.MapPath("~//Image//" + FileUpload13.FileName));
            Image2.ImageUrl = "~//Image//" + FileUpload13.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnuploadsign3_Click(object sender, EventArgs e)
    {
        if (FileUpload11.HasFile)
        {
            FileUpload11.SaveAs(Server.MapPath("~//Image//" + FileUpload11.FileName));
            Image4.ImageUrl = "~//Image//" + FileUpload11.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnuploadaadharH_Click(object sender, EventArgs e)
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

    protected void btnuploadW_Click(object sender, EventArgs e)
    {
        if (FileUpload14.HasFile)
        {
            FileUpload14.SaveAs(Server.MapPath("~//Image//" + FileUpload14.FileName));
            Image3.ImageUrl = "~//Image//" + FileUpload14.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnuploadsign4_Click(object sender, EventArgs e)
    {
        if (FileUpload12.HasFile)
        {
            FileUpload12.SaveAs(Server.MapPath("~//Image//" + FileUpload12.FileName));
            Image5.ImageUrl = "~//Image//" + FileUpload12.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnuploadaadharW_Click(object sender, EventArgs e)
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

    protected void btnupload1_Click(object sender, EventArgs e)
    {
        if (FileUpload3.HasFile)
        {
            FileUpload3.SaveAs(Server.MapPath("~//Image//" + FileUpload3.FileName));
            Image6.ImageUrl = "~//Image//" + FileUpload3.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnuploadsign1_Click(object sender, EventArgs e)
    {
        if (FileUpload4.HasFile)
        {
            FileUpload4.SaveAs(Server.MapPath("~//Image//" + FileUpload4.FileName));
            Image7.ImageUrl = "~//Image//" + FileUpload4.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnuploadaadhar1_Click(object sender, EventArgs e)
    {
        if (FileUpload9.HasFile)
        {
            FileUpload9.SaveAs(Server.MapPath("~//Image//" + FileUpload9.FileName));
            TextBox3.Text = "~//Image//" + FileUpload9.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnupload2_Click(object sender, EventArgs e)
    {
        if (FileUpload5.HasFile)
        {
            FileUpload5.SaveAs(Server.MapPath("~//Image//" + FileUpload5.FileName));
            Image8.ImageUrl = "~//Image//" + FileUpload5.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnuploadsign2_Click(object sender, EventArgs e)
    {
        if (FileUpload6.HasFile)
        {
            FileUpload6.SaveAs(Server.MapPath("~//Image//" + FileUpload6.FileName));
            Image9.ImageUrl = "~//Image//" + FileUpload6.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnuploadaadhar2_Click(object sender, EventArgs e)
    {
        if (FileUpload10.HasFile)
        {
            FileUpload10.SaveAs(Server.MapPath("~//Image//" + FileUpload10.FileName));
            TextBox4.Text = "~//Image//" + FileUpload10.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnuploadaffidabite1_Click(object sender, EventArgs e)
    {
        if (FileUpload7.HasFile)
        {
            FileUpload7.SaveAs(Server.MapPath("~//Image//" + FileUpload7.FileName));
            TextBox6.Text = "~//Image//" + FileUpload7.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnuploadaffidabite2_Click(object sender, EventArgs e)
    {
        if (FileUpload8.HasFile)
        {
            FileUpload8.SaveAs(Server.MapPath("~//Image//" + FileUpload8.FileName));
            TextBox5.Text = "~//Image//" + FileUpload8.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }
}
