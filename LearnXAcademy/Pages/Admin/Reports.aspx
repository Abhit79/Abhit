<%@ Page Title="Admin Dashboard Report" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="LearnXAcademy.Pages.Admin.Reports" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Admin Dashboard Report
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .dashboard {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            margin: 2rem auto;
            max-width: 1200px;
            padding: 0 1rem;
        }

        .page-header {
            margin-bottom: 2rem;
            text-align: center;
        }

        .dashboard h2 {
            font-size: 2.5rem;
            font-weight: 800;
            margin-bottom: 0.5rem;
            background: linear-gradient(135deg, #1a1a1a 0%, #4a5568 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            line-height: 1.2;
        }

        .page-subtitle {
            color: #64748b;
            font-size: 1.1rem;
            line-height: 1.6;
            margin-bottom: 2rem;
        }

        .summary-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 1.5rem;
            margin-bottom: 3rem;
        }

        .card {
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            text-align: center;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.12);
        }

        .card-icon {
            width: 60px;
            height: 60px;
            margin: 0 auto 1rem;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            background: linear-gradient(135deg, rgba(16, 185, 129, 0.1) 0%, rgba(5, 150, 105, 0.1) 100%);
            color: #10b981;
        }

        .card h3 {
            font-size: 1.1rem;
            margin: 0 0 1rem 0;
            color: #64748b;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .card p {
            font-size: 2.5rem;
            margin: 0;
            font-weight: 800;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            line-height: 1;
        }

        .card-trend {
            margin-top: 1rem;
            font-size: 0.85rem;
            color: #10b981;
            font-weight: 500;
        }

        /* Charts Section */
        .charts-section {
            margin-top: 3rem;
        }

        .charts-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 2rem;
            margin-top: 2rem;
        }

        .chart-container {
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
        }

        .chart-title {
            font-size: 1.3rem;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 1.5rem;
            text-align: center;
        }

        .chart-canvas {
            width: 100%;
            height: 300px;
        }

        /* Progress Bars for Visual Representation */
        .progress-section {
            margin-top: 1.5rem;
        }

        .progress-item {
            margin-bottom: 1rem;
        }

        .progress-label {
            display: flex;
            justify-content: space-between;
            margin-bottom: 0.5rem;
            font-size: 0.9rem;
            font-weight: 600;
            color: #374151;
        }

        .progress-bar {
            width: 100%;
            height: 8px;
            background: #f1f5f9;
            border-radius: 4px;
            overflow: hidden;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            border-radius: 4px;
            transition: width 1.5s ease-out;
            animation: progressAnimation 2s ease-out;
        }

        @keyframes progressAnimation {
            from { width: 0%; }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .dashboard {
                padding: 0 0.5rem;
                margin: 1rem auto;
            }

            .dashboard h2 {
                font-size: 2rem;
            }

            .summary-cards {
                grid-template-columns: 1fr;
                gap: 1rem;
            }

            .charts-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }

            .card {
                padding: 1.5rem;
            }

            .chart-container {
                padding: 1.5rem;
            }
        }

        /* Loading Animation */
        .loading-shimmer {
            background: linear-gradient(90deg, #f0f0f0 25%, #e0e0e0 50%, #f0f0f0 75%);
            background-size: 200% 100%;
            animation: shimmer 2s infinite;
        }

        @keyframes shimmer {
            0% { background-position: -200% 0; }
            100% { background-position: 200% 0; }
        }
    </style>

    <div class="dashboard">
        <div class="page-header">
            <h2>Admin Dashboard Summary Report</h2>
            <p class="page-subtitle">Overview of your learning platform's key metrics and performance indicators</p>
        </div>

        <div class="summary-cards">
            <div class="card">
                <div class="card-icon">👥</div>
                <h3>Total Users</h3>
                <p><asp:Label ID="lblTotalUsers" runat="server" Text=""></asp:Label></p>
                <div class="card-trend">↗ +12% this month</div>
            </div>
            <div class="card">
                <div class="card-icon">🛡</div>
                <h3>Total Admins</h3>
                <p><asp:Label ID="lblTotalAdmins" runat="server" Text=""></asp:Label></p>
                <div class="card-trend">→ No change</div>
            </div>
            <div class="card">
                <div class="card-icon">📚</div>
                <h3>Total Courses</h3>
                <p><asp:Label ID="lblTotalCourses" runat="server" Text=""></asp:Label></p>
                <div class="card-trend">↗ +8% this month</div>
            </div>
            <div class="card">
                <div class="card-icon">🎓</div>
                <h3>Total Instructors</h3>
                <p><asp:Label ID="lblTotalInstructors" runat="server" Text=""></asp:Label></p>
                <div class="card-trend">↗ +5% this month</div>
            </div>
        </div>

        <div class="charts-section">
            <div class="charts-grid">
               
            </div>
        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/3.9.1/chart.min.js"></script>
    <script type="text/javascript">
        // Wait for page to load
        document.addEventListener('DOMContentLoaded', function() {
            // Get the values from server controls
            setTimeout(function() {
                //initializeCharts();
                //animateProgressBars();
            }, 500);
        });

        function initializeCharts() {
            // Get values from ASP.NET labels
            var totalUsers = parseInt(document.getElementById('<%=lblTotalUsers.ClientID%>').innerText) || 0;
            var totalAdmins = parseInt(document.getElementById('<%=lblTotalAdmins.ClientID%>').innerText) || 0;
            var totalCourses = parseInt(document.getElementById('<%=lblTotalCourses.ClientID%>').innerText) || 0;
            var totalInstructors = parseInt(document.getElementById('<%=lblTotalInstructors.ClientID%>').innerText) || 0;

            // Create distribution chart
            var ctx = document.getElementById('distributionChart').getContext('2d');
            var distributionChart = new Chart(ctx, {
                type: 'doughnut',
                data: {
                    labels: ['Users', 'Instructors', 'Admins', 'Courses'],
                    datasets: [{
                        data: [totalUsers, totalInstructors, totalAdmins, totalCourses],
                        backgroundColor: [
                            '#10b981',
                            '#059669',
                            '#047857',
                            '#065f46'
                        ],
                        borderWidth: 0,
                        hoverOffset: 10
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: false,
                    plugins: {
                        legend: {
                            position: 'bottom',
                            labels: {
                                padding: 20,
                                usePointStyle: true,
                                font: {
                                    family: 'Inter',
                                    size: 12
                                }
                            }
                        }
                    },
                    cutout: '60%'
                }
            });
        }

        function animateProgressBars() {
            // Simulate progress bar animations with realistic percentages
            setTimeout(function() {
                animateBar('userEngagementBar', 'userEngagement', 78);
            }, 200);
            
            setTimeout(function() {
                animateBar('courseCompletionBar', 'courseCompletion', 65);
            }, 400);
            
            setTimeout(function() {
                animateBar('instructorActivityBar', 'instructorActivity', 92);
            }, 600);
            
            setTimeout(function() {
                animateBar('platformUsageBar', 'platformUsage', 84);
            }, 800);
        }

        function animateBar(barId, labelId, percentage) {
            var bar = document.getElementById(barId);
            var label = document.getElementById(labelId);
            
            if (bar && label) {
                bar.style.width = percentage + '%';
                
                // Animate the number counting up
                var currentPercentage = 0;
                var increment = percentage / 50;
                var timer = setInterval(function() {
                    currentPercentage += increment;
                    if (currentPercentage >= percentage) {
                        currentPercentage = percentage;
                        clearInterval(timer);
                    }
                    label.textContent = Math.round(currentPercentage) + '%';
                }, 30);
            }
        }
    </script>
</asp:Content>