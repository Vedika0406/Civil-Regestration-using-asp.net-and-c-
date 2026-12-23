using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class Customer_Pancard : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\civilregistration\App_Data\civilregistration.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(panregid)from PanCard";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtpanregid.Text = n.ToString();
            cn.Close();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select max(panregid)from PanCard";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtpanregid.Text = y.ToString();
            cn.Close();
        }
    }

    protected void btnsave_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "insert into PanCard values(" + txtpanregid.Text + ",'" + txtname.Text + "','"+txtdateofbirth.Text+"',@p1,'"+txtplace.Text+"','"+drpstate.Text+"','"+drpdistrict.Text+"','"+txttaluka.Text+"','"+txtvillage.Text+"','"+txtstatus.Text+"','"+txtregdate.Text+"',"+txtmobileno.Text+","+txtage.Text+",'"+txtemail.Text+"','"+txtfname.Text+"',"+txtpincode.Text+",'"+drpidprooflist.Text+"','"+TextBox1.Text+"','"+drpaddressproflist.Text+"','"+TextBox2.Text+ "','" + Image2.ImageUrl + "','" + Image3.ImageUrl + "')";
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
        Session["applid"] = txtpanregid.Text;
        Session["certificatetype"] = "Pan Card";
        Session["fees"] = "100";
        Response.Redirect("~/Customer/Payment.aspx");
    }

    protected void btnimage_Click(object sender, EventArgs e)
    {
        if (FileUpload3.HasFile)
        {
            FileUpload3.SaveAs(Server.MapPath("~//Image//" + FileUpload3.FileName));
            Image2.ImageUrl = "~//Image//" + FileUpload3.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnsign_Click(object sender, EventArgs e)
    {
        if (FileUpload2.HasFile)
        {
            FileUpload2.SaveAs(Server.MapPath("~//Image//" + FileUpload2.FileName));
            Image3.ImageUrl = "~//Image//" + FileUpload2.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnidproof_Click(object sender, EventArgs e)
    {
        if (FileUpload4.HasFile)
        {
            FileUpload4.SaveAs(Server.MapPath("~//Image//" + FileUpload4.FileName));
            TextBox1.Text = "~//Image//" + FileUpload4.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btnaddressproof_Click(object sender, EventArgs e)
    {
        if (FileUpload5.HasFile)
        {
            FileUpload5.SaveAs(Server.MapPath("~//Image//" + FileUpload5.FileName));
            TextBox2.Text = "~//Image//" + FileUpload5.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }
}