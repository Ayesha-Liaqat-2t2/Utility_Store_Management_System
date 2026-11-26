
<%@ Page Title="About Us"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

<style>
    .about-page {
        background: #f8f8fc;
        color: #333;
        padding-bottom: 0;
    }

    .about-hero {
        background: linear-gradient(110deg, #17165c, #21156f);
        color: white;
        padding: 65px 0;
        overflow: hidden;
    }

    .about-hero h1 {
        font-size: 42px;
        font-weight: 800;
        margin-bottom: 15px;
    }

    .about-hero p {
        font-size: 17px;
        line-height: 1.8;
        max-width: 550px;
        color: #eeeeff;
    }

    .about-hero img {
        width: 100%;
        height: 280px;
        object-fit: cover;
        border-radius: 18px;
        box-shadow: 0 8px 25px rgba(0,0,0,.2);
    }

    .orange-line {
        width: 55px;
        height: 4px;
        background: #ff8a00;
        border-radius: 5px;
        margin-bottom: 15px;
    }

    .about-section {
        padding: 55px 0;
    }

    .about-section h2 {
        color: #17165c;
        font-size: 29px;
        font-weight: 750;
        margin-bottom: 15px;
    }

    .about-section p {
        color: #555;
        font-size: 15px;
        line-height: 1.9;
    }

    .about-image {
        width: 100%;
        height: 245px;
        object-fit: cover;
        border-radius: 13px;
    }

    .about-card {
        background: white;
        padding: 25px;
        border-radius: 14px;
        height: 100%;
        box-shadow: 0 4px 16px rgba(23,22,92,.06);
        transition: .3s;
        border: 1px solid #eeeeF5;
    }

    .about-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 8px 22px rgba(23,22,92,.12);
    }

    .about-icon {
        width: 55px;
        height: 55px;
        background: #f0efff;
        color: #17165c;
        display: flex;
        align-items: center;
        justify-content: center;
        border-radius: 12px;
        font-size: 25px;
        margin-bottom: 18px;
    }

    .about-card h5 {
        color: #17165c;
        font-weight: 700;
        margin-bottom: 10px;
    }

    .mission-box {
        background: #f0efff;
        border-radius: 16px;
        padding: 35px;
    }

    .category-card {
        background: white;
        padding: 22px 12px;
        border-radius: 12px;
        text-align: center;
        height: 100%;
        box-shadow: 0 3px 12px rgba(23,22,92,.05);
        border: 1px solid #eeeeF5;
    }

    .category-card i {
        color: #ff8a00;
        font-size: 32px;
        margin-bottom: 12px;
        display: block;
    }

    .category-card h6 {
        color: #17165c;
        font-weight: 700;
        margin-bottom: 7px;
    }

    .category-card p {
        font-size: 13px;
        margin-bottom: 0;
    }

    .why-section {
        background: #f0efff;
        padding: 55px 0;
    }

    .contact-box {
        background: white;
        border-radius: 15px;
        padding: 30px;
        box-shadow: 0 4px 15px rgba(23,22,92,.06);
    }

   /* Contact section styling only */
.about-page .contact-item {
    display: flex;
    align-items: center;
    gap: 12px;
    margin: 15px 0;
    color: #444;
    word-break: break-word;
}

.about-page .contact-item i {
    color: #ff8a00;
    font-size: 22px;
}
    .about-contact-btn {
        background: #ff8a00;
        color: white;
        padding: 12px 25px;
        border-radius: 7px;
        font-weight: 600;
        text-decoration: none;
        display: inline-block;
        transition: .3s;
    }

    .about-contact-btn:hover {
        background: #e87900;
        color: white;
    }

    @media(max-width:767px) {
        .about-hero {
            padding: 40px 0;
        }

        .about-hero h1 {
            font-size: 32px;
        }

        .about-hero img {
            margin-top: 25px;
            height: 220px;
        }

        .about-section {
            padding: 35px 0;
        }

        .about-section h2 {
            font-size: 25px;
        }

        .mission-box {
            padding: 22px;
        }
    }
