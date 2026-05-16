using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class reg : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    { 
       // SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["con"].ConnectionString);
    }
    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        try
        {
            SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["con"].ConnectionString);
            string g="other";
            if (RadioButton1.Checked == true)
            {
                g = "Male";
            }
            if (RadioButton2.Checked == true)
            {
                g = "Female";
            }
            if (DropDownList1.SelectedValue.ToString() == "SELLER")
            {
                string insertqry = "insert into sellLogintable values ('" + txtfname.Text + "','" + txtmobile.Text + "','" + g.ToString() + "','" + txtaddress.Text + "','" + txtemail.Text + "','" + txtpass.Text + "');";
                SqlCommand cmd = new SqlCommand(insertqry, con);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                lblerror.Text = txtfname.Text + " has been register successfully";
                Session["email"] = txtemail.Text;
                Response.Redirect("sellerhome.aspx");


            }
            if (DropDownList1.SelectedValue.ToString() == "USER")
            {
                string insertqry = "insert into userLogintable values ('" + txtfname.Text + "','" + txtmobile.Text + "','" + g.ToString() + "','" + txtaddress.Text + "','" + txtemail.Text + "','" + txtpass.Text + "');";
                SqlCommand cmd = new SqlCommand(insertqry, con);
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                lblerror.Text = txtfname.Text + " has been register successfully";
                Session["email"] = txtemail.Text;
                Response.Redirect("userhome.aspx");

            }
        }
        catch (Exception ex)
        {
            lblerror.Text = ex.Message;
        }
    }
}