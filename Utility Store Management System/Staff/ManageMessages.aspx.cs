
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

namespace Utility_Store_Management_System.Staff
{
    public partial class ManageMessages : Page
    {
        private readonly string connectionString =
            ConfigurationManager
            .ConnectionStrings["UtilityStoreDB"]
            .ConnectionString;

        private int SelectedMessageID
        {
            get
            {
                return ViewState["SelectedMessageID"] == null
                    ? 0
                    : Convert.ToInt32(ViewState["SelectedMessageID"]);
            }
            set
            {
                ViewState["SelectedMessageID"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["StaffID"] == null)
            {
                Response.Redirect("~/Staff/StaffLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadMessages();
            }
        }

        private void LoadMessages(string search = "")
        {
            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT ContactMessageID, FullName, Email,
                           Subject, SubmittedAt, Status
                    FROM dbo.ContactMessages";

                if (!string.IsNullOrWhiteSpace(search))
                {
                    query += @"
                        WHERE FullName LIKE @Search
                           OR Email LIKE @Search
                           OR Subject LIKE @Search";
                }

                query += " ORDER BY SubmittedAt DESC";

                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    if (!string.IsNullOrWhiteSpace(search))
                    {
                        cmd.Parameters.Add(
                            "@Search", SqlDbType.NVarChar, 200
                        ).Value = "%" + search.Trim() + "%";
                    }

                    using (SqlDataAdapter da =
                        new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvMessages.DataSource = dt;
                        gvMessages.DataBind();

                        lblListMessage.Text =
                            dt.Rows.Count == 0
                            ? "No messages found."
                            : "";
                    }
                }
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            pnlMessageDetails.Visible = false;
            LoadMessages(txtSearch.Text.Trim());
        }

        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            pnlMessageDetails.Visible = false;
            LoadMessages();
        }

        protected void gvMessages_SelectedIndexChanged(
            object sender, EventArgs e)
        {
            int id = Convert.ToInt32(
                gvMessages.SelectedDataKey.Value);

            LoadMessageDetails(id);
        }

        private void LoadMessageDetails(int id)
        {
            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT ContactMessageID, FullName, Email,
                           Subject, Message, SubmittedAt, Status
                    FROM dbo.ContactMessages
                    WHERE ContactMessageID = @ID";

                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    cmd.Parameters.Add(
                        "@ID", SqlDbType.Int).Value = id;

                    con.Open();

                    using (SqlDataReader reader =
                        cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            SelectedMessageID = id;

                            lblCustomerName.Text =
                                reader["FullName"].ToString();

                            lblCustomerEmail.Text =
                                reader["Email"].ToString();

                            lblSubject.Text =
                                reader["Subject"].ToString();

                            lblSubmittedAt.Text =
                                Convert.ToDateTime(
                                    reader["SubmittedAt"]
                                ).ToString("dd MMM yyyy hh:mm tt");

                            litCustomerMessage.Text =
                                HttpUtility.HtmlEncode(
                                    reader["Message"].ToString()
                                );

                            string email =
                                reader["Email"].ToString();

                            string subject =
                                reader["Subject"].ToString();

                            string mailto =
                                "mailto:" + Uri.EscapeDataString(email) +
                                "?subject=" +
                                Uri.EscapeDataString(
                                    "Re: " + subject);

                            lnkReplyEmail.NavigateUrl = mailto;

                            string status =
                                reader["Status"].ToString();

                            if (ddlStatus.Items.FindByValue(status) != null)
                            {
                                ddlStatus.SelectedValue = status;
                            }

                            pnlMessageDetails.Visible = true;
                            lblUpdateMessage.Text = "";
                        }
                        else
                        {
                            pnlMessageDetails.Visible = false;
                            lblListMessage.Text =
                                "The selected message could not be found.";
                        }
                    }
                }
            }
        }

        protected void btnUpdateStatus_Click(
            object sender, EventArgs e)
        {
            if (SelectedMessageID <= 0)
                return;

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                string query = @"
                    UPDATE dbo.ContactMessages
                    SET Status = @Status
                    WHERE ContactMessageID = @ID";

                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    cmd.Parameters.Add(
                        "@Status", SqlDbType.NVarChar, 30
                    ).Value = ddlStatus.SelectedValue;

                    cmd.Parameters.Add(
                        "@ID", SqlDbType.Int
                    ).Value = SelectedMessageID;

                    con.Open();

                    int rows = cmd.ExecuteNonQuery();

                    if (rows > 0)
                    {
                        lblUpdateMessage.Text =
                            "Message status updated successfully.";

                        lblUpdateMessage.ForeColor =
                            System.Drawing.Color.Green;

                        LoadMessages(txtSearch.Text.Trim());
                        LoadMessageDetails(SelectedMessageID);
                    }
                    else
                    {
                        lblUpdateMessage.Text =
                            "Unable to update message status.";

                        lblUpdateMessage.ForeColor =
                            System.Drawing.Color.Red;
                    }
                }
            }
        }
    }
}
