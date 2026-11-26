
<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="AdminLogin.aspx.cs"
    Inherits="Utility_Store_Management_System.AdminLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Login | Utility Store</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f8f8fc;
            color: #333;
        }

        .top-bar {
            background: #17165c;
            color: white;
            padding: 18px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }

        .top-bar h2 {
            margin: 0;
            font-size: 22px;
        }

        .store-link {
            background: #ff8a00;
            color: white;
            text-decoration: none;
            padding: 10px 16px;
            border-radius: 6px;
            font-weight: bold;
        }

        .store-link:hover {
            background: #e97900;
        }

        .login-container {
            min-height: 80vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px 15px;
        }

        .login-card {
            background: white;
            width: 100%;
            max-width: 420px;
            padding: 35px;
            border-radius: 12px;
            box-shadow: 0 5px 25px rgba(0,0,0,0.10);
        }

        .login-card h1 {
            color: #17165c;
            text-align: center;
            margin: 0 0 10px;
        }

        .subtitle {
            text-align: center;
            color: #777;
            margin-bottom: 28px;
        }

        .form-label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .form-control {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            margin-bottom: 20px;
            font-size: 15px;
        }

        .form-control:focus {
            outline: none;
            border-color: #17165c;
        }

        .login-button {
            width: 100%;
            background: #17165c;
            color: white;
            padding: 13px;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .login-button:hover {
            background: #21156f;
        }

        .error-message {
            display: block;
            color: #d62828;
            margin-bottom: 15px;
            text-align: center;
        }

        .footer {
            text-align: center;
            padding: 15px;
            color: #777;
        }

        @media (max-width: 480px) {
            .login-card {
                padding: 25px 20px;
            }
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <header class="top-bar">
            <h2>Utility Store | Admin Portal</h2>

            <a href="Home.aspx" class="store-link">
                &#8592; Back to Store
            </a>
        </header>

        <main class="login-container">
            <div class="login-card">

                <h1>Admin Login</h1>

                <p class="subtitle">
                    Sign in to manage your utility store
                </p>

                <asp:Label ID="lblMessage"
                    runat="server"
                    CssClass="error-message"
                    EnableViewState="false">
                </asp:Label>

                <asp:Label ID="lblEmail"
                    runat="server"
                    AssociatedControlID="txtEmail"
                    CssClass="form-label"
                    Text="Email Address">
                </asp:Label>

                <asp:TextBox ID="txtEmail"
                    runat="server"
                    CssClass="form-control"
                    TextMode="Email"
                    MaxLength="254"
                    placeholder="Enter your admin email">
                </asp:TextBox>

                <asp:Label ID="lblPassword"
                    runat="server"
                    AssociatedControlID="txtPassword"
                    CssClass="form-label"
                    Text="Password">
                </asp:Label>

                <asp:TextBox ID="txtPassword"
                    runat="server"
                    CssClass="form-control"
                    TextMode="Password"
                    MaxLength="128"
                    placeholder="Enter your admin password">
                </asp:TextBox>

                <asp:Button ID="btnLogin"
                    runat="server"
                    Text="Login to Dashboard"
                    CssClass="login-button"
                    OnClick="btnLogin_Click" />

            </div>
        </main>

        <footer class="footer">
            © 2026 Utility Store Management System
        </footer>

    </form>
</body>
</html>
