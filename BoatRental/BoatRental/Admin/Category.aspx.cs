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
    public partial class Category : System.Web.UI.Page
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
                LoadCategories();
            }
        }


        protected void btnAddOrUpdate_Click(object sender, EventArgs e)
        {
            // Validate if the category name is empty
            if (string.IsNullOrEmpty(txtName.Text))
            {
                lblMsg.Text = "Category name is required.";
                lblMsg.CssClass = "alert alert-danger";
                lblMsg.Visible = true;
                return;  // Exit the method if validation fails
            }

            // Check if it's an edit or add operation
            int categoryId = Convert.ToInt32(hdnId.Value);
            if (categoryId == 0)
            {
                // Add new category
                AddCategory();
            }
            else
            {
                // Edit existing category
                UpdateCategory(categoryId);
            }
        }

        public void clear()
        {
            txtName.Text = string.Empty;
            hdnId.Value = "0";
            btnAddOrUpdate.Text = "Add";
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            clear();
        }

        // Method to add a new category
        private void AddCategory()
        {
            string categoryName = txtName.Text;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Categories (category_name) VALUES (@CategoryName)";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@CategoryName", categoryName);

                try
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    lblMsg.Text = "Category added successfully!";
                    lblMsg.CssClass = "alert alert-success";
                    lblMsg.Visible = true;
                    clear();
                    LoadCategories();
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Error: " + ex.Message;
                    lblMsg.CssClass = "alert alert-danger";
                    lblMsg.Visible = true;
                }
                finally
                {
                    conn.Close();
                }
            }
        }

        // Method to update an existing category
        private void UpdateCategory(int categoryId)
        {
            string categoryName = txtName.Text;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "UPDATE Categories SET category_name = @CategoryName WHERE category_id = @CategoryId";  
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@CategoryName", categoryName);
                cmd.Parameters.AddWithValue("@CategoryId", categoryId);

                try
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    lblMsg.Text = "Category updated successfully!";
                    lblMsg.CssClass = "alert alert-success";
                    lblMsg.Visible = true;
                    LoadCategories();
                    clear();
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Error: " + ex.Message;
                    lblMsg.CssClass = "alert alert-danger";
                    lblMsg.Visible = true;
                }
                finally
                {
                    conn.Close();
                }
            }
        }

        // Method to load categories into the Repeater
        private void LoadCategories()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT * FROM Categories";
                SqlCommand cmd = new SqlCommand(query, conn);

                try
                {
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    rCategory.DataSource = reader;
                    rCategory.DataBind();
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Error: " + ex.Message;
                    lblMsg.CssClass = "alert alert-danger";
                    lblMsg.Visible = true;
                }
                finally
                {
                    conn.Close();
                }
            }
        }

        // Repeater command for Edit and Delete actions
        protected void rCategory_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int categoryId = Convert.ToInt32(e.CommandArgument);
            if (e.CommandName == "edit")
            {
                EditCategory(categoryId);
            }
            else if (e.CommandName == "delete")
            {
                DeleteCategory(categoryId);
            }
        }

        // Method to edit category in the form
        private void EditCategory(int categoryId)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT category_name FROM Categories WHERE category_id = @CategoryId";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@CategoryId", categoryId);

                try
                {
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    if (reader.Read())
                    {
                        txtName.Text = reader["category_name"].ToString();
                        hdnId.Value = categoryId.ToString();
                        btnAddOrUpdate.Text = "Update";
                    }
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Error: " + ex.Message;
                    lblMsg.Visible = true;
                }
            }
        }

        // Method to delete a category
        private void DeleteCategory(int categoryId)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Categories WHERE category_id = @CategoryId";
                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@CategoryId", categoryId);

                try
                {
                    conn.Open();
                    cmd.ExecuteNonQuery();
                    lblMsg.Text = "Category deleted successfully!";
                    lblMsg.CssClass = "alert alert-success";
                    lblMsg.Visible = true;
                    LoadCategories();
                }
                catch (Exception ex)
                {
                    lblMsg.Text = "Error: " + ex.Message;
                    lblMsg.Visible = true;
                }
            }
        }

        //protected void rCategory_ItemDataBound(object sender, RepeaterItemEventArgs e)
        //{
        //    if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        //    {
        //        Label lbl = e.Item.FindControl("lblIsActive") as Label;
        //        if (lbl.Text == "True")
        //        {
        //            lbl.Text = "Active";
        //            lbl.CssClass = "badge badge-success";
        //        }
        //        else
        //        {
        //            lbl.Text = "In-Active";
        //            lbl.CssClass = "badge badge-danger";
        //        }
        //    }
        //}
    }
}