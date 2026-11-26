using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace Utility_Store_Management_System
{
    public partial class Registration : System.Web.UI.Page
    {
        // Database connection
        string connectionString =
            @"Data Source=DESKTOP-79NL4NA\SQLEXPRESS;Initial Catalog=UtilityStoreDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // Get values from registration form
            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string password = txtPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;

            // Check empty fields
            if (fullName == "" || email == "" || phone == "" ||
                password == "" || confirmPassword == "")
            {
                lblMessage.Text = "Please fill in all fields.";
                return;
            }

            // Check password match
            if (password != confirmPassword)
            {
                lblMessage.Text = "Passwords do not match.";
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    // Check whether email already exists
                    string checkQuery =
                        "SELECT COUNT(*) FROM Users WHERE Email = @Email";

                    using (SqlCommand checkCmd =
                           new SqlCommand(checkQuery, con))
                    {
                        checkCmd.Parameters.AddWithValue("@Email", email);

                        int count = (int)checkCmd.ExecuteScalar();

                        if (count > 0)
                        {
                            lblMessage.Text =
                                "An account with this email already exists.";
                            return;
                        }
                    }

                    // Insert new user
                    string insertQuery = @"
    INSERT INTO Users
    (FullName, Email, PhoneNumber, Password, Role)
    VALUES
    (@FullName, @Email, @PhoneNumber, @Password, @Role)";

                    using (SqlCommand cmd =
                           new SqlCommand(insertQuery, con))
                    {
                        cmd.Parameters.AddWithValue("@FullName", fullName);
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@PhoneNumber", phone);
                        cmd.Parameters.AddWithValue("@Password", password);
                        cmd.Parameters.AddWithValue("@Role", "Customer");


                        cmd.ExecuteNonQuery();
                    }

                    // Registration successful
                    lblMessage.Text =
                        "Registration successful! You can now login.";

                    // Clear form
                    txtFullName.Text = "";
                    txtEmail.Text = "";
                    txtPhone.Text = "";
                    txtPassword.Text = "";
                    txtConfirmPassword.Text = "";
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text =
                    "An error occurred: " + ex.Message;
            }
        }
    }
}
