using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Utility_Store_Management_System.Admin
{
    public partial class ManageCustomers : Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings[
                "UtilityStoreDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminID"] == null)
            {
                Response.Redirect("~/Admin/AdminLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                BindCustomers("");
            }
        }

        // Load customers from the existing Users table
        private void BindCustomers(string searchText)
        {
            try
            {
                using (SqlConnection con =
                    new SqlConnection(connectionString))
                {
                    string query = @"
                        SELECT UserID, FullName, Email,
                               PhoneNumber, Role
                        FROM dbo.Users
                        WHERE Role = 'Customer'
                          AND (
                              @Search = ''
                              OR FullName LIKE @Pattern
                              OR Email LIKE @Pattern
                              OR PhoneNumber LIKE @Pattern
                              OR CAST(UserID AS NVARCHAR(20)) LIKE @Pattern
                          )
                        ORDER BY UserID DESC";

                    using (SqlCommand cmd =
                        new SqlCommand(query, con))
                    {
                        cmd.Parameters.Add(
                            "@Search", SqlDbType.NVarChar, 100).Value =
                            searchText;

                        cmd.Parameters.Add(
                            "@Pattern", SqlDbType.NVarChar, 202).Value =
                            "%" + searchText + "%";

                        using (SqlDataAdapter adapter =
                            new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            adapter.Fill(dt);

                            gvCustomers.DataSource = dt;
                            gvCustomers.DataBind();

                            lblMessage.Text =
                                "Total customers: " + dt.Rows.Count;
                            lblMessage.CssClass = "text-success";
                        }
                    }
                }
            }
            catch (Exception)
            {
                gvCustomers.DataSource = null;
                gvCustomers.DataBind();

                lblMessage.Text =
                    "Unable to load customer records. Please try again.";
                lblMessage.CssClass = "text-danger";
            }
        }

        // Search customers
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindCustomers(txtSearch.Text.Trim());
        }

        // Display all customers
        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            BindCustomers("");
        }
    }
}
