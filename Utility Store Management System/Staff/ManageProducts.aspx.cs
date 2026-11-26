
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Utility_Store_Management_System
{
    public partial class ManageProducts : System.Web.UI.Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings["UtilityStoreDB"]
            .ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadProducts();
        }

        private void LoadProducts()
        {
            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(
                @"SELECT ProductID, ProductName, CategoryID,
                         Price, Quantity, Description, Discount, Image
                  FROM dbo.Product
                  ORDER BY ProductID DESC", con))
            using (SqlDataAdapter da = new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();
                da.Fill(dt);
                gvProducts.DataSource = dt;
                gvProducts.DataBind();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            string name = txtProductName.Text.Trim();
            string description = txtDescription.Text.Trim();
            string image = txtImage.Text.Trim();

            int categoryID, quantity;
            decimal price, discount;

            if (name == "" ||
                !int.TryParse(txtCategoryID.Text, out categoryID) ||
                !int.TryParse(txtQuantity.Text, out quantity) ||
                !decimal.TryParse(txtPrice.Text, out price) ||
                !decimal.TryParse(txtDiscount.Text, out discount))
            {
                ShowMessage("Enter valid product details.", false);
                return;
            }

            if (categoryID <= 0 || quantity < 0 ||
                price < 0 || discount < 0 || discount > 100)
            {
                ShowMessage(
                    "Check category, quantity, price and discount. Discount must be 0–100.",
                    false);
                return;
            }

            if (image != "" &&
                (!image.StartsWith("Images/Products/",
                    StringComparison.OrdinalIgnoreCase) ||
                 image.Contains("..") ||
                 image.Contains("\\") ||
                 image.Contains(":")))
            {
                ShowMessage(
                    "Enter an image path such as Images/Products/bnana.jfif.",
                    false);
                return;
            }

            bool isEdit = !string.IsNullOrWhiteSpace(hfProductID.Value);
            int productID = 0;

            if (isEdit &&
                !int.TryParse(hfProductID.Value, out productID))
            {
                ShowMessage("Invalid product ID.", false);
                return;
            }

            string sql = isEdit
                ? @"UPDATE dbo.Product
                    SET ProductName=@Name, CategoryID=@CategoryID,
                        Price=@Price, Quantity=@Quantity,
                        Description=@Description, Discount=@Discount,
                        Image=CASE WHEN @Image='' THEN Image ELSE @Image END
                    WHERE ProductID=@ProductID"
                : @"INSERT INTO dbo.Product
                    (ProductName, CategoryID, Price, Quantity,
                     Description, Discount, Image)
                    VALUES
                    (@Name, @CategoryID, @Price, @Quantity,
                     @Description, @Discount, @Image)";

            try
            {
                using (SqlConnection con =
                    new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.Add(
                        "@Name", SqlDbType.NVarChar, 150).Value = name;

                    cmd.Parameters.Add(
                        "@CategoryID", SqlDbType.Int).Value = categoryID;

                    cmd.Parameters.Add(
                        "@Price", SqlDbType.Decimal).Value = price;

                    cmd.Parameters["@Price"].Precision = 18;
                    cmd.Parameters["@Price"].Scale = 2;

                    cmd.Parameters.Add(
                        "@Quantity", SqlDbType.Int).Value = quantity;

                    cmd.Parameters.Add(
                        "@Description", SqlDbType.NVarChar, -1).Value =
                        (object)description ?? DBNull.Value;

                    cmd.Parameters.Add(
                        "@Discount", SqlDbType.Decimal).Value = discount;

                    cmd.Parameters["@Discount"].Precision = 18;
                    cmd.Parameters["@Discount"].Scale = 2;

                    cmd.Parameters.Add(
                        "@Image", SqlDbType.NVarChar, 255).Value = image;

                    if (isEdit)
                    {
                        cmd.Parameters.Add(
                            "@ProductID", SqlDbType.Int).Value = productID;
                    }

                    con.Open();
                    int affected = cmd.ExecuteNonQuery();

                    if (affected > 0)
                    {
                        ClearForm();
                        LoadProducts();
                        ShowMessage(
                            isEdit ? "Product updated successfully."
                                   : "Product added successfully.",
                            true);
                    }
                    else
                    {
                        ShowMessage(
                            "No product was changed. Check the product ID.",
                            false);
                    }
                }
            }
            catch (SqlException)
            {
                ShowMessage(
                    "Database operation failed. Check your Product table columns and data types.",
                    false);
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }

        protected void gvProducts_RowCommand(
            object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName != "EditProduct")
                return;

            int productID;

            if (!int.TryParse(
                Convert.ToString(e.CommandArgument), out productID))
                return;

            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(
                @"SELECT ProductID, ProductName, CategoryID, Price,
                         Quantity, Description, Discount, Image
                  FROM dbo.Product WHERE ProductID=@ProductID", con))
            {
                cmd.Parameters.Add(
                    "@ProductID", SqlDbType.Int).Value = productID;

                con.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (!reader.Read())
                    {
                        ShowMessage("Product not found.", false);
                        return;
                    }

                    hfProductID.Value = reader["ProductID"].ToString();
                    txtProductName.Text = reader["ProductName"].ToString();
                    txtCategoryID.Text = reader["CategoryID"].ToString();
                    txtPrice.Text = reader["Price"].ToString();
                    txtQuantity.Text = reader["Quantity"].ToString();
                    txtDescription.Text =
                        reader["Description"] == DBNull.Value
                        ? "" : reader["Description"].ToString();

                    txtDiscount.Text =
                        reader["Discount"] == DBNull.Value
                        ? "0.00" : reader["Discount"].ToString();

                    txtImage.Text =
                        reader["Image"] == DBNull.Value
                        ? "" : reader["Image"].ToString();

                    string imagePath = txtImage.Text.Trim();

                    imgProductPreview.Visible = imagePath.StartsWith(
                        "Images/Products/",
                        StringComparison.OrdinalIgnoreCase);

                    if (imgProductPreview.Visible)
                        imgProductPreview.ImageUrl = "~/" + imagePath;

                    lblFormTitle.Text = "Edit Product";
                    btnSave.Text = "Update Product";
                }
            }
        }

        private void ClearForm()
        {
            hfProductID.Value = "";
            txtProductName.Text = "";
            txtCategoryID.Text = "";
            txtPrice.Text = "";
            txtQuantity.Text = "";
            txtDescription.Text = "";
            txtDiscount.Text = "0.00";
            txtImage.Text = "";
            imgProductPreview.Visible = false;

            lblFormTitle.Text = "Add New Product";
            btnSave.Text = "Add Product";
        }

        private void ShowMessage(string message, bool success)
        {
            lblMessage.Text = message;
            lblMessage.CssClass =
                success ? "text-success" : "text-danger";
        }
    }
}
