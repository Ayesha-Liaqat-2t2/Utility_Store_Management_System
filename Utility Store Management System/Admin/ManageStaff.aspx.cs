
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Utility_Store_Management_System.Admin
{
    public partial class ManageStaff : Page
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
                BindStaff("");
            }
        }

        // Create a new staff account
        protected void btnAddStaff_Click(object sender, EventArgs e)
        {
            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string password = txtPassword.Text;

            if (string.IsNullOrWhiteSpace(fullName) ||
                string.IsNullOrWhiteSpace(email) ||
                string.IsNullOrWhiteSpace(password))
            {
                lblMessage.Text =
                    "Please enter the staff name, email, and password.";
                return;
            }

            if (password.Length > 256)
            {
                lblMessage.Text =
                    "Password cannot exceed 256 characters.";
                return;
            }

            try
            {
                using (SqlConnection con =
                    new SqlConnection(connectionString))
                {
                    con.Open();

                    // Prevent duplicate email addresses
                    string checkQuery = @"
                        SELECT COUNT(*)
                        FROM dbo.Staff
                        WHERE LTRIM(RTRIM(Email)) = @Email";

                    using (SqlCommand checkCmd =
                        new SqlCommand(checkQuery, con))
                    {
                        checkCmd.Parameters.Add(
                            "@Email", SqlDbType.NVarChar, 100).Value =
                            email;

                        int count = Convert.ToInt32(
                            checkCmd.ExecuteScalar());

                        if (count > 0)
                        {
                            lblMessage.Text =
                                "This email is already registered.";
                            return;
                        }
                    }

                    string insertQuery = @"
                        INSERT INTO dbo.Staff
                            (FullName, Email, PhoneNumber,
                             [Password], CreatedDate)
                        VALUES
                            (@FullName, @Email, @PhoneNumber,
                             @Password, GETDATE())";

                    using (SqlCommand cmd =
                        new SqlCommand(insertQuery, con))
                    {
                        cmd.Parameters.Add(
                            "@FullName", SqlDbType.NVarChar, 100).Value =
                            fullName;

                        cmd.Parameters.Add(
                            "@Email", SqlDbType.NVarChar, 100).Value =
                            email;

                        cmd.Parameters.Add(
                            "@PhoneNumber", SqlDbType.NVarChar, 20).Value =
                            string.IsNullOrWhiteSpace(phone)
                                ? (object)DBNull.Value
                                : phone;

                        cmd.Parameters.Add(
                            "@Password", SqlDbType.NVarChar, 256).Value =
                            password;

                        cmd.ExecuteNonQuery();
                    }
                }

                lblMessage.Text =
                    "Staff account created successfully. " +
                    "You can now provide the login credentials to the staff member.";

                txtFullName.Text = "";
                txtEmail.Text = "";
                txtPhone.Text = "";
                txtPassword.Text = "";

                BindStaff(txtSearch.Text.Trim());
            }
            catch (Exception)
            {
                lblMessage.Text =
                    "Unable to create the staff account. " +
                    "Please check the database configuration and try again.";
            }
        }

        // Load staff records and optionally filter them
        private void BindStaff(string searchText)
        {
            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT StaffID, FullName, Email,
                           PhoneNumber, CreatedDate
                    FROM dbo.Staff
                    WHERE
                        @Search = ''
                        OR FullName LIKE @Pattern
                        OR Email LIKE @Pattern
                        OR PhoneNumber LIKE @Pattern
                    ORDER BY StaffID DESC";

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

                        gvStaff.DataSource = dt;
                        gvStaff.DataBind();
                    }
                }
            }
        }

        // Search staff
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            gvStaff.EditIndex = -1;
            BindStaff(txtSearch.Text.Trim());
        }

        // Show all staff
        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            gvStaff.EditIndex = -1;
            BindStaff("");
        }

        // Enter edit mode
        protected void gvStaff_RowEditing(
            object sender, GridViewEditEventArgs e)
        {
            gvStaff.EditIndex = e.NewEditIndex;
            BindStaff(txtSearch.Text.Trim());
        }

        // Cancel editing
        protected void gvStaff_RowCancelingEdit(
            object sender, GridViewCancelEditEventArgs e)
        {
            gvStaff.EditIndex = -1;
            BindStaff(txtSearch.Text.Trim());
        }

        // Save staff changes
        protected void gvStaff_RowUpdating(
            object sender, GridViewUpdateEventArgs e)
        {
            int staffID = Convert.ToInt32(
                gvStaff.DataKeys[e.RowIndex].Value);

            string fullName = Convert.ToString(
                e.NewValues["FullName"]).Trim();

            string email = Convert.ToString(
                e.NewValues["Email"]).Trim();

            string phone = Convert.ToString(
                e.NewValues["PhoneNumber"]);

            if (string.IsNullOrWhiteSpace(fullName) ||
                string.IsNullOrWhiteSpace(email))
            {
                e.Cancel = true;
                lblMessage.Text =
                    "Staff name and email cannot be empty.";
                return;
            }

            try
            {
                using (SqlConnection con =
                    new SqlConnection(connectionString))
                {
                    con.Open();

                    string duplicateQuery = @"
                        SELECT COUNT(*)
                        FROM dbo.Staff
                        WHERE LTRIM(RTRIM(Email)) = @Email
                          AND StaffID <> @StaffID";

                    using (SqlCommand checkCmd =
                        new SqlCommand(duplicateQuery, con))
                    {
                        checkCmd.Parameters.Add(
                            "@Email", SqlDbType.NVarChar, 100).Value =
                            email;

                        checkCmd.Parameters.Add(
                            "@StaffID", SqlDbType.Int).Value =
                            staffID;

                        if (Convert.ToInt32(
                            checkCmd.ExecuteScalar()) > 0)
                        {
                            e.Cancel = true;
                            lblMessage.Text =
                                "Another staff account already uses this email.";
                            return;
                        }
                    }

                    string updateQuery = @"
                        UPDATE dbo.Staff
                        SET FullName = @FullName,
                            Email = @Email,
                            PhoneNumber = @PhoneNumber
                        WHERE StaffID = @StaffID";

                    using (SqlCommand cmd =
                        new SqlCommand(updateQuery, con))
                    {
                        cmd.Parameters.Add(
                            "@FullName", SqlDbType.NVarChar, 100).Value =
                            fullName;

                        cmd.Parameters.Add(
                            "@Email", SqlDbType.NVarChar, 100).Value =
                            email;

                        cmd.Parameters.Add(
                            "@PhoneNumber", SqlDbType.NVarChar, 20).Value =
                            string.IsNullOrWhiteSpace(phone)
                                ? (object)DBNull.Value
                                : phone.Trim();

                        cmd.Parameters.Add(
                            "@StaffID", SqlDbType.Int).Value =
                            staffID;

                        cmd.ExecuteNonQuery();
                    }
                }

                gvStaff.EditIndex = -1;
                lblMessage.Text = "Staff details updated successfully.";
                BindStaff(txtSearch.Text.Trim());
            }
            catch (Exception)
            {
                e.Cancel = true;
                lblMessage.Text =
                    "Unable to update staff details. Please try again.";
            }
        }
    }
}
