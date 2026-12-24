<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="XemTour.aspx.cs" Inherits="WebDuLich.XemTour" %>
<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    <h2><strong>DANH SÁCH TOUR DU LỊCH</strong></h2>
    <p>Chọn địa điểm du lịch&nbsp;&nbsp;
        <asp:DropDownList ID="DropDownList1" runat="server">
        </asp:DropDownList>
&nbsp;
        <asp:Button ID="Button1" runat="server" Text="Button" />
    </p>
    
</asp:Content>
