using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

public partial class login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        try
        {
            SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["con"].ConnectionString);
           if (DropDownList1.SelectedValue.ToString() == "SELLER")
            {
                SqlDataAdapter sda = new SqlDataAdapter("Select Count(*) from sellLogintable where email='" + txtemail.Text + "' and password='" + txtpass.Text + "'", con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                if (dt.Rows[0][0].ToString() == "1")
                {
                    Session["email"] = txtemail.Text;
                    Response.Redirect("sellerhome.aspx");
                }
                else
                {
                    lblerror.Text = "Username or Password is Wrong";
                }
            }
            else if (DropDownList1.SelectedValue.ToString() == "USER")
            {
                SqlDataAdapter sda = new SqlDataAdapter("Select Count(*) from userLogintable where email='" + txtemail.Text + "' and password='" + txtpass.Text + "'", con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                if (dt.Rows[0][0].ToString() == "1")
                {
                    Session["email"] = txtemail.Text;
                    Response.Redirect("userhome.aspx");
                }
                else
                {
                    lblerror.Text = "Username or Password is Wrong";
                }
            }
            
        }
        catch (Exception ex) { lblerror.Text = ex.Message; }
    }
}