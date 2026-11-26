<%@ Page Title="Checkout"
Language="C#"
MasterPageFile="~/Site.Master"
AutoEventWireup="true"
CodeBehind="Checkout.aspx.cs"
Inherits="Utility_Store_Management_System.Checkout" %>

<asp:Content
ID="Content1"
ContentPlaceHolderID="MainContent"
runat="server">

<!-- Home CSS -->
<link href="CSS/Home.css"
      rel="stylesheet" />


<!-- ================= CHECKOUT ================= -->

<main class="container my-5">

    <h2 class="mb-4">
        Checkout
    </h2>


    <div class="row">


        <!-- ================= CUSTOMER INFORMATION ================= -->

        <div class="col-md-7">

            <div class="card p-4">

                <h4 class="mb-4">
                    Delivery Information
                </h4>


                <!-- Customer Name -->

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


                <!-- Phone Number -->

                <div class="mb-3">

                    <label class="form-label">
                        Phone Number
                    </label>

                    <asp:TextBox
                        ID="txtPhone"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Enter phone number">
                    </asp:TextBox>

                </div>


                <!-- Delivery Address -->

                <div class="mb-3">

                    <label class="form-label">
                        Delivery Address
                    </label>

                    <asp:TextBox
                        ID="txtAddress"
                        runat="server"
                        CssClass="form-control"
                        TextMode="MultiLine"
                        Rows="4"
                        placeholder="Enter delivery address">
                    </asp:TextBox>

                </div>


                <!-- Place Order -->

                <asp:Button
                    ID="btnPlaceOrder"
                    runat="server"
                    Text="Place Order"
                    CssClass="btn btn-primary w-100 mt-3"
                    OnClick="btnPlaceOrder_Click" />


                <!-- ================= ORDER SUCCESS ================= -->

                <asp:Panel
                    ID="pnlOrderSuccess"
                    runat="server"
                    Visible="false"
                    CssClass="alert alert-success text-center mt-4">

                    <h4>

                        <i class="bi bi-check-circle-fill"></i>

                        Order Placed Successfully!

                    </h4>


                    <p class="mb-2">

                        Thank you for shopping with Utility Store.

                    </p>


                    <strong>

                        Your Order ID:

                        <asp:Label
                            ID="lblOrderID"
                            runat="server">
                        </asp:Label>

                    </strong>


                    <br />


                    <a href="Home.aspx"
                       class="btn btn-primary mt-3">

                        Continue Shopping

                    </a>

                </asp:Panel>

            </div>

        </div>


        <!-- ================= ORDER SUMMARY ================= -->

        <div class="col-md-5">

            <div class="card p-4">

                <h4 class="mb-4">
                    Order Summary
                </h4>


                <asp:Repeater
                    ID="rptCheckout"
                    runat="server">

                    <ItemTemplate>

                        <div class="d-flex justify-content-between mb-3">

                        

                            <!-- Product Name and Quantity -->
            <span>

                <%# Eval("ProductName") %>

                ×

                <%# Eval("Quantity") %>

            </span>


            <!-- Price per Product × Quantity -->
            <span>

                Rs.

                <%# Convert.ToDecimal(
                    Eval("DiscountedPrice")
                ).ToString("N2") %>

                ×

                <%# Eval("Quantity") %>

            </span>




                        </div>

                    </ItemTemplate>

                </asp:Repeater>


                <hr />


                <!-- Total -->

                <div class="d-flex justify-content-between">

                    <strong>
                        Total
                    </strong>


                    <strong>

                        <asp:Label
                            ID="lblCheckoutTotal"
                            runat="server"
                            Text="Rs. 0.00">
                        </asp:Label>

                    </strong>

                </div>

            </div>

        </div>

    </div>

</main>
```

</asp:Content>
