<%@ Page Title="" Language="C#" MasterPageFile="~/Layout.Master" AutoEventWireup="true" CodeBehind="QTTour.aspx.cs" Inherits="WebDuLich.QTTour" %>

<asp:Content ID="Content1" ContentPlaceHolderID="NoiDung" runat="server">
    
    <h2>Trang quản trị tour<asp:SqlDataSource ID="dsTour" runat="server" ConnectionString="<%$ ConnectionStrings:QlTourDBConnectionString %>" DeleteCommand="DELETE FROM [Tour] WHERE [MaTour] = @MaTour" InsertCommand="INSERT INTO [Tour] ([TenTour], [ChuongTrinh], [Songay], [Dongia], [MDD], [Hinh]) VALUES (@TenTour, @ChuongTrinh, @Songay, @Dongia, @MDD, @Hinh)" SelectCommand="SELECT * FROM [Tour]" UpdateCommand="UPDATE [Tour] SET [TenTour] = @TenTour, [ChuongTrinh] = @ChuongTrinh, [Songay] = @Songay, [Dongia] = @Dongia, [MDD] = @MDD, [Hinh] = @Hinh WHERE [MaTour] = @MaTour">
        <DeleteParameters>
            <asp:Parameter Name="MDD" Type="Int32" />
        </DeleteParameters>
        <InsertParameters>
            <asp:Parameter Name="TenDiaDiem" Type="String" />
            <asp:Parameter Name="ChuongTrinh" Type="String" />
            <asp:Parameter Name="Songay" Type="Int16" />
            <asp:Parameter Name="Dongia" Type="Int32" />
            <asp:Parameter Name="MDD" Type="Int32" />
            <asp:Parameter Name="Hinh" Type="String" />
        </InsertParameters>
        <UpdateParameters>
            <asp:Parameter Name="TenDiaDiem" Type="String" />
            <asp:Parameter Name="ChuongTrinh" Type="String" />
            <asp:Parameter Name="Songay" Type="Int16" />
            <asp:Parameter Name="Dongia" Type="Int32" />
            <asp:Parameter Name="MDD" Type="Int32" />
            <asp:Parameter Name="Hinh" Type="String" />
            <asp:Parameter Name="MaTour" Type="Int32" />
        </UpdateParameters>
        </asp:SqlDataSource>
        <div>
            
            <table class="w-100">
                <tr>
                    <td style="width: 150px">Tên Tour</td>
                    <td style="width: 533px">
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                        <asp:Button ID="btnTraCuu" runat="server" Text="Tra cứu" />
                    </td>
                    <td class="text-right">
                        <asp:Button ID="btnThemTourMoi" runat="server" Text="Thêm Tour Mới" />
                    </td>
                </tr>
            </table>
            
        </div>
        <asp:GridView ID="GridView1" runat="server" AllowPaging="True" AutoGenerateColumns="False" DataKeyNames="MaTour" DataSourceID="dsTour" PageSize="5">
            <Columns>
                <asp:BoundField DataField="TenTour" HeaderText="Tên Tour" InsertVisible="False" ReadOnly="True" SortExpression="MDD" />
                <asp:ImageField DataImageUrlField="Hinh" DataImageUrlFormatString="~/Hinh_tour/{0}" ReadOnly="True">
                    <ControlStyle Width="100px" />
                </asp:ImageField>
                <asp:BoundField HeaderText="Đơn giá" DataField="Dongia" />
                <asp:BoundField HeaderText="Số ngày" ReadOnly="True" DataField="Songay" />
                <asp:TemplateField HeaderText="Thao tác">
                    <EditItemTemplate>
                        <asp:Button ID="Button1" runat="server" CausesValidation="True" CommandName="Update" Text="Cập nhật" />
                        &nbsp;<asp:Button ID="Button2" runat="server" CausesValidation="False" CommandName="Cancel" Text="Huỷ" />
                    </EditItemTemplate>
                    <ItemTemplate>
                        <asp:Button ID="Button1" runat="server" CausesValidation="False" CommandName="Edit" Text="Sửa" />
                        &nbsp;<asp:Button ID="Button2" runat="server" CausesValidation="False" CommandName="Delete" Text="Xoá"/>
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </h2>
    <hr />

</asp:Content>