</style>

<div class="about-page">

    <!-- HERO SECTION -->
    <section class="about-hero">
        <div class="container">
            <div class="row align-items-center">

                <div class="col-lg-6">
                    <div class="orange-line"></div>

                    <h1>About Us</h1>

                    <h4 class="mb-3">
                        Your Trusted Online Utility Store
                    </h4>

                    <p>
                        Making your everyday shopping simple,
                        convenient and affordable. Find all your
                        daily essentials in one place with our
                        online utility store.
                    </p>
                </div>

                <div class="col-lg-6">
                    <img
                        src="https://images.unsplash.com/photo-1542838132-92c53300491e?w=900"
                        alt="Fresh grocery products" />
                </div>

            </div>
        </div>
    </section>


    <!-- ABOUT OUR STORE -->
    <section class="about-section">
        <div class="container">
            <div class="row align-items-center g-4">

                <div class="col-lg-5">
                    <img
                        class="about-image"
                          src="https://images.unsplash.com/photo-1542838132-92c53300491e?w=900"
                        alt="Shopping at a grocery store" />
                </div>

                <div class="col-lg-7">

                    <div class="orange-line"></div>

                    <h2>About Our Store</h2>

                    <p>
                        Utility Store is an online shopping platform
                        designed to make everyday shopping easier.
                        We bring a wide range of daily-use products
                        together so customers can shop conveniently
                        from their homes.
                    </p>

                    <p>
                        From groceries and beverages to personal care
                        and household essentials, our goal is to
                        provide a simple and convenient shopping
                        experience for everyone.
                    </p>

                </div>

            </div>
        </div>
    </section>


    <!-- OUR MISSION -->
    <section class="about-section pt-0">
        <div class="container">
            <div class="mission-box">
                <div class="row align-items-center g-4">

                    <div class="col-lg-7">
                        <div class="orange-line"></div>

                        <h2>Our Mission</h2>

                        <p class="mb-0">
                            Our mission is to provide quality daily-use
                            products at affordable prices and make
                            online shopping simple and convenient.
                            We aim to save customers time by bringing
                            their everyday needs to their doorstep.
                        </p>
                    </div>

                    <div class="col-lg-5 text-center">
                        <i class="bi bi-bullseye"
                           style="font-size:120px;color:#17165c;">
                        </i>
                    </div>

                </div>
            </div>
        </div>
    </section>


    <!-- WHAT WE OFFER -->
    <section class="about-section pt-3">
        <div class="container">

            <div class="text-center mb-4">
                <div class="orange-line mx-auto"></div>
                <h2>What We Offer</h2>

                <p>
                    Explore everyday essentials available in our store.
                </p>
            </div>

            <div class="row g-3">

                <div class="col-6 col-md-4 col-lg-2">
                    <div class="category-card">
                        <i class="bi bi-basket"></i>
                        <h6>Groceries</h6>
                        <p>Everyday food essentials</p>
                    </div>
                </div>

                <div class="col-6 col-md-4 col-lg-2">
                    <div class="category-card">
                        <i class="bi bi-cup-straw"></i>
                        <h6>Beverages</h6>
                        <p>Drinks and juices</p>
                    </div>
                </div>

                <div class="col-6 col-md-4 col-lg-2">
                    <div class="category-card">
                        <i class="bi bi-droplet"></i>
                        <h6>Personal Care</h6>
                        <p>Daily care products</p>
                    </div>
                </div>

                <div class="col-6 col-md-4 col-lg-2">
                    <div class="category-card">
                        <i class="bi bi-house"></i>
                        <h6>Household</h6>
                        <p>Home essentials</p>
                    </div>
                </div>

                <div class="col-6 col-md-4 col-lg-2">
                    <div class="category-card">
                        <i class="bi bi-cookie"></i>
                        <h6>Snacks</h6>
                        <p>Tasty everyday snacks</p>
                    </div>
                </div>

                <div class="col-6 col-md-4 col-lg-2">
                    <div class="category-card">
                        <i class="bi bi-bag-heart"></i>
                        <h6>Daily Needs</h6>
                        <p>Products for everyone</p>
                    </div>
                </div>

            </div>
        </div>
    </section>


    <!-- WHY CHOOSE US -->
    <section class="why-section">
        <div class="container">

            <div class="text-center mb-5">
                <div class="orange-line mx-auto"></div>
                <h2>Why Choose Us?</h2>
                <p>
                    We work to make your shopping experience better.
                </p>
            </div>

            <div class="row g-4">

                <div class="col-md-6 col-lg-3">
                    <div class="about-card text-center">
                        <div class="about-icon mx-auto">
                            <i class="bi bi-award"></i>
                        </div>
                        <h5>Quality Products</h5>
                        <p>
                            We aim to provide quality products
                            for your everyday needs.
                        </p>
                    </div>
                </div>

                <div class="col-md-6 col-lg-3">
                    <div class="about-card text-center">
                        <div class="about-icon mx-auto">
                            <i class="bi bi-tags"></i>
                        </div>
                        <h5>Affordable Prices</h5>
                        <p>
                            Shop for daily essentials at
                            reasonable prices.
                        </p>
                    </div>
                </div>

                <div class="col-md-6 col-lg-3">
                    <div class="about-card text-center">
                        <div class="about-icon mx-auto">
                            <i class="bi bi-truck"></i>
                        </div>
                        <h5>Home Delivery</h5>
                        <p>
                            Enjoy convenient delivery
                            right to your doorstep.
                        </p>
                    </div>
                </div>

                <div class="col-md-6 col-lg-3">
                    <div class="about-card text-center">
                        <div class="about-icon mx-auto">
                            <i class="bi bi-headset"></i>
                        </div>
                        <h5>Customer Support</h5>
                        <p>
                            We value our customers and
                            their shopping experience.
                        </p>
                    </div>
                </div>

            </div>
        </div>
    </section>


    <!-- CUSTOMER SATISFACTION -->
    <section class="about-section">
        <div class="container">
            <div class="row align-items-center g-4">

                <div class="col-lg-5 text-center">
                    <i class="bi bi-heart-fill"
                       style="font-size:120px;color:#ff8a00;">
                    </i>
                </div>

                <div class="col-lg-7">
                    <div class="orange-line"></div>

                    <h2>Our Commitment to You</h2>

                    <p>
                        Customer satisfaction is important to us.
                        We are committed to making your shopping
                        experience convenient, reliable and enjoyable.
                        Your trust motivates us to keep improving
                        our services.
                    </p>
                </div>

            </div>
        </div>
    </section>


    <!-- CONTACT SECTION -->
    <section class="about-section pt-0">
        <div class="container">

            <div class="contact-box">

                <div class="row align-items-center g-4">

                    <div class="col-lg-7">

                        <div class="orange-line"></div>

                        <h2>Contact Us</h2>

                        <p>
                            Have a question or need assistance?
                            We are here to help you.
                        </p>

                        <div class="contact-item">
                            <i class="bi bi-telephone-fill"></i>
                            <span>0300-1234567</span>
                        </div>

                        <div class="contact-item">
                            <i class="bi bi-envelope-fill"></i>
                            <span>support@utilitystore.com</span>
                        </div>

                        <div class="contact-item">
                            <i class="bi bi-truck"></i>
                            <span>
                                Free Delivery on Orders Above Rs. 5,000
                            </span>
                        </div>

                    </div>

                    <div class="col-lg-5 text-lg-end">

                        <i class="bi bi-chat-heart"
                           style="font-size:100px;color:#17165c;">
                        </i>

                        <br />

                        <a href="ContactUs.aspx"
                           class="about-contact-btn mt-3">
                            Contact Us
                            <i class="bi bi-arrow-right ms-2"></i>
                        </a>

                    </div>

                </div>

            </div>
        </div>
    </section>

</div>

</asp:Content>
