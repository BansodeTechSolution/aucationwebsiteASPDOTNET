using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
public partial class forgotpass : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        try
        {
            SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["con"].ConnectionString);
           if (DropDownList1.SelectedValue.ToString() == "SELLER")
            {
                SqlDataAdapter sda = new SqlDataAdapter("Select Count(*) from sellLogintable where email='" + TextBox1.Text + "' and mobileno='" + TextBox4.Text + "'", con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                if (dt.Rows[0][0].ToString() == "1")
                {
                    SqlDataAdapter sda1 = new SqlDataAdapter("Select password from sellLogintable where email='" + TextBox1.Text + "' and mobileno='" + TextBox4.Text + "'", con);
                    DataTable dt1 = new DataTable();
                    sda1.Fill(dt1);
                
                    lblerror.Text = "The password Is "+dt1.Rows[0][0].ToString();

                }
                else
                {
                    lblerror.Text = "Email or Mobile Number is Wrong";
                }
            }
            else if (DropDownList1.SelectedValue.ToString() == "USER")
            {
                SqlDataAdapter sda = new SqlDataAdapter("Select Count(*) from userLogintable where email='" + TextBox1.Text + "' and mobileno='" + TextBox4.Text + "'", con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                if (dt.Rows[0][0].ToString() == "1")
                {
                    SqlDataAdapter sda1 = new SqlDataAdapter("Select password from userLogintable where email='" + TextBox1.Text + "' and mobileno='" + TextBox4.Text + "'", con);
                    DataTable dt1 = new DataTable();
                    sda1.Fill(dt1);

                    lblerror.Text = "The password Is " + dt1.Rows[0][0].ToString();
                }
                else
                {
                    lblerror.Text = "Email or Mobile Number is Wrong";
                }
            }
            
        }
        catch (Exception ex) { lblerror.Text = ex.Message; }
    }
    
}