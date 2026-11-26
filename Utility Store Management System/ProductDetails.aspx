
<%@ Page Title="Product Details"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="ProductDetails.aspx.cs"
    Inherits="Utility_Store_Management_System.ProductDetails" %>

<asp:Content
    ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <!-- Product Details CSS -->
    <link href="CSS/ProductDetails.css?v=2"
          rel="stylesheet" />

    <!-- Product Details -->
    <main class="container product-details-container">

        <div class="row">

            <!-- Product Image -->
            <div class="col-md-6">

                <div class="product-image-box">

                    <asp:Image
                        ID="imgProduct"
                        runat="server"
                        CssClass="product-image"
                        AlternateText="Product Image" />

                </div>

            </div>

            <!-- Product Information -->
            <div class="col-md-6">

                <div class="product-info">

                    <h1>
                        <asp:Label
                            ID="lblProductName"
                            runat="server">
                        </asp:Label>
                    </h1>

                    <!-- Price -->
                    <div class="price-section">

                        <asp:Label
                            ID="lblDiscountedPrice"
                            runat="server"
                            CssClass="discounted-price">
                        </asp:Label>

                        <asp:Label
                            ID="lblOriginalPrice"
                            runat="server"
                            CssClass="original-price">
                        </asp:Label>

                    </div>

                    <!-- Availability -->
                    <div class="availability">

                        <strong>Availability:</strong>

                        <asp:Label
                            ID="lblQuantity"
                            runat="server">
                        </asp:Label>

                    </div>

                    <!-- Description -->
                    <div class="description">

                        <h5>Description</h5>

                        <asp:Label
                            ID="lblDescription"
                            runat="server">
                        </asp:Label>

                    </div>

                    <!-- Quantity -->
                    <div class="quantity-section">

                        <label for="txtQuantity">
                            Quantity
                        </label>

                        <asp:TextBox
                            ID="txtQuantity"
                            runat="server"
                            Text="1"
                            TextMode="Number"
                            CssClass="form-control quantity-input">
                        </asp:TextBox>

                    </div>

                    <!-- Add To Cart -->
                    <asp:Button
                        ID="btnAddToCart"
                        runat="server"
                        Text="Add to Cart"
                        CssClass="add-cart-button"
                        OnClick="btnAddToCart_Click" />

                </div>

            </div>

        </div>

    </main>

</asp:Content>
