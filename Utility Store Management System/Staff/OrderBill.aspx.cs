
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Utility_Store_Management_System
{
    public partial class OrderBill : System.Web.UI.Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings["UtilityStoreDB"]
            .ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadBill();
            }
        }

        private void LoadBill()
        {
            object sessionOrderID = Session["StaffBillOrderID"];

            if (sessionOrderID == null)
            {
                ShowMessage(
                    "Please open a bill from the Manage Orders page.",
                    false);
                return;
            }

            int orderID;

            if (!int.TryParse(
                Convert.ToString(sessionOrderID), out orderID))
            {
                ShowMessage("Invalid order ID.", false);
                return;
            }

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                string orderQuery = @"
                    SELECT OrderID, CustomerName, Phone, Address,
                           OrderDate, TotalAmount, OrderStatus
                    FROM dbo.Orders
                    WHERE OrderID = @OrderID";

                using (SqlCommand cmd =
                    new SqlCommand(orderQuery, con))
                {
                    cmd.Parameters.Add(
                        "@OrderID", SqlDbType.Int).Value = orderID;

                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        if (!reader.Read())
                        {
                            ShowMessage("Order not found.", false);
                            return;
                        }

                        lblOrderID.Text =
                            Convert.ToString(reader["OrderID"]);

                        lblCustomerName.Text =
                            Convert.ToString(reader["CustomerName"]);

                        lblPhone.Text =
                            Convert.ToString(reader["Phone"]);

                        lblAddress.Text =
                            Convert.ToString(reader["Address"]);

                        lblOrderDate.Text =
                            Convert.ToDateTime(reader["OrderDate"])
                            .ToString("dd-MMM-yyyy");

                        lblOrderStatus.Text =
                            Convert.ToString(reader["OrderStatus"]);

                        lblTotalAmount.Text =
                            Convert.ToDecimal(reader["TotalAmount"])
                            .ToString("N2");
                    }
                }

                string detailsQuery = @"
                    SELECT ProductName, Price, Quantity, Subtotal
                    FROM dbo.OrderDetails
                    WHERE OrderID = @OrderID";

                using (SqlCommand cmd =
                    new SqlCommand(detailsQuery, con))
                {
                    cmd.Parameters.Add(
                        "@OrderID", SqlDbType.Int).Value = orderID;

                    using (SqlDataAdapter da =
                        new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        if (dt.Rows.Count == 0)
                        {
                            ShowMessage(
                                "No product details were found for this bill.",
                                false);
                            return;
                        }

                        gvBillDetails.DataSource = dt;
                        gvBillDetails.DataBind();
                    }
                }
            }

            pnlBill.Visible = true;
            lblMessage.Text = "";
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("ManageOrders.aspx");
        }

        private void ShowMessage(string message, bool success)
        {
            pnlBill.Visible = false;
            lblMessage.Text = message;
            lblMessage.CssClass = success
                ? "d-block mb-3 text-success"
                : "d-block mb-3 text-danger";
        }
    }
}
