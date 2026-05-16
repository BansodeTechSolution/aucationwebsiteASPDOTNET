using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class Adminviewprofile : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["email"] == null)
        {
            Response.Redirect("adminlogin.aspx");
        }
        else
        {
            txtemail.Text= Session["email"].ToString();
            SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["con"].ConnectionString);
            con.Open();
            string Command = "select fullname,mobileno,gender,address,password from Logintable where email='"+txtemail.Text+"';";
            SqlCommand Comm1 = new SqlCommand(Command, con);
            txtcpass.TextMode = TextBoxMode.SingleLine;
            txtpass.TextMode = TextBoxMode.SingleLine;
            SqlDataReader DR1 = Comm1.ExecuteReader();
            if (DR1.Read())
            {
                txtfname.Text = DR1.GetValue(0).ToString();
                txtmobile.Text = DR1.GetValue(1).ToString();
                string g = DR1.GetValue(2).ToString();
                txtaddress.Text = DR1.GetValue(3).ToString();
                txtpass.Text = DR1.GetValue(4).ToString();
                txtcpass.Text = DR1.GetValue(4).ToString();
                

                if ( g == "Male")
                {
                    RadioButton1.Checked = true;
                   
                }
                if ( g == "Female")
                {
                    RadioButton2.Checked = true;
                   
                }
            }
            con.Close();
          
        }

    }
    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        try
        {
            string g = "other";
            if (RadioButton1.Checked == true)
            {
                g = "Male";
            }
            if (RadioButton2.Checked == true)
            {
                g = "Female";
            }
            SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["con"].ConnectionString);
            string qry = "update Logintable set fullname = '" + txtfname.Text + "',mobileno = '" + txtmobile.Text + "',gender = '" + g + "',address = '" + txtaddress.Text + "',password = '" + txtpass.Text + "' where email ='" + Session["email"].ToString() + "';";
            SqlCommand cmd = new SqlCommand(qry, con);
            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();
            

        }
        catch (Exception ex)
        {
            lblerror.Text = ex.Message;
        }

    }
}