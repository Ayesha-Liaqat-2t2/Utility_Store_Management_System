<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="OrderConfirmation.aspx.cs"
    Inherits="Utility_Store_Management_System.OrderConfirmation" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta charset="utf-8" />

    <meta name="viewport"
          content="width=device-width, initial-scale=1" />

    <title>Order Confirmation - Utility Store</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet" />

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet" />

    <link href="CSS/Home.css"
          rel="stylesheet" />

</head>

<body>

<form id="form1" runat="server">

    <div class="container">

        <div class="row justify-content-center">

            <div class="col-md-7">

                <div class="card text-center p-5 mt-5">

                    <!-- Success Icon -->

                    <div class="mb-3">

                        <i class="bi bi-check-circle-fill"
                           style="font-size: 70px; color: green;">
                        </i>

                    </div>


                    <!-- Heading -->

                    <h2 class="mb-3">
                        Order Placed Successfully!
                    </h2>


                    <p class="text-muted">
                        Thank you for shopping with Utility Store.
                    </p>


                    <!-- Order ID -->

                    <div class="mt-4 mb-4">

                        <strong>
                            Your Order ID:
                        </strong>

                        <asp:Label
                            ID="lblOrderID"
                            runat="server"
                            CssClass="fw-bold">
                        </asp:Label>

                    </div>


                    <!-- Buttons -->

                    <div>

                        <a href="Home.aspx"
                           class="btn btn-primary me-2">

                            Continue Shopping

                        </a>


                        <a href="Cart.aspx"
                           class="btn btn-outline-secondary">

                            View Cart

                        </a>

                    </div>

                </div>

            </div>

        </div>

    </div>

</form>

</body>

</html>