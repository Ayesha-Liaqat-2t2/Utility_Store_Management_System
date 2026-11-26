<%@ Page Title="Category Products"
Language="C#"
MasterPageFile="~/Site.Master"
AutoEventWireup="true"
CodeBehind="CategoryProducts.aspx.cs"
Inherits="Utility_Store_Management_System.CategoryProducts" %>

<asp:Content
ID="Content1"
ContentPlaceHolderID="MainContent"
runat="server">


<!-- Category Products CSS -->
<link href="CSS/CategoryProducts.css?v=2"
      rel="stylesheet" />

<div class="container">

    <!-- Page Title -->

    <h2 class="page-title">

        <asp:Label
            ID="lblCategoryName"
            runat="server"
            Text="Products">
        </asp:Label>

    </h2>


    <div class="row">

        <div class="products-container">

            <asp:Repeater
                ID="rptProducts"
                runat="server">

                <ItemTemplate>

                    <!-- ================= PRODUCT CARD ================= -->

                    <div class="product-card">


                        <!-- Discount Badge -->

                        <div class="discount-badge"
                             style='<%# Convert.ToDecimal(Eval("Discount")) > 0 ? "" : "display:none;" %>'>

                            <%# Eval("Discount") %>% OFF

                        </div>


                        <!-- Product Image -->

                        <div class="product-image">

                            <a href='ProductDetails.aspx?ProductID=<%# Eval("ProductID") %>'>

                                <img src='<%# Eval("Image") %>'
                                     alt='<%# Eval("ProductName") %>' />

                            </a>

                        </div>


                        <!-- Product Details -->

                        <div class="product-details">


                            <!-- Product Name -->

                            <h3 class="product-name">
 
                                  <a href='ProductDetails.aspx?ProductID=<%# Eval("ProductID") %>'
                                     style="color: black; text-decoration: none;">

                                          <%# Eval("ProductName") %>

                                   </a>

                            </h3>


                            <!-- ================= PRICE ================= -->

                            <div class="product-price">


                                <!-- Original Price -->

                                <span class="old-price"
                                      style='<%# Convert.ToDecimal(Eval("Discount")) > 0 ? "" : "display:none;" %>'>

                                    Rs. <%# Eval("Price", "{0:N2}") %>

                                </span>


                                <!-- Discounted Price -->

                                <span class="discount-price"
                                      style='<%# Convert.ToDecimal(Eval("Discount")) > 0 ? "" : "display:none;" %>'>

                                    Rs.

                                    <%#
                                        (
                                            Convert.ToDecimal(Eval("Price"))
                                            -
                                            (
                                                Convert.ToDecimal(Eval("Price"))
                                                *
                                                Convert.ToDecimal(Eval("Discount"))
                                                / 100
                                            )
                                        ).ToString("N2")
                                    %>

                                </span>


                                <!-- Normal Price -->

                                <span
                                    style='<%# Convert.ToDecimal(Eval("Discount")) == 0 ? "" : "display:none;" %>'>

                                    Rs. <%# Eval("Price", "{0:N2}") %>

                                </span>


                            </div>


                            <!-- ================= ADD TO CART ================= -->

                            <asp:Button
    ID="btnAddToCart"
    runat="server"
    Text="Add to Cart"
    CssClass="add-cart-button"
    CommandName="AddToCart"
    CommandArgument='<%# Eval("ProductID") %>'
    OnCommand="btnAddToCart_Command" />


                        </div>

                    </div>

                </ItemTemplate>

            </asp:Repeater>

        </div>

    </div>

</div>


</asp:Content>
