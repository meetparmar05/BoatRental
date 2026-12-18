using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BoatRental.Admin
{
    public partial class Admin : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Disable Unobtrusive Validation globally for pages using this MasterPage
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void lbLogout_Click(object sender, EventArgs e)
        {
            Session.Remove("admin_id");

            // Redirect to the login page
            Response.Redirect("LoginAdmin.aspx");
        }
    }
}