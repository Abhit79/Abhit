<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="LearnXAcademy.Default" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>AgeWiseDigital</title>
    <style>
     body, html {
         margin: 0;
         padding: 0;
         font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
         height: 100%;
         background-color: #fff;
         color: #000;
     }

     .header {
         background-color: #004aad;
         color: white;
         padding: 15px 20px;
         box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
         display: flex;
         justify-content: space-between;
         align-items: center;
     }

     .header h2 {
         margin: 0;
         font-size: 22px;
     }

     .user-info {
         font-size: 14px;
     }

     .user-info a {
         color: #fff;
         text-decoration: none;
         margin-left: 12px;
     }

     .sidebar {
         background-color: #f5f5f5;
         width: 220px;
         position: fixed;
         top: 60px;
         bottom: 0;
         left: 0;
         overflow-y: auto;
         border-right: 1px solid #ccc;
         padding-top: 20px;
     }

     .sidebar a {
         display: block;
         padding: 12px 20px;
         color: #333;
         text-decoration: none;
         font-weight: 500;
         transition: background 0.3s;
     }

     .sidebar a:hover, .sidebar a.active {
         background-color: #e0e0e0;
     }

     .content {
         margin-left: 220px;
         padding: 30px 40px;
         min-height: calc(100vh - 60px);
     }

     footer {
         background-color: #1f2d44;
         color: #ccc;
         padding: 20px 0;
         text-align: center;
         font-size: 13px;
     }
    </style>
</head>
<body>
    <form id="form1" runat="server">

      
        <div class="hero">
            <h1>AgeWiseDigital</h1>
            <p>
                Join thousands of learners worldwide and master new skills with our comprehensive online courses.
                Expert-led instruction, hands-on projects, and lifetime access.
            </p>

            <div class="hero-buttons">
                <a href="Register.aspx" class="btn-primary">▶ Start Learning</a>
                <a href="About.aspx" class="btn-secondary">Learn More →</a>
            </div>
        </div>

        <!-- Stats Section -->
        <div class="stats">
            <div class="stat-box">
                <div class="stat-icon">👥</div>
                <div class="stat-value">10,000+</div>
                <div class="stat-label">Active Students</div>
            </div>
            <div class="stat-box">
                <div class="stat-icon">📖</div>
                <div class="stat-value">500+</div>
                <div class="stat-label">Online Courses</div>
            </div>
            <div class="stat-box">
                <div class="stat-icon">🏅</div>
                <div class="stat-value">95%</div>
                <div class="stat-label">Success Rate</div>
            </div>
        </div>

    </form>
</body>
</html>
