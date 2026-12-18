using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BoatRental.User
{
    public partial class Watersports : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadWatersportsData();
            }
        }

        private void LoadWatersportsData()
        {
            // Get the connection string from the web.config
            string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;

            // Query to fetch watersports boats and their images
            string query = @"
                SELECT 
                    B.boat_id,
                    B.name AS Boat_Name,
                    B.description,
                    B.price,
                    BI.image_path
                FROM 
                    Boats B
                LEFT JOIN 
                    BoatImages BI ON B.boat_id = BI.boat_id
                WHERE 
                    B.category_id = (
                        SELECT category_id 
                        FROM Categories 
                        WHERE category_name = 'WaterSports'
                    );";

            try
            {
                // Create a connection to the database
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    // Create a command object with the query
                    SqlCommand command = new SqlCommand(query, connection);

                    // Open the connection
                    connection.Open();

                    // Execute the query and get the data reader
                    SqlDataReader reader = command.ExecuteReader();

                    if (reader.HasRows)
                    {
                        // Bind the data to the repeater control
                        watersportsRepeater.DataSource = reader;
                        watersportsRepeater.DataBind();
                    }
                    else
                    {
                        // Handle no data scenario
                        watersportsRepeater.DataSource = null;
                        watersportsRepeater.DataBind();

                        // Optionally, show a message to the user
                        lblMsg.Text = "NO Water Sports Data.";
                        lblMsg.Visible = true; // Assuming you have a label or placeholder for no data
                    }

                    // Close the reader
                    reader.Close();
                }
            }
            catch (Exception ex)
            {
                // Log the error (use your logging mechanism)
                // Example: LogError(ex);

                // Optionally, show an error message to the user
                lblMsg.Text = "An error occurred while loading the data. Please try again later.";
                lblMsg.Visible = true; // Assuming you have a label for error messages
            }
        }

        protected string GetImageUrl(object imagePath)
        {
            // Return the image URL or a default placeholder if the path is null or empty
            return string.IsNullOrEmpty(imagePath?.ToString())
                ? "../img/default-boat.jpg" // Default placeholder image
                : $"../{imagePath}";
        }


    }
}