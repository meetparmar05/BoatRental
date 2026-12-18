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
    public partial class Boats : System.Web.UI.Page
    {
        // Get connection string from web.config
        private string connectionString = ConfigurationManager.ConnectionStrings["BoatRentalConnectionString"].ToString();

        //string connectionString = ConfigurationManager.ConnectionStrings["cs"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if Admin ID is available in session
            if (Session["admin_id"] == null)
            {
                Response.Redirect("LoginAdmin.aspx"); // Redirect to login if session is missing
            }
           

            if (!IsPostBack)
            {
                BindBoatList();
            }
        }

        private void BindBoatList()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                //string query = @"SELECT Name AS Boat_name, price, guests, description, build_year, created_at FROM Boats";
                string query = @"
                SELECT
                    b.boat_id,
                    b.Name AS Boat_name, 
                    b.price, 
                    b.guests, 
                    b.description, 
                    b.build_year, 
                    b.created_at,
                    c.category_id,
                    c.category_name,
                    bi.image_path, 
                    bi.image_path1, 
                    bi.image_path2, 
                    bi.image_path3 
                FROM 
                    Boats b
                JOIN 
                    Categories c ON b.category_id = c.category_id
                LEFT JOIN 
                    BoatImages bi ON b.boat_id = bi.boat_id";

                SqlDataAdapter da = new SqlDataAdapter(query, conn);
                DataTable dt = new DataTable();
                da.Fill(dt);

                // Debugging: Check the columns in the DataTable
                foreach (DataColumn column in dt.Columns)
                {
                    Console.WriteLine("Column Name: " + column.ColumnName);
                }

                rBoat.DataSource = dt;
                rBoat.DataBind();
            }
        }



        protected void rBoat_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "edit")
            {
                int boatId = Convert.ToInt32(e.CommandArgument);
                // Load the boat details into the form for editing
                LoadBoatDetails(boatId);
            }
            else if (e.CommandName == "delete")
            {
                int boatId = Convert.ToInt32(e.CommandArgument);
                DeleteBoat(boatId);
            }
        }

        // Load boat details into the form
        private void LoadBoatDetails(int boatId)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                // Query to fetch boat details along with images
                SqlCommand cmd = new SqlCommand(
                    "SELECT B.boat_id, B.category_id, B.Name AS Boat_name, B.description, B.price, B.guests, B.build_year, BI.image_path, BI.image_path1, BI.image_path2, BI.image_path3 " +
                    "FROM Boats B " +
                    "LEFT JOIN BoatImages BI ON B.boat_id = BI.boat_id " +
                    "WHERE B.boat_id = @boat_id", conn);

                cmd.Parameters.AddWithValue("@boat_id", boatId);
                conn.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                if (reader.Read())
                {
                    hdnId.Value = reader["boat_id"].ToString();
                    ddlCategories.SelectedValue = reader["category_id"].ToString();
                    txtName.Text = reader["Boat_name"].ToString();
                    txtDescription.Text = reader["description"].ToString();
                    txtPrice.Text = reader["price"].ToString();
                    txtGuest.Text = reader["guests"].ToString();
                    txtBuildYear.Text = reader["build_year"].ToString();

                    btnAddOrUpdate.Text = "Update";

                    // Load images if available
                    string imagePath = reader["image_path"]?.ToString();
                    string imagePath1 = reader["image_path1"]?.ToString();
                    string imagePath2 = reader["image_path2"]?.ToString();
                    string imagePath3 = reader["image_path3"]?.ToString();

                    // Assign image paths to Image controls (or to any other place where you need them)
                    if (!string.IsNullOrEmpty(imagePath))
                    {
                        imgBoat.ImageUrl = "../" + imagePath; // assuming imgBoat1 is the ID of the Image control in your .aspx page
                    }
                    else
                    {
                        imgBoat.ImageUrl = "../Images/default_image.jpg"; // Default image if none found
                    }

                    if (!string.IsNullOrEmpty(imagePath1))
                    {
                        imgBoat1.ImageUrl = "../" + imagePath1; // Assuming imgBoat2 is the second image control
                    }
                    else
                    {
                        imgBoat1.ImageUrl = "../Images/default_image.jpg"; // Default image
                    }

                    if (!string.IsNullOrEmpty(imagePath2))
                    {
                        imgBoat2.ImageUrl = "../" + imagePath2; // Assuming imgBoat3 is the third image control
                    }
                    else
                    {
                        imgBoat2.ImageUrl = "../Images/default_image.jpg"; // Default image
                    }

                    if (!string.IsNullOrEmpty(imagePath3))
                    {
                        imgBoat3.ImageUrl = "../" + imagePath3; // Assuming imgBoat4 is the fourth image control
                    }
                    else
                    {
                        imgBoat3.ImageUrl = "../Images/default_image.jpg"; // Default image
                    }
                }
                conn.Close();
            }
        }

        // Delete boat by ID
        private void DeleteBoat(int boatId)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Boats WHERE boat_id = @boat_id", conn);
                cmd.Parameters.AddWithValue("@boat_id", boatId);
                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }

            // Rebind the boat list after deletion
            BindBoatList();

            lblMsg.Text = "Deleted successfully.";
            lblMsg.CssClass = "text-success";
            lblMsg.Style.Add("background-color", "#cefad0"); // Light green background
            lblMsg.Style.Add("color", "#008631"); // Green text color
            lblMsg.Visible = true;
        }

        protected void rBoat_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
            {
                // Example: Format the price to two decimal places
                Label lblPrice = (Label)e.Item.FindControl("lblPrice");
                if (lblPrice != null)
                {
                    lblPrice.Text = string.Format("{0:C}", Convert.ToDecimal(lblPrice.Text));
                }

                // Optionally, handle images here
                Image imgBoat = (Image)e.Item.FindControl("imgBoat");
                if (imgBoat != null)
                {
                    string imagePath = DataBinder.Eval(e.Item.DataItem, "image_path")?.ToString();
                    imgBoat.ImageUrl = string.IsNullOrEmpty(imagePath) ? "../Images/default_image.jpg" : imagePath;
                }
            }
        }

        protected void btnAddOrUpdate_Click(object sender, EventArgs e)
        {
            string boatId = hdnId.Value;
            string categoryId = ddlCategories.SelectedValue;
            string name = txtName.Text.Trim();
            string description = txtDescription.Text.Trim();
            decimal price;
            int guests, buildYear;

            // Check for valid input values
            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(description) ||
                !decimal.TryParse(txtPrice.Text, out price) || !int.TryParse(txtGuest.Text, out guests) ||
                !int.TryParse(txtBuildYear.Text, out buildYear))
            {
                lblMsg.Visible = true;
                lblMsg.Text = "Please fill all fields correctly.";
                return;
            }

            string baseImagePath = ddlCategories.SelectedItem.Text == "WaterSports" ? "../Images/WaterSports/" : "../Images/Boats/";
            string imagePath = null, imagePath1 = null, imagePath2 = null, imagePath3 = null;

            // Handle file uploads, save only those that were uploaded
            if (fuBoatImage.HasFile)
            {
                imagePath = baseImagePath + Guid.NewGuid().ToString() + System.IO.Path.GetExtension(fuBoatImage.FileName);
                fuBoatImage.SaveAs(Server.MapPath(imagePath));
            }

            if (fuBoatImage1.HasFile)
            {
                imagePath1 = baseImagePath + Guid.NewGuid().ToString() + System.IO.Path.GetExtension(fuBoatImage1.FileName);
                fuBoatImage1.SaveAs(Server.MapPath(imagePath1));
            }

            if (fuBoatImage2.HasFile)
            {
                imagePath2 = baseImagePath + Guid.NewGuid().ToString() + System.IO.Path.GetExtension(fuBoatImage2.FileName);
                fuBoatImage2.SaveAs(Server.MapPath(imagePath2));
            }

            if (fuBoatImage3.HasFile)
            {
                imagePath3 = baseImagePath + Guid.NewGuid().ToString() + System.IO.Path.GetExtension(fuBoatImage3.FileName);
                fuBoatImage3.SaveAs(Server.MapPath(imagePath3));
            }

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                SqlCommand cmd;
                if (boatId == "0")  // Insert new boat
                {
                    cmd = new SqlCommand("INSERT INTO Boats (category_id, Name, description, price, guests, build_year) " +
                                         "VALUES (@category_id, @name, @description, @price, @guests, @build_year); SELECT SCOPE_IDENTITY();", conn);
                    cmd.Parameters.AddWithValue("@category_id", categoryId);
                    cmd.Parameters.AddWithValue("@name", name);
                    cmd.Parameters.AddWithValue("@description", description);
                    cmd.Parameters.AddWithValue("@price", price);
                    cmd.Parameters.AddWithValue("@guests", guests);
                    cmd.Parameters.AddWithValue("@build_year", buildYear);

                    conn.Open();
                    int newBoatId = Convert.ToInt32(cmd.ExecuteScalar());

                    // Now insert image data into BoatImages table
                    if (!string.IsNullOrEmpty(imagePath) || !string.IsNullOrEmpty(imagePath1) ||
                        !string.IsNullOrEmpty(imagePath2) || !string.IsNullOrEmpty(imagePath3))
                    {
                        SqlCommand imgCmd = new SqlCommand("INSERT INTO BoatImages (boat_id, image_path, image_path1, image_path2, image_path3) " +
                                                           "VALUES (@boat_id, @image_path, @image_path1, @image_path2, @image_path3)", conn);
                        imgCmd.Parameters.AddWithValue("@boat_id", newBoatId);
                        imgCmd.Parameters.AddWithValue("@image_path", string.IsNullOrEmpty(imagePath) ? (object)DBNull.Value : imagePath);
                        imgCmd.Parameters.AddWithValue("@image_path1", string.IsNullOrEmpty(imagePath1) ? (object)DBNull.Value : imagePath1);
                        imgCmd.Parameters.AddWithValue("@image_path2", string.IsNullOrEmpty(imagePath2) ? (object)DBNull.Value : imagePath2);
                        imgCmd.Parameters.AddWithValue("@image_path3", string.IsNullOrEmpty(imagePath3) ? (object)DBNull.Value : imagePath3);

                        imgCmd.ExecuteNonQuery();
                    }

                    // Rebind the boat list after adding/updating
                    BindBoatList();
                    ClearAllInputElements();

                    lblMsg.Text = "Added successfully.";
                    lblMsg.CssClass = "text-success";
                    lblMsg.Style.Add("background-color", "#cefad0"); // Light green background
                    lblMsg.Style.Add("color", "#008631"); // Green text color
                    lblMsg.Visible = true;
                }
                else  // Update existing boat
                {

                    cmd = new SqlCommand("UPDATE Boats SET category_id = @category_id, Name = @name, description = @description, price = @price, " +
                                         "guests = @guests, build_year = @build_year WHERE boat_id = @boat_id", conn);
                    cmd.Parameters.AddWithValue("@boat_id", boatId);
                    cmd.Parameters.AddWithValue("@category_id", categoryId);
                    cmd.Parameters.AddWithValue("@name", name);
                    cmd.Parameters.AddWithValue("@description", description);
                    cmd.Parameters.AddWithValue("@price", price);
                    cmd.Parameters.AddWithValue("@guests", guests);
                    cmd.Parameters.AddWithValue("@build_year", buildYear);

                    conn.Open();
                    cmd.ExecuteNonQuery();

                    // Update image data, but only for the images that were uploaded
                    SqlCommand imgUpdateCmd = new SqlCommand("UPDATE BoatImages SET image_path = ISNULL(@image_path, image_path), image_path1 = ISNULL(@image_path1, image_path1), " +
                                                             "image_path2 = ISNULL(@image_path2, image_path2), image_path3 = ISNULL(@image_path3, image_path3) WHERE boat_id = @boat_id", conn);
                    imgUpdateCmd.Parameters.AddWithValue("@boat_id", boatId);
                    imgUpdateCmd.Parameters.AddWithValue("@image_path", string.IsNullOrEmpty(imagePath) ? (object)DBNull.Value : imagePath);
                    imgUpdateCmd.Parameters.AddWithValue("@image_path1", string.IsNullOrEmpty(imagePath1) ? (object)DBNull.Value : imagePath1);
                    imgUpdateCmd.Parameters.AddWithValue("@image_path2", string.IsNullOrEmpty(imagePath2) ? (object)DBNull.Value : imagePath2);
                    imgUpdateCmd.Parameters.AddWithValue("@image_path3", string.IsNullOrEmpty(imagePath3) ? (object)DBNull.Value : imagePath3);

                    imgUpdateCmd.ExecuteNonQuery();

                    // Rebind the boat list after adding/updating
                    BindBoatList();
                    ClearAllInputElements();

                    lblMsg.Text = "Updated successfully.";
                    lblMsg.CssClass = "text-success";
                    lblMsg.Style.Add("background-color", "#cefad0"); // Light green background
                    lblMsg.Style.Add("color", "#008631"); // Green text color
                    lblMsg.Visible = true;
                }
            }

           
        }
    

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearAllInputElements();
        }

        private void ClearAllInputElements()
        {
            hdnId.Value = "0";
            ddlCategories.SelectedIndex = 0;
            txtName.Text = "";
            txtDescription.Text = "";
            txtPrice.Text = "";
            txtGuest.Text = "";
            txtBuildYear.Text = "";
            imgBoat.ImageUrl = null;
            imgBoat1.ImageUrl = null;
            imgBoat2.ImageUrl = null;
            imgBoat3.ImageUrl = null;
            lblMsg.Visible = false;  // Hide the message label after clearing
        }
    }
}