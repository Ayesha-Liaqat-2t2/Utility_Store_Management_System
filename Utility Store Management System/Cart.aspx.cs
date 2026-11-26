using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;


namespace Utility_Store_Management_System
{
    public partial class Cart : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=DESKTOP-79NL4NA\SQLEXPRESS;
              Initial Catalog=UtilityStoreDB;
              Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCart();
                LoadCartCount();
            }
        }

        private void LoadCart()
        {
            if (Session["Cart"] == null)
            {
                lblEmptyCart.Visible = true;
                lblTotal.Text = "Rs. 0.00";
                return;
            }

            DataTable cart =
                (DataTable)Session["Cart"];

            if (cart.Rows.Count == 0)
            {
                lblEmptyCart.Visible = true;
                lblTotal.Text = "Rs. 0.00";
                return;
            }

            rptCart.DataSource = cart;
            rptCart.DataBind();

            lblEmptyCart.Visible = false;

            decimal total = 0;

            foreach (DataRow row in cart.Rows)
            {
                decimal price =
                    Convert.ToDecimal(row["DiscountedPrice"]);

                int quantity =
                    Convert.ToInt32(row["Quantity"]);

                total += price * quantity;
            }

            lblTotal.Text =
                "Rs. " + total.ToString("N2");
        }

       
        private void LoadCartCount()
        {
            int cartCount = 0;

            if (Session["Cart"] != null)
            {
                DataTable cart =
                    (DataTable)Session["Cart"];

                foreach (DataRow row in cart.Rows)
                {
                    cartCount +=
                        Convert.ToInt32(row["Quantity"]);
                }
            }

            
        }


        protected void btnCheckout_Click(
    object sender,
    EventArgs e)
        {
            if (Session["Cart"] == null)
            {
                return;
            }

            DataTable cart =
                (DataTable)Session["Cart"];

            if (cart.Rows.Count == 0)
            {
                return;
            }

            Response.Redirect("Checkout.aspx");
        }





        protected void rptCart_ItemCommand(
            object source,
            System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (Session["Cart"] == null)
            {
                return;
            }

            DataTable cart =
                (DataTable)Session["Cart"];

            int productID =
                Convert.ToInt32(e.CommandArgument);

            DataRow[] rows =
                cart.Select("ProductID = " + productID);

            if (rows.Length == 0)
            {
                return;
            }

            DataRow row = rows[0];

            int currentQuantity =
                Convert.ToInt32(row["Quantity"]);

            // DECREASE QUANTITY
            if (e.CommandName == "Decrease")
            {
                if (currentQuantity > 1)
                {
                    row["Quantity"] =
                        currentQuantity - 1;
                }
            }

            // INCREASE QUANTITY
            else if (e.CommandName == "Increase")
            {
                int availableStock =
                    GetAvailableStock(productID);

                if (currentQuantity < availableStock)
                {
                    row["Quantity"] =
                        currentQuantity + 1;
                }
                else
                {
                    Response.Write(
                        "<script>alert('You have reached the available stock quantity.');</script>"
                    );
                }
            }

            // REMOVE ITEM
            else if (e.CommandName == "Remove")
            {
                cart.Rows.Remove(row);
            }

            Session["Cart"] = cart;

            LoadCart();
            LoadCartCount();

        }

        private int GetAvailableStock(int productID)
        {
            string query = @"
                SELECT Quantity
                FROM Product
                WHERE ProductID = @ProductID";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue(
                        "@ProductID",
                        productID);

                    con.Open();

                    object result =
                        cmd.ExecuteScalar();

                    if (result != null)
                    {
                        return Convert.ToInt32(result);
                    }
                }
            }

            return 0;
        }
    }
}