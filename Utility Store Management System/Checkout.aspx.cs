using System;
using System.Data;
using System.Data.SqlClient;


namespace Utility_Store_Management_System
{
    public partial class Checkout : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=DESKTOP-79NL4NA\SQLEXPRESS;
              Initial Catalog=UtilityStoreDB;
              Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCheckout();
            }
        }

        private void LoadCheckout()
        {
            if (Session["Cart"] == null)
            {
                Response.Redirect("Cart.aspx");
                return;
            }

            DataTable cart =
                (DataTable)Session["Cart"];

            if (cart.Rows.Count == 0)
            {
                Response.Redirect("Cart.aspx");
                return;
            }

            rptCheckout.DataSource = cart;
            rptCheckout.DataBind();

            decimal total = 0;

            foreach (DataRow row in cart.Rows)
            {
                decimal price =
                    Convert.ToDecimal(
                        row["DiscountedPrice"]);

                int quantity =
                    Convert.ToInt32(
                        row["Quantity"]);

                total += price * quantity;
            }

            lblCheckoutTotal.Text =
                "Rs. " + total.ToString("N2");
        }


        protected void btnPlaceOrder_Click(
            object sender,
            EventArgs e)
        {
            // Validate customer information

            if (string.IsNullOrWhiteSpace(
                txtCustomerName.Text))
            {
                Response.Write(
                    "<script>alert('Please enter your name.');</script>");
                return;
            }

            if (string.IsNullOrWhiteSpace(
                txtPhone.Text))
            {
                Response.Write(
                    "<script>alert('Please enter your phone number.');</script>");
                return;
            }

            if (string.IsNullOrWhiteSpace(
                txtAddress.Text))
            {
                Response.Write(
                    "<script>alert('Please enter your delivery address.');</script>");
                return;
            }


            // Check cart

            if (Session["Cart"] == null)
            {
                Response.Redirect("Cart.aspx");
                return;
            }

            DataTable cart =
                (DataTable)Session["Cart"];

            if (cart.Rows.Count == 0)
            {
                Response.Redirect("Cart.aspx");
                return;
            }


            decimal totalAmount = 0;

            foreach (DataRow row in cart.Rows)
            {
                decimal price =
                    Convert.ToDecimal(
                        row["DiscountedPrice"]);

                int quantity =
                    Convert.ToInt32(
                        row["Quantity"]);

                totalAmount +=
                    price * quantity;
            }


            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                con.Open();

                SqlTransaction transaction =
                    con.BeginTransaction();

                try
                {
                    // 1. Insert Order

                    string orderQuery = @"
                        INSERT INTO Orders
                        (
                            CustomerName,
                            Phone,
                            Address,
                            TotalAmount,
                            OrderStatus
                        )
                        VALUES
                        (
                            @CustomerName,
                            @Phone,
                            @Address,
                            @TotalAmount,
                            'Pending'
                        );

                        SELECT SCOPE_IDENTITY();";

                    int orderID;

                    using (SqlCommand cmd =
                        new SqlCommand(
                            orderQuery,
                            con,
                            transaction))
                    {
                        cmd.Parameters.AddWithValue(
                            "@CustomerName",
                            txtCustomerName.Text.Trim());

                        cmd.Parameters.AddWithValue(
                            "@Phone",
                            txtPhone.Text.Trim());

                        cmd.Parameters.AddWithValue(
                            "@Address",
                            txtAddress.Text.Trim());

                        cmd.Parameters.AddWithValue(
                            "@TotalAmount",
                            totalAmount);

                        orderID =
                            Convert.ToInt32(
                                cmd.ExecuteScalar());
                    }


                    // 2. Insert Order Details
                    // 3. Reduce Product Stock

                    foreach (DataRow row in cart.Rows)
                    {
                        int productID =
                            Convert.ToInt32(
                                row["ProductID"]);

                        string productName =
                            row["ProductName"].ToString();

                        decimal price =
                            Convert.ToDecimal(
                                row["DiscountedPrice"]);

                        int quantity =
                            Convert.ToInt32(
                                row["Quantity"]);

                        decimal subtotal =
                            price * quantity;


                        // Check stock again

                        string stockQuery = @"
                            SELECT Quantity
                            FROM Product
                            WHERE ProductID = @ProductID";

                        int availableStock;

                        using (SqlCommand stockCmd =
                            new SqlCommand(
                                stockQuery,
                                con,
                                transaction))
                        {
                            stockCmd.Parameters.AddWithValue(
                                "@ProductID",
                                productID);

                            object result =
                                stockCmd.ExecuteScalar();

                            if (result == null)
                            {
                                throw new Exception(
                                    "Product not found.");
                            }

                            availableStock =
                                Convert.ToInt32(result);
                        }


                        if (quantity > availableStock)
                        {
                            throw new Exception(
                                "Not enough stock for " +
                                productName);
                        }


                        // Insert OrderDetails

                        string detailQuery = @"
                            INSERT INTO OrderDetails
                            (
                                OrderID,
                                ProductID,
                                ProductName,
                                Price,
                                Quantity,
                                Subtotal
                            )
                            VALUES
                            (
                                @OrderID,
                                @ProductID,
                                @ProductName,
                                @Price,
                                @Quantity,
                                @Subtotal
                            )";

                        using (SqlCommand detailCmd =
                            new SqlCommand(
                                detailQuery,
                                con,
                                transaction))
                        {
                            detailCmd.Parameters.AddWithValue(
                                "@OrderID",
                                orderID);

                            detailCmd.Parameters.AddWithValue(
                                "@ProductID",
                                productID);

                            detailCmd.Parameters.AddWithValue(
                                "@ProductName",
                                productName);

                            detailCmd.Parameters.AddWithValue(
                                "@Price",
                                price);

                            detailCmd.Parameters.AddWithValue(
                                "@Quantity",
                                quantity);

                            detailCmd.Parameters.AddWithValue(
                                "@Subtotal",
                                subtotal);

                            detailCmd.ExecuteNonQuery();
                        }


                        // Reduce stock

                        string updateStockQuery = @"
                            UPDATE Product
                            SET Quantity = Quantity - @Quantity
                            WHERE ProductID = @ProductID";

                        using (SqlCommand stockUpdateCmd =
                            new SqlCommand(
                                updateStockQuery,
                                con,
                                transaction))
                        {
                            stockUpdateCmd.Parameters.AddWithValue(
                                "@Quantity",
                                quantity);

                            stockUpdateCmd.Parameters.AddWithValue(
                                "@ProductID",
                                productID);

                            stockUpdateCmd.ExecuteNonQuery();
                        }
                    }


                    transaction.Commit();


                    // Clear cart

                    Session["Cart"] = null;


                    // Show Order ID

                    lblOrderID.Text =
                        "#" + orderID.ToString();


                    // Show success message

                    pnlOrderSuccess.Visible = true;


                    // Hide Place Order button

                    btnPlaceOrder.Visible = false;
                }
                catch (Exception ex)
                {
                    transaction.Rollback();

                    Response.Write(
                        "<script>alert('" +
                        ex.Message.Replace("'", "\\'") +
                        "');</script>");
                }
            }
        }
    }
}