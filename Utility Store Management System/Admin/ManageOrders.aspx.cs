
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Utility_Store_Management_System.Admin
{
    public partial class ManageOrders : Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings["UtilityStoreDB"].ConnectionString;

        private string CustomerNameFilter
        {
            get { return Request.QueryString["name"] ?? ""; }
        }

        private string CustomerPhoneFilter
        {
            get { return Request.QueryString["phone"] ?? ""; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminID"] == null)
            {
                Response.Redirect("~/Admin/AdminLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                if (!string.IsNullOrWhiteSpace(CustomerNameFilter))
                {
                    lblCustomerFilter.Text =
                        "Orders for: " +
                        Server.HtmlEncode(CustomerNameFilter) +
                        " (" +
                        Server.HtmlEncode(CustomerPhoneFilter) + ")";
                }
                else
                {
                    lblCustomerFilter.Text = "Showing all customer orders";
                }

                BindOrders("");
            }
        }

        private void BindOrders(string searchText)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(@"
                    SELECT OrderID, CustomerName, Phone, Address,
                           OrderDate, TotalAmount, OrderStatus
                    FROM dbo.Orders
                    WHERE
                        (
                            @CustomerName = ''
                            OR
                            (
                                LTRIM(RTRIM(CustomerName)) = @CustomerName
                                AND ISNULL(LTRIM(RTRIM(Phone)), '') = @CustomerPhone
                            )
                        )
                        AND
                        (
                            @Search = ''
                            OR CAST(OrderID AS NVARCHAR(20)) LIKE @Pattern
                            OR CustomerName LIKE @Pattern
                            OR Phone LIKE @Pattern
                        )
                    ORDER BY OrderDate DESC", con))
                {
                    cmd.Parameters.Add("@CustomerName", SqlDbType.NVarChar, 100).Value =
                        CustomerNameFilter.Trim();

                    cmd.Parameters.Add("@CustomerPhone", SqlDbType.NVarChar, 30).Value =
                        CustomerPhoneFilter.Trim();

                    cmd.Parameters.Add("@Search", SqlDbType.NVarChar, 100).Value =
                        searchText;

                    cmd.Parameters.Add("@Pattern", SqlDbType.NVarChar, 202).Value =
                        "%" + searchText + "%";

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        gvOrders.DataSource = dt;
                        gvOrders.DataBind();

                        lblMessage.Text = "Total orders found: " + dt.Rows.Count;
                        lblMessage.CssClass = "d-block mb-3 text-success";
                    }
                }
            }
            catch (Exception)
            {
                gvOrders.DataSource = null;
                gvOrders.DataBind();
                ShowMessage("Unable to load orders. Please try again.", false);
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindOrders(txtSearch.Text.Trim());
        }

        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Admin/ManageOrders.aspx");
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "UpdateStatus")
            {
                int orderID;

                if (!int.TryParse(Convert.ToString(e.CommandArgument), out orderID))
                {
                    ShowMessage("Invalid order ID.", false);
                    return;
                }

                UpdateOrderStatus(orderID);
            }
        }

        private void UpdateOrderStatus(int orderID)
        {
            string[] allowedStatuses =
            {
                "Pending", "Processing", "Shipped", "Delivered", "Cancelled"
            };

            string currentStatus;

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT OrderStatus FROM dbo.Orders WHERE OrderID = @OrderID", con))
            {
                cmd.Parameters.Add("@OrderID", SqlDbType.Int).Value = orderID;

                con.Open();
                object result = cmd.ExecuteScalar();

                if (result == null || result == DBNull.Value)
                {
                    ShowMessage("Order not found.", false);
                    return;
                }

                currentStatus = result.ToString();
            }

            string safeCurrentStatus =
                HttpUtility.JavaScriptStringEncode(currentStatus);

            string allowedJson =
                new System.Web.Script.Serialization.JavaScriptSerializer()
                .Serialize(allowedStatuses);

            string script = @"
                (function () {
                    var status = prompt(
                        'Enter new status (Pending, Processing, Shipped, Delivered, Cancelled)',
                        '" + safeCurrentStatus + @"'
                    );

                    if (status === null) return;

                    status = status.trim();

                    var allowed = " + allowedJson + @";

                    var selected = allowed.find(function (s) {
                        return s.toLowerCase() === status.toLowerCase();
                    });

                    if (!selected) {
                        alert('Invalid status. Please enter one of the listed statuses.');
                        return;
                    }

                    document.getElementById('" + hfStatusOrderID.ClientID + @"').value =
                        '" + orderID + @"';

                    document.getElementById('" + hfNewOrderStatus.ClientID + @"').value =
                        selected;

                    document.getElementById('" + btnSaveOrderStatus.ClientID + @"').click();
                })();";

            ClientScript.RegisterStartupScript(
                this.GetType(), "ChooseAdminOrderStatus", script, true);
        }

        protected void btnSaveOrderStatus_Click(object sender, EventArgs e)
        {
            int orderID;

            if (!int.TryParse(hfStatusOrderID.Value, out orderID))
            {
                ShowMessage("Invalid order ID.", false);
                return;
            }

            string newStatus = hfNewOrderStatus.Value;

            string[] allowedStatuses =
            {
                "Pending", "Processing", "Shipped", "Delivered", "Cancelled"
            };

            if (Array.IndexOf(allowedStatuses, newStatus) < 0)
            {
                ShowMessage("Invalid order status.", false);
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(@"
                    UPDATE dbo.Orders
                    SET OrderStatus = @OrderStatus
                    WHERE OrderID = @OrderID", con))
                {
                    cmd.Parameters.Add("@OrderStatus", SqlDbType.NVarChar, 50).Value =
                        newStatus;

                    cmd.Parameters.Add("@OrderID", SqlDbType.Int).Value = orderID;

                    con.Open();

                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        BindOrders(txtSearch.Text.Trim());
                        ShowMessage("Order status updated successfully.", true);
                    }
                    else
                    {
                        ShowMessage("Order not found.", false);
                    }
                }
            }
            catch (Exception)
            {
                ShowMessage("Unable to update order status. Please try again.", false);
            }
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
