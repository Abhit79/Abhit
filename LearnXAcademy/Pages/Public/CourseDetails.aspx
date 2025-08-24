<%@ Page Title="Introduction to Web Development" Language="C#" MasterPageFile="~/MasterPages/Site.Master" 
    AutoEventWireup="true" CodeBehind="CourseDetails.aspx.cs" Inherits="LearnXAcademy.Pages.Public.CourseDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Introduction to Web Development - AgeWiseDigital
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .course-container {
            display: flex;
            gap: 2rem;
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            margin-top: 1rem;
            align-items: flex-start;
        }

        .course-main {
            flex: 2;
            min-width: 0;
        }

        .course-tags {
            display: flex;
            gap: 0.75rem;
            font-size: 0.8rem;
            margin-bottom: 1.5rem;
        }

        .tag {
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            color: #64748b;
            padding: 0.375rem 0.875rem;
            border-radius: 20px;
            border: 1px solid #e2e8f0;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .tag:hover {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            transform: translateY(-1px);
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.2);
        }

        .course-title {
            font-size: 2.5rem;
            font-weight: 800;
            margin-bottom: 1rem;
            background: linear-gradient(135deg, #1a1a1a 0%, #4a5568 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            line-height: 1.2;
        }

        .course-description {
            color: #64748b;
            font-size: 1.1rem;
            line-height: 1.6;
            margin-bottom: 1.5rem;
            max-width: 90%;
        }

        .course-meta {
            display: flex;
            align-items: center;
            gap: 1.5rem;
            margin-bottom: 2rem;
            flex-wrap: wrap;
        }

        .rating {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            color: #f59e0b;
            font-weight: 600;
        }

        .rating-stars {
            color: #f59e0b;
            font-size: 1.1rem;
        }

        .meta-divider {
            width: 1px;
            height: 20px;
            background: #e2e8f0;
        }

        .instructor-name {
            color: #10b981;
            font-weight: 600;
            text-decoration: none;
            transition: color 0.3s ease;
        }

        .instructor-name:hover {
            color: #059669;
        }

        .pricing-section {
            display: flex;
            align-items: center;
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .price {
            font-size: 2rem;
            font-weight: 800;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .enroll-btn {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            border: none;
            padding: 0.875rem 2rem;
            border-radius: 25px;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 0 4px 15px rgba(16, 185, 129, 0.3);
        }

        .enroll-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(16, 185, 129, 0.4);
        }

        .course-divider {
            border: none;
            height: 1px;
            background: linear-gradient(to right, transparent, #e2e8f0, transparent);
            margin: 2.5rem 0;
        }

        .tabs-nav {
            display: flex;
            gap: 2rem;
            border-bottom: 2px solid #f1f5f9;
            padding-bottom: 1rem;
            margin-bottom: 2rem;
        }

        .tab-item {
            font-weight: 600;
            color: #64748b;
            cursor: pointer;
            padding: 0.5rem 0;
            transition: all 0.3s ease;
            position: relative;
        }

        .tab-item.active,
        .tab-item:hover {
            color: #10b981;
        }

        .tab-item.active::after {
            content: '';
            position: absolute;
            bottom: -1rem;
            left: 0;
            right: 0;
            height: 2px;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            border-radius: 1px;
        }

        .content-section {
            margin-bottom: 2.5rem;
        }

        .section-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 1rem;
        }

        .learning-objectives {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .learning-objectives li {
            display: flex;
            align-items: flex-start;
            gap: 0.75rem;
            margin-bottom: 0.75rem;
            color: #374151;
            font-weight: 500;
        }

        .check-icon {
            color: #10b981;
            font-weight: 700;
            font-size: 1.1rem;
            margin-top: 0.1rem;
        }

        .description-text {
            color: #64748b;
            line-height: 1.7;
            margin-bottom: 1.5rem;
        }

        .instructor-card {
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 15px;
            padding: 1.5rem;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
            max-width: 500px;
            transition: all 0.3s ease;
        }

        .instructor-card:hover {
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            transform: translateY(-2px);
        }

        .instructor-header {
            display: flex;
            align-items: center;
            gap: 1rem;
            margin-bottom: 1rem;
        }

        .instructor-avatar {
            width: 60px;
            height: 60px;
            border-radius: 50%;
            border: 3px solid #10b981;
            object-fit: cover;
        }

        .instructor-info h4 {
            margin: 0;
            font-size: 1.2rem;
            font-weight: 700;
            color: #1a1a1a;
        }

        .instructor-title {
            color: #64748b;
            font-size: 0.9rem;
            font-weight: 500;
            margin-top: 0.25rem;
        }

        .instructor-bio {
            color: #64748b;
            line-height: 1.6;
            font-size: 0.95rem;
        }

        .course-sidebar {
            flex: 1;
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            max-width: 350px;
            position: sticky;
            top: 2rem;
            height: fit-content;
        }

        .sidebar-title {
            font-size: 1.3rem;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 1.5rem;
        }

        .course-features {
            list-style: none;
            padding: 0;
            margin: 0 0 2rem 0;
        }

        .course-features li {
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin-bottom: 1rem;
            color: #374151;
            font-weight: 500;
        }

        .feature-icon {
            font-size: 1.2rem;
            width: 24px;
            text-align: center;
        }

        .sidebar-price {
            font-size: 2.2rem;
            font-weight: 800;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 1.5rem;
        }

        .sidebar-enroll-btn {
            width: 100%;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            border: none;
            padding: 1rem;
            border-radius: 15px;
            font-weight: 700;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            box-shadow: 0 4px 15px rgba(16, 185, 129, 0.3);
            margin-bottom: 1rem;
        }

        .sidebar-enroll-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(16, 185, 129, 0.4);
        }

        .guarantee {
            text-align: center;
            color: #64748b;
            font-size: 0.85rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        @media (max-width: 1024px) {
            .course-container {
                flex-direction: column;
                gap: 2rem;
            }

            .course-sidebar {
                max-width: 100%;
                position: static;
            }
        }

        @media (max-width: 768px) {
            .course-title {
                font-size: 2rem;
            }

            .course-meta {
                flex-direction: column;
                align-items: flex-start;
                gap: 1rem;
            }

            .meta-divider {
                display: none;
            }

            .pricing-section {
                flex-direction: column;
                align-items: flex-start;
                gap: 1rem;
            }

            .tabs-nav {
                gap: 1rem;
                overflow-x: auto;
                padding-bottom: 1rem;
            }

            .instructor-card {
                max-width: 100%;
            }
        }
    </style>

    <div class="course-container">
        <!-- Left Section -->
        <div class="course-main">
            <div class="course-tags">
                <span class="tag">Beginner</span>
                <span class="tag">Web Development</span>
                <span class="tag">Digital Skills</span>
            </div>

            <h1 class="course-title">Introduction to Web Development</h1>
            <p class="course-description">
                Learn the fundamentals of web development including HTML, CSS, and JavaScript. Perfect for beginners who want to start their journey in web development and build a strong foundation for digital literacy.
            </p>

            <div class="course-meta">
                <div class="rating">
                    <span class="rating-stars">⭐⭐⭐⭐⭐</span>
                    <span>4.8 (1,251 students)</span>
                </div>
                <div class="meta-divider"></div>
                <span><strong>8 weeks</strong> duration</span>
                <div class="meta-divider"></div>
                <a href="#instructor" class="instructor-name">John Smith</a>
            </div>

            <div class="pricing-section">
                <div class="price">$299</div>
                <button class="enroll-btn">Sign in to Enroll</button>
            </div>

            <hr class="course-divider" />

            <!-- Tabs -->
            <nav class="tabs-nav">
                <div class="tab-item active">Overview</div>
                <div class="tab-item">Curriculum</div>
                <div class="tab-item">Discussions</div>
                <div class="tab-item">Reviews</div>
            </nav>

            <!-- Overview Content -->
            <div class="content-section">
                <h3 class="section-title">What You'll Learn</h3>
                <ul class="learning-objectives">
                    <li>
                        <span class="check-icon">✓</span>
                        <span>Master the fundamentals of HTML, CSS, and JavaScript</span>
                    </li>
                    <li>
                        <span class="check-icon">✓</span>
                        <span>Build responsive websites that work on all devices</span>
                    </li>
                    <li>
                        <span class="check-icon">✓</span>
                        <span>Learn industry best practices and modern development tools</span>
                    </li>
                    <li>
                        <span class="check-icon">✓</span>
                        <span>Create interactive web applications from scratch</span>
                    </li>
                    <li>
                        <span class="check-icon">✓</span>
                        <span>Develop problem-solving skills for web development challenges</span>
                    </li>
                    <li>
                        <span class="check-icon">✓</span>
                        <span>Build a portfolio of projects to showcase your skills</span>
                    </li>
                </ul>
            </div>

            <div class="content-section">
                <h3 class="section-title">Course Description</h3>
                <p class="description-text">
                    This comprehensive course is designed to take you from a complete beginner to a confident web developer. Whether you're a young adult starting your career or a mature learner exploring new digital skills, our age-appropriate teaching methods ensure everyone can succeed.
                </p>
                <p class="description-text">
                    You'll learn through a combination of theoretical concepts and hands-on practical exercises that reinforce your understanding. Our expert instructor brings years of industry experience and will guide you through each step of the learning process with patience and clarity.
                </p>
                <p class="description-text">
                    The course includes real-world projects that you can add to your portfolio and showcase to potential employers or clients. Upon completion, you'll have the skills and confidence to continue your web development journey independently or pursue more advanced topics.
                </p>
            </div>

            <div class="content-section" id="instructor">
                <h3 class="section-title">About the Instructor</h3>
                <div class="instructor-card">
                    <div class="instructor-header">
                        <img src="https://randomuser.me/api/portraits/men/75.jpg" alt="John Smith" class="instructor-avatar" />
                        <div class="instructor-info">
                            <h4>John Smith</h4>
                            <div class="instructor-title">Senior Web Development Expert</div>
                        </div>
                    </div>
                    <p class="instructor-bio">
                        With over 10 years of industry experience, John Smith has worked with leading technology companies and taught thousands of students worldwide. His expertise in age-appropriate learning methodologies makes complex concepts accessible to learners of all backgrounds and ages. John specializes in creating inclusive learning environments that bridge generational gaps in digital education.
                    </p>
                </div>
            </div>
        </div>

        <!-- Right Sidebar -->
        <div class="course-sidebar">
            <h3 class="sidebar-title">Course Features</h3>
            <ul class="course-features">
                <li>
                    <span class="feature-icon">📚</span>
                    <span>8 Comprehensive Modules</span>
                </li>
                <li>
                    <span class="feature-icon">⏰</span>
                    <span>8 Weeks Duration</span>
                </li>
                <li>
                    <span class="feature-icon">👥</span>
                    <span>1,251 Active Students</span>
                </li>
                <li>
                    <span class="feature-icon">🎓</span>
                    <span>Certificate of Completion</span>
                </li>
                <li>
                    <span class="feature-icon">💬</span>
                    <span>Community Support</span>
                </li>
                <li>
                    <span class="feature-icon">📱</span>
                    <span>Mobile-Friendly Content</span>
                </li>
                <li>
                    <span class="feature-icon">🔄</span>
                    <span>Lifetime Access</span>
                </li>
            </ul>
            
            <div class="sidebar-price">$299</div>
            <button class="sidebar-enroll-btn">Sign in to Enroll</button>
            
            <div class="guarantee">
                <span>🛡</span>
                <span>30-day money-back guarantee</span>
            </div>
        </div>
    </div>
</asp:Content>