<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Registration.aspx.cs"
    Inherits="Utility_Store_Management_System.Registration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">

    <meta charset="utf-8" />

    <meta name="viewport"
          content="width=device-width, initial-scale=1" />

    <title>Registration</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet" />

    <!-- Bootstrap Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"
          rel="stylesheet" />

   
    
    <!-- Custom CSS -->
    <link href="CSS/Registration.css?v=2"
          rel="stylesheet" />

</head>

<body>

<form id="form1" runat="server">

    <!-- Top Contact Bar -->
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
                <span>Free Delivery on Orders Above Rs. 5,000</span>
            </div>

        </div>
    </div>
</div>

    

<!-- ================= HERO ================= -->


<div style="width: 100vw; position: relative; left: 50%; right: 50%; margin-left: -50vw; margin-right: -50vw; background-color: #0b1120; text-align: center; overflow: hidden;">
    
    <img src="Images/Banners/banner400.jfif?v=1000" 
         alt="Grocery Store Banner" 
         style="width: 100%; max-width: 1600px; height: 280px; object-fit: cover; object-position: center; display: block; margin: 0 auto;" />

</div>


    <!-- ================= REGISTRATION ================= -->

    <main class="registration-section">

        <div class="registration-container">

            <h2 class="registration-title">
                Create Your <span>Account</span>
            </h2>


            <!-- Row 1 -->

            <div class="row">

                <!-- Full Name -->

                <div class="col-md-6 form-group">

                    <label class="form-label">
                        Full Name
                    </label>

                    <div class="input-wrapper">

                        <i class="bi bi-person input-icon"></i>

                        <asp:TextBox
                            ID="txtFullName"
                            runat="server"
                            CssClass="form-control"
                            placeholder="Enter your full name">
                        </asp:TextBox>

                    </div>

                </div>
                
                <!-- Phone -->

                <div class="col-md-6 form-group">

                    <label class="form-label">
                        Phone Number
                    </label>

                    <div class="input-wrapper">

                        <i class="bi bi-telephone input-icon"></i>

                        <asp:TextBox
                            ID="txtPhone"
                            runat="server"
                            CssClass="form-control"
                            placeholder="03XX-XXXXXXX">
                        </asp:TextBox>

                    </div>

                </div>

                </div>


            <!-- Row 2 -->

            <div class="row">

                <!-- Email -->

                <div class="col-md-6 form-group">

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
                            placeholder="Enter your email">
                        </asp:TextBox>

                    </div>

                </div>

                
                <!-- Confirm Password -->

                <div class="col-md-6 form-group">

                    <label class="form-label">
                        Confirm Password
                    </label>

                    <div class="input-wrapper">

                        <i class="bi bi-lock-fill input-icon"></i>

                        <asp:TextBox
                            ID="txtConfirmPassword"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Password"
                            placeholder="Confirm your password">
                        </asp:TextBox>

                        <i class="bi bi-eye password-eye"
                           onclick="togglePassword('txtConfirmPassword', this)">
                        </i>

                    </div>

                </div>


            </div>


            <!-- Row 3 -->

            <div class="row">

                <!-- Password -->

                <div class="col-md-6 form-group">

                    <label class="form-label">
                        Password
                    </label>

                    <div class="input-wrapper">

                        <i class="bi bi-lock input-icon"></i>

                        <asp:TextBox
                            ID="txtPassword"
                            runat="server"
                            CssClass="form-control"
                            TextMode="Password"
                            placeholder="Create a password">
                        </asp:TextBox>

                        <i class="bi bi-eye password-eye"
                           onclick="togglePassword('txtPassword', this)">
                        </i>

                    </div>

                </div>


            </div>


            <!-- Terms -->

            <div class="terms">

                <asp:CheckBox
                    ID="chkTerms"
                    runat="server" />

                I agree to the
                <a href="#" onclick="return false;">
                    Terms & Conditions
                </a>

                and

                <a href="#" onclick="return false;">
                    Privacy Policy
                </a>

            </div>


            <!-- Register Button -->

            <asp:Button
                ID="btnRegister"
                runat="server"
                Text="Create Account"
                CssClass="btn-register"
                OnClick="btnRegister_Click" />

            <!-- Message -->

            <asp:Label
                ID="lblMessage"
                runat="server"
                CssClass="message">
            </asp:Label>


            <!-- Login -->

            <div class="login-section">

                Already have an account?

                <a href="Login.aspx">
                    Sign in
                </a>

            </div>

        </div>

    </main>


    <!-- ================= FOOTER ================= -->

    <footer class="footer-banner">

        <div class="footer-content">

            <div class="footer-feature">

                <div class="footer-icon">
                    <i class="bi bi-truck"></i>
                </div>

                <div>
                    <h4>Free Delivery</h4>
                    <p>On orders above Rs. 5,000</p>
                </div>

            </div>


            <div class="footer-feature">

                <div class="footer-icon">
                    <i class="bi bi-shield-lock"></i>
                </div>

                <div>
                    <h4>Secure Payment</h4>
                    <p>100% secure payment</p>
                </div>

            </div>

        </div>

    </footer>


</form>


<!-- Password Toggle -->

<script>

    function togglePassword(id, icon) {

        var input = document.getElementById(id);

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