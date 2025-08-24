<%@ Page Language="C#" MasterPageFile="~/MasterPages/Site.Master" AutoEventWireup="true" CodeBehind="Testimonial.aspx.cs" Inherits="LearnXAcademy.Pages.Public.Testimonial" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Testimonials - AgeWiseDigital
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
/*            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);*/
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

        /* --- Featured Testimonials --- */
        .featured-section {
            background: white;
        }

        .featured-testimonial {
            max-width: 1000px;
            margin: 0 auto;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 30px;
            padding: 4rem 3rem;
            text-align: center;
            color: white;
            position: relative;
            overflow: hidden;
        }

        .featured-testimonial::before {
            content: '"';
            position: absolute;
            top: 1rem;
            left: 2rem;
            font-size: 8rem;
            opacity: 0.2;
            font-family: serif;
        }

        .featured-quote {
            font-size: 1.5rem;
            line-height: 1.8;
            margin-bottom: 2rem;
            position: relative;
            z-index: 2;
        }

        .featured-author {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 1rem;
            margin-top: 2rem;
        }

        .featured-avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            font-weight: 700;
        }

        .featured-info h4 {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 0.3rem;
        }

        .featured-info p {
            opacity: 0.9;
            font-size: 1rem;
        }

        /* --- Testimonials Grid --- */
        .testimonials-section {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
        }

        .testimonials-grid {
            max-width: 1200px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 2rem;
        }

        .testimonial-card {
            background: white;
            border-radius: 20px;
            padding: 2.5rem 2rem;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            overflow: hidden;
        }

        .testimonial-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(45deg, #667eea, #764ba2);
        }

        .testimonial-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 30px 60px rgba(0, 0, 0, 0.15);
        }

        .testimonial-header {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 1.5rem;
        }

        .testimonial-avatar {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            background: linear-gradient(45deg, #667eea, #764ba2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            color: white;
            font-weight: 700;
        }

        .testimonial-info h4 {
            font-size: 1.1rem;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 0.2rem;
        }

        .testimonial-info p {
            font-size: 0.9rem;
            color: #64748b;
        }

        .testimonial-rating {
            display: flex;
            gap: 0.2rem;
            margin-bottom: 1rem;
        }

        .star {
            color: #fbbf24;
            font-size: 1.2rem;
        }

        .testimonial-quote {
            color: #4a5568;
            line-height: 1.7;
            font-style: italic;
            margin-bottom: 1.5rem;
        }

        .testimonial-course {
            display: inline-block;
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }

        /* --- Success Stories Section --- */
        .success-section {
            background: linear-gradient(135deg, #1a1a1a 0%, #2d3748 100%);
            color: white;
        }

        .success-grid {
            max-width: 1000px;
            margin: 0 auto;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }

        .success-card {
            background: rgba(255, 255, 255, 0.05);
            border-radius: 20px;
            padding: 2.5rem 2rem;
            text-align: center;
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.1);
            transition: transform 0.3s ease;
        }

        .success-card:hover {
            transform: translateY(-10px);
        }

        .success-icon {
            font-size: 3rem;
            margin-bottom: 1.5rem;
            background: linear-gradient(45deg, #ff6b6b, #ff8e8e);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .success-title {
            font-size: 1.3rem;
            font-weight: 700;
            margin-bottom: 1rem;
        }

        .success-description {
            color: #cbd5e0;
            line-height: 1.6;
            margin-bottom: 1.5rem;
        }

        .success-stat {
            font-size: 2rem;
            font-weight: 800;
            color: #ff6b6b;
        }

        /* --- CTA Section --- */
        .cta-section {
/*            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);*/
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

            .featured-testimonial {
                padding: 3rem 2rem;
            }

            .featured-quote {
                font-size: 1.2rem;
            }

            .featured-author {
                flex-direction: column;
                text-align: center;
            }

            .testimonials-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }

            .success-grid {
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
            <h1>What Our Students Say</h1>
            <p>Real stories from real people whose lives have been transformed through digital learning</p>
        </div>
    </div>

    <!-- Stats Section -->
    <div class="section stats-section">
        <div class="section-header">
            <h2 class="section-title">Trusted by Thousands</h2>
            <p class="section-subtitle">Our success is measured by your achievements</p>
        </div>

        <div class="stats-container">
            <div class="stat-card">
                <div class="stat-icon">⭐</div>
                <div class="stat-value">4.9/5</div>
                <div class="stat-label">Average Rating</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">💬</div>
                <div class="stat-value">8,500+</div>
                <div class="stat-label">Reviews</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">🎓</div>
                <div class="stat-value">12,000+</div>
                <div class="stat-label">Graduates</div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">🏆</div>
                <div class="stat-value">95%</div>
                <div class="stat-label">Recommend Us</div>
            </div>
        </div>
    </div>

    <!-- Featured Testimonial -->
    <div class="section featured-section">
        <div class="section-header">
            <h2 class="section-title">Featured Success Story</h2>
            <p class="section-subtitle">An inspiring journey that shows what's possible</p>
        </div>

        <div class="featured-testimonial">
            <div class="featured-quote">
                "At 67, I thought it was too late to learn technology. AgeWiseDigital proved me wrong. Not only did I learn to use social media to stay connected with my grandchildren, but I also started my own online craft business. The patient instructors and step-by-step approach made all the difference. I've gained confidence I never thought possible."
            </div>
            <div class="featured-author">
                <div class="featured-avatar">MR</div>
                <div class="featured-info">
                    <h4>Margaret Rodriguez</h4>
                    <p>Age 67 • Small Business Owner • Digital Literacy Graduate</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Testimonials Grid -->
    <div class="section testimonials-section">
        <div class="section-header">
            <h2 class="section-title">Student Reviews</h2>
            <p class="section-subtitle">Hear from our amazing community of learners</p>
        </div>

        <div class="testimonials-grid">
            <div class="testimonial-card">
                <div class="testimonial-header">
                    <div class="testimonial-avatar">JC</div>
                    <div class="testimonial-info">
                        <h4>James Chen</h4>
                        <p>Age 55 • Career Changer</p>
                    </div>
                </div>
                <div class="testimonial-rating">
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                </div>
                <div class="testimonial-quote">
                    "The web development course was exactly what I needed to switch careers. The instructors were patient, and the pace was perfect for someone like me who was new to coding. I now work as a junior developer!"
                </div>
                <div class="testimonial-course">Web Development Fundamentals</div>
            </div>

            <div class="testimonial-card">
                <div class="testimonial-header">
                    <div class="testimonial-avatar">LP</div>
                    <div class="testimonial-info">
                        <h4>Linda Parker</h4>
                        <p>Age 72 • Retiree</p>
                    </div>
                </div>
                <div class="testimonial-rating">
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                </div>
                <div class="testimonial-quote">
                    "I was terrified of smartphones and computers. Now I video call my family daily, shop online, and even manage my finances digitally. This course gave me my independence back."
                </div>
                <div class="testimonial-course">Digital Basics for Seniors</div>
            </div>

            <div class="testimonial-card">
                <div class="testimonial-header">
                    <div class="testimonial-avatar">RT</div>
                    <div class="testimonial-info">
                        <h4>Robert Thompson</h4>
                        <p>Age 61 • Small Business Owner</p>
                    </div>
                </div>
                <div class="testimonial-rating">
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                </div>
                <div class="testimonial-quote">
                    "My hardware store was struggling until I learned digital marketing. Now I have an online presence, and sales have increased by 40%. The practical approach made it easy to implement."
                </div>
                <div class="testimonial-course">Digital Marketing Essentials</div>
            </div>

            <div class="testimonial-card">
                <div class="testimonial-header">
                    <div class="testimonial-avatar">SN</div>
                    <div class="testimonial-info">
                        <h4>Susan Nakamura</h4>
                        <p>Age 48 • Teacher</p>
                    </div>
                </div>
                <div class="testimonial-rating">
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                </div>
                <div class="testimonial-quote">
                    "As a teacher, I needed to adapt to online learning quickly. The instructional design course helped me create engaging digital lessons that my students love."
                </div>
                <div class="testimonial-course">Online Teaching Mastery</div>
            </div>

            <div class="testimonial-card">
                <div class="testimonial-header">
                    <div class="testimonial-avatar">MJ</div>
                    <div class="testimonial-info">
                        <h4>Michael Johnson</h4>
                        <p>Age 58 • Consultant</p>
                    </div>
                </div>
                <div class="testimonial-rating">
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                </div>
                <div class="testimonial-quote">
                    "Excel was a mystery to me. Now I create complex reports and analyses for my clients. The step-by-step videos made even the most complex formulas understandable."
                </div>
                <div class="testimonial-course">Excel for Business</div>
            </div>

            <div class="testimonial-card">
                <div class="testimonial-header">
                    <div class="testimonial-avatar">AD</div>
                    <div class="testimonial-info">
                        <h4>Anne Davis</h4>
                        <p>Age 69 • Volunteer Coordinator</p>
                    </div>
                </div>
                <div class="testimonial-rating">
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                    <span class="star">★</span>
                </div>
                <div class="testimonial-quote">
                    "I coordinate volunteers for three nonprofits. Learning project management tools has made my work so much more efficient. I can't believe I waited so long to take this course!"
                </div>
                <div class="testimonial-course">Digital Organization Tools</div>
            </div>
        </div>
    </div>

    <!-- Success Stories Section -->
    <div class="section success-section">
        <div class="section-header">
            <h2 class="section-title" style="color: white;">Success by the Numbers</h2>
            <p class="section-subtitle" style="color: #cbd5e0;">Real outcomes from our digital learning programs</p>
        </div>

        <div class="success-grid">
            <div class="success-card">
                <div class="success-icon">💼</div>
                <div class="success-title">Career Advancement</div>
                <div class="success-description">
                    Students who completed our courses reported significant career improvements within 6 months
                </div>
                <div class="success-stat">78%</div>
            </div>
            <div class="success-card">
                <div class="success-icon">📈</div>
                <div class="success-title">Income Increase</div>
                <div class="success-description">
                    Average salary increase reported by career-focused course graduates
                </div>
                <div class="success-stat">35%</div>
            </div>
            <div class="success-card">
                <div class="success-icon">🤝</div>
                <div class="success-title">Family Connection</div>
                <div class="success-description">
                    Seniors report feeling more connected to family after completing digital literacy courses
                </div>
                <div class="success-stat">92%</div>
            </div>
        </div>
    </div>

    <!-- CTA Section -->
    <div class="cta-section">
        <div class="cta-content">
            <h3>Ready to Write Your Success Story?</h3>
            <p>Join thousands of learners who have transformed their lives through digital education</p>
            
            <a href="../Account/Register.aspx" class="btn btn-primary">
                <span>▶</span> Start Your Journey Today
            </a>
        </div>
    </div>

</asp:Content>