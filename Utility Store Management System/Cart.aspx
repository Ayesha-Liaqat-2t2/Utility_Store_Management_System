<%@ Page Title="Shopping Cart"
Language="C#"
MasterPageFile="~/Site.Master"
AutoEventWireup="true"
CodeBehind="Cart.aspx.cs"
Inherits="Utility_Store_Management_System.Cart" %>

<asp:Content
ID="Content1"
ContentPlaceHolderID="MainContent"
runat="server">


<!-- Home CSS -->
<link href="CSS/Home.css"
      rel="stylesheet" />

<!-- ================= CART ================= -->

<main class="container cart-container">

    <div class="category-heading">

        <span class="heading-line"></span>

        <h2>Shopping Cart</h2>

        <span class="heading-line"></span>

    </div>


    <!-- ================= CART ITEMS ================= -->

    <asp:Repeater
        ID="rptCart"
        runat="server"
        OnItemCommand="rptCart_ItemCommand">

        <HeaderTemplate>

            <table class="table">

                <thead>

                    <tr>

                        <th>Product</th>

                        <th>Price</th>

                        <th>Quantity</th>

                        <th>Subtotal</th>

                        <th>Action</th>

                    </tr>

                </thead>

                <tbody>

        </HeaderTemplate>


        <ItemTemplate>

            <tr>

                <!-- Product -->

                <td>

                    <div class="d-flex align-items-center">

                        <img src='<%# Eval("Image") %>'
                             alt='<%# Eval("ProductName") %>'
                             style="width:70px;height:70px;object-fit:cover;margin-right:15px;" />

                        <span>
                            <%# Eval("ProductName") %>
                        </span>

                    </div>

                </td>


                <!-- Price -->

                <td>

                    Rs.
                    <%#
                        Convert.ToDecimal(
                            Eval("DiscountedPrice")
                        ).ToString("N2")
                    %>

                </td>


                <!-- Quantity -->

                <td>

                    <div class="d-flex align-items-center">

                        <asp:LinkButton
                            ID="btnDecrease"
                            runat="server"
                            Text="−"
                            CommandName="Decrease"
                            CommandArgument='<%# Eval("ProductID") %>'
                            CssClass="btn btn-sm btn-outline-secondary">
                        </asp:LinkButton>


                        <span style="margin:0 12px; font-weight:bold;">

                            <%# Eval("Quantity") %>

                        </span>


                        <asp:LinkButton
                            ID="btnIncrease"
                            runat="server"
                            Text="+"
                            CommandName="Increase"
                            CommandArgument='<%# Eval("ProductID") %>'
                            CssClass="btn btn-sm btn-outline-secondary">
                        </asp:LinkButton>

                    </div>

                </td>


                <!-- Subtotal -->

                <td>

                    Rs.

                    <%#
                        (
                            Convert.ToDecimal(
                                Eval("DiscountedPrice")
                            )
                            *
                            Convert.ToInt32(
                                Eval("Quantity")
                            )
                        ).ToString("N2")
                    %>

                </td>


                <!-- Remove -->

                <td>

                    <asp:LinkButton
                        ID="btnRemove"
                        runat="server"
                        Text="Remove"
                        CommandName="Remove"
                        CommandArgument='<%# Eval("ProductID") %>'
                        CssClass="btn btn-sm btn-danger"
                        OnClientClick="return confirm('Are you sure you want to remove this item?');">

                    </asp:LinkButton>

                </td>

            </tr>

        </ItemTemplate>


        <FooterTemplate>

                </tbody>

            </table>

        </FooterTemplate>

    </asp:Repeater>


    <!-- ================= EMPTY CART ================= -->

    <asp:Label
        ID="lblEmptyCart"
        runat="server"
        Text="Your cart is empty."
        CssClass="empty-cart"
        Visible="false">

    </asp:Label>


    <!-- ================= TOTAL ================= -->

    <div class="cart-total">

        <strong>
            Total:
        </strong>

        <asp:Label
            ID="lblTotal"
            runat="server">

        </asp:Label>

    </div>


    <!-- ================= CHECKOUT BUTTON ================= -->

    <div class="text-end mt-3">

        <asp:Button
            ID="btnCheckout"
            runat="server"
            Text="Proceed to Checkout"
            CssClass="btn btn-primary"
            OnClick="btnCheckout_Click" />

    </div>

</main>


</asp:Content>
