<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="giohang.aspx.cs" Inherits="Phone.giohang" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* CSS */
        .container {
            margin: 20px auto;
            width: 80%;
        }

        .super-grid {
            width: 100%;
            border-collapse: collapse;
        }

        .super-grid th,
        .super-grid td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        .super-grid th {
            background-color: #5D7B9D;
            color: white;
        }

        .super-grid tbody tr:nth-child(even) {
            background-color: #F7F6F3;
        }

        .super-grid tbody tr:hover {
            background-color: #E2DED6;
        }

        .delete-button {
            background-color: #ff6f61;
            color: #fff;
            border: none;
            border-radius: 5px;
            padding: 6px 12px;
            font-size: 14px;
            cursor: pointer;
            transition: background-color 0.3s, box-shadow 0.3s;
        }

        .delete-button:hover {
            background-color: #e65c55;
        }

        .delete-button:active {
            background-color: #d94a45;
        }
        .tt{
             background: linear-gradient(45deg, #ffcc00, #ff6699);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    text-shadow: 2px 2px 5px rgba(0,0,0,0.3);
    font-size:30px;
        }
        .txtGH{
            background-image: linear-gradient(to right, #4CAF50, #ffcc00);
    -webkit-background-clip: text;
    color: transparent;
        animation: flyingText 3s infinite;
        }
@keyframes flyingText {
    0% { transform: translateY(0); }
    50% { transform: translateY(-10px); }
    100% { transform: translateY(0); }
}

    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <h1 class="txtGH">Giỏ hàng của bạn</h1>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4" ForeColor="#333333" GridLines="None" CssClass="super-grid">
            <Columns>
                <asp:BoundField DataField="mahang" HeaderText="Mã hàng" />
                <asp:BoundField DataField="TenHang" HeaderText="Tên hàng" />
                <asp:BoundField DataField="DonGia" HeaderText="Đơn giá" />
                <asp:BoundField DataField="SoLuong" HeaderText="Số lượng" />
                <asp:BoundField DataField="ThanhTien" HeaderText="Thành tiền" />
                <asp:CommandField ShowDeleteButton="True" />
            </Columns>

            <EditRowStyle BackColor="#999999" />
            <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
            <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
            <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
            <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />
            <SortedAscendingCellStyle BackColor="#E9E7E2" />
            <SortedAscendingHeaderStyle BackColor="#506C8C" />
            <SortedDescendingCellStyle BackColor="#FFFDF8" />
            <SortedDescendingHeaderStyle BackColor="#6F8DAE" />
        </asp:GridView>
        <asp:Label ID="Label1" CssClass="tt" runat="server" Text="Label"></asp:Label>
    </div>
</asp:Content>
