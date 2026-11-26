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
    public partial class MyOrders : System.Web.UI.Page
    {
        string connectionString =
            @"Data Source=DESKTOP-79NL4NA\SQLEXPRESS;
              Initial Catalog=UtilityStoreDB;
              Integrated Security=True";


        protected void Page_Load(object sender, EventArgs e)
        {
        }


        protected void btnSearchOrders_Click(
            object sender,
            EventArgs e)
        {
            string customerName =
                txtCustomerName.Text.Trim();

            string phone =
                txtPhone.Text.Trim();


            if (string.IsNullOrEmpty(customerName))
            {
                ShowMessage(
                    "Please enter your name.");

                return;
            }


            if (string.IsNullOrEmpty(phone))
            {
                ShowMessage(
                    "Please enter your phone number.");

                return;
            }


            string query = @"
                SELECT
                    OrderID,
                    OrderDate,
                    TotalAmount,
                    OrderStatus
                FROM Orders
                WHERE CustomerName = @CustomerName
                AND Phone = @Phone
                ORDER BY OrderDate DESC";


            using (SqlConnection con =
                new SqlConnection(connectionString))
            {
                using (SqlCommand cmd =
                    new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue(
                        "@CustomerName",
                        customerName);

                    cmd.Parameters.AddWithValue(
                        "@Phone",
                        phone);


                    using (SqlDataAdapter da =
                        new SqlDataAdapter(cmd))
                    {
                        DataTable dt =
                            new DataTable();

                        da.Fill(dt);


                        if (dt.Rows.Count == 0)
                        {
                            gvOrders.Visible = false;

                            ShowMessage(
                                "No orders found for this name and phone number.");

                            return;
                        }


                        lblMessage.Visible = false;

                        gvOrders.Visible = true;

                        gvOrders.DataSource = dt;

                        gvOrders.DataBind();
                    }
                }
            }
        }


        private void ShowMessage(string message)
        {
            lblMessage.Text = message;

            lblMessage.Visible = true;
        }
    }
}