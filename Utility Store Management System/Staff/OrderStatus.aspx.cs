
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Utility_Store_Management_System
{
    public partial class OrderStatus : System.Web.UI.Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings["UtilityStoreDB"]
            .ConnectionString;

        private int CurrentOrderID
        {
            get
            {
                int id;
                return int.TryParse(
                    Request.QueryString["OrderID"], out id) ? id : 0;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (CurrentOrderID <= 0)
                {
                    ShowMessage(
                        "Please select an order from Manage Customer Orders.",
                        false);
                    return;
                }

                LoadOrder();
            }
        }

        private void LoadOrder()
        {
            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(@"
                SELECT OrderID, CustomerName, Phone, OrderDate,
                       TotalAmount, OrderStatus
                FROM dbo.Orders
                WHERE OrderID = @OrderID", con))
            {
                cmd.Parameters.Add(
                    "@OrderID", SqlDbType.Int).Value = CurrentOrderID;

                con.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (!reader.Read())
                    {
                        ShowMessage("Order not found.", false);
                        return;
                    }

                    lblOrderID.Text = reader["OrderID"].ToString();
                    lblCustomerName.Text =
                        reader["CustomerName"].ToString();
                    lblPhone.Text = reader["Phone"].ToString();

                    lblOrderDate.Text =
                        Convert.ToDateTime(reader["OrderDate"])
                        .ToString("dd-MMM-yyyy");

                    lblTotalAmount.Text =
                        Convert.ToDecimal(reader["TotalAmount"])
                        .ToString("N2");

                    string status = reader["OrderStatus"].ToString();

                    lblCurrentStatus.Text = status;

                    if (ddlStatus.Items.FindByValue(status) != null)
                    {
                        ddlStatus.SelectedValue = status;
                    }
                    else
                    {
                        ShowMessage(
                            "The existing status does not match the available options.",
                            false);
                        return;
                    }
                }
            }

            pnlOrder.Visible = true;
        }

        protected void btnUpdateStatus_Click(object sender, EventArgs e)
        {
            if (CurrentOrderID <= 0)
            {
                ShowMessage("Invalid order ID.", false);
                return;
            }

            string status = ddlStatus.SelectedValue;

            string[] allowedStatuses =
            {
                "Pending", "Processing", "Shipped",
                "Delivered", "Cancelled"
            };

            if (Array.IndexOf(allowedStatuses, status) < 0)
            {
                ShowMessage("Invalid order status.", false);
                return;
            }

            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(@"
                UPDATE dbo.Orders
                SET OrderStatus = @OrderStatus
                WHERE OrderID = @OrderID", con))
            {
                cmd.Parameters.Add(
                    "@OrderStatus", SqlDbType.NVarChar, 50).Value = status;

                cmd.Parameters.Add(
                    "@OrderID", SqlDbType.Int).Value = CurrentOrderID;

                con.Open();

                int rows = cmd.ExecuteNonQuery();

                if (rows == 0)
                {
                    ShowMessage("Order not found.", false);
                    return;
                }
            }

            LoadOrder();
            ShowMessage("Order status updated successfully.", true);
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageOrders.aspx");
        }

        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = success
                ? "d-block mb-3 text-success"
                : "d-block mb-3 text-danger";
        }
    }
}
