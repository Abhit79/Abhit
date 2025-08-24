<%@ Page Title="Course Certificate" Language="C#" MasterPageFile="~/MasterPages/Student.Master" AutoEventWireup="true" CodeBehind="Certificate.aspx.cs" Inherits="LearnXAcademy.Pages.Student.Certificate" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Course Certificate
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div style="padding: 30px; text-align: center;">
        <h2>🎓 Certificate of Completion</h2>
        <hr style="width: 60%;" />

        <p>This certifies that</p>
        <h3><asp:Label ID="lblStudentName" runat="server" Text=""></asp:Label></h3>

        <p>has successfully completed the course</p>
        <h3><asp:Label ID="lblCourseTitle" runat="server" Text=""></asp:Label></h3>

        <p>under the guidance of</p>
        <h4><asp:Label ID="lblInstructor" runat="server" Text=""></asp:Label></h4>

        <p>on</p>
        <h5><asp:Label ID="lblCompletionDate" runat="server" Text=""></asp:Label></h5>

        <asp:Button ID="btnDownloadCertificate" runat="server" Text="Download PDF" CssClass="btn btn-primary" OnClick="btnDownloadCertificate_Click" OnClientClick="True" />
    </div>
</asp:Content>
