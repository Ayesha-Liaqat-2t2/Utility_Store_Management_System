using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Web.UI;

namespace Utility_Store_Management_System.Admin
{
    public partial class Reports : System.Web.UI.Page
    {
        private readonly string connectionString =
            ConfigurationManager.ConnectionStrings[
                "UtilityStoreDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Check Admin session
            if (Session["AdminID"] == null)
            {
                Response.Redirect("~/Admin/AdminLogin.aspx", false);
                Context.ApplicationInstance.CompleteRequest();
                return;
            }

            if (!IsPostBack)
            {
                SetDefaultDates();
                LoadReports();
                LoadStockReport();
            }
        }

        // Set current month's date range
        private void SetDefaultDates()
        {
            DateTime today = DateTime.Today;

            txtStartDate.Text =
                new DateTime(today.Year, today.Month, 1)
                .ToString("yyyy-MM-dd");

            txtEndDate.Text =
                today.ToString("yyyy-MM-dd");
        }

        // Read and validate selected dates
        private bool GetSelectedDates(
            out DateTime startDate,
            out DateTime endDate)
        {
            startDate = DateTime.MinValue;
            endDate = DateTime.MinValue;

            bool validStart = DateTime.TryParseExact(
                txtStartDate.Text,
                "yyyy-MM-dd",
                CultureInfo.InvariantCulture,
                DateTimeStyles.None,
                out startDate);

            bool validEnd = DateTime.TryParseExact(
                txtEndDate.Text,
                "yyyy-MM-dd",
                CultureInfo.InvariantCulture,
                DateTimeStyles.None,
                out endDate);

            if (!validStart || !validEnd)
            {
                ShowMessage(
                    "Please select both start date and end date.",
                    "text-danger");

                return false;
            }

            if (startDate > endDate)
            {
                ShowMessage(
                    "Start date cannot be later than end date.",
                    "text-danger");

                return false;
            }

            return true;
        }

        // Load sales summary and transaction history
        private void LoadReports()
        {
            DateTime startDate;
            DateTime endDate;

            if (!GetSelectedDates(out startDate, out endDate))
            {
                return;
            }

            string summaryQuery = @"
                SELECT
                    COUNT(*) AS TotalOrders,

                    SUM(CASE
                        WHEN OrderStatus = 'Delivered'
                        THEN 1 ELSE 0
                    END) AS DeliveredOrders,

                    SUM(CASE
                        WHEN OrderStatus = 'Pending'
                        THEN 1 ELSE 0
                    END) AS PendingOrders,

                    SUM(CASE
                        WHEN OrderStatus = 'Processing'
                        THEN 1 ELSE 0
                    END) AS ProcessingOrders,

                    SUM(CASE
                        WHEN OrderStatus = 'Cancelled'
                        THEN 1 ELSE 0
                    END) AS CancelledOrders,

                    SUM(CASE
                        WHEN OrderStatus = 'Delivered'
                        THEN ISNULL(TotalAmount, 0)
                        ELSE 0
                    END) AS TotalSales

                FROM dbo.Orders

                WHERE OrderDate >= @StartDate
                  AND OrderDate < @EndDate";

            // End date is exclusive; add one day
            DateTime endDateExclusive = endDate.AddDays(1);

            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                con.Open();

                // Load summary cards
                using (SqlCommand cmd =
                    new SqlCommand(summaryQuery, con))
                {
                    cmd.Parameters.Add("@StartDate",
                        SqlDbType.DateTime).Value = startDate;

                    cmd.Parameters.Add("@EndDate",
                        SqlDbType.DateTime).Value = endDateExclusive;

                    using (SqlDataReader reader =
                        cmd.ExecuteReader())
                    {
                        if (reader.Read())
                        {
                            lblTotalOrders.Text =
                                Convert.ToInt32(
                                    reader["TotalOrders"]).ToString();

                            lblDelivered.Text =
                                Convert.ToInt32(
                                    reader["DeliveredOrders"]).ToString();

                            lblPending.Text =
                                Convert.ToInt32(
                                    reader["PendingOrders"]).ToString();

                            lblProcessing.Text =
                                Convert.ToInt32(
                                    reader["ProcessingOrders"]).ToString();

                            lblCancelled.Text =
                                Convert.ToInt32(
                                    reader["CancelledOrders"]).ToString();

                            decimal totalSales =
                                Convert.ToDecimal(
                                    reader["TotalSales"]);

                            lblTotalSales.Text =
                                totalSales.ToString("N2");
                        }
                    }
                }

                // Load transaction history
                string transactionQuery = @"
                    SELECT
                        OrderID,
                        CustomerName,
                        Phone,
                        OrderDate,
                        TotalAmount,
                        OrderStatus

                    FROM dbo.Orders

                    WHERE OrderDate >= @StartDate
                      AND OrderDate < @EndDate

                    ORDER BY OrderDate DESC";

                using (SqlCommand cmd =
                    new SqlCommand(transactionQuery, con))
                {
                    cmd.Parameters.Add("@StartDate",
                        SqlDbType.DateTime).Value = startDate;

                    cmd.Parameters.Add("@EndDate",
                        SqlDbType.DateTime).Value = endDateExclusive;

                    using (SqlDataAdapter adapter =
                        new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();

                        adapter.Fill(dt);

                        gvTransactions.DataSource = dt;
                        gvTransactions.DataBind();
                    }
                }
            }
        }

        // Load current product stock report
        private void LoadStockReport()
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

                        WHEN ISNULL(Quantity, 0) <= 10
                            THEN 'Low Stock'

                        ELSE 'In Stock'
                    END AS StockStatus

                FROM dbo.Product

                ORDER BY ProductName";

            using (SqlConnection con =
                new SqlConnection(connectionString))
            using (SqlCommand cmd =
                new SqlCommand(query, con))
            using (SqlDataAdapter adapter =
                new SqlDataAdapter(cmd))
            {
                DataTable dt = new DataTable();

                adapter.Fill(dt);

                gvStockReport.DataSource = dt;
                gvStockReport.DataBind();
            }
        }

        // Apply date filter
        protected void btnFilter_Click(
            object sender, EventArgs e)
        {
            lblMessage.Text = "";

            DateTime startDate;
            DateTime endDate;

            if (GetSelectedDates(out startDate, out endDate))
            {
                LoadReports();
            }
        }

        // Reset date filter
        protected void btnReset_Click(
            object sender, EventArgs e)
        {
            lblMessage.Text = "";

            SetDefaultDates();

            LoadReports();
            LoadStockReport();
        }

        // Display messages
        private void ShowMessage(
            string message, string cssClass)
        {
            lblMessage.Text = message;
            lblMessage.CssClass =
                "message " + cssClass;
        }
    }
}
