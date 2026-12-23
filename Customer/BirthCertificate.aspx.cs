using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

public partial class Customer_BirthCertificate : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\civilregistration\App_Data\civilregistration.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    protected void Page_Load(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select count(birthregid)from BirthCertificate";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            n++;
            txtbirthregid.Text = n.ToString();
            cn.Close();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select max(birthregid)from BirthCertificate";
            cmd.Connection = cn;
            int y = Convert.ToInt32(cmd.ExecuteScalar());
            y++;
            txtbirthregid.Text = y.ToString();
            cn.Close();
        }

        txtfname.Text = Session["user"].ToString();
}

    protected void btnsave_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "insert into BirthCertificate values(" + txtbirthregid.Text + ",'" + txtname.Text + "','" + txtbirthdate.Text + "',@p1,'" + txtpermannentaddress.Text + "','" + txtvillage.Text + "','" + txttaluka.Text + "','" + drpdistrict.Text + "','" + drpstate.Text + "','" + txtdateofreg.Text + "','" + txtplaceofbirth.Text + "','" + txtfname.Text + "','" + txtfqualification.Text + "','" + txtfoccupation.Text + "','" + txtmname.Text + "','" + txtmqualification.Text + "','" + txtreligion.Text + "','" + TextBox1.Text+ "','" + txtinformername.Text + "','" + txtinformeraddress.Text + "','" + txtdeliverytype.Text + "','" + txtageofmotherbabyborn.Text + "','" + txtpregnancyperiodweeks.Text + "','" + txtnoofchildrensborninthemotherwomb.Text + "','" + txtbabyweightatbirth.Text + "','" + TextBox1.Text + "','" + txtstatus.Text + "')";
        if (rdmale.Checked == true)
            cmd.Parameters.AddWithValue("@p1", rdmale.Text);
        else
            cmd.Parameters.AddWithValue("@p1", rdfemale.Text);
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        //ClientScript.RegisterStartupScript(Page.GetType(), "save", "<script language='javascript'>alert('You are Registered!!!')</script>");
        Session["applid"] = txtbirthregid.Text;
        Session["fname"] = txtfname.Text;
        Session["certificatetype"] = "Birth Certificate";
        Session["fees"] = "100";
        Response.Redirect("~/Customer/Payment.aspx");
    }


    protected void btnubirth_Click(object sender, EventArgs e)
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
}