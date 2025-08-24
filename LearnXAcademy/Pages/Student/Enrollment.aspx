<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPages/Student.Master" AutoEventWireup="true" CodeBehind="Enrollment.aspx.cs" Inherits="LearnXAcademy.Pages.Student.Enrollment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:Panel ID="pnlEnrollment" runat="server">
    <h2>Enroll in a Course</h2>
    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>
    <br />

    <asp:Label ID="lblSelectCourse" runat="server" Text="Select Course:"></asp:Label>
    <asp:DropDownList ID="ddlCourses" runat="server" />
    <br /><br />

    <asp:Button ID="btnEnroll" runat="server" Text="Enroll" OnClick="btnEnroll_Click" />
</asp:Panel>

</asp:Content>
