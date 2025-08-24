<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="LearnXAcademy.Pages.Public.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Contact Us
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .contact-wrapper {
            display: flex;
            flex-wrap: wrap;
            gap: 40px;
            padding: 20px 0;
        }

        .contact-form, .contact-info {
            flex: 1 1 400px;
            padding: 20px;
            background-color: #f9f9f9;
            border-radius: 6px;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        h2 {
            font-family: Arial, sans-serif;
            color: #2c3e50;
            margin-bottom: 10px;
        }

        p {
            font-size: 14px;
            color: #555;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            line-height: 1.6;
        }

        label {
            font-weight: bold;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        input[type="text"], textarea {
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
            transition: border-color 0.3s, box-shadow 0.3s;
            font-size: 14px;
            width: 100%;
            max-width: 100%;
            box-sizing: border-box;
        }

        input[type="text"]:focus, textarea:focus {
            border-color: #3498db;
            box-shadow: 0 0 5px rgba(52, 152, 219, 0.5);
            outline: none;
        }

        .aspNetButton {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 10px 20px;
            font-size: 14px;
            cursor: pointer;
            border-radius: 4px;
            transition: background-color 0.3s;
           
            margin-top: 10px;
        }

        .aspNetButton:hover {
            background-color: #2980b9;
        }

        .aspNetButton:active {
            background-color: #1c5980;
        }

        #lblStatus {
            display: block;
            margin-top: 10px;
            font-weight: bold;
            color: green;
        }

        .contact-info h3 {
            margin-top: 0;
            color: #2c3e50;
        }

        .contact-info ul {
            list-style: none;
            padding: 0;
        }

        .contact-info li {
            margin-bottom: 10px;
            font-size: 14px;
        }

        .contact-info li strong {
            color: #2c3e50;
        }

    </style>

    <div class="contact-wrapper">
        <!-- Contact Form Section -->
        <div class="contact-form">
            <h2>Get in Touch</h2>
            <p>If you have any questions or feedback, please fill out the form below and our team will get back to you as soon as possible.</p>

            <asp:Label ID="lblName" runat="server" Text="Name:" AssociatedControlID="txtName" /><br />
            <asp:TextBox ID="txtName" runat="server" /><br /><br />

            <asp:Label ID="lblEmail" runat="server" Text="Email:" AssociatedControlID="txtEmail" /><br />
            <asp:TextBox ID="txtEmail" runat="server" /><br /><br />

            <asp:Label ID="lblMessage" runat="server" Text="Message:" AssociatedControlID="txtMessage" /><br />
            <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5" /><br /><br />

            <asp:Label ID="lblStatus" runat="server" Text=""></asp:Label><br />

            <asp:Button ID="SendMsg" runat="server" Text="Send Message" CssClass="aspNetButton" OnClick="SendMsg_Click" />
        </div>

        <!-- Company Info Section -->
        <div class="contact-info">
            <h3>Contact Details</h3>
            <p>We are here to help! Reach us through the following contact information:</p>
            <ul>
                <li><strong>Address:</strong> 123 Learning Avenue, Tech City, TX 75001</li>
                <li><strong>Email:</strong> support@agewiseacademy.com</li>
                <li><strong>Phone:</strong> +1 (800) 123-4567</li>
                <li><strong>Working Hours:</strong> Mon - Fri: 9:00 AM – 6:00 PM</li>
            </ul>
        </div>
    </div>
</asp:Content>
