<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="LearnXAcademy.Pages.Account.Register" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Register - AgeWiseDigital</title>
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: linear-gradient(to bottom right, #f0f5ff, #fff0f5);
            margin: 0;
            padding: 40px 20px;
            color: #111827;
        }

        .header {
            text-align: center;
            margin-bottom: 30px;
        }

        .header h1 {
            font-size: 24px;
            font-weight: bold;
            margin-top: 10px;
        }

        .header span {
            color: #004aad;
        }

        .header p {
            font-size: 14px;
            color: #6b7280;
            margin-top: 5px;
        }

        .info-box {
            max-width: 430px;
            margin: 0 auto 30px auto;
            background-color: #e7fbe9;
            border: 1px solid #bbf7d0;
            color: #065f46;
            padding: 18px 22px;
            border-radius: 10px;
            font-size: 14px;
        }

        .info-box ul {
            padding-left: 20px;
            margin-top: 10px;
        }

        .register-container {
            max-width: 430px;
            margin: auto;
            background-color: #fff;
            padding: 32px 28px;
            border-radius: 12px;
            box-shadow: 0 8px 22px rgba(0, 0, 0, 0.05);
        }

        h2 {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .form-subtext {
            font-size: 14px;
            color: #6b7280;
            margin-bottom: 20px;
        }

        .form-control {
            width: 100%;
            padding: 12px;
            font-size: 14px;
            border: 1px solid #e5e7eb;
            background-color: #f9fafb;
            border-radius: 8px;
            margin-bottom: 16px;
            box-sizing: border-box;
        }

        .form-control:focus {
            outline: none;
            background-color: #fff;
            border-color: #2563eb;
        }

        small.password-hint {
            font-size: 12px;
            color: #6b7280;
            margin-top: -10px;
            margin-bottom: 10px;
            display: block;
        }

        .btn-primary {
            width: 100%;
            padding: 12px;
            font-size: 15px;
            font-weight: 600;
            border: none;
            border-radius: 8px;
            background-color: #000;
            color: white;
            cursor: pointer;
            margin-top: 10px;
            transition: background-color 0.3s ease;
        }

        .btn-primary:hover {
            background-color: #111;
        }

        .message {
            text-align: center;
            margin-bottom: 10px;
            color: #dc2626;
            font-size: 14px;
        }

        .footer-text {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: #6b7280;
        }

        .footer-text a {
            color: #2563eb;
            text-decoration: none;
        }

        .footer-text a:hover {
            text-decoration: underline;
        }

        .back-link {
            text-align: center;
            margin-top: 35px;
            font-size: 13px;
            color: #6b7280;
        }

        .back-link a {
            color: #4b5563;
            text-decoration: none;
        }

        .back-link a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <!-- Header -->
        <div class="header">
            <h1>AgeWiseDigital</h1>
            <p>Start your learning journey today</p>
        </div>

        <!-- Benefits Box -->
       

        <!-- Form Container -->
        <div class="register-container">
            <h2>Sign Up</h2>
            <p class="form-subtext">Create your account to start learning</p>

            <asp:Label ID="lblMessage" runat="server" CssClass="message" />

            <asp:TextBox ID="txtUsername" runat="server" CssClass="form-control" Placeholder="Choose a username" />
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" Placeholder="Enter your email" />
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Create a password" />
            <small class="password-hint">Must be at least 6 characters</small>
            <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password" Placeholder="Confirm your password" />

            <asp:Button ID="btnRegister" runat="server" Text="Create Account" OnClick="btnRegister_Click" CssClass="btn-primary" />
            <asp:Button ID="btnLoginNow" runat="server" Text="Sign In Now" OnClick="btnLoginNow_Click" CssClass="btn-primary" Visible="false" />

            <div class="footer-text">
                Already have an account? <a href="Login.aspx">Sign in</a>
            </div>
        </div>

        <!-- Footer Link -->
        <div class="back-link">
            <a href="~/Pages/Public/Home.aspx">← Back to Home</a>
        </div>

    </form>
</body>
</html>
