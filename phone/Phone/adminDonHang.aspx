<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="adminDonHang.aspx.cs" Inherits="Phone.adminDonHang" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Trang Admin</title>
    <style>
            <style>
       html{

        }
        body {
            font-family: Arial, sans-serif;
            margin:0;padding:0;
        }

        .menu {
            width: 100%;
            background-color: #1f1b1b;
            display: flex;
            align-items: center;
            justify-content: space-between;
            padding:10px 0px;
        }
        .logo{
            width:10%;
            height:auto;    
        }
        .logo img {
            width: 100px;
            height: auto;
        }

        .search {
            width: 30%;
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
            border: none;
            outline: none;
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
            width: 70%;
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

        .footer-textbox {
            width: 100%;
            padding: 5px;
            box-sizing: border-box;
        }

        .file-upload {
            padding: 5px;
            background-color: #f2f2f2;
            border: 1px solid #ccc;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>
    </style>
</head>
<body>
    <form id="form1" runat="server">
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
                <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="mahang" BackColor="White" BorderColor="#336666" BorderStyle="Double" BorderWidth="3px" CellPadding="4" GridLines="Horizontal" ShowFooter="True" OnRowEditing="GridView1_RowEditing" OnRowCancelingEdit="GridView1_RowCancelingEdit" OnRowUpdating="GridView1_RowUpdating" OnRowDeleting="GridView1_RowDeleting">
                    <Columns>
                        <asp:TemplateField HeaderText="Mahang">
                            <ItemTemplate>
                                <%# Eval("mahang") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtMahangEdit" runat="server" Text='<%# Bind("mahang") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtMahang" runat="server" placeholder="Mã hàng" CssClass="footer-textbox"></asp:TextBox>
                            </FooterTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Ten">
                            <ItemTemplate>
                                <%# Eval("tenhang") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtTenhangEdit" runat="server" Text='<%# Bind("tenhang") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtTenhang" runat="server" placeholder="Tên hàng" CssClass="footer-textbox"></asp:TextBox>
                            </FooterTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Dongia">
                            <ItemTemplate>
                                <%# Eval("dongia") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtDongiaEdit" runat="server" Text='<%# Bind("dongia") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtDongia" runat="server" placeholder="Đơn giá" CssClass="footer-textbox"></asp:TextBox>
                            </FooterTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Maloai">
                            <ItemTemplate>
                                <%# Eval("maloai") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:TextBox ID="txtMaloaiEdit" runat="server" Text='<%# Bind("maloai") %>'></asp:TextBox>
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:TextBox ID="txtMaloai" runat="server" placeholder="Mã loại" CssClass="footer-textbox"></asp:TextBox>
                            </FooterTemplate>
                        </asp:TemplateField>
                        
                        <asp:TemplateField HeaderText="Hinh">
                            <ItemTemplate>
                                <%# Eval("hinh") %>
                            </ItemTemplate>
                            <EditItemTemplate>
                                <asp:FileUpload ID="fileUploadHinhEdit" runat="server" CssClass="file-upload" />
                            </EditItemTemplate>
                            <FooterTemplate>
                                <asp:FileUpload ID="fileUploadHinh" runat="server" CssClass="file-upload" />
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
