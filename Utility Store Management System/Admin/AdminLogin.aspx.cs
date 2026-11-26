
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Utility_Store_Management_System
{
    public partial class AdminLogin : Page
    {
        private readonly string connectionString =
            ConfigurationManager
                .ConnectionStrings["UtilityStoreDB"]
                .ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            if (string.IsNullOrWhiteSpace(email) ||
                string.IsNullOrWhiteSpace(password))
            {
                lblMessage.Text =
                    "Please enter your email and password.";
                return;
            }

            try
            {
                using (SqlConnection con =
                    new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(
                    @"SELECT AdminID
                      FROM dbo.Admin
                      WHERE Email = @Email
                      AND Password = @Password", con))
                {
                    cmd.Parameters.Add(
                        "@Email", SqlDbType.NVarChar, 254).Value = email;

                    cmd.Parameters.Add(
                        "@Password", SqlDbType.NVarChar, 128).Value =
                        password;

                    con.Open();

                    object result = cmd.ExecuteScalar();

                    if (result != null && result != DBNull.Value)
                    {
                        Session["AdminID"] = result;

                        Response.Redirect(
                            "~/Admin/AdminDashboard.aspx", false);

                        Context.ApplicationInstance.CompleteRequest();
                    }
                    else
                    {
                        lblMessage.Text =
                            "Invalid admin email or password.";
                    }
                }
            }
            catch (Exception)
            {
                lblMessage.Text =
                    "Unable to sign in right now. Please try again.";
            }
        }
    }
}
