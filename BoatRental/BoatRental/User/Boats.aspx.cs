using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BoatRental.User
{
    public partial class Boats : System.Web.UI.Page
    {
        // Get connection string from web.config
        private string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ToString();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Bind the list of boats on initial load
                BindBoats();
            }
        }

        private void BindBoats()
        {
            try
            {
                // Fetch the boats data
                DataTable dtBoats = GetBoats();

                // Check if data exists
                if (dtBoats != null && dtBoats.Rows.Count > 0)
                {
                    // Bind the boats data to the Repeater control
                    BoatRepeater.DataSource = dtBoats;
                    BoatRepeater.DataBind();
                }
                else
                {
                    // No boats found, display a message
                    Response.Write("<script>alert('No boats available at the moment.');</script>");
                }
            }
            catch (Exception ex)
            {
                // Handle errors
                Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
            }
        }

        private DataTable GetBoats()
        {
            // Initialize a DataTable
            DataTable dt = new DataTable();

            // SQL query to fetch boats with necessary details
            string query = @"
                SELECT 
    B.boat_id,
    B.name AS Boat_Name,
    B.guests,
    B.build_year,
    BI.image_path
FROM 
    Boats B
LEFT JOIN 
    BoatImages BI ON B.boat_id = BI.boat_id
WHERE 
    B.category_id NOT IN (
        SELECT category_id 
        FROM Categories 
        WHERE category_name = 'WaterSports'
    );
";

            // Create the connection and command objects
            using (SqlConnection conn = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                {
                    try
                    {
                        // Open the connection
                        conn.Open();

                        // Fill the DataTable with query results
                        adapter.Fill(dt);
                    }
                    catch (Exception ex)
                    {
                        // Handle database errors
                        throw new Exception("Error fetching boat data: " + ex.Message);
                    }
                }
            }

            // Return the filled DataTable
            return dt;
        }


    }
}