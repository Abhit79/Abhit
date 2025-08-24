<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="LearnXAcademy.Pages.Account.Login" MasterPageFile="~/MasterPages/Site.Master" %>


<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        body {
            background-color: #f9fbff;
            font-family: 'Segoe UI', sans-serif;
        }

        .auth-header {
            text-align: center;
            margin-top: 50px;
            margin-bottom: 24px;
        }

        .auth-header img {
            height: 40px;
        }

        .auth-header h1 {
            font-size: 24px;
            font-weight: bold;
            margin-top: 10px;
            color: #111827;
        }

        .auth-header p {
            color: #6b7280;
            font-size: 14px;
        }

        .demo-box {
            background-color: #e8f0fe;
            padding: 16px;
            border-radius: 8px;
            margin: 0 auto 24px auto;
            max-width: 420px;
            font-size: 14px;
            border: 1px solid #c6dbff;
            color: #1e40af;
        }

        .demo-box p {
            margin: 6px 0;
        }

        .auth-container {
            max-width: 420px;
            margin: 0 auto 50px auto;
            padding: 32px;
            background: #ffffff;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.05);
        }

        .auth-title {
            font-size: 20px;
            font-weight: 600;
            text-align: center;
            margin-bottom: 20px;
            color: #111827;
        }

        .form-group {
            margin-bottom: 16px;
        }

        .form-control {
            width: 100%;
            padding: 12px;
            font-size: 14px;
            border: 1px solid #e5e7eb;
            border-radius: 8px;
            background-color: #f9fafb;
            color: #111827;
            transition: border-color 0.3s ease;
        }

        .form-control:focus {
            border-color: #2563eb;
            outline: none;
            background-color: #fff;
        }

        .btn-login {
            width: 100%;
            padding: 12px;
            font-size: 15px;
            background-color: #000;
            color: #fff;
            font-weight: 600;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .btn-login:hover {
            background-color: #111;
        }

        .alert-message {
            color: #dc2626;
            margin-bottom: 10px;
            font-size: 13px;
            text-align: center;
        }

        .register-link {
            text-align: center;
            margin-top: 16px;
            font-size: 14px;
            color: #6b7280;
        }

        .register-link a {
            color: #2563eb;
            text-decoration: none;
            font-weight: 500;
        }

        .register-link a:hover {
            text-decoration: underline;
        }
    </style>

    <!-- Logo and Heading -->
    <div class="auth-header">
        <h1 style="font-size:32px; color:#c084fc">AgeWiseDigital</h1>
        <p style="color:white; font-size:20px">Sign in to continue your learning journey</p>
    </div>

    <!-- Demo Credentials Box -->
 

    <!-- Login Form (unchanged markup) -->
    <div class="auth-container">
        <h2 class="auth-title">Welcome Back to AgeWiseDigital</h2>

        <asp:Label ID="lblMessage" runat="server" CssClass="alert-message" EnableViewState="false" />

        <div class="form-group">
            <asp:TextBox ID="txtUsername" style="padding:10px" runat="server" CssClass="form-control" Placeholder="Enter Username" />
        </div>

        <div class="form-group">
            <asp:TextBox ID="txtPassword" style="padding:10px" runat="server" TextMode="Password" CssClass="form-control" Placeholder="Enter Password" />
        </div>

        <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" CssClass="btn-login" />

        <div class="register-link">
            <span>Don't have an account?</span>
            <a style="color:blue;" href="Register.aspx">Register here</a>
        </div>
    </div>
</asp:Content>
