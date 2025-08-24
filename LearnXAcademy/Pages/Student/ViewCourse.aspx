<%@ Page Title="View Course" Language="C#" MasterPageFile="~/MasterPages/Student.Master" AutoEventWireup="true" CodeBehind="ViewCourse.aspx.cs" Inherits="LearnXAcademy.Pages.Student.ViewCourse" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    View Course
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Course Details Panel -->
    <asp:Panel ID="pnlCourseDetails" runat="server">
        <asp:Label ID="lblCourseTitle" runat="server" Font-Bold="true" Font-Size="Large" />
        <br /><br />

        <!-- Add a description/introduction about the course -->
        <asp:Label ID="lblCourseContentsText" runat="server" Text="Course Contents:" Font-Bold="true" Font-Size="Medium" />
        <br />
        <asp:Label ID="lblCourseContents" runat="server" Width="600px" />
        <br /><br />

        <asp:Label ID="lblCourseDescription" runat="server" Width="600px" />
        <br /><br />

        <asp:Label ID="lblDuration" runat="server" Font-Italic="true" />
        <br /><br />

        <!-- Documentation download link -->
        <asp:HyperLink ID="lnkDocumentation" runat="server" Text="📥 Download Course Documentation" Target="_blank" Visible="false" />
        <br /><br />

        <!-- Changed button text to "Take Quiz" -->
        <asp:Button ID="btnTakeQuiz" runat="server" Text="Take Quiz" OnClick="btnTakeQuiz_Click" OnClientClick="True" />
    </asp:Panel>

    <!-- Question Panel -->
    <asp:Panel ID="pnlQuestion" runat="server" Visible="false">
        <asp:Label ID="lblQuestion" runat="server" Font-Size="Medium" /><br /><br />

        <asp:TextBox ID="txtAnswer" runat="server" TextMode="MultiLine" Width="400px" Height="100px" /><br /><br />

        <asp:Button ID="btnNext" runat="server" Text="Next Question" OnClick="btnNext_Click" />
    </asp:Panel>

    <!-- Completion Panel (optional, currently unused) -->
    <asp:Panel ID="pnlComplete" runat="server" Visible="false">
        <h3>🎉 Congratulations! You've completed the course.</h3>
        <asp:Label ID="lblStudentName" runat="server" Font-Bold="true" />
    </asp:Panel>

</asp:Content>
