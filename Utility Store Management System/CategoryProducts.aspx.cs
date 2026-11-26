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
    public partial class CategoryProducts : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=DESKTOP-79NL4NA\SQLEXPRESS;Initial Catalog=UtilityStoreDB;Integrated Security=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProducts();
            }
        }

        protected void btnAddToCart_Command(
           object sender,
           CommandEventArgs e)
        {
            int productID =
                Convert.ToInt32(e.CommandArgument);

            Response.Redirect(
                "ProductDetails.aspx?ProductID=" + productID);
        }


        private void LoadProducts()
        {
            string categoryId = Request.QueryString["CategoryID"];
            string searchText = Request.QueryString["Search"];
            string category = Request.QueryString["Category"];

            using (SqlConnection con =
                   new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT
                        ProductID,
                        ProductName,
                        Price,
                        Discount,
                        Image
                    FROM Product
                    WHERE 1 = 1";

                SqlCommand cmd = new SqlCommand();
                cmd.Connection = con;

                // Category ID from category cards
                if (!string.IsNullOrEmpty(categoryId))
                {
                    query += " AND CategoryID = @CategoryID";

                    cmd.Parameters.AddWithValue(
                        "@CategoryID",
                        categoryId
                    );
                }

                // Category selected from Master Page search dropdown
                if (!string.IsNullOrEmpty(category) &&
                    category != "All")
                {
                    query += @" AND CategoryID =
                                (SELECT CategoryID
                                 FROM Category
                                 WHERE CategoryName = @Category)";

                    cmd.Parameters.AddWithValue(
                        "@Category",
                        category
                    );
                }

                // Product name search
                if (!string.IsNullOrEmpty(searchText))
                {
                    query +=
                        " AND ProductName LIKE @Search";

                    cmd.Parameters.AddWithValue(
                        "@Search",
                        "%" + searchText + "%"
                    );
                }

                cmd.CommandText = query;

                SqlDataAdapter da =
                    new SqlDataAdapter(cmd);

                DataTable dt =
                    new DataTable();

                da.Fill(dt);

                rptProducts.DataSource = dt;
                rptProducts.DataBind();


                // ================= PAGE HEADING =================

                if (!string.IsNullOrEmpty(category))
                {
                    if (category == "All")
                    {
                        lblCategoryName.Text =
                            "All Products";
                    }
                    else
                    {
                        lblCategoryName.Text =
                            category;
                    }
                }
                else if (!string.IsNullOrEmpty(categoryId))
                {
                    LoadCategoryName(categoryId);
                }
                else if (!string.IsNullOrEmpty(searchText))
                {
                    lblCategoryName.Text =
                        "Search Results for: " +
                        searchText;
                }
                else
                {
                    lblCategoryName.Text =
                        "All Products";
                }


                // ================= NO PRODUCTS =================

                if (dt.Rows.Count == 0)
                {
                    lblCategoryName.Text +=
                        " - No products found";
                }
            }
        }

        private void LoadCategoryName(
            string categoryId)
        {
            using (SqlConnection con =
                   new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT CategoryName
                    FROM Category
                    WHERE CategoryID = @CategoryID";

                using (SqlCommand cmd =
                       new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue(
                        "@CategoryID",
                        categoryId
                    );

                    con.Open();

                    object categoryName =
                        cmd.ExecuteScalar();

                    if (categoryName != null)
                    {
                        lblCategoryName.Text =
                            categoryName.ToString();
                    }
                }
            }
        }
    }
}