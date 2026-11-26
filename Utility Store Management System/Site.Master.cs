using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Utility_Store_Management_System
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            UpdateLoginButton();
        }

        private void UpdateLoginButton()
        {
            if (Session["UserID"] != null)
            {
                // Customer is logged in
                litLoginLogout.Text = "Sign out";
            }
            else
            {
                // Customer is not logged in
                litLoginLogout.Text = "Sign in";
            }
        }

        protected void btnLoginLogout_Click(object sender, EventArgs e)
        {
            if (Session["UserID"] != null)
            {
                // Logout customer
                Session.Clear();
                Session.Abandon();

                Response.Redirect("Home.aspx");
            }
            else
            {
                // Open login page
                Response.Redirect("Login.aspx");
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string searchText = txtSearch.Text.Trim();
            string category = ddlCategories.SelectedValue;

            Response.Redirect(
                "CategoryProducts.aspx?Search=" +
                Server.UrlEncode(searchText) +
                "&Category=" +
                Server.UrlEncode(category)
            );

        }

       
protected int GetCartCount()
        {
            if (Session["Cart"] == null)
            {
                return 0;
            }

            System.Data.DataTable cart =
                Session["Cart"] as System.Data.DataTable;

            if (cart == null || !cart.Columns.Contains("Quantity"))
            {
                return 0;
            }

            int totalCount = 0;

            foreach (System.Data.DataRow row in cart.Rows)
            {
                if (row["Quantity"] != DBNull.Value)
                {
                    totalCount += Convert.ToInt32(row["Quantity"]);
                }
            }

            return totalCount;
        }


    }
}