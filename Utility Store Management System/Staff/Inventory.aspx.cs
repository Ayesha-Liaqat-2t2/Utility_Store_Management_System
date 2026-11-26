
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Utility_Store_Management_System
{
    public partial class Inventory : System.Web.UI.Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings["UtilityStoreDB"]
            .ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadInventory("");
            }
        }

        private void LoadInventory(string search)
        {
            try
            {
                using (SqlConnection con =
                    new SqlConnection(connectionString))
                {
                    string query = @"
                        SELECT
                              p.ProductID,
                              p.ProductName,
                              c.CategoryName,
                              p.Price,
                              p.Quantity
                              FROM dbo.Product p
                                LEFT JOIN dbo.Category c
                                ON p.CategoryID = c.CategoryID
                                WHERE p.ProductName LIKE @Search
                                ORDER BY p.ProductName";

                    using (SqlCommand cmd =
                        new SqlCommand(query, con))
                    {
                        cmd.Parameters.Add(
                            "@Search", SqlDbType.NVarChar, 200)
                            .Value = "%" + search.Trim() + "%";

                        using (SqlDataAdapter da =
                            new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            da.Fill(dt);

                            gvInventory.DataSource = dt;
                            gvInventory.DataBind();
                        }
                    }

                    LoadStockSummary(con);
                }

                lblMessage.Text = "";
            }
            catch (Exception)
            {
                lblMessage.Text =
                    "Unable to load inventory. Please check your database table and column names.";

                lblMessage.CssClass =
                    "d-block mb-3 text-danger";
            }
        }

        private void LoadStockSummary(SqlConnection con)
        {
            string query = @"
    SELECT
        COUNT(*) AS TotalProducts,
        SUM(CASE
            WHEN Quantity > 0 AND Quantity <= 5
            THEN 1 ELSE 0
        END) AS LowStock,
        SUM(CASE
            WHEN Quantity <= 0
            THEN 1 ELSE 0
        END) AS OutOfStock
    FROM dbo.Product";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                if (con.State != ConnectionState.Open)
                    con.Open();

                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        lblTotalProducts.Text =
                            reader["TotalProducts"].ToString();

                        lblLowStock.Text =
                            reader["LowStock"].ToString();

                        lblOutOfStock.Text =
                            reader["OutOfStock"].ToString();
                    }
                }
            }
        }

        public string GetStockStatus(object quantity)
        {
            int qty = Convert.ToInt32(quantity);

            if (qty <= 0)
                return "Out of Stock";

            if (qty <= 5)
                return "Low Stock";

            return "In Stock";
        }

        public string GetStockCss(object quantity)
        {
            int qty = Convert.ToInt32(quantity);

            if (qty <= 0)
                return "badge bg-danger";

            if (qty <= 5)
                return "badge bg-warning text-dark";

            return "badge bg-success";
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadInventory(txtSearch.Text.Trim());
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadInventory("");
        }
    }
}
