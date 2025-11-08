<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="admin.aspx.cs" Inherits="Phone.admin" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Trang Admin</title>
    <style>
        * {
            padding: 0;
            margin: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
        }

        .menu {
            width: 100%;
            background-color: #1f1b1b;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding: 10px 20px;
        }

        .logo img {
            width: 100px;
            height: auto;
        }

        .search {
            width: 40%;
            display: flex;
            align-items: center;
        }

        .search input[type="text"] {
            width: 100%;
            padding: 10px;
            border-radius: 20px;
            border: 1px solid #ccc;
            transition: width 0.5s;
        }

        .search input[type="text"]:focus {
            width: 80%;
            border:none;
            outline:none;
        }

        .login a {
            padding: 10px 20px;
            background-color: #b7dcfd;
            color: #000;
            text-decoration: none;
            border-radius: 20px;
            transition: background-color 0.3s;
        }

        .login a:hover {
            background-color: #a7cbf9;
        }

        .main {
            display: flex;
            justify-content: space-between;
            padding: 20px;
        }

        .left {
            width: 30%;
            padding-right: 20px;
        }

        .left a {
            display: block;
            padding: 10px 0;
            color: #333;
            font-size: 18px;
            text-decoration: none;
            transition: color 0.3s;
        }

        .left a:hover {
            color: #555;
        }

        #Button1 {
            padding: 10px 20px;
            background-color: #7fff00;
            color: #000;
            border: none;
            border-radius: 20px;
            font-size: 16px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.3s;
        }

        #Button1:hover {
            background-color: #6cce00;
            transform: scale(1.1);
        }

        #GridView1 {
            width: 100%;
            font-size: 16px;
            border-collapse: collapse;
            margin-top: 20px;
        }

        #GridView1 th,
        #GridView1 td {
            border: 1px solid #ccc;
            padding: 8px;
        }

        #GridView1 th {
            background-color: #336666;
            color: #fff;
            text-align: left;
        }

        #GridView1 tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        #GridView1 tr:hover {
            background-color: #ddd;
        }
                .alert {
            visibility: hidden;
            min-width: 250px;
            margin-left: -125px;
            background-color: #4CAF50;
            color: white;
            text-align: center;
            border-radius: 2px;
            padding: 16px;
            position: fixed;
            z-index: 1;
            left: 50%;
            bottom: 30px;
            font-size: 17px;
        }

        /* Hiệu ứng hiển thị và ẩn thông báo */
        .alert.show {
            visibility: visible;
            -webkit-animation: fadein 0.5s, fadeout 0.5s 2.5s;
            animation: fadein 0.5s, fadeout 0.5s 2.5s;
        }

        @-webkit-keyframes fadein {
            from {bottom: 0; opacity: 0;}
            to {bottom: 30px; opacity: 1;}
        }

        @keyframes fadein {
            from {bottom: 0; opacity: 0;}
            to {bottom: 30px; opacity: 1;}
        }

        @-webkit-keyframes fadeout {
            from {bottom: 30px; opacity: 1;}
            to {bottom: 0; opacity: 0;}
        }

        @keyframes fadeout {
            from {bottom: 30px; opacity: 1;}
            to {bottom: 0; opacity: 0;}
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
            <div id="alert" class="alert">
        Xóa thành công
    </div>
        <div class="menu">
            <div class="logo">
                <img src="/img/Logo-Apple-123-02.png" alt="Logo">
            </div>
            <div class="search">
                <input type="text" placeholder="Tìm kiếm...">
            </div>
            <div class="login">
                <asp:HyperLink ID="HyperLink5" NavigateUrl="~/login.aspx" runat="server">Login</asp:HyperLink>
            </div>
        </div>
        <div class="main">
            <div class="left">
                <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/admin.aspx">Quản lý sản phẩm</asp:HyperLink>
                <asp:HyperLink ID="HyperLink2" runat="server" NavigateUrl="~/adminDonHang.aspx">Quản lý đơn hàng</asp:HyperLink>
                <asp:HyperLink ID="HyperLink3" runat="server">Quản lý thông tin khách hàng</asp:HyperLink>
                <asp:HyperLink ID="HyperLink4" runat="server">Quản lý thành viên</asp:HyperLink>
            </div>
            <div class="right">
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="maloai" BackColor="White" BorderColor="#336666" BorderStyle="Double" BorderWidth="3px" CellPadding="4" GridLines="Horizontal" ShowFooter="True" OnRowDeleting="GridView1_RowDeleting" OnRowEditing="GridView1_RowEditing">
                    <Columns>
                        <asp:TemplateField HeaderText="Maloai">
                            <ItemTemplate>
                                <%# Eval("maloai") %>
                            </ItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtMaloai" runat="server" placeholder="Mã loại"></asp:TextBox>
                            </FooterTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Ten">
                            <ItemTemplate>
                                <%# Eval("tenloai") %>
                            </ItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtTenloai" runat="server" placeholder="Tên loại"></asp:TextBox>
                            </FooterTemplate>
                        </asp:TemplateField>
                        
                        <asp:CommandField ShowEditButton="True" />
                        <asp:CommandField ShowDeleteButton="True" />
                        
                        <asp:TemplateField ShowHeader="False">
                            <FooterTemplate>
                                <asp:Button ID="Button1" runat="server" Text="Thêm mới" OnClick="Button1_Click" />
                            </FooterTemplate>
                        </asp:TemplateField>
                    </Columns>
                    <FooterStyle BackColor="White" ForeColor="#333333" />
                    <HeaderStyle BackColor="#336666" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#336666" ForeColor="White" HorizontalAlign="Center" />
                    <RowStyle BackColor="White" ForeColor="#333333" />
                    <SelectedRowStyle BackColor="#339966" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#F7F7F7" />
                    <SortedAscendingHeaderStyle BackColor="#487575" />
                    <SortedDescendingCellStyle BackColor="#E5E5E5" />
                    <SortedDescendingHeaderStyle BackColor="#275353" />
                </asp:GridView>
            </div>
        </div>
    </form>
</body>
</html>
