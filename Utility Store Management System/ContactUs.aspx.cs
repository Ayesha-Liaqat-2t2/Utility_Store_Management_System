
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Utility_Store_Management_System
{
    public partial class ContactUs : Page
    {
        private readonly string connectionString =
            ConfigurationManager
            .ConnectionStrings["UtilityStoreDB"]
            .ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSendMessage_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
                return;

            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string subject = txtSubject.Text.Trim();
            string message = txtUserMessage.Text.Trim();

            if (fullName.Length > 100 ||
                email.Length > 150 ||
                subject.Length > 200 ||
                string.IsNullOrWhiteSpace(message))
            {
                lblMessage.Text = "Please check your entered information.";
                lblMessage.ForeColor =
                    System.Drawing.Color.Red;
                return;
            }

            try
            {
                using (SqlConnection con =
                    new SqlConnection(connectionString))
                {
                    string query = @"
                        INSERT INTO dbo.ContactMessages
                        (FullName, Email, Subject, Message)
                        VALUES
                        (@FullName, @Email, @Subject, @Message)";

                    using (SqlCommand cmd =
                        new SqlCommand(query, con))
                    {
                        cmd.Parameters.Add(
                            "@FullName", SqlDbType.NVarChar, 100
                        ).Value = fullName;

                        cmd.Parameters.Add(
                            "@Email", SqlDbType.NVarChar, 150
                        ).Value = email;

                        cmd.Parameters.Add(
                            "@Subject", SqlDbType.NVarChar, 200
                        ).Value = subject;

                        cmd.Parameters.Add(
                            "@Message", SqlDbType.NVarChar, -1
                        ).Value = message;

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                lblMessage.Text =
                    "Thank you! Your message has been submitted successfully.";

                lblMessage.ForeColor =
                    System.Drawing.Color.Green;

                txtFullName.Text = "";
                txtEmail.Text = "";
                txtSubject.Text = "";
                txtUserMessage.Text = "";
            }
            catch (Exception)
            {
                lblMessage.Text =
                    "Unable to submit your message right now. Please try again.";

                lblMessage.ForeColor =
                    System.Drawing.Color.Red;
            }
        }
    }
}
