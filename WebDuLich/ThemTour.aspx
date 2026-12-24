<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="ThemTour.aspx.cs" Inherits="WebDuLich.ThemTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">

     <span style="font-size: x-large"><strong>THÊM MỚI TOUR</strong></span><br />
     <asp:SqlDataSource ID="dsDiaDiem" runat="server" ConnectionString="<%$ ConnectionStrings:QlTourDBConnectionString %>" DeleteCommand="DELETE FROM [DiaDiem] WHERE [MDD] = @MDD" InsertCommand="INSERT INTO [DiaDiem] ([TenDiaDiem]) VALUES (@TenDiaDiem)" SelectCommand="SELECT * FROM [DiaDiem]" UpdateCommand="UPDATE [DiaDiem] SET [TenDiaDiem] = @TenDiaDiem WHERE [MDD] = @MDD">
         <DeleteParameters>
             <asp:Parameter Name="MDD" Type="Int32" />
         </DeleteParameters>
         <InsertParameters>
             <asp:Parameter Name="TenDiaDiem" Type="String" />
         </InsertParameters>
         <UpdateParameters>
             <asp:Parameter Name="TenDiaDiem" Type="String" />
             <asp:Parameter Name="MDD" Type="Int32" />
         </UpdateParameters>
     </asp:SqlDataSource>
     <br />
     Địa điểm<br />
     <asp:DropDownList ID="ddlDiaDiem" runat="server" DataSourceID="dsDiaDiem" DataTextField="TenDiaDiem" DataValueField="MDD">
     </asp:DropDownList>
     <br />
     <br />
     Tên Tour<br />
     <asp:TextBox ID="txtTenTour" runat="server"></asp:TextBox>
     <br />
     <br />
     Chương trình<br />
     <asp:TextBox ID="txtChuongTrinh" runat="server" Height="73px" TextMode="MultiLine" Width="511px"></asp:TextBox>
     <br />
     <br />
     Số ngày&nbsp;
     <asp:TextBox ID="txtSoNgay" runat="server"></asp:TextBox>
&nbsp;Đơn&nbsp; giá&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
     <asp:TextBox ID="txtDonGia" runat="server"></asp:TextBox>
     <br />
     <br />
     Hình đại diện<br />
     <asp:FileUpload ID="fuHinhDaiDien" runat="server" />
     <br />
     <br />
     <asp:Button ID="btnThem" runat="server" Text="Thêm" />
     <br />
    
</asp:Content>
