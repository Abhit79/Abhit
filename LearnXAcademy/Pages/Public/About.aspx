<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.Master" AutoEventWireup="true"  CodeBehind="About.aspx.cs" Inherits="LearnXAcademy.Pages.Public.About" %>


<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    About - AgeWiseDigital
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">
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
            position: relative;
            overflow: hidden;
            min-height: 60vh;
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
            backdrop-filter: blur(10px);
        }

        .hero-content {
            position: relative;
            z-index: 2;
            max-width: 800px;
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
            font-size: clamp(2.5rem, 5vw, 3.5rem);
            font-weight: 800;
            margin-bottom: 1rem;
        }

        .hero p {
            font-size: 1.2rem;
            margin-bottom: 2rem;
            opacity: 0.9;
            line-height: 1.7;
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
            width: 80px;
            height: 80px;
            background: white;
            border-radius: 50%;
            animation-delay: 0s;
        }

        .shape-2 {
            top: 60%;
            right: 15%;
            width: 60px;
            height: 60px;
            background: white;
            transform: rotate(45deg);
            animation-delay: 2s;
        }

        .shape-3 {
            bottom: 20%;
            left: 15%;
            width: 50px;
            height: 50px;
            background: white;
            clip-path: polygon(50% 0%, 0% 100%, 100% 100%);
            animation-delay: 4s;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(10deg); }
        }

        /* --- Section Styles --- */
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
            background-clip: text;
        }

        .section-subtitle {
            font-size: 1.2rem;
            color: #64748b;
            line-height: 1.6;
        }

        /* --- Story Section --- */
        .story-section {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
        }

        .story-content {
            max-width: 1000px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 4rem;
            align-items: center;
        }

        .story-text {
            font-size: 1.1rem;
            line-height: 1.8;
            color: #4a5568;
        }

        .story-text p {
            margin-bottom: 1.5rem;
        }

        .story-image {
            position: relative;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
        }

        .story-image img {
            width: 100%;
            height: 400px;
            object-fit: cover;
        }

        /* --- Mission Vision Values --- */
        .mvv-section {
            background: white;
        }

        .mvv-grid {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 3rem;
        }

        .mvv-card {
            background: white;
            padding: 3rem 2rem;
            border-radius: 20px;
            text-align: center;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .mvv-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(45deg, #667eea, #764ba2);
        }

        .mvv-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
        }

        .mvv-icon {
            font-size: 3.5rem;
            margin-bottom: 1.5rem;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .mvv-title {
            font-size: 1.5rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: #1a1a1a;
        }

        .mvv-description {
            color: #64748b;
            line-height: 1.7;
            font-size: 1rem;
        }

        /* --- Team Section --- */
        .team-section {
            background: linear-gradient(135deg, #1a1a1a 0%, #2d3748 100%);
            color: white;
        }

        .team-grid {
            max-width: 1000px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 2rem;
        }

        .team-card {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 20px;
            padding: 2rem;
            text-align: center;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: transform 0.3s ease;
        }

        .team-card:hover {
            transform: translateY(-10px);
        }

        .team-avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            margin: 0 auto 1.5rem;
            background: linear-gradient(45deg, #667eea, #764ba2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            color: white;
            font-weight: 700;
        }

        .team-name {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .team-role {
            color: #ff6b6b;
            font-weight: 600;
            margin-bottom: 1rem;
        }

        .team-bio {
            color: #cbd5e0;
            line-height: 1.6;
            font-size: 0.95rem;
        }

        /* --- Stats Section --- */
        .stats-section {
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

        /* --- CTA Section --- */
        .cta-section {
            color: white;
            padding: 6rem 2rem;
            text-align: center;
        }

        .cta-content {
            max-width: 600px;
            margin: 0 auto;
        }

        .cta-section h3 {
            font-size: 2.5rem;
            font-weight: 800;
            margin-bottom: 1rem;
        }

        .cta-section p {
            font-size: 1.2rem;
            margin-bottom: 2rem;
            opacity: 0.9;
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

        /* --- Responsive Design --- */
        @media (max-width: 768px) {
            .hero {
                min-height: 50vh;
                padding: 2rem 1rem;
            }

            .section {
                padding: 4rem 1rem;
            }

            .story-content {
                grid-template-columns: 1fr;
                gap: 2rem;
            }

            .mvv-grid {
                grid-template-columns: 1fr;
                gap: 2rem;
            }

            .team-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }

            .cta-section {
                padding: 4rem 1rem;
            }

            .cta-section h3 {
                font-size: 2rem;
            }
        }
    </style>

    <!-- Hero Section -->
    <div class="hero">
        <div class="floating-shape shape-1"></div>
        <div class="floating-shape shape-2"></div>
        <div class="floating-shape shape-3"></div>
        
        <div class="hero-content">
            <h1>About AgeWiseDigital</h1>
            <p>Empowering learners of all ages with essential digital skills for the modern world</p>
        </div>
    </div>

    <!-- Our Story Section -->
    <div class="section story-section">
        <div class="section-header">
            <h2 class="section-title">Our Story</h2>
            <p class="section-subtitle">Founded with a vision to bridge the digital divide and make technology accessible to everyone</p>
        </div>

        <div class="story-content">
            <div class="story-text">
                <p>
                    At AgeWiseDigital, we believe that digital literacy is not just a skill—it's a fundamental right in today's interconnected world. Founded in 2020, our platform emerged from a simple observation: while technology continues to evolve at breakneck speed, millions of people are being left behind.
                </p>
                <p>
                    Our journey began when our founders, experienced educators and technology professionals, recognized the growing gap between digital natives and those who didn't grow up with technology. We saw grandparents struggling to video call their families, small business owners missing opportunities due to limited digital skills, and career changers feeling overwhelmed by new technologies.
                </p>
                <p>
                    Today, AgeWiseDigital has grown into a comprehensive learning platform that serves thousands of learners across all age groups, helping them navigate the digital landscape with confidence and competence.
                </p>
            </div>
            <div class="story-image">
                <img src="https://images.pexels.com/photos/3184325/pexels-photo-3184325.jpeg" alt="Digital Learning Community" />
            </div>
        </div>
    </div>

    <!-- Mission, Vision, Values Section -->
    <div class="section mvv-section">
        <div class="section-header">
            <h2 class="section-title">Our Foundation</h2>
            <p class="section-subtitle">The principles that guide everything we do</p>
        </div>

        <div class="mvv-grid">
            <div class="mvv-card">
                <div class="mvv-icon">🎯</div>
                <div class="mvv-title">Our Mission</div>
                <div class="mvv-description">
                    To democratize digital education by providing accessible, age-appropriate, and practical learning experiences that empower individuals to thrive in an increasingly digital world.
                </div>
            </div>
            <div class="mvv-card">
                <div class="mvv-icon">🔮</div>
                <div class="mvv-title">Our Vision</div>
                <div class="mvv-description">
                    A world where age is never a barrier to digital literacy, and everyone has the confidence and skills to participate fully in the digital economy and society.
                </div>
            </div>
            <div class="mvv-card">
                <div class="mvv-icon">💎</div>
                <div class="mvv-title">Our Values</div>
                <div class="mvv-description">
                    Inclusivity, patience, practical learning, continuous support, and the belief that it's never too late to learn something new and transformative.
                </div>
            </div>
        </div>
    </div>

    <!-- Team Section -->
    <div class="section team-section">
        <div class="section-header">
            <h2 class="section-title" style="color: white;">Meet Our Team</h2>
            <p class="section-subtitle" style="color: #cbd5e0;">Passionate educators and technologists dedicated to your success</p>
        </div>

        <div class="team-grid">
            <div class="team-card">
                <div class="team-avatar">SM</div>
                <div class="team-name">Sarah Martinez</div>
                <div class="team-role">Founder & CEO</div>
                <div class="team-bio">
                    Former educator with 15 years of experience in adult learning. Passionate about making technology accessible to all generations.
                </div>
            </div>
            <div class="team-card">
                <div class="team-avatar">DK</div>
                <div class="team-name">David Kim</div>
                <div class="team-role">CTO & Co-Founder</div>
                <div class="team-bio">
                    Technology veteran who believes in the power of patient, step-by-step learning. Specializes in creating user-friendly educational platforms.
                </div>
            </div>
            <div class="team-card">
                <div class="team-avatar">RJ</div>
                <div class="team-name">Rachel Johnson</div>
                <div class="team-role">Head of Curriculum</div>
                <div class="team-bio">
                    Learning design expert who creates engaging, age-appropriate content that builds confidence alongside technical skills.
                </div>
            </div>
        </div>
    </div>

    <!-- Stats Section -->
    <div class="section stats-section">
        <div class="section-header">
            <h2 class="section-title">Our Impact</h2>
            <p class="section-subtitle">Numbers that reflect our commitment to digital inclusion</p>
        </div>

        <div class="stats-container">
            <div class="stat-card">
                <div class="stat-icon">👥</div>
                <div class="stat-value">15,000+</div>
                <div class="stat-label">Lives Transformed</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">📚</div>
                <div class="stat-value">500+</div>
                <div class="stat-label">Courses Available</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">🌍</div>
                <div class="stat-value">50+</div>
                <div class="stat-label">Countries Reached</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">⭐</div>
                <div class="stat-value">4.9/5</div>
                <div class="stat-label">Average Rating</div>
            </div>
        </div>
    </div>

    <!-- CTA Section -->
    <div class="cta-section">
        <div class="cta-content">
            <h3>Ready to Begin Your Digital Journey?</h3>
            <p>Join our community of learners and discover how technology can enhance your life, career, and connections.</p>
            
            <a href="../Account/Register.aspx" class="btn btn-primary">
                <span>▶</span> Start Learning Today
            </a>
        </div>
    </div>

</asp:Content>
