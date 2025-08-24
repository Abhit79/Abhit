<%@ Page Title="Courses" Language="C#" MasterPageFile="~/MasterPages/Site.Master" AutoEventWireup="true" CodeBehind="Courses.aspx.cs" Inherits="LearnXAcademy.Pages.Public.Courses" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Courses - AgeWiseAcademy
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
            background-color: #fafbfc;
        }

        /* --- Page Header --- */
        .page-header {
/*            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);*/
            color: white;
            padding: 4rem 2rem;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .page-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
/*            background: linear-gradient(45deg, rgba(102, 126, 234, 0.8), rgba(118, 75, 162, 0.8));*/
            backdrop-filter: blur(10px);
        }

        .header-content {
            position: relative;
            z-index: 2;
            max-width: 800px;
            margin: 0 auto;
        }

        .page-header h2 {
            font-size: clamp(2.5rem, 5vw, 3.5rem);
            font-weight: 800;
            margin-bottom: 1rem;
            background: linear-gradient(45deg, #fff, #f0f8ff);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .page-header p {
            font-size: 1.2rem;
            opacity: 0.9;
            line-height: 1.6;
        }

        /* --- Main Container --- */
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 3rem 2rem;
        }

        /* --- Search and Filter Section --- */
        .search-filter-section {
            background: white;
            padding: 2rem;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            margin-bottom: 3rem;
        }

        .search-row {
            display: flex;
            gap: 1rem;
            flex-wrap: wrap;
            align-items: center;
            margin-bottom: 1.5rem;
        }

        .search-input {
            flex: 1;
            min-width: 300px;
            padding: 1rem 1.5rem;
            border: 2px solid #e5e7eb;
            border-radius: 50px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #f9fafb;
        }

        .search-input:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .filter-select {
            padding: 1rem 1.5rem;
            border: 2px solid #e5e7eb;
            border-radius: 15px;
            font-size: 1rem;
            background: white;
            cursor: pointer;
            transition: all 0.3s ease;
            min-width: 150px;
        }

        .filter-select:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .filter-tags {
            display: flex;
            gap: 0.5rem;
            flex-wrap: wrap;
        }

        .filter-tag {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            border: none;
        }

        .filter-tag:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }

        .filter-tag.active {
            background: linear-gradient(45deg, #ff6b6b, #ff8e8e);
        }

        /* --- Results Header --- */
        .results-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            flex-wrap: wrap;
            gap: 1rem;
        }

        .results-count {
            font-size: 1.5rem;
            font-weight: 700;
            color: white;
        }

        .results-count span {
            color: #667eea;
        }

        .sort-dropdown {
            padding: 0.75rem 1rem;
            border: 1px solid #e5e7eb;
            border-radius: 10px;
            background: white;
            cursor: pointer;
            font-size: 0.9rem;
        }

        /* --- Course Grid --- */
        .courses-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(380px, 1fr));
            gap: 2rem;
            margin-bottom: 3rem;
        }

        .course-card {
            background: white;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            border: 1px solid rgba(0, 0, 0, 0.05);
        }

        .course-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 30px 60px rgba(0, 0, 0, 0.15);
        }

        .course-image-container {
            position: relative;
            height: 220px;
            overflow: hidden;
        }

        .course-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.3s ease;
        }

        .course-card:hover .course-image {
            transform: scale(1.05);
        }

        .course-badges {
            position: absolute;
            top: 1rem;
            left: 1rem;
            right: 1rem;
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
        }

        .course-level {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            backdrop-filter: blur(10px);
        }

        .course-category {
            background: rgba(255, 255, 255, 0.95);
            color: #1a1a1a;
            padding: 0.5rem 1rem;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
            backdrop-filter: blur(10px);
        }

        .course-content {
            padding: 2rem;
        }

        .course-title {
            font-size: 1.4rem;
            font-weight: 700;
            margin-bottom: 1rem;
            color: #1a1a1a;
            line-height: 1.3;
        }

        .course-description {
            color: #64748b;
            margin-bottom: 1.5rem;
            line-height: 1.6;
            font-size: 0.95rem;
        }

        .course-meta {
            display: flex;
            gap: 1rem;
            margin-bottom: 1.5rem;
            font-size: 0.9rem;
            color: #64748b;
            flex-wrap: wrap;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 0.3rem;
        }

        .course-footer {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 1rem;
            border-top: 1px solid #f1f5f9;
        }

        .course-price {
            font-size: 1.8rem;
            font-weight: 800;
            color: #1a1a1a;
        }

        .btn-course-details {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 0.75rem 1.5rem;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }

        .btn-course-details:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3);
        }

        /* --- Pagination --- */
        .pagination {
            display: flex;
            justify-content: center;
            gap: 0.5rem;
            margin-top: 3rem;
        }

        .pagination-btn {
            padding: 0.75rem 1rem;
            border: 1px solid #e5e7eb;
            background: white;
            color: #64748b;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .pagination-btn:hover,
        .pagination-btn.active {
            background: #667eea;
            color: white;
            border-color: #667eea;
        }

        /* --- Loading State --- */
        .loading-skeleton {
            background: linear-gradient(90deg, #f0f0f0 25%, #e0e0e0 50%, #f0f0f0 75%);
            background-size: 200% 100%;
            animation: loading 1.5s infinite;
        }

        @keyframes loading {
            0% { background-position: 200% 0; }
            100% { background-position: -200% 0; }
        }

        /* --- No Results --- */
        .no-results {
            text-align: center;
            padding: 4rem 2rem;
            color: #64748b;
        }

        .no-results-icon {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0.5;
        }

        .no-results h3 {
            font-size: 1.5rem;
            margin-bottom: 0.5rem;
            color: #1a1a1a;
        }

        /* --- Responsive Design --- */
        @media (max-width: 768px) {
            .container {
                padding: 2rem 1rem;
            }

            .search-row {
                flex-direction: column;
                align-items: stretch;
            }

            .search-input {
                min-width: auto;
            }

            .courses-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }

            .results-header {
                flex-direction: column;
                align-items: flex-start;
            }

            .page-header {
                padding: 3rem 1rem;
            }

            .course-badges {
                flex-direction: column;
                gap: 0.5rem;
                align-items: flex-start;
            }
        }

        @media (max-width: 480px) {
            .course-content {
                padding: 1.5rem;
            }

            .course-footer {
                flex-direction: column;
                gap: 1rem;
                align-items: flex-start;
            }
        }
    </style>

    <!-- Page Header -->
    <div class="page-header">
        <div class="header-content">
            <h2>Explore Our Courses</h2>
            <p>Discover comprehensive courses designed to help you master new skills and advance your career.</p>
        </div>
    </div>

    <!-- Main Container -->
    <div class="container">
        <!-- Search and Filter Section -->
        <div class="search-filter-section">
            <div class="search-row">
                <input type="search" 
                       class="search-input" 
                       placeholder="🔍 Search courses, topics, or instructors..." />
                
                <select class="filter-select">
                    <option>All Categories</option>
                    <option>Web Development</option>
                    <option>Frontend Development</option>
                    <option>Backend Development</option>
                    <option>Mobile Development</option>
                    <option>Data Science</option>
                    <option>Machine Learning</option>
                    <option>UI/UX Design</option>
                </select>
                
                <select class="filter-select">
                    <option>All Levels</option>
                    <option>Beginner</option>
                    <option>Intermediate</option>
                    <option>Advanced</option>
                </select>
            </div>
            
            <div class="filter-tags">
                <button class="filter-tag active">All Courses</button>
                <button class="filter-tag">Most Popular</button>
                <button class="filter-tag">Recently Added</button>
                <button class="filter-tag">Free Courses</button>
                <button class="filter-tag">Premium</button>
            </div>
        </div>

        <!-- Results Header -->
        <div class="results-header">
            <h3 class="results-count" color="white"> Courses Found</h3>
            <select class="sort-dropdown">
                <option>Sort by Popularity</option>
                <option>Sort by Rating</option>
                <option>Sort by Price (Low to High)</option>
                <option>Sort by Price (High to Low)</option>
                <option>Sort by Date Added</option>
            </select>
        </div>

        <!-- Courses Grid -->
        <div class="courses-grid">
            <!-- Course 1 -->
            <div class="course-card">
                <div class="course-image-container">
                    <img src="https://images.pexels.com/photos/1181675/pexels-photo-1181675.jpeg" 
                         alt="Introduction to Web Development" 
                         class="course-image" />
                    <div class="course-badges">
                        <span class="course-level">Beginner</span>
                        <span class="course-category">Web Development</span>
                    </div>
                </div>
                <div class="course-content">
                    <div class="course-title">Introduction to Web Development</div>
                    <div class="course-description">
                        Learn the fundamentals of web development including HTML, CSS, and JavaScript. Perfect for beginners who want to start their journey in web development with hands-on projects.
                    </div>
                    <div class="course-meta">
                        <div class="meta-item">
                            <span>⭐</span>
                            <span>4.8 Rating</span>
                        </div>
                        <div class="meta-item">
                            <span>⏰</span>
                            <span>8 weeks</span>
                        </div>
                        <div class="meta-item">
                            <span>👥</span>
                            <span>1,251 students</span>
                        </div>
                    </div>
                    <div class="course-footer">
                        <div class="course-price">$299</div>
                        <a href="CourseDetails.aspx?courseId=webdev" class="btn-course-details">
                            View Details →
                        </a>
                    </div>
                </div>
            </div>

            <!-- Course 2 -->
            <div class="course-card">
                <div class="course-image-container">
                    <img src="https://images.pexels.com/photos/1181676/pexels-photo-1181676.jpeg" 
                         alt="React for Beginners" 
                         class="course-image" />
                    <div class="course-badges">
                        <span class="course-level">Intermediate</span>
                        <span class="course-category">Frontend Development</span>
                    </div>
                </div>
                <div class="course-content">
                    <div class="course-title">React for Beginners</div>
                    <div class="course-description">
                        Master React.js from scratch. Build modern, interactive user interfaces with React components, state management, hooks, and best practices for modern web development.
                    </div>
                    <div class="course-meta">
                        <div class="meta-item">
                            <span>⭐</span>
                            <span>4.9 Rating</span>
                        </div>
                        <div class="meta-item">
                            <span>⏰</span>
                            <span>10 weeks</span>
                        </div>
                        <div class="meta-item">
                            <span>👥</span>
                            <span>890 students</span>
                        </div>
                    </div>
                    <div class="course-footer">
                        <div class="course-price">$399</div>
                        <a href="CourseDetails.aspx?courseId=react" class="btn-course-details">
                            View Details →
                        </a>
                    </div>
                </div>
            </div>
        </div>

        <!-- Pagination -->
        <div class="pagination">
            <button class="pagination-btn">← Previous</button>
            <button class="pagination-btn active">1</button>
            <button class="pagination-btn">2</button>
            <button class="pagination-btn">3</button>
            <button class="pagination-btn">Next →</button>
        </div>
    </div>

    <script>
        // Add interactivity for filter tags
        document.querySelectorAll('.filter-tag').forEach(tag => {
            tag.addEventListener('click', function() {
                document.querySelectorAll('.filter-tag').forEach(t => t.classList.remove('active'));
                this.classList.add('active');
            });
        });

        // Search functionality (placeholder)
        document.querySelector('.search-input').addEventListener('input', function(e) {
            // Add your search logic here
            console.log('Searching for:', e.target.value);
        });

        // Filter change handlers
        document.querySelectorAll('.filter-select').forEach(select => {
            select.addEventListener('change', function() {
                // Add your filter logic here
                console.log('Filter changed:', this.value);
            });
        });
    </script>

</asp:Content>