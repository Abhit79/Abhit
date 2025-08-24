<%@ Page Title="Student Dashboard" Language="C#" MasterPageFile="~/MasterPages/Student.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="LearnXAcademy.Pages.Student.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Student Dashboard
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid dashboard-container">
        <!-- Header -->
        <div class="row mb-4 dashboard-header animate__animated animate__bounceInDown">
            <div class="col-12 text-center">
                <h1 class="gradient-text">Welcome, <asp:Label ID="lblStudentName" runat="server" Text="Student"></asp:Label> 👋</h1>
                <p class="text-muted">Your learning hub</p>
            </div>
        </div>

        <!-- Main Content -->
        <div class="row">
            <!-- Left Column -->
            <div class="col-md-8">
                <!-- Courses Section -->
                <div class="card shadow animate__animated animate__fadeInUp mb-4">
                    <div class="card-header bg-primary text-white">
                        <h3><i class="fas fa-book me-2"></i>Your Enrolled Courses : 1</h3>
                    </div>
                    <div class="card-body">
                        <div class="row">
                            <asp:Repeater ID="rptCourses" runat="server">
                                <ItemTemplate>
                                    <div class="col-md-6 mb-4">
                                        <div class="course-card card h-100 hover-shadow">
                                            <img src="https://placehold.co/600x300?text=Course+Image" class="card-img-top" alt='<%# Eval("CourseTitle") %> course thumbnail'>
                                            <div class="card-body">
                                                <span class="badge bg-success mb-2">In Progress: 1</span>
                                                <h5 class="card-title"><%# Eval("CourseTitle") %></h5>
                                                <p class="card-text text-muted">
                                                    <small><i class="fas fa-user-graduate me-1"></i><%# Eval("Instructor") %></small>
                                                </p>
                                                <div class="progress mt-3" style="height: 8px;">
                                                    <div class="progress-bar bg-success" role="progressbar" style='width: <%# Eval("Progress") %>%;' aria-valuenow='<%# Eval("Progress") %>' aria-valuemin="0" aria-valuemax="100"></div>
                                                </div>
                                                <div class="d-flex justify-content-between mt-2">
                                                    <small class="text-muted"><%# Eval("Progress") %>% Complete</small>
                                                    <a href="#" class="btn btn-sm btn-outline-primary">Continue</a>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>

                <!-- Progress Chart -->
                <div class="card shadow animate__animated animate__fadeInUp mb-4">
                    <div class="card-header bg-primary text-white">
                        <h3><i class="fas fa-chart-line me-2"></i>Your Progress: 1</h3>
                    </div>
                    <div class="card-body">
                        <canvas id="completionChart" height="250"></canvas>
                    </div>
                </div>
            </div>

            <!-- Right Column -->
            <div class="col-md-4">
                <!-- Quick Stats -->
                

                <!-- Upcoming Deadlines -->
               

                <!-- Chat Widget -->
                
            </div>
        </div>

        <!-- Logout Button -->
       
    </div>

    <!-- CSS Styles -->
    <style>
        :root {
            --primary-color: #4e73df;
            --secondary-color: #1cc88a;
            --accent-color: #f6c23e;
        }

        .dashboard-container {
            max-width: 1600px;
            padding: 20px;
        }

        .dashboard-header {
            background: linear-gradient(135deg, var(--primary-color) 0%, #224abe 100%);
            padding: 2rem;
            border-radius: 10px;
            color: white;
            animation-duration: 0.8s;
        }

        .gradient-text {
            background: linear-gradient(to right, #fff, #c8d6fd);
            -webkit-background-clip: text;
            background-clip: text;
            color: transparent;
            font-weight: bold;
        }

        .card {
            border: none;
            border-radius: 10px;
            overflow: hidden;
            transition: all 0.3s ease;
        }

        .course-card:hover {
            transform: translateY(-8px) scale(1.02);
            box-shadow: 0 12px 25px rgba(78, 115, 223, 0.5);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .progress-bar {
            transition: width 1.2s ease-in-out;
            box-shadow: 0 0 8px var(--secondary-color);
        }

        .btn-outline-primary:hover {
            background: var(--primary-color);
            color: white;
            box-shadow: 0 0 15px var(--primary-color);
            transition: all 0.3s ease;
        }

        .badge.bg-success {
            background: linear-gradient(45deg, #1cc88a, #17a673);
            box-shadow: 0 0 8px #17a673;
        }

        .badge.bg-danger {
            background: linear-gradient(45deg, #e74a3b, #c5302b);
            box-shadow: 0 0 8px #c5302b;
        }

        .badge.bg-warning {
            background: linear-gradient(45deg, #f6c23e, #d4a017);
            box-shadow: 0 0 8px #d4a017;
        }

        .stat-icon {
            width: 40px;
            height: 40px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 0 10px var(--primary-color);
            transition: box-shadow 0.3s ease;
        }

        .stat-item:hover .stat-icon {
            box-shadow: 0 0 20px var(--secondary-color);
        }

        .chat-container {
            height: 300px;
            display: flex;
            flex-direction: column;
        }

        .chat-message {
            padding: 10px 15px;
            margin: 10px;
            border-radius: 10px;
            max-width: 80%;
        }

        .chat-message.instructor {
            align-self: flex-start;
            background-color: #f1f1f1;
        }

        .chat-message.system {
            align-self: flex-end;
            background-color: #e2f0fd;
        }

        .message-content {
            position: relative;
        }

        .message-content .time {
            font-size: 0.7rem;
            color: #6c757d;
            display: block;
            text-align: right;
        }

        .chat-input {
            display: flex;
            padding: 15px;
            margin-top: auto;
            background-color: #f8f9fa;
            border-top: 1px solid #eee;
        }

        .chat-input input {
            flex-grow: 1;
            margin-right: 10px;
        }

        .animate__animated {
            animation-duration: 0.5s;
        }

        .msg-input-group {
            display: flex;
            gap: 8px;
            padding: 8px;
            background: #f5f5f5;
            border-radius: 20px;
            align-items: center;
        }

        .msg-input {
            flex: 1;
            border: none;
            background: transparent;
            padding: 8px 12px;
            outline: none;
            font-size: 14px;
        }

        .msg-send-btn {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            background: var(--primary-color);
            color: white;
            border: none;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.2s;
            margin-bottom: 10px;
        }

        .msg-send-btn:hover {
            background: #3a5bbf;
            transform: scale(1.05);
        }

        .msg-send-btn:active {
            transform: scale(0.9);
            box-shadow: 0 0 15px var(--primary-color);
            transition: box-shadow 0.2s ease;
        }

        @keyframes progress-fill {
            from {
                width: 0;
            }

            to {
                width: var(--progress-width);
            }
        }

        .progress-bar.animate {
            animation: progress-fill 1.5s ease forwards;
        }
    </style>

    <!-- JavaScript Libraries -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/animate.css/4.1.1/animate.min.css" />

    <!-- Chart Script -->
    <script>
        // Animate progress bars filling on page load
        window.addEventListener('DOMContentLoaded', () => {
            const progressBars = document.querySelectorAll('.progress-bar');
            progressBars.forEach(bar => {
                const progressValue = bar.getAttribute('aria-valuenow');
                bar.style.setProperty('--progress-width', progressValue + '%');
                bar.classList.add('animate');
            });
        });

        // User Distribution Pie Chart - fixed size
        new Chart(document.getElementById('userChart'), {
            type: 'doughnut',
            data: {
                labels: ['Students', 'Instructors', 'Admins'],
                datasets: [{
                    data: [120, 20, 10],
                    backgroundColor: ['#4e73df', '#1cc88a', '#36b9cc'],
                    borderWidth: 0
                }]
            },
            options: {
                responsive: false,
                maintainAspectRatio: false,
                animation: false,
                plugins: {
                    legend: {
                        position: 'bottom',
                        labels: {
                            boxWidth: 12,
                            padding: 10
                        }
                    }
                }
            }
        });
    </script>
</asp:Content>
