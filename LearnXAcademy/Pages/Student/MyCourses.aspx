<%@ Page Title="My Courses" Language="C#" MasterPageFile="~/MasterPages/Student.Master" AutoEventWireup="true" CodeBehind="MyCourses.aspx.cs" Inherits="LearnXAcademy.Pages.Student.MyCourses" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    My Courses
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
   <h2>📚 My Courses</h2>
<asp:Repeater ID="rptMyCourses" runat="server">
    <ItemTemplate>
        <div style="border:1px solid #ccc; padding:15px; margin-bottom:10px;">
            <%-- If you later add an image column, you can uncomment this: --%>
            <%-- <img src='<%# Eval("ImageUrl") %>' width="120" height="80" style="float:left; margin-right:15px;" /> --%>
            <h3><%# Eval("title") %></h3>
            <p><strong>Instructor:</strong> <%# Eval("instructor") %></p>
            <p><strong>Duration:</strong> <%# Eval("duration") %></p>
            <p><%# Eval("description") %></p>
            <asp:Button ID="btnViewCourse" runat="server" Text="View Course"
                CommandArgument='<%# Eval("id") %>' OnCommand="btnViewCourse_Command"
                CssClass="btn btn-primary" />
            <div style="clear:both;"></div>
        </div>
    </ItemTemplate>
</asp:Repeater>

</asp:Content>
