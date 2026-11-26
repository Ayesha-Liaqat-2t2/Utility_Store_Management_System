<%@ Page Title="Home"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="Home.aspx.cs"
    Inherits="Utility_Store_Management_System.Home" %>

<asp:Content
    ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">


    <!-- ================= HERO ================= -->

    <div style="width: 100vw;
                position: relative;
                left: 50%;
                right: 50%;
                margin-left: -50vw;
                margin-right: -50vw;
                background-color: #0b1120;
                text-align: center;
                overflow: hidden;">

        <img src="Images/Banners/banner400.jfif?v=1000"
             alt="Grocery Store Banner"
             style="width: 100%;
                    max-width: 1600px;
                    height: 280px;
                    object-fit: cover;
                    object-position: center;
                    display: block;
                    margin: 0 auto;" />

    </div>


    <!-- ================= SHOP BY CATEGORIES ================= -->

    <section class="categories-section" id="categories">

        <div class="container">

            <!-- Section Heading -->

            <div class="category-heading">

                <span class="heading-line"></span>

                <h2>Shop By Categories</h2>

                <span class="heading-line"></span>

            </div>


            <!-- Categories -->

            <div class="categories-container">


                <!-- Fruits -->

                <a href="CategoryProducts.aspx?CategoryID=1"
                   class="category-card">

                    <div class="category-image">

                        <img src="Images/Categories/fruites.jfif"
                             alt="Fruits" />

                    </div>

                    <h3>Fruits</h3>

                </a>


                <!-- Vegetables -->

                <a href="CategoryProducts.aspx?CategoryID=2"
                   class="category-card">

                    <div class="category-image">

                        <img src="Images/Categories/vegitales.jfif"
                             alt="Vegetables" />

                    </div>

                    <h3>Vegetables</h3>

                </a>


                <!-- Meat -->

                <a href="CategoryProducts.aspx?CategoryID=3"
                   class="category-card">

                    <div class="category-image">

                        <img src="Images/Categories/meatcard.png"
                             alt="Meat" />

                    </div>

                    <h3>Meat</h3>

                </a>


                <!-- Snacks -->

                <a href="CategoryProducts.aspx?CategoryID=4"
                   class="category-card">

                    <div class="category-image">

                        <img src="Images/Categories/snackscard.jfif"
                             alt="Snacks" />

                    </div>

                    <h3>Snacks</h3>

                </a>


                <!-- Rice -->

                <a href="CategoryProducts.aspx?CategoryID=5"
                   class="category-card">

                    <div class="category-image">

                        <img src="Images/Categories/rice card.jfif"
                             alt="Rice" />

                    </div>

                    <h3>Rice</h3>

                </a>

            </div>

        </div>

    </section>


    <!-- ================= SPECIAL OFFERS ================= -->

    <section class="offers-section" id="offers">

        <div class="container">

            <!-- Section Heading -->

            <div class="category-heading">

                <span class="heading-line"></span>

                <h2>Special Offers</h2>

                <span class="heading-line"></span>

            </div>


            <!-- Special Offer Products -->

            <div class="offers-container">

                <asp:Repeater
                    ID="rptOffers"
                    runat="server">

                    <ItemTemplate>

                        <div class="offer-card">


                            <!-- Discount Badge -->

                            <div class="discount-badge">

                                <%# Eval("Discount") %>% OFF

                            </div>


                            <!-- Clickable Product Area -->

                            <a href='ProductDetails.aspx?ProductID=<%# Eval("ProductID") %>'
                               style="text-decoration: none;
                                      color: inherit;">


                                <!-- Product Image -->

                                <div class="offer-image">

                                    <img src='<%# Eval("Image") %>'
                                         alt='<%# Eval("ProductName") %>' />

                                </div>


                                <!-- Product Details -->

                                <div class="offer-details">

                                    <h3>

                                        <%# Eval("ProductName") %>

                                    </h3>


                                    <p class="offer-description">

                                        <%# Eval("Description") %>

                                    </p>


                                    <!-- Price -->

                                    <div class="offer-price">

                                        <span class="original-price">

                                            Rs. <%# Eval("Price", "{0:N2}") %>

                                        </span>


                                        <span class="discounted-price">

                                           Rs. <%# (Convert.ToDecimal(Eval("Price")) -
                                                   (Convert.ToDecimal(Eval("Price")) *
                                                    Convert.ToDecimal(Eval("Discount")) / 100))
                                                     .ToString("N2") %>

                                         </span>
                                    </div>

                                </div>

                            </a>


                            <!-- Add To Cart Button -->

                            <div class="offer-cart-area">

                                <asp:Button
                                    ID="btnAddToCart"
                                    runat="server"
                                    Text="Add to Cart"
                                    CssClass="add-cart-button"
                                    CommandArgument='<%# Eval("ProductID") %>'
                                    OnCommand="btnAddToCart_Command" />

                            </div>


                        </div>

                    </ItemTemplate>

                </asp:Repeater>

            </div>

        </div>

    </section>

</asp:Content>