using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BoatRental.Admin
{
    public partial class ViewBoats : System.Web.UI.Page
    {
        // Get connection string from web.config
        private string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ToString();

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if Admin ID is available in session
            if (Session["admin_id"] == null)
            {
                Response.Redirect("LoginAdmin.aspx"); // Redirect to login if session is missing
            }


            if (!IsPostBack)
            {
                BindBoats();
            }
        }

        private void BindBoats()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"
    SELECT 
        b.boat_id,
        b.Name AS Boats_name,
        b.description,
        b.price,
        b.guests,
        b.build_year,
        b.created_at,
        c.category_name,
        bi.image_path,
        bi.image_path1,
        bi.image_path2,
        bi.image_path3
    FROM 
        Boats b
    INNER JOIN 
        Categories c ON b.category_id = c.category_id
    LEFT JOIN
        BoatImages bi ON b.boat_id = bi.boat_id
    ORDER BY 
        b.boat_id DESC;";


                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        con.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);
                        rBoats.DataSource = dt;
                        rBoats.DataBind();
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.CssClass = "text-danger";
                lblMsg.Visible = true;
            }
        }

        protected void rBoats_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "delete")
            {
                int boatId = Convert.ToInt32(e.CommandArgument);
                DeleteBoat(boatId);
            }
        }


        private void DeleteBoat(int boatId)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "DELETE FROM Boats WHERE boat_id = @boat_id";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@boat_id", boatId);

                        con.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            lblMsg.Text = "Boat deleted successfully.";
                            lblMsg.CssClass = "text-success";
                            lblMsg.Visible = true;

                            // Rebind the Repeater to reflect changes
                            BindBoats();
                        }
                        else
                        {
                            lblMsg.Text = "Failed to delete the boat.";
                            lblMsg.CssClass = "text-danger";
                            lblMsg.Visible = true;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error: " + ex.Message;
                lblMsg.CssClass = "text-danger";
                lblMsg.Visible = true;
            }
        }
    }
}