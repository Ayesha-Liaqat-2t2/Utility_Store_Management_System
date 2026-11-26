
<%@ Page Title="Order Status"
    Language="C#"
    MasterPageFile="~/Staff/Staff.master"
    AutoEventWireup="true"
    CodeBehind="OrderStatus.aspx.cs"
    Inherits="Utility_Store_Management_System.OrderStatus" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="container py-4">
        <h2 style="color:#17165c;">Manage Order Status</h2>
        <p class="text-muted">
            View customer order details and update the order status.
        </p>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="d-block mb-3" />

        <asp:Panel ID="pnlOrder" runat="server" Visible="false">

            <div class="card shadow-sm border-0">
                <div class="card-header text-white"
                    style="background:#17165c;">
                    <h5 class="mb-0">Order Information</h5>
                </div>

                <div class="card-body">
                    <div class="row g-3">

                        <div class="col-md-6">
                            <strong>Order ID:</strong>
                            <asp:Label ID="lblOrderID" runat="server" />
                        </div>

                        <div class="col-md-6">
                            <strong>Customer Name:</strong>
                            <asp:Label ID="lblCustomerName" runat="server" />
                        </div>

                        <div class="col-md-6">
                            <strong>Phone:</strong>
                            <asp:Label ID="lblPhone" runat="server" />
                        </div>

                        <div class="col-md-6">
                            <strong>Order Date:</strong>
                            <asp:Label ID="lblOrderDate" runat="server" />
                        </div>

                        <div class="col-md-6">
                            <strong>Total Amount:</strong>
                            Rs. <asp:Label ID="lblTotalAmount" runat="server" />
                        </div>

                        <div class="col-md-6">
                            <strong>Current Status:</strong>
                            <asp:Label ID="lblCurrentStatus" runat="server" />
                        </div>

                        <div class="col-md-6">
                            <label class="form-label">
                                Select New Status
                            </label>

                            <asp:DropDownList ID="ddlStatus"
                                runat="server"
                                CssClass="form-select">
                                <asp:ListItem Value="Pending">Pending</asp:ListItem>
                                <asp:ListItem Value="Processing">Processing</asp:ListItem>
                                <asp:ListItem Value="Shipped">Shipped</asp:ListItem>
                                <asp:ListItem Value="Delivered">Delivered</asp:ListItem>
                                <asp:ListItem Value="Cancelled">Cancelled</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                    </div>

                    <div class="mt-4">
                        <asp:Button ID="btnUpdateStatus"
                            runat="server"
                            Text="Save Status"
                            CssClass="btn btn-warning me-2"
                            OnClick="btnUpdateStatus_Click" />

                        <asp:Button ID="btnBack"
                            runat="server"
                            Text="Back to Orders"
                            CssClass="btn btn-outline-primary"
                            OnClick="btnBack_Click"
                            CausesValidation="false" />
                    </div>
                </div>
            </div>

        </asp:Panel>

    </div>

</asp:Content>
