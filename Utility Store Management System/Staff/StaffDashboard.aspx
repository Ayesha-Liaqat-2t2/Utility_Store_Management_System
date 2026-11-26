
<%@ Page Title="Staff Dashboard"
    Language="C#"
    MasterPageFile="~/Staff/Staff.master"
    AutoEventWireup="true"
    CodeBehind="StaffDashboard.aspx.cs"
    Inherits="Utility_Store_Management_System.StaffDashboard" %>


<asp:Content ID="Content1" ContentPlaceHolderID="MainContent"
    runat="server">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
        rel="stylesheet" />

    <style>
        .staff-dashboard {
            background: #f8f8fc;
            min-height: 75vh;
            padding: 35px 20px;
        }

        .dashboard-heading {
            color: #17165c;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .dashboard-subtitle {
            color: #666;
            margin-bottom: 28px;
        }

        .staff-card {
            display: block;
            background: #fff;
            border: 1px solid #e8e8f0;
            border-radius: 12px;
            padding: 25px 20px;
            height: 100%;
            text-decoration: none !important;
            color: #333 !important;
            transition: 0.2s ease;
        }

        .staff-card:hover {
            border-color: #ff8a00;
            transform: translateY(-3px);
            box-shadow: 0 5px 18px rgba(23, 22, 92, 0.09);
        }

        .staff-icon {
            width: 50px;
            height: 50px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #f0efff;
            color: #17165c;
            border-radius: 10px;
            font-size: 25px;
            margin-bottom: 18px;
        }

        .staff-card h5 {
            color: #17165c;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .staff-card p {
            color: #666;
            font-size: 14px;
            margin-bottom: 16px;
        }

        .staff-link {
            color: #e87900;
            font-weight: 600;
        }
    </style>

    <div class="staff-dashboard">
        <div class="container">

            <h2 class="dashboard-heading">Staff Dashboard</h2>
            <p class="dashboard-subtitle">
                Manage products, customer orders and store inventory.
            </p>

            <div class="row g-4">

                <div class="col-md-6 col-lg-4">
                    <a href="ManageProducts.aspx" class="staff-card">
                        <div class="staff-icon">
                            <i class="bi bi-box-seam"></i>
                        </div>
                        <h5>Manage Product Details</h5>
                        <p>Add products and update their prices,
                           quantities and descriptions.</p>
                        <span class="staff-link">Manage Products
                            <i class="bi bi-arrow-right"></i>
                        </span>
                    </a>
                </div>

                <div class="col-md-6 col-lg-4">
                    <a href="ManageOrders.aspx" class="staff-card">
                        <div class="staff-icon">
                            <i class="bi bi-receipt"></i>
                        </div>
                        <h5>Process Customer Orders</h5>
                        <p>View customer orders, process purchases
                           and generate bills.</p>
                        <span class="staff-link">Process Orders
                            <i class="bi bi-arrow-right"></i>
                        </span>
                    </a>
                </div>

                <div class="col-md-6 col-lg-4">
                    <a href="ManageOrderStatus.aspx" class="staff-card">
                        <div class="staff-icon">
                            <i class="bi bi-truck"></i>
                        </div>
                        <h5>Manage Order Status</h5>
                        <p>Review orders and update their status
                           during processing.</p>
                        <span class="staff-link">Update Status
                            <i class="bi bi-arrow-right"></i>
                        </span>
                    </a>
                </div>

                <div class="col-md-6 col-lg-4">
                    <a href="UpdateStock.aspx" class="staff-card">
                        <div class="staff-icon">
                            <i class="bi bi-arrow-repeat"></i>
                        </div>
                        <h5>Update Stock Levels</h5>
                        <p>Maintain accurate stock quantities
                           after each transaction.</p>
                        <span class="staff-link">Stock Management
                            <i class="bi bi-arrow-right"></i>
                        </span>
                    </a>
                </div>

                <div class="col-md-6 col-lg-4">
                    <a href="Inventory.aspx" class="staff-card">
                        <div class="staff-icon">
                            <i class="bi bi-clipboard-data"></i>
                        </div>
                        <h5>View Inventory Records</h5>
                        <p>Check available products and their
                           current quantities.</p>
                        <span class="staff-link">View Inventory
                            <i class="bi bi-arrow-right"></i>
                        </span>
                    </a>
                </div>

                
<!-- Manage Customer Messages Card -->
<div class="col-md-6 col-lg-4">
    <a href="ManageMessages.aspx" class="staff-card">
        <div class="staff-icon">
            <i class="bi bi-envelope"></i>
        </div>

        <h5>Manage Customer Messages</h5>

        <p>View customer questions, read their
           messages and manage support requests.</p>

        <span class="staff-link">
            Manage Messages
            <i class="bi bi-arrow-right"></i>
        </span>
    </a>
</div>


            </div>
        </div>
    </div>

</asp:Content>
