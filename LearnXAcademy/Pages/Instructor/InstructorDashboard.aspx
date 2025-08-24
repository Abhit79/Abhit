<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Instructor.Master" AutoEventWireup="true" CodeBehind="InstructorDashboard.aspx.cs" Inherits="LearnXAcademy.Pages.Instructor.InstructorDashboard1" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
 
    <style>
        .admin-container {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            margin: 2rem auto;
            max-width: 1200px;
            padding: 0 1rem;
        }

        .page-header {
            margin-bottom: 2rem;
        }

        .page-title {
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
        }

        /* Tab Navigation */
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
            padding: 0.75rem 1rem;
            transition: all 0.3s ease;
            position: relative;
            border-radius: 8px;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .tab-item:hover {
            color: #10b981;
            background: rgba(16, 185, 129, 0.05);
        }

        .tab-item.active {
            color: #10b981;
            background: rgba(16, 185, 129, 0.1);
        }

        .tab-item.active::after {
            content: '';
            position: absolute;
            bottom: -1rem;
            left: 50%;
            transform: translateX(-50%);
            width: 40px;
            height: 2px;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            border-radius: 1px;
        }

        .tab-icon {
            font-size: 1.1rem;
        }

        /* Tab Content */
        .tab-content {
            display: none;
        }

        .tab-content.active {
            display: block;
            animation: fadeIn 0.3s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* Form Section */
        .form-section {
            background: white;
            padding: 2.5rem;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            border: 1px solid #e2e8f0;
        }

        .form-section h2 {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 1.5rem;
            margin-top: 0;
        }

        .form-section label {
            display: block;
            font-weight: 600;
            margin-bottom: 0.5rem;
            margin-top: 1rem;
            font-size: 0.95rem;
            color: #374151;
        }

        .form-section input[type="text"],
        .form-section textarea,
        .form-section input[type="file"] {
            width: 100%;
            padding: 0.875rem 1rem;
            margin-bottom: 1rem;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            box-sizing: border-box;
            font-family: inherit;
            background: #fafafa;
        }

        .form-section input[type="text"]:focus,
        .form-section textarea:focus,
        .form-section input[type="file"]:focus {
            outline: none;
            border-color: #10b981;
            background: white;
            box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
        }

        .form-section textarea {
            resize: vertical;
            min-height: 120px;
        }

        .form-section input[type="file"] {
            border-style: dashed;
            cursor: pointer;
        }

        .form-section input[type="file"]:hover {
            border-color: #10b981;
            background: rgba(16, 185, 129, 0.05);
        }

        .form-section input[type="submit"],
        .form-section input[type="button"] {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            border: none;
            padding: 0.875rem 2rem;
            margin-right: 1rem;
            margin-top: 1rem;
            border-radius: 12px;
            cursor: pointer;
            font-size: 0.95rem;
            font-weight: 600;
            box-shadow: 0 4px 15px rgba(16, 185, 129, 0.3);
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
        }

        .form-section input[type="submit"]:hover,
        .form-section input[type="button"]:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(16, 185, 129, 0.4);
        }

        #lblMessage {
            font-weight: 600;
            margin-top: 1rem;
            padding: 0.875rem 1rem;
            border-radius: 8px;
            background: rgba(16, 185, 129, 0.1);
            border: 1px solid rgba(16, 185, 129, 0.2);
            display: inline-block;
        }

        /* Courses Section */
        .courses-section {
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            border: 1px solid #e2e8f0;
            overflow: hidden;
        }

        .section-header {
            padding: 2rem 2.5rem 1rem;
            border-bottom: 1px solid #f1f5f9;
        }

        .section-header h3 {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1a1a1a;
            margin: 0;
        }

        .table-container {
            overflow-x: auto;
        }

        .table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            font-size: 0.9rem;
            margin: 0;
        }

        .table th {
            background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            color: #374151;
            padding: 1rem 1.5rem;
            text-align: left;
            font-weight: 600;
            border-bottom: 2px solid #e2e8f0;
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
        }

        .table td {
            padding: 1.25rem 1.5rem;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
            background: white;
        }

        .table tr:hover td {
            background: rgba(16, 185, 129, 0.02);
        }

        .table input[type="text"] {
            width: 95%;
            padding: 0.5rem 0.75rem;
            font-size: 0.85rem;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            box-sizing: border-box;
        }

        .table input[type="submit"] {
            background: rgba(59, 130, 246, 0.1);
            color: #3b82f6;
            border: 1px solid rgba(59, 130, 246, 0.2);
            padding: 0.5rem 1rem;
            margin: 0 0.25rem;
            border-radius: 8px;
            font-size: 0.8rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .table input[type="submit"]:hover {
            background: rgba(59, 130, 246, 0.2);
            transform: translateY(-1px);
        }

        .table input[value="Delete"] {
            background: rgba(239, 68, 68, 0.1);
            color: #ef4444;
            border: 1px solid rgba(239, 68, 68, 0.2);
        }

        .table input[value="Delete"]:hover {
            background: rgba(239, 68, 68, 0.2);
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .admin-container {
                padding: 0 0.5rem;
                margin: 1rem auto;
            }

            .page-title {
                font-size: 2rem;
            }

            .tabs-nav {
                gap: 1rem;
                overflow-x: auto;
                padding-bottom: 1rem;
            }

            .form-section,
            .section-header {
                padding: 1.5rem;
            }

            .form-section input[type="submit"],
            .form-section input[type="button"] {
                width: 100%;
                margin-right: 0;
                margin-bottom: 0.5rem;
            }

            .table th,
            .table td {
                padding: 0.75rem;
            }
        }

        @media (max-width: 1024px) {
            .admin-container {
                max-width: 100%;
            }
        }
    </style>

    <div class="admin-container">
        <div class="page-header">
            <h1 class="page-title">Course Management</h1>
            <p class="page-subtitle">Create, edit, and manage courses in your learning platform</p>
        </div>

        <!-- Tab Navigation -->
        <nav class="tabs-nav">
            <div class="tab-item active" onclick="switchTab('add-course', this)">
                <span class="tab-icon">➕</span>
                <span>Add Course</span>
            </div>
            <div class="tab-item" onclick="switchTab('manage-courses', this)">
                <span class="tab-icon">📚</span>
                <span>Manage Courses</span>
            </div>
        </nav>

        <!-- Add Course Tab -->
        <div id="add-course" class="tab-content active">
            <div class="form-section">
                <h2><asp:Label ID="lblFormTitle" runat="server" Text="Add New Course" /></h2>
                
                <asp:HiddenField ID="hfCourseID" runat="server" />

                <asp:Label Text="Course Title:" AssociatedControlID="txtTitle" runat="server" />
                <asp:TextBox ID="txtTitle" runat="server" />
                <br />

                <asp:Label Text="Description:" AssociatedControlID="txtDescription" runat="server" />
                <asp:TextBox ID="txtDescription" TextMode="MultiLine" Rows="4" Columns="50" runat="server" />
                <br />

                <asp:Label Text="Instructor:" AssociatedControlID="txtInstructor" runat="server" />
                <asp:TextBox ID="txtInstructor" runat="server" />
                <br />

                <asp:Label Text="Duration:" AssociatedControlID="txtDuration" runat="server" />
                <asp:TextBox ID="txtDuration" runat="server" />
                <br />

                <asp:Label Text="Upload Documentation (PDF/DOCX):" AssociatedControlID="fileUploadDoc" runat="server" />
                <asp:FileUpload ID="fileUploadDoc" runat="server" />
                <br />

                <asp:Button ID="btnSubmit" runat="server" Text="Add Course" OnClick="btnSubmit_Click" OnClientClick="True" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel Edit" OnClick="btnCancel_Click" Visible="false" OnClientClick="True" />
                <br /><br />

                <asp:Label ID="lblMessage" runat="server" ForeColor="Green" />
            </div>
        </div>

        <!-- Manage Courses Tab -->
        <div id="manage-courses" class="tab-content">
            <div class="courses-section">
                <div class="section-header">
                    <h3>Existing Courses</h3>
                </div>

                <div class="table-container">
                    <asp:GridView ID="gvCourses" runat="server" AutoGenerateColumns="False"
                        DataKeyNames="id" OnRowDeleting="gvCourses_RowDeleting" 
                        OnRowEditing="gvCourses_RowEditing" CssClass="table">
                        <Columns>
                            <asp:BoundField DataField="Title" HeaderText="Title" />
                            <asp:BoundField DataField="Instructor" HeaderText="Instructor" />
                            <asp:BoundField DataField="Duration" HeaderText="Duration" />
                            <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ButtonType="Button" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function switchTab(tabId, element) {
            // Hide all tab contents
            var tabContents = document.querySelectorAll('.tab-content');
            tabContents.forEach(function (content) {
                content.classList.remove('active');
            });

            // Remove active class from all tab items
            var tabItems = document.querySelectorAll('.tab-item');
            tabItems.forEach(function (item) {
                item.classList.remove('active');
            });

            // Show selected tab content
            document.getElementById(tabId).classList.add('active');

            // Add active class to clicked tab
            element.classList.add('active');
        }
    </script>
</asp:Content>
