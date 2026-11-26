<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Login.aspx.cs"
    Inherits="Utility_Store_Management_System.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta charset="utf-8" />

    <meta name="viewport"
          content="width=device-width, initial-scale=1" />

    <title>Login - Utility Store</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet" />

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet" />

    <!-- Custom CSS -->
    <link href="CSS/Login.css?v=2"
          rel="stylesheet" />

</head>


<body>

<form id="form1" runat="server">


    <!-- ================= TOP CONTACT BAR ================= -->

    <div class="top-contact-bar">

        <div class="container">

            <div class="d-flex justify-content-between align-items-center flex-wrap">


                <!-- Left Side -->

                <div class="d-flex align-items-center gap-4 contact-left">

                    <div class="contact-item">

                        <i class="bi bi-telephone-fill"></i>

                        <span>0300-1234567</span>

                    </div>


                    <div class="divider"></div>


                    <div class="contact-item">

                        <i class="bi bi-envelope-fill"></i>

                        <span>support@utilitystore.com</span>

                    </div>

                </div>


                <!-- Right Side -->

                <div class="contact-item delivery-text">

                    <i class="bi bi-truck"></i>

                    <span>
                        Free Delivery on Orders Above Rs. 5,000
                    </span>

                </div>


            </div>

        </div>

    </div>



    <!-- ================= HERO ================= -->

<!-- BANNER CONTAINER: Slimmer height for a modern e-commerce look -->
<div style="width: 100vw; position: relative; left: 50%; right: 50%; margin-left: -50vw; margin-right: -50vw; background-color: #0b1120; text-align: center; overflow: hidden;">
    
    <img src="Images/Banners/banner400.jfif?v=1000" 
         alt="Grocery Store Banner" 
         style="width: 100%; max-width: 1600px; height: 280px; object-fit: cover; object-position: center; display: block; margin: 0 auto;" />

</div>




    <!-- ================= LOGIN ================= -->

    <main class="login-section">

        <div class="login-container">


            <!-- Heading -->

            <h2 class="login-title">

                Welcome <span>Back!</span>

            </h2>


            <p class="login-subtitle">

                Sign in to your account and continue shopping.

            </p>



            <!-- Message -->

            <asp:Label
                ID="lblMessage"
                runat="server"
                CssClass="message">
            </asp:Label>



            <!-- ================= EMAIL ================= -->

            <div class="form-group">

                <label class="form-label">

                    Email Address

                </label>


                <div class="input-wrapper">

                    <i class="bi bi-envelope input-icon"></i>


                    <asp:TextBox
                        ID="txtEmail"
                        runat="server"
                        CssClass="form-control"
                        TextMode="Email"
                        placeholder="Enter your email address">
                    </asp:TextBox>

                </div>

            </div>



            <!-- ================= PASSWORD ================= -->

            <div class="form-group">

                <div class="password-heading">

                    <label class="form-label">

                        Password

                    </label>


                    <a href="#"
                       onclick="return false;">

                        Forgot Password?

                    </a>

                </div>


                <div class="input-wrapper">

                    <i class="bi bi-lock input-icon"></i>


                    <asp:TextBox
                        ID="txtPassword"
                        runat="server"
                        CssClass="form-control password-input"
                        TextMode="Password"
                        placeholder="Enter your password">
                    </asp:TextBox>


                    <i class="bi bi-eye password-eye"
                       onclick="togglePassword(this)">
                    </i>

                </div>

            </div>

            




            <!-- ================= REMEMBER ME ================= -->

            <div class="remember-me">

                <asp:CheckBox
                    ID="chkRemember"
                    runat="server" />

                <label for="chkRemember">

                    Remember me

                </label>

            </div>



            <!-- ================= SIGN IN BUTTON ================= -->

            <asp:Button
                ID="btnLogin"
                runat="server"
                Text="Sign In"
                CssClass="btn-login"
                OnClick="btnLogin_Click" />



            <!-- ================= REGISTER LINK ================= -->

            <div class="register-section">

                <span>
                    Don't have an account?
                </span>

                <a href="Registration.aspx">

                    Create Account

                </a>

            </div>
            

        </div>

    </main>



    <!-- ================= FOOTER ================= -->

    <footer class="footer-banner">


        <div class="footer-content">


            <!-- Free Delivery -->

            <div class="footer-feature">

                <div class="footer-icon">

                    <i class="bi bi-truck"></i>

                </div>


                <div>

                    <h4>
                        Free Delivery
                    </h4>

                    <p>
                        On orders above Rs. 5,000
                    </p>

                </div>

            </div>



            <!-- Secure Payment -->

            <div class="footer-feature">

                <div class="footer-icon">

                    <i class="bi bi-shield-lock"></i>

                </div>


                <div>

                    <h4>
                        Secure Payment
                    </h4>

                    <p>
                        100% secure payment
                    </p>

                </div>

            </div>


        </div>

    </footer>



</form>



<!-- ================= PASSWORD TOGGLE ================= -->

<script>

    function togglePassword(icon) {

        var input = document.getElementById(
            '<%= txtPassword.ClientID %>'
        );


        if (input.type === "password") {

            input.type = "text";

            icon.classList.remove("bi-eye");

            icon.classList.add("bi-eye-slash");

        }

        else {

            input.type = "password";

            icon.classList.remove("bi-eye-slash");
            
            icon.classList.add("bi-eye");

        }

    }

</script>


</body>

</html>