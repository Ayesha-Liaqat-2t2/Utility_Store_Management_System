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
    public partial class ProductDetails : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=DESKTOP-79NL4NA\SQLEXPRESS;
              Initial Catalog=UtilityStoreDB;
              Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProductDetails();
            }
        }

        

        private void LoadProductDetails()
        {
            if (Request.QueryString["ProductID"] == null)
            {
                return;
            }

            int productID =
                Convert.ToInt32(Request.QueryString["ProductID"]);

            string query = @"
                SELECT
                    ProductName,
                    Price,
                    Quantity,
                    Description,
                    Discount,
                    Image
                FROM Product
                WHERE ProductID = @ProductID";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue(
                        "@ProductID", productID);

                    con.Open();

                    SqlDataReader reader =
                        cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        string productName =
                            reader["ProductName"].ToString();

                        decimal price =
                            Convert.ToDecimal(reader["Price"]);

                        int quantity =
                            Convert.ToInt32(reader["Quantity"]);

                        string description =
                            reader["Description"].ToString();

                        decimal discount =
                            reader["Discount"] == DBNull.Value
                            ? 0
                            : Convert.ToDecimal(reader["Discount"]);

                        string image =
                            reader["Image"].ToString();


                        lblProductName.Text =
                            productName;

                        lblQuantity.Text =
                            quantity + " available";

                        lblDescription.Text =
                            description;


                        // Calculate discounted price

                        decimal discountedPrice = price;

                        if (discount > 0)
                        {
                            discountedPrice =
                                price - (price * discount / 100);

                            lblOriginalPrice.Text =
                                "Rs. " + price.ToString("0.00");

                            lblOriginalPrice.Visible = true;
                        }
                        else
                        {
                            lblOriginalPrice.Visible = false;
                        }


                        lblDiscountedPrice.Text =
                            "Rs. " +
                            discountedPrice.ToString("0.00");


                        // Product image

                        if (!string.IsNullOrEmpty(image))
                        {
                            imgProduct.ImageUrl =
                                image;
                        }
                    }

                    reader.Close();
                }
            }
        }

        protected void btnAddToCart_Click(
    object sender,
    EventArgs e)
        {
            // Check ProductID
            if (Request.QueryString["ProductID"] == null)
            {
                return;
            }

            int productID =
                Convert.ToInt32(Request.QueryString["ProductID"]);

            // Get selected quantity
            int selectedQuantity;

            if (!int.TryParse(txtQuantity.Text, out selectedQuantity) ||
                selectedQuantity <= 0)
            {
                selectedQuantity = 1;
            }

            // Get product information from database
            string query = @"
        SELECT
            ProductID,
            ProductName,
            Price,
            Quantity,
            Discount,
            Image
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

                    SqlDataReader reader =
                        cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        int availableQuantity =
                            Convert.ToInt32(reader["Quantity"]);

                        // Check available stock
                        if (selectedQuantity > availableQuantity)
                        {
                            Response.Write(
                                "<script>alert('Requested quantity is not available.');</script>"
                            );

                            return;
                        }

                        decimal price =
                            Convert.ToDecimal(reader["Price"]);

                        decimal discount =
                            reader["Discount"] == DBNull.Value
                            ? 0
                            : Convert.ToDecimal(reader["Discount"]);

                        decimal discountedPrice =
                            price - (price * discount / 100);

                        // Create cart table if it does not exist
                        DataTable cart;

                        if (Session["Cart"] == null)
                        {
                            cart = new DataTable();

                            cart.Columns.Add(
                                "ProductID",
                                typeof(int));

                            cart.Columns.Add(
                                "ProductName",
                                typeof(string));

                            cart.Columns.Add(
                                "Price",
                                typeof(decimal));

                            cart.Columns.Add(
                                "Discount",
                                typeof(decimal));

                            cart.Columns.Add(
                                "DiscountedPrice",
                                typeof(decimal));

                            cart.Columns.Add(
                                "Quantity",
                                typeof(int));

                            cart.Columns.Add(
                                "Image",
                                typeof(string));
                        }
                        else
                        {
                            cart =
                                (DataTable)Session["Cart"];
                        }

                        // Check if product already exists
                        DataRow[] existingRows =
                            cart.Select(
                                "ProductID = " + productID);

                        if (existingRows.Length > 0)
                        {
                            int oldQuantity =
                                Convert.ToInt32(
                                    existingRows[0]["Quantity"]);

                            int newQuantity =
                                oldQuantity + selectedQuantity;

                            if (newQuantity > availableQuantity)
                            {
                                Response.Write(
                                    "<script>alert('You cannot add more than the available stock.');</script>"
                                );

                                return;
                            }

                            existingRows[0]["Quantity"] =
                                newQuantity;
                        }
                        else
                        {
                            DataRow row =
                                cart.NewRow();

                            row["ProductID"] =
                                productID;

                            row["ProductName"] =
                                reader["ProductName"].ToString();

                            row["Price"] =
                                price;

                            row["Discount"] =
                                discount;

                            row["DiscountedPrice"] =
                                discountedPrice;

                            row["Quantity"] =
                                selectedQuantity;

                            row["Image"] =
                                reader["Image"].ToString();

                            cart.Rows.Add(row);
                        }

                        // Save cart in Session
                        Session["Cart"] = cart;

                        reader.Close();

                        // Go to Cart page
                        Response.Redirect("Cart.aspx");
                    }
                }
            }
        }
    }
}
