
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Utility_Store_Management_System.Admin
{
    public partial class Inventory : System.Web.UI.Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings[
                "UtilityStoreDB"].ConnectionString;

        // Low stock threshold
        private const int LowStockLimit = 10;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check admin login
            if (Session["AdminID"] == null)
            {
                Response.Redirect("~/Admin/AdminLogin.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                LoadInventorySummary();
                LoadInventory();
            }
        }

        // Load inventory summary cards
        private void LoadInventorySummary()
        {
            string query = @"
                SELECT
                    COUNT(*) AS TotalProducts,

                    SUM(CASE
                        WHEN ISNULL(Quantity, 0) > @LowStock
                        THEN 1 ELSE 0
                    END) AS InStock,

                    SUM(CASE
                        WHEN ISNULL(Quantity, 0) > 0
                         AND ISNULL(Quantity, 0) <= @LowStock
                        THEN 1 ELSE 0
                    END) AS LowStock,

                    SUM(CASE
                        WHEN ISNULL(Quantity, 0) = 0
                        THEN 1 ELSE 0
                    END) AS OutOfStock

                FROM dbo.Product";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@LowStock",
                    SqlDbType.Int).Value = LowStockLimit;

                con.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        lblTotalProducts.Text =
                            Convert.ToInt32(reader["TotalProducts"]).ToString();

                        lblInStock.Text =
                            Convert.ToInt32(reader["InStock"]).ToString();

                        lblLowStock.Text =
                            Convert.ToInt32(reader["LowStock"]).ToString();

                        lblOutOfStock.Text =
                            Convert.ToInt32(reader["OutOfStock"]).ToString();
                    }
                }
            }
        }

        // Load product inventory table
        private void LoadInventory()
        {
            string query = @"
                SELECT
                    ProductID,
                    ProductName,
                    Price,
                    ISNULL(Quantity, 0) AS Quantity,

                    CASE
                        WHEN ISNULL(Quantity, 0) = 0
                            THEN 'Out of Stock'

                        WHEN ISNULL(Quantity, 0) <= @LowStock
                            THEN 'Low Stock'

                        ELSE 'In Stock'
                    END AS StockStatus

                FROM dbo.Product";

            if (!string.IsNullOrWhiteSpace(txtSearch.Text))
            {
                query += " WHERE ProductName LIKE @Search";
            }

            query += " ORDER BY ProductName";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.Add("@LowStock",
                    SqlDbType.Int).Value = LowStockLimit;

                if (!string.IsNullOrWhiteSpace(txtSearch.Text))
                {
                    cmd.Parameters.Add("@Search",
                        SqlDbType.NVarChar, 200).Value =
                        "%" + txtSearch.Text.Trim() + "%";
                }

                using (SqlDataAdapter adapter =
                    new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    adapter.Fill(dt);

                    gvInventory.DataSource = dt;
                    gvInventory.DataBind();
                }
            }
        }

        // Search products
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "";
            LoadInventory();
        }

        // Reset search
        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            lblMessage.Text = "";

            LoadInventory();
        }

        // Update product stock quantity
        protected void gvInventory_RowCommand(
            object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "UpdateStock")
            {
                try
                {
                    int productID = Convert.ToInt32(
                        e.CommandArgument);

                    Button btn = (Button)e.CommandSource;

                    GridViewRow row =
                        (GridViewRow)btn.NamingContainer;

                    TextBox txtQuantity =
                        (TextBox)row.FindControl("txtNewQuantity");

                    int newQuantity;

                    if (txtQuantity == null ||
                        !int.TryParse(txtQuantity.Text, out newQuantity) ||
                        newQuantity < 0)
                    {
                        ShowMessage(
                            "Please enter a valid non-negative quantity.",
                            "text-danger");

                        return;
                    }

                    string query = @"
                        UPDATE dbo.Product
                        SET Quantity = @Quantity
                        WHERE ProductID = @ProductID";

                    using (SqlConnection con =
                        new SqlConnection(connectionString))
                    using (SqlCommand cmd =
                        new SqlCommand(query, con))
                    {
                        cmd.Parameters.Add("@Quantity",
                            SqlDbType.Int).Value = newQuantity;

                        cmd.Parameters.Add("@ProductID",
                            SqlDbType.Int).Value = productID;

                        con.Open();

                        int rows = cmd.ExecuteNonQuery();

                        if (rows > 0)
                        {
                            ShowMessage(
                                "Stock quantity updated successfully!",
                                "text-success");
                        }
                        else
                        {
                            ShowMessage(
                                "Product was not found.",
                                "text-danger");
                        }
                    }

                    // Refresh table and summary cards
                    LoadInventorySummary();
                    LoadInventory();
                }
                catch (Exception)
                {
                    ShowMessage(
                        "Unable to update stock. Please try again.",
                        "text-danger");
                }
            }
        }

        // Display messages
        private void ShowMessage(string message, string cssClass)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "message " + cssClass;
        }
    }
}
