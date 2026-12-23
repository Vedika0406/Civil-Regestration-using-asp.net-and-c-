using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
public partial class Customer_MarriageOutput : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\civilregistration\App_Data\civilregistration.mdf;Integrated Security=True");
    SqlCommand cmd = new SqlCommand();
    DataSet ds = new DataSet();
    DataTable dt = new DataTable();
    ReportDocument crpt = new ReportDocument();
    string s1;
    int AppId;
    protected void Page_Load(object sender, EventArgs e)
    {
        CrystalReportViewer1.Visible = false;
        lblstatus.Visible = false;
        lblnoapplication.Visible = false;
        btngenerateReport.Visible = false;

        string name = Session["user"].ToString();
        string type = "Marriage Cetificate";
      //  string status = "Pending";

        cn.Open();
        cmd.CommandText = "select count(regid) from MarriageCertificate where hubname='" + name + "'";
        cmd.Connection = cn;
        int n = Convert.ToInt32(cmd.ExecuteScalar());
        if (n == 0)
        {
            lblnoapplication.Visible = true;
            cn.Close();
        }
        else
        {
            cn.Close();
            cn.Open();
            cmd.CommandText = "select wifestatus from MarriageOutput where hubname='" + name + "' and type='" + type + "'";
            cmd.Connection = cn;
            s1 = cmd.ExecuteScalar().ToString();
            cn.Close();

            if (s1 == "Approve")
            {
                btngenerateReport.Visible = true;
            }
            else
            {
                lblstatus.Visible = true;
            }
        }
    }

    protected void btngenerateReport_Click(object sender, EventArgs e)
    {
        string name = Session["user"].ToString();
        string type = "Marriage Cetificate";
        CrystalReportViewer1.Visible = true;
        cn.Open();
        SqlDataAdapter da = new SqlDataAdapter("select distinct * from MarriageOutput where hubname='" + name + "' and type='" + type + "'", cn);
        da.Fill(ds, "MarriageOutput");
        da.Fill(ds);
        crpt.Load(Server.MapPath("~/Report/MarriageOutput.rpt"));
        crpt.SetDataSource(ds);
        CrystalReportViewer1.ReportSource = crpt;
        crpt.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, false, "MarriageOutput");
        crpt.Refresh();
        cn.Close();
    }
}