
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Utility_Store_Management_System.Admin
{
    public partial class ManageProducts : Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings["UtilityStoreDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminID"] == null)
            {
                Response.Redirect("~/Admin/AdminLogin.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadCategories();
                LoadProducts();
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT CategoryID, CategoryName FROM dbo.Category ORDER BY CategoryName", con))
            {
                con.Open();

                ddlCategory.DataSource = cmd.ExecuteReader();
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "CategoryID";
                ddlCategory.DataBind();
            }

            ddlCategory.Items.Insert(0,
                new ListItem("-- Select Category --", ""));
        }

        private void LoadProducts(string search = "")
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(@"
                SELECT ProductID, ProductName, CategoryID,
                       Price, Quantity, Discount, Description, Image
                FROM dbo.Product
                WHERE ProductName LIKE @Search
                ORDER BY ProductID DESC", con))
            {
                cmd.Parameters.Add("@Search", SqlDbType.NVarChar, 200).Value =
                    "%" + search + "%";

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvProducts.DataSource = dt;
                    gvProducts.DataBind();
                }
            }
        }

        protected void btnSaveProduct_Click(object sender, EventArgs e)
        {
            string productName = txtProductName.Text.Trim();
            int categoryID, quantity;
            decimal price, discount;

            if (productName == "" ||
                !int.TryParse(ddlCategory.SelectedValue, out categoryID) ||
                !decimal.TryParse(txtPrice.Text, out price) ||
                !int.TryParse(txtQuantity.Text, out quantity) ||
                !decimal.TryParse(txtDiscount.Text, out discount))
            {
                ShowMessage("Please enter valid product details.", false);
                return;
            }

            if (price < 0 || quantity < 0 || discount < 0 || discount > 100)
            {
                ShowMessage("Price and quantity cannot be negative. Discount must be between 0 and 100.", false);
                return;
            }

            string imagePath = "";

            if (fuProductImage.HasFile)
            {
                string extension = Path.GetExtension(fuProductImage.FileName).ToLower();

                string[] allowedExtensions = { ".jpg", ".jpeg", ".png", ".jfif", ".webp" };

                if (Array.IndexOf(allowedExtensions, extension) < 0)
                {
                    ShowMessage("Please select a valid image file.", false);
                    return;
                }

                string folderPath = Server.MapPath("~/Images/Products/");

                if (!Directory.Exists(folderPath))
                    Directory.CreateDirectory(folderPath);

                string fileName = Guid.NewGuid().ToString("N") + extension;

                fuProductImage.SaveAs(Path.Combine(folderPath, fileName));

                imagePath = "Images/Products/" + fileName;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();

                    if (string.IsNullOrEmpty(hfProductID.Value))
                    {
                        using (SqlCommand cmd = new SqlCommand(@"
                            INSERT INTO dbo.Product
                            (ProductName, CategoryID, Price, Quantity,
                             Description, Discount, Image)
                            VALUES
                            (@Name, @CategoryID, @Price, @Quantity,
                             @Description, @Discount, @Image)", con))
                        {
                            AddProductParameters(cmd, productName, categoryID,
                                price, quantity, discount,
                                txtDescription.Text.Trim(), imagePath);

                            cmd.ExecuteNonQuery();
                        }

                        ShowMessage("Product added successfully.", true);
                    }
                    else
                    {
                        int productID;

                        if (!int.TryParse(hfProductID.Value, out productID))
                        {
                            ShowMessage("Invalid product ID.", false);
                            return;
                        }

                        string updateQuery;

                        if (fuProductImage.HasFile)
                        {
                            updateQuery = @"
                                UPDATE dbo.Product
                                SET ProductName=@Name, CategoryID=@CategoryID,
                                    Price=@Price, Quantity=@Quantity,
                                    Description=@Description, Discount=@Discount,
                                    Image=@Image
                                WHERE ProductID=@ProductID";
                        }
                        else
                        {
                            updateQuery = @"
                                UPDATE dbo.Product
                                SET ProductName=@Name, CategoryID=@CategoryID,
                                    Price=@Price, Quantity=@Quantity,
                                    Description=@Description, Discount=@Discount
                                WHERE ProductID=@ProductID";
                        }

                        using (SqlCommand cmd = new SqlCommand(updateQuery, con))
                        {
                            AddProductParameters(cmd, productName, categoryID,
                                price, quantity, discount,
                                txtDescription.Text.Trim(), imagePath);

                            cmd.Parameters.Add("@ProductID", SqlDbType.Int).Value =
                                productID;

                            cmd.ExecuteNonQuery();
                        }

                        ShowMessage("Product updated successfully.", true);
                    }
                }

                ClearForm();
                LoadProducts();
            }
            catch (Exception)
            {
                ShowMessage("Unable to save product. Please check your details and try again.", false);
            }
        }

        private void AddProductParameters(SqlCommand cmd,
            string name, int categoryID, decimal price,
            int quantity, decimal discount, string description, string image)
        {
            cmd.Parameters.Add("@Name", SqlDbType.NVarChar, 200).Value = name;
            cmd.Parameters.Add("@CategoryID", SqlDbType.Int).Value = categoryID;
            cmd.Parameters.Add("@Price", SqlDbType.Decimal).Value = price;
            cmd.Parameters["@Price"].Precision = 18;
            cmd.Parameters["@Price"].Scale = 2;

            cmd.Parameters.Add("@Quantity", SqlDbType.Int).Value = quantity;

            cmd.Parameters.Add("@Discount", SqlDbType.Decimal).Value = discount;
            cmd.Parameters["@Discount"].Precision = 18;
            cmd.Parameters["@Discount"].Scale = 2;

            cmd.Parameters.Add("@Description", SqlDbType.NVarChar).Value =
                string.IsNullOrEmpty(description) ? (object)DBNull.Value : description;

            cmd.Parameters.Add("@Image", SqlDbType.NVarChar).Value =
                string.IsNullOrEmpty(image) ? (object)DBNull.Value : image;
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadProducts(txtSearch.Text.Trim());
        }

        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadProducts();
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
            lblMessage.Text = "";
        }

        private void ClearForm()
        {
            hfProductID.Value = "";
            txtProductName.Text = "";
            txtPrice.Text = "";
            txtQuantity.Text = "";
            txtDiscount.Text = "0";
            txtDescription.Text = "";
            ddlCategory.SelectedIndex = 0;
        }

        protected void gvProducts_RowEditing(object sender, GridViewEditEventArgs e)
        {
            int productID = Convert.ToInt32(gvProducts.DataKeys[e.NewEditIndex].Value);

            e.Cancel = true;

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT * FROM dbo.Product WHERE ProductID=@ID", con))
            {
                cmd.Parameters.Add("@ID", SqlDbType.Int).Value = productID;
                con.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        hfProductID.Value = productID.ToString();
                        txtProductName.Text = reader["ProductName"].ToString();
                        ddlCategory.SelectedValue = reader["CategoryID"].ToString();
                        txtPrice.Text = reader["Price"].ToString();
                        txtQuantity.Text = reader["Quantity"].ToString();
                        txtDiscount.Text = reader["Discount"].ToString();
                        txtDescription.Text = reader["Description"] == DBNull.Value
                            ? "" : reader["Description"].ToString();

                        ShowMessage("Edit the details and click Save Product.", true);
                    }
                }
            }
        }

        protected void gvProducts_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            LoadProducts(txtSearch.Text.Trim());
        }

        protected void gvProducts_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            // Updates are handled through the form above.
            e.Cancel = true;
        }

        protected void gvProducts_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int productID = Convert.ToInt32(gvProducts.DataKeys[e.RowIndex].Value);

            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                using (SqlCommand cmd = new SqlCommand(
                    "DELETE FROM dbo.Product WHERE ProductID=@ID", con))
                {
                    cmd.Parameters.Add("@ID", SqlDbType.Int).Value = productID;

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                LoadProducts(txtSearch.Text.Trim());
                ShowMessage("Product deleted successfully.", true);
            }
            catch (Exception)
            {
                ShowMessage("Unable to delete this product. It may be linked to existing orders.", false);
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
