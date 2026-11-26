using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;


namespace Utility_Store_Management_System
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSpecialOffers();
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

        private void LoadSpecialOffers()
        {
            string connectionString =
                ConfigurationManager
                .ConnectionStrings["UtilityStoreDB"]
                .ConnectionString;

            using (SqlConnection con =
                   new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT ProductID,
                           ProductName,
                           Price,
                           Description,
                           Discount,
                           Image
                    FROM Product
                    WHERE Discount > 0
                    ORDER BY Discount DESC";

                using (SqlCommand cmd =
                       new SqlCommand(query, con))
                {
                    using (SqlDataAdapter da =
                           new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();

                        da.Fill(dt);

                        rptOffers.DataSource = dt;
                        rptOffers.DataBind();
                    }
                }
            }
        }
    }
}