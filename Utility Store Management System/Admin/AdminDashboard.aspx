
<%@ Page Title="Admin Dashboard"
    Language="C#"
    MasterPageFile="~/Admin/Admin.master"
    AutoEventWireup="true"
    CodeBehind="AdminDashboard.aspx.cs"
    Inherits="Utility_Store_Management_System.Admin.AdminDashboard" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">
    Admin Dashboard
</asp:Content>

<asp:Content ID="Content2"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <style>
        .welcome {
            margin-bottom: 25px;
        }

        .welcome h1 {
            color: #17165c;
            margin: 0 0 10px;
        }

        .welcome p {
            color: #777;
            margin: 0;
        }

        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 20px;
        }

        .dashboard-card {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(0,0,0,.06);
            border-top: 4px solid #ff8a00;
        }

        .dashboard-card h3 {
            color: #17165c;
            margin: 0 0 12px;
        }

        .dashboard-card p {
            color: #666;
            line-height: 1.6;
        }

        .dashboard-link {
            display: inline-block;
            background: #17165c;
            color: white;
            padding: 10px 15px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }

        .dashboard-link:hover {
            background: #21156f;
        }

        @media (max-width: 600px) {
            .dashboard-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>

    <section class="welcome">
        <h1>Admin Dashboard</h1>
        <p>
            Welcome to the Utility Store Management System.
            Manage your store from one place.
        </p>
    </section>

    <section class="dashboard-grid">

        <div class="dashboard-card">
            <h3>Manage Staff</h3>
            <p>
                Create staff accounts and manage staff information.
            </p>
            <a class="dashboard-link" href="ManageStaff.aspx">
                Manage Staff
            </a>
        </div>

        <div class="dashboard-card">
            <h3>Manage Products</h3>
            <p>
                Review products, prices, quantities, and discounts.
            </p>
            <a class="dashboard-link" href="ManageProducts.aspx">
                View Products
            </a>
        </div>

        <div class="dashboard-card">
            <h3>Manage Orders</h3>
            <p>
                Review customer orders and monitor their status.
            </p>
            <a class="dashboard-link" href="ManageOrders.aspx">
                View Orders
            </a>
        </div>

        <div class="dashboard-card">
            <h3>Manage Customers</h3>
            <p>
                View registered customers and their information.
            </p>
            <a class="dashboard-link" href="ManageCustomers.aspx">
                View Customers
            </a>
        </div>

    </section>

</asp:Content>
