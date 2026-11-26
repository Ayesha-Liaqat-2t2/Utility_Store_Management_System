<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="MyOrders.aspx.cs"
    Inherits="Utility_Store_Management_System.MyOrders" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta charset="utf-8" />

    <meta name="viewport"
          content="width=device-width, initial-scale=1" />

    <title>My Orders - Utility Store</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet" />

    <link href="CSS/Home.css"
          rel="stylesheet" />

</head>

<body>

<form id="form1" runat="server">

    <!-- Header -->

    <header>

        <div class="container py-3">

            <div class="d-flex justify-content-between align-items-center">

                <a href="Home.aspx"
                   class="text-decoration-none">

                    <h3>Utility Store</h3>

                </a>

                <div>

                    <a href="Cart.aspx"
                       class="header-action cart-action me-3">

                        <i class="bi bi-cart3"></i>

                        <span>Cart</span>

                    </a>

                    <a href="MyOrders.aspx"
                       class="header-action">

                        <i class="bi bi-box-seam"></i>

                        <span>My Orders</span>

                    </a>

                </div>

            </div>

        </div>

    </header>


    <!-- My Orders -->

    <main class="container my-5">

        <div class="row justify-content-center">

            <div class="col-md-8">

                <h2 class="mb-4 text-center">
                    My Orders
                </h2>


                <!-- Search Form -->

                <div class="card p-4 mb-4">

                    <h5 class="mb-3">
                        Find Your Orders
                    </h5>


                    <div class="mb-3">

                        <label class="form-label">
                            Customer Name
                        </label>

                        <asp:TextBox
                            ID="txtCustomerName"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Enter your name">
                        </asp:TextBox>

                    </div>


                    <div class="mb-3">

                        <label class="form-label">
                            Phone Number
                        </label>

                        <asp:TextBox
                            ID="txtPhone"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Enter your phone number">
                        </asp:TextBox>

                    </div>


                    <asp:Button
                        ID="btnSearchOrders"
                        runat="server"
                        Text="View My Orders"
                        CssClass="btn btn-primary"
                        OnClick="btnSearchOrders_Click" />

                </div>


                <!-- Message -->

                <asp:Label
                    ID="lblMessage"
                    runat="server"
                    CssClass="alert alert-info d-block"
                    Visible="false">
                </asp:Label>


                <!-- Orders -->

                <asp:GridView
                    ID="gvOrders"
                    runat="server"
                    AutoGenerateColumns="False"
                    CssClass="table table-bordered table-hover"
                    Visible="false">

                    <Columns>

                        <asp:BoundField
                            DataField="OrderID"
                            HeaderText="Order ID" />

                        <asp:BoundField
                            DataField="OrderDate"
                            HeaderText="Order Date"
                            DataFormatString="{0:dd-MMM-yyyy}" />

                        <asp:BoundField
                            DataField="TotalAmount"
                            HeaderText="Total Amount"
                            DataFormatString="Rs. {0:N2}" />

                        <asp:BoundField
                            DataField="OrderStatus"
                            HeaderText="Status" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>

    </main>


    <!-- Footer -->

    <footer class="text-center py-4">

        <p>
            © 2026 Utility Store. All Rights Reserved.
        </p>

    </footer>

</form>

</body>

</html>