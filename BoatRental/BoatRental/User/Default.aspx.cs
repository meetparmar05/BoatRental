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
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGalleryImages();
                BindWaterSportsImages();
            }
        }

        private void BindGalleryImages()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                SELECT 
                    b.boat_id,
                    b.Name AS Boat_Name,
                    b.guests,
                    b.build_year,
                    bi.image_path
                FROM Boats b
                INNER JOIN BoatImages bi ON b.boat_id = bi.boat_id
                INNER JOIN Categories c ON b.category_id = c.category_id
                WHERE bi.image_path IS NOT NULL
                AND c.category_name != 'WaterSports'";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            rptGalleryImages.DataSource = dt;
                            rptGalleryImages.DataBind();
                        }
                        else
                        {
                            rptGalleryImages.DataSource = null;
                            rptGalleryImages.DataBind();
                        }
                    }
                }
            }
        }

        private void BindWaterSportsImages()
        {
            string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                SELECT 
                    b.boat_id,
                    b.Name AS Boat_Name,
                    b.description,
                    b.price,
                    bi.image_path
                FROM Boats b
                INNER JOIN BoatImages bi ON b.boat_id = bi.boat_id
                INNER JOIN Categories c ON b.category_id = c.category_id
                WHERE bi.image_path IS NOT NULL
                AND c.category_name = 'WaterSports'";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    conn.Open();
                    using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        sda.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            rptWaterSports.DataSource = dt;
                            rptWaterSports.DataBind();
                        }
                        else
                        {
                            rptWaterSports.DataSource = null;
                            rptWaterSports.DataBind();
                        }
                    }
                }
            }
        }


    }
}