<%@ Page Title="Manage Users" Language="C#" MasterPageFile="~/MasterPages/Admin.Master" AutoEventWireup="true" CodeBehind="ManageUsers.aspx.cs" Inherits="LearnXAcademy.Pages.Admin.ManageUsers" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Users
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .dashboard {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            margin: 2rem auto;
            max-width: 1400px;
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

        /* Section Containers */
        .section-container {
            background: white;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            margin-bottom: 2rem;
            position: relative;
            overflow: hidden;
        }

        .section-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
        }

        .section-title {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .section-icon {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.2rem;
            background: linear-gradient(135deg, rgba(16, 185, 129, 0.1) 0%, rgba(5, 150, 105, 0.1) 100%);
            color: #10b981;
        }

        /* Form Styles */
        .form-section {
            margin-bottom: 3rem;
        }

        .form-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
        }

        .form-group label {
            font-weight: 600;
            color: #374151;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 0.875rem 1rem;
            border: 2px solid #e2e8f0;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: #f8fafc;
            font-family: 'Inter', sans-serif;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: #10b981;
            background: white;
            box-shadow: 0 0 0 3px rgba(16, 185, 129, 0.1);
        }

        .btn {
            padding: 0.875rem 2rem;
            border: none;
            border-radius: 12px;
            font-size: 1rem;
            font-weight: 600;
            font-family: 'Inter', sans-serif;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .btn-primary {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            box-shadow: 0 4px 20px rgba(16, 185, 129, 0.3);
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 30px rgba(16, 185, 129, 0.4);
        }

        .btn-secondary {
            background: #f1f5f9;
            color: #64748b;
            border: 2px solid #e2e8f0;
        }

        .btn-secondary:hover {
            background: #e2e8f0;
            color: #475569;
        }

        .form-actions {
            display: flex;
            gap: 1rem;
            justify-content: flex-start;
            margin-top: 1.5rem;
        }

        /* Message Styles */
        .message-container {
            margin-top: 1rem;
            padding: 1rem;
            border-radius: 12px;
            font-weight: 500;
        }

        .message-success {
            background: rgba(16, 185, 129, 0.1);
            color: #059669;
            border: 1px solid rgba(16, 185, 129, 0.2);
        }

        .message-error {
            background: rgba(239, 68, 68, 0.1);
            color: #dc2626;
            border: 1px solid rgba(239, 68, 68, 0.2);
        }

        /* Table Styles */
        .table-container {
            overflow: hidden;
            border-radius: 16px;
            background: white;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
        }

        .table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.9rem;
        }

        .table thead {
            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
        }

        .table th {
            padding: 1.25rem 1rem;
            text-align: left;
            font-weight: 700;
            color: #374151;
            text-transform: uppercase;
            letter-spacing: 0.05em;
            font-size: 0.8rem;
            border-bottom: 2px solid #e2e8f0;
        }

        .table td {
            padding: 1rem;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
            color: #4b5563;
        }

        .table tbody tr {
            transition: all 0.2s ease;
        }

        .table tbody tr:hover {
            background: linear-gradient(135deg, rgba(16, 185, 129, 0.02) 0%, rgba(5, 150, 105, 0.02) 100%);
            transform: scale(1.001);
        }

        .table tbody tr:last-child td {
            border-bottom: none;
        }

        /* Command Field Buttons */
        .table input[type="button"] {
            padding: 0.5rem 1rem;
            margin: 0 0.25rem;
            border: none;
            border-radius: 8px;
            font-size: 0.8rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        .table input[value="Edit"] {
            background: rgba(59, 130, 246, 0.1);
            color: #2563eb;
            border: 1px solid rgba(59, 130, 246, 0.2);
        }

        .table input[value="Edit"]:hover {
            background: rgba(59, 130, 246, 0.2);
            transform: translateY(-1px);
        }

        .table input[value="Delete"] {
            background: rgba(239, 68, 68, 0.1);
            color: #dc2626;
            border: 1px solid rgba(239, 68, 68, 0.2);
        }

        .table input[value="Delete"]:hover {
            background: rgba(239, 68, 68, 0.2);
            transform: translateY(-1px);
        }

        /* Section Headers */
        .section-header {
            margin: 3rem 0 1.5rem 0;
        }

        .section-header h3 {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1a1a1a;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            margin: 0;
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

            .form-grid {
                grid-template-columns: 1fr;
                gap: 1rem;
            }

            .form-actions {
                flex-direction: column;
            }

            .btn {
                width: 100%;
            }

            .table {
                font-size: 0.8rem;
            }

            .table th,
            .table td {
                padding: 0.75rem 0.5rem;
            }

            .section-container {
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

        /* Hidden field styling */
        input[type="hidden"] {
            display: none;
        }
    </style>

    <div class="dashboard">
        <div class="page-header">
            <h2>User Management</h2>
            <p class="page-subtitle">Create, edit, and manage user accounts on your learning platform</p>
        </div>

        <!-- User Form Section -->
        <div class="section-container">
            <h3 class="section-title">
                <span class="section-icon">👤</span>
                User Information
            </h3>
            
            <div class="form-section">
                <asp:HiddenField ID="hfUserId" runat="server" />
                
                <div class="form-grid">
                    <div class="form-group">
                        <asp:Label Text="Username:" AssociatedControlID="txtUsername" runat="server" />
                        <asp:TextBox ID="txtUsername" runat="server" />
                    </div>
                    
                    <div class="form-group">
                        <asp:Label Text="Email:" AssociatedControlID="txtEmail" runat="server" />
                        <asp:TextBox ID="txtEmail" runat="server" />
                    </div>
                    
                    <div class="form-group">
                        <asp:Label Text="Password:" AssociatedControlID="txtPassword" runat="server" />
                        <asp:TextBox ID="txtPassword" TextMode="Password" runat="server" />
                    </div>
                    
                    <div class="form-group">
                        <asp:Label Text="Role:" AssociatedControlID="ddlRole" runat="server" />
                        <asp:DropDownList ID="ddlRole" runat="server">
                            <asp:ListItem Text="User" Value="Student" />
                            <asp:ListItem Text="Instructor" Value="Instructor" />
                            <asp:ListItem Text="Admin" Value="Admin" />
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="form-actions">
                    <asp:Button ID="btnAddUser" runat="server" Text="Add User" OnClick="btnAddUser_Click" CssClass="btn btn-primary" />
                    <asp:Button ID="btnCancel" runat="server" Text="Cancel Edit" OnClick="btnCancel_Click" Visible="false" CssClass="btn btn-secondary" />
                </div>

                <asp:Label ID="lblUserMessage" runat="server" CssClass="message-container" />
            </div>
        </div>

        <!-- Users List Section -->
        <div class="section-container">
            <h3 class="section-title">
                <span class="section-icon">👥</span>
                All Users
            </h3>
            
            <div class="table-container">
                <asp:GridView ID="gvUsers" runat="server" AutoGenerateColumns="False" DataKeyNames="id"
                    OnRowEditing="gvUsers_RowEditing"
                    OnRowDeleting="gvUsers_RowDeleting"
                    CssClass="table">
                    <Columns>
                        <asp:BoundField DataField="username" HeaderText="Username" />
                        <asp:BoundField DataField="email" HeaderText="Email" />
                        <asp:BoundField DataField="role" HeaderText="Role" />
                        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" ButtonType="Button" HeaderText="Actions" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        document.addEventListener('DOMContentLoaded', function () {
            // Add form interaction enhancements
            const inputs = document.querySelectorAll('input[type="text"], input[type="password"], select');
            inputs.forEach(input => {
                input.addEventListener('focus', function () {
                    this.style.transform = 'scale(1.02)';
                });

                input.addEventListener('blur', function () {
                    this.style.transform = 'scale(1)';
                });
            });

            // Style message labels dynamically
            const messageLabel = document.querySelector('[id$="lblUserMessage"]');
            if (messageLabel && messageLabel.innerText.trim()) {
                const text = messageLabel.innerText.toLowerCase();
                if (text.includes('success') || text.includes('added') || text.includes('updated')) {
                    messageLabel.className += ' message-success';
                } else if (text.includes('error') || text.includes('failed')) {
                    messageLabel.className += ' message-error';
                }
            }

            // Add loading states for buttons
            const buttons = document.querySelectorAll('.btn, input[type="button"]');
            buttons.forEach(button => {
                button.addEventListener('click', function () {
                    if (!this.value || this.value !== 'Delete') {
                        this.style.opacity = '0.7';
                        this.style.cursor = 'wait';

                        setTimeout(() => {
                            this.style.opacity = '1';
                            this.style.cursor = 'pointer';
                        }, 2000);
                    }
                });
            });
        });
    </script>
</asp:Content>