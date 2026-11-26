using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Utility_Store_Management_System
{
    public partial class StaffLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

      
protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text;

            string connectionString =
                ConfigurationManager.ConnectionStrings[
                    "UtilityStoreDB"].ConnectionString;

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                con.Open();

                // Check which database the website is using.
                string databaseName;

                using (SqlCommand dbCmd =
                    new SqlCommand("SELECT DB_NAME()", con))
                {
                    databaseName = dbCmd.ExecuteScalar().ToString();
                }

                // Check email and password.
                string query = @"
            SELECT StaffID, FullName
            FROM dbo.Staff
            WHERE LTRIM(RTRIM(Email)) = @Email
              AND LTRIM(RTRIM([Password])) = @Password";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Password", password);

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            Session["StaffID"] =
                                reader["StaffID"].ToString();

                            Session["StaffName"] =
                                reader["FullName"].ToString();

                            Response.Redirect(
                                "StaffDashboard.aspx", false);

                            Context.ApplicationInstance.CompleteRequest();
                            return;
                        }
                    }
                }

                // If login failed, check whether the email exists.
                string emailQuery = @"
            SELECT COUNT(*)
            FROM dbo.Staff
            WHERE LTRIM(RTRIM(Email)) = @Email";

                int emailCount;

                using (SqlCommand emailCmd =
                    new SqlCommand(emailQuery, con))
                {
                    emailCmd.Parameters.AddWithValue("@Email", email);
                    emailCount = Convert.ToInt32(
                        emailCmd.ExecuteScalar());
                }

                if (emailCount > 0)
                {
                    lblMessage.Text =
                        "Email found, but the password did not match. " +
                        "Please check the entered password.";
                }
                else
                {
                    lblMessage.Text =
                        "Email not found in database: " + databaseName;
                }
            }
        }

    }
}