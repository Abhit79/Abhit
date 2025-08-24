<%@ Page Title="Home" Language="C#" MasterPageFile="~/MasterPages/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="LearnXAcademy.Pages.Public.Home" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Home - AgeWiseDigital
</asp:Content>





<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800&display=swap');
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            line-height: 1.6;
            color: #1a1a1a;
        }

        .main-title{
              background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text !important;
            -webkit-text-fill-color: transparent !important;
            background-clip: text !important;
        }

        /* --- Hero Section --- */
        .hero {
/*            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);*/
            position: relative;
            overflow: hidden;
            min-height: 80vh;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
/*            background: linear-gradient(45deg, rgba(102, 126, 234, 0.8), rgba(118, 75, 162, 0.8));*/
            backdrop-filter: blur(10px);
        }

        .hero-content {
            position: relative;
            z-index: 2;
            max-width: 900px;
            padding: 0 2rem;
            animation: fadeInUp 1s ease-out;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .hero h1 {
            font-size: clamp(2.5rem, 5vw, 4rem);
            font-weight: 800;
            margin-bottom: 1rem;
            
        }

        .hero p {
            font-size: 1.25rem;
            margin-bottom: 2rem;
            opacity: 0.9;
            line-height: 1.7;
        }

        .hero-buttons {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn {
            padding: 1rem 2rem;
            font-size: 1rem;
            font-weight: 600;
            border-radius: 50px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            overflow: hidden;
        }

        .btn-primary {
            background: linear-gradient(45deg, #ff6b6b, #ff8e8e);
            color: white;
            box-shadow: 0 10px 30px rgba(255, 107, 107, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 20px 40px rgba(255, 107, 107, 0.4);
        }

        .btn-secondary {
            background: rgba(255, 255, 255, 0.15);
            color: white;
            border: 2px solid rgba(255, 255, 255, 0.3);
            backdrop-filter: blur(10px);
        }

        .btn-secondary:hover {
            background: rgba(255, 255, 255, 0.25);
            transform: translateY(-3px);
        }

        /* --- Floating Elements --- */
        .floating-shape {
            position: absolute;
            opacity: 0.1;
            animation: float 6s ease-in-out infinite;
        }

        .shape-1 {
            top: 20%;
            left: 10%;
            width: 100px;
            height: 100px;
            background: white;
            border-radius: 50%;
            animation-delay: 0s;
        }

        .shape-2 {
            top: 60%;
            right: 15%;
            width: 80px;
            height: 80px;
            background: white;
            transform: rotate(45deg);
            animation-delay: 2s;
        }

        .shape-3 {
            bottom: 20%;
            left: 15%;
            width: 60px;
            height: 60px;
            background: white;
            clip-path: polygon(50% 0%, 0% 100%, 100% 100%);
            animation-delay: 4s;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(10deg); }
        }

        /* --- Stats Section --- */
        .stats {
            padding: 6rem 2rem;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
        }

        .stats-container {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 3rem;
        }

        .stat-card {
            background: white;
            padding: 2.5rem 2rem;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .stat-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(45deg, #667eea, #764ba2);
        }

        .stat-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
        }

        .stat-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .stat-value {
            font-size: 2.5rem;
            font-weight: 800;
            color: #1a1a1a;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            font-size: 1rem;
            color: #64748b;
            font-weight: 500;
        }

        /* --- Section Titles --- */
        .section {
            padding: 6rem 2rem;
        }

        .section-header {
            text-align: center;
            max-width: 800px;
            margin: 0 auto 4rem;
        }

        .section-title {
            font-size: clamp(2rem, 4vw, 3rem);
            font-weight: 800;
            margin-bottom: 1rem;
            background: linear-gradient(45deg, #1a1a1a, #4a5568);
            -webkit-background-clip: text;
/*            -webkit-text-fill-color: transparent;*/
            background-clip: text;
        }

        .section-subtitle {
            font-size: 1.2rem;
            color: #64748b;
            line-height: 1.6;
        }

        /* --- Course Cards --- */
        .courses-grid {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 2rem;
        }

        .course-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
        }

        .course-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 30px 60px rgba(0, 0, 0, 0.15);
        }

        .course-image {
            position: relative;
            height: 220px;
            overflow: hidden;
        }

        .course-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.3s ease;
        }

        .course-card:hover .course-image img {
            transform: scale(1.1);
        }

        .course-level {
            position: absolute;
            top: 1rem;
            left: 1rem;
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        .course-content {
            padding: 2rem;
        }

        .course-title {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: #1a1a1a;
        }

        .course-description {
            color: #64748b;
            margin-bottom: 1.5rem;
            line-height: 1.6;
        }

        .course-meta {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 1.5rem;
            font-size: 0.9rem;
            color: #64748b;
        }

        .course-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .price {
            font-size: 1.5rem;
            font-weight: 800;
            color: #1a1a1a;
        }

        .btn-preview {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 0.75rem 1.5rem;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .btn-preview:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3);
        }

        .view-all {
            text-align: center;
            margin-top: 3rem;
        }

        .btn-view-all {
            background: transparent;
            border: 2px solid #667eea;
            color: #667eea;
            padding: 1rem 2rem;
            border-radius: 50px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-view-all:hover {
            background: #667eea;
            color: white;
            transform: translateY(-3px);
        }

        /* --- Why Choose Section --- */
        .why-choose {
/*            background: linear-gradient(135deg, #1a1a1a 0%, #2d3748 100%);*/
            color: white;
        }

        .benefits-grid {
            max-width: 1000px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }

        .benefit-card {
            text-align: center;
            padding: 2rem;
            border-radius: 15px;
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: transform 0.3s ease;
        }

        .benefit-card:hover {
            transform: translateY(-5px);
        }

        .benefit-icon {
            font-size: 3rem;
            margin-bottom: 1.5rem;
            background: linear-gradient(45deg, #ff6b6b, #ff8e8e);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .benefit-title {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 1rem;
        }

        .benefit-description {
            color: #cbd5e0;
            line-height: 1.6;
        }

        /* --- CTA Footer --- */
        .cta-footer {
            color: white;
            padding: 4rem 2rem;
            text-align: center;
        }

        .cta-content {
            max-width: 600px;
            margin: 0 auto;
        }

        .cta-footer h3 {
            font-size: 2rem;
            font-weight: 800;
            margin-bottom: 1rem;
        }

        .cta-footer p {
            font-size: 1.1rem;
            margin-bottom: 2rem;
            color: #cbd5e0;
        }

        .cta-form {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
            margin-top: 2rem;
        }

        .email-input {
            padding: 1rem 1.5rem;
            border: none;
            border-radius: 50px;
            font-size: 1rem;
            min-width: 300px;
            background: rgba(255, 255, 255, 0.1);
            color: white;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .email-input::placeholder {
            color: rgba(255, 255, 255, 0.7);
        }

        /* --- Responsive Design --- */
        @media (max-width: 768px) {
            .hero {
                min-height: 70vh;
                padding: 2rem 1rem;
            }

            .hero h1 {
                font-size: 2.5rem;
            }

            .section {
                padding: 4rem 1rem;
            }

            .courses-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }

            .cta-form {
                flex-direction: column;
                align-items: center;
            }

            .email-input {
                min-width: 250px;
            }
        }
    </style>

    <!-- Hero Section -->
    <div class="hero">
        <div class="floating-shape shape-1"></div>
        <div class="floating-shape shape-2"></div>
        <div class="floating-shape shape-3"></div>
        
        <div class="hero-content">
            <h1 style="color:mediumpurple !important">AgeWiseDigital</h1>
            <p>Digital Skills for Everyone</p>
            <p>Transform your future with cutting-edge digital skills. Join thousands of learners on their journey to success.</p>
            
            <div class="hero-buttons">
                <a href="../Account/Register.aspx" class="btn btn-primary">
                    <span>▶</span> Login
                </a>
                <a href="../Account/Register.aspx" class="btn btn-secondary">
                    Register →
                </a>
            </div>
        </div>
    </div>

    <!-- Stats Section -->
    <div class="stats">
        <div class="stats-container">
            <div class="stat-card">
                <div class="stat-icon">👥</div>
                <div class="stat-value">10,000+</div>
                <div class="stat-label">Active Students</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">📖</div>
                <div class="stat-value">500+</div>
                <div class="stat-label">Online Courses</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">🏅</div>
                <div class="stat-value">95%</div>
                <div class="stat-label">Success Rate</div>
            </div>
        </div>
    </div>

    <!-- Featured Courses Section -->
    <div class="section">
        <div class="section-header">
            <h2 class="section-title" style='color:white'>Featured Courses</h2>
            <p class="section-subtitle" style='color:white'>Discover our most popular courses designed by industry experts to help you achieve your goals.</p>
        </div>

        <div class="courses-grid">
            <div class="course-card">
                <div class="course-image">
                    <img src="https://images.pexels.com/photos/1181675/pexels-photo-1181675.jpeg" alt="Web Development" />
                    <span class="course-level">Beginner</span>
                </div>
                <div class="course-content">
                    <div class="course-title">Introduction to Web Development</div>
                    <div class="course-description">Learn the fundamentals of HTML, CSS, and JavaScript. Perfect for beginners starting their journey.</div>
                    <div class="course-meta">
                        <span>⭐ 4.8 (1251 students)</span>
                        <span>• 8 weeks</span>
                    </div>
                    <div class="course-footer">
                        <div class="price">$299</div>
                        <a href="CourseDetails.aspx?courseId=webdev" class="btn-preview">Preview Course</a>
                    </div>
                </div>
            </div>

            <div class="course-card">
                <div class="course-image">
                    <img src="https://images.pexels.com/photos/1181676/pexels-photo-1181676.jpeg" alt="React Course" />
                    <span class="course-level">Intermediate</span>
                </div>
                <div class="course-content">
                    <div class="course-title">React for Beginners</div>
                    <div class="course-description">Master ReactJS from scratch. Build modern UIs, manage state, and use hooks.</div>
                    <div class="course-meta">
                        <span>⭐ 4.9 (890 students)</span>
                        <span>• 10 weeks</span>
                    </div>
                    <div class="course-footer">
                        <div class="price">$399</div>
                        <a href="CourseDetails.aspx?courseId=react" class="btn-preview">Preview Course</a>
                    </div>
                </div>
            </div>
        </div>

        <div class="view-all">
            <button class="btn-view-all" onclick="location.href='/Courses/AllCourses.aspx'">
                View All Courses →
            </button>
        </div>
    </div>

    <!-- Why Choose Section -->
    <div class="section why-choose">
        <div class="section-header">
            <h2 class="section-title" style={color:white;}>Why Choose AgeWiesAcademy?</h2>
            <p class="section-subtitle">We provide the best learning experience with cutting-edge technology and expert instruction.</p>
        </div>

        <div class="benefits-grid">
            <div class="benefit-card">
                <div class="benefit-icon">📖</div>
                <div class="benefit-title">Expert-Led Courses</div>
                <div class="benefit-description">Learn from professionals with years of real-world experience.</div>
            </div>
            <div class="benefit-card">
                <div class="benefit-icon">🛠️</div>
                <div class="benefit-title">Practical Projects</div>
                <div class="benefit-description">Build real-world projects you can showcase in your portfolio.</div>
            </div>
            <div class="benefit-card">
                <div class="benefit-icon">🏅</div>
                <div class="benefit-title">Certificates</div>
                <div class="benefit-description">Earn verified certificates on successful course completion.</div>
            </div>
        </div>
    </div>

    <!-- CTA Footer -->
    <div class="cta-footer">
        <div class="cta-content">
            <h3>Ready to Start Your Learning Journey?</h3>
            <p>Join thousands of successful learners and unlock your potential today.</p>
            
            <div class="cta-form">
                <a href="../Account/Register.aspx" class="btn btn-primary">
                    <span>▶</span> Get Started
                </a>
                <input type="text" class="email-input" placeholder="Enter your email address" />
            </div>
        </div>
    </div>

</asp:Content>