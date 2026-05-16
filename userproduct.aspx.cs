using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class userproduct : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!Page.IsPostBack)
        {
            Session["addproduct"] = "false";
            try
            {
                SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["con"].ConnectionString);
                SqlCommand cmd = con.CreateCommand();
                SqlCommand cmd1 = con.CreateCommand();
                cmd.CommandType = CommandType.Text;
                if (Request.QueryString["category"] == null)
                {
                    cmd1.CommandText = "select category from category;";
                    cmd.CommandText = "select * from productdetails";
                    con.Open();
                    cmd1.ExecuteNonQuery();
                    DataTable dt1 = new DataTable();
                    SqlDataAdapter da = new SqlDataAdapter(cmd1);
                    da.Fill(dt1);
                    dd.DataSource = dt1;
                    dd.DataBind();
                    con.Close();

                }
                else
                {
                    cmd.CommandText = "select * from productdetails where cname ='" + Request.QueryString["category"].ToString() + "';";
                    cmd1.CommandText = "select category from category;";

                    con.Open();
                    cmd1.ExecuteNonQuery();
                    DataTable dt1 = new DataTable();
                    SqlDataAdapter da = new SqlDataAdapter(cmd1);
                    da.Fill(dt1);
                    dd.DataSource = dt1;
                    dd.DataBind();
                    con.Close();

                }

                con.Open();
                cmd.ExecuteNonQuery();
                DataTable dt2 = new DataTable();
                SqlDataAdapter da1 = new SqlDataAdapter(cmd);
                da1.Fill(dt2);
                DataList1.DataSource = dt2;
                DataList1.DataBind();
                con.Close();
            }

            catch (Exception ex)
            {
                lblerror.Text = ex.Message;
            }

            DataTable dt = new DataTable();
            dt = (DataTable)Session["buyitems"];
            if (dt != null)
            {
                lblcount.Text = dt.Rows.Count.ToString();
            }
            else
            { lblcount.Text = "0"; }

        }
    }
    protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
    {
        Session["addproduct"] = "true";

        if (e.CommandName == "addtocart")
        {
            DropDownList dlist = (DropDownList)(e.Item.FindControl("DropDownList1"));
            Response.Redirect("cart.aspx?pid=" + e.CommandArgument.ToString() + "&quantity=" + dlist.SelectedItem.ToString());

        }

    }
}