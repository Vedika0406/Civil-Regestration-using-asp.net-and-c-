using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;


public partial class Customer_Aadhar : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\civilregistration\App_Data\civilregistration.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();

    protected void Page_Load(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(adharregid)from AadharCard";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtadharregid.Text = n.ToString();
            cn.Close();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select max(adharregid)from AadharCard";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtadharregid.Text = y.ToString();
            cn.Close();
        }
    }

    protected void btnsave_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "insert into AadharCard values(" + txtadharregid.Text + ",'" + txtname.Text + "'," + txtage.Text + ",@p1,'" + txthousebuildingno.Text + "','" + txtlandmark.Text + "','" + txtvillagecity.Text + "','" +drpdistrict.Text + "','" + drpstate.Text + "','"+txtstatus.Text+"','" + txtdateofbirth.Text + "'," +txtmobilenumber.Text + ",'" + txtemail.Text + "','" + txtstreetlane.Text + "','" + txtarealocality.Text + "','" + txtpostoffice.Text + "','"+txtguardianname.Text+"',"+txtguardianaadhar.Text+",'"+TextBox1.Text+"','"+Image2.ImageUrl+"','"+Image3.ImageUrl+"','"+drpdoclist.Text+"')";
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
        Session["applid"] = txtadharregid.Text;
        Session["certificatetype"] = "Aadhar Card";
        Session["fees"] = "100";
        Response.Redirect("~/Customer/Payment.aspx");
    }

    protected void btnsign_Click(object sender, EventArgs e)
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

    protected void btnimage_Click(object sender, EventArgs e)
    {
        if (FileUpload2.HasFile)
        {
            FileUpload2.SaveAs(Server.MapPath("~//Image//" + FileUpload2.FileName));
            Image2.ImageUrl = "~//Image//" + FileUpload2.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert(plz choose image')</script>");
        }
    }

    protected void btndocument_Click(object sender, EventArgs e)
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

    protected void rdmale_CheckedChanged(object sender, EventArgs e)
    {

    }
}