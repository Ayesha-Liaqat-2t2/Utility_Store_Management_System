
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Utility_Store_Management_System
{
    public partial class ManageOrders : System.Web.UI.Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings["UtilityStoreDB"]
            .ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        private void LoadOrders()
        {
            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(
                @"SELECT OrderID, CustomerName, Phone,
                         OrderDate, TotalAmount, OrderStatus
                  FROM dbo.Orders
                  ORDER BY OrderDate DESC", con))
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvOrders.DataSource = dt;
                gvOrders.DataBind();
            }
        }


        protected void gvOrders_RowCommand(
           object sender, GridViewCommandEventArgs e)
        {
            int orderID;

            if (!int.TryParse(
                Convert.ToString(e.CommandArgument), out orderID))
            {
                return;
            }

            if (e.CommandName == "UpdateStatus")
            {
                UpdateOrderStatus(orderID);
            }
            else if (e.CommandName == "ViewBill")
            {
                ViewBill(orderID);
            }
        }



        private void UpdateOrderStatus(int orderID)
        {
            string[] allowedStatuses =
            {
        "Pending", "Processing", "Shipped",
        "Delivered", "Cancelled"
    };

            string currentStatus;

            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT OrderStatus FROM dbo.Orders WHERE OrderID=@OrderID", con))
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

            string options = string.Join(", ", allowedStatuses);
            string safeCurrentStatus =
                System.Web.HttpUtility.JavaScriptStringEncode(currentStatus);

            string script = @"
(function () {
    var status = prompt(
        'Enter new status (" + options + @")',
        '" + safeCurrentStatus + @"'
    );

    if (status === null) return;

    status = status.trim();

    var allowed = " +
                new System.Web.Script.Serialization.JavaScriptSerializer()
                    .Serialize(allowedStatuses) + @";

    if (!allowed.some(function (s) {
        return s.toLowerCase() === status.toLowerCase();
    })) {
        alert('Invalid status. Please enter one of the listed statuses.');
        return;
    }

    status = allowed.find(function (s) {
        return s.toLowerCase() === status.toLowerCase();
    });

    document.getElementById('" + hfStatusOrderID.ClientID + @"').value =
        '" + orderID + @"';

    document.getElementById('" + hfNewOrderStatus.ClientID + @"').value =
        status;

    document.getElementById('" + btnSaveOrderStatus.ClientID + @"').click();
})();";

            ClientScript.RegisterStartupScript(
                this.GetType(),
                "ChooseOrderStatus",
                script,
                true);
        }
        private void ViewBill(int orderID)
        {
            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(
                @"SELECT OrderID, ProductName, Price,
                         Quantity, Subtotal
                  FROM dbo.OrderDetails
                  WHERE OrderID = @OrderID", con))
            {
                cmd.Parameters.Add(
                    "@OrderID", SqlDbType.Int).Value = orderID;

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count == 0)
                    {
                        ShowMessage(
                            "No bill details were found for this order.", false);
                        return;
                    }

                    Session["StaffBillDetails"] = dt;
                    Session["StaffBillOrderID"] = orderID;

                    Response.Redirect("OrderBill.aspx");
                }
            }
        }

        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = success
                ? "d-block mb-3 text-success"
                : "d-block mb-3 text-danger";
     
       }


        protected void btnSaveOrderStatus_Click(
    object sender, EventArgs e)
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
        "Pending", "Processing", "Shipped",
        "Delivered", "Cancelled"
    };

            if (Array.IndexOf(allowedStatuses, newStatus) < 0)
            {
                ShowMessage("Invalid order status.", false);
                return;
            }

            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(
                @"UPDATE dbo.Orders
          SET OrderStatus = @OrderStatus
          WHERE OrderID = @OrderID", con))
            {
                cmd.Parameters.Add(
                    "@OrderStatus", SqlDbType.NVarChar, 50).Value = newStatus;

                cmd.Parameters.Add(
                    "@OrderID", SqlDbType.Int).Value = orderID;

                con.Open();

                int rowsAffected = cmd.ExecuteNonQuery();

                if (rowsAffected > 0)
                {
                    LoadOrders();
                    ShowMessage("Order status updated successfully.", true);
                }
                else
                {
                    ShowMessage("Order not found.", false);
                }
            }
        }

    }




}
