<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="Phone.index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
<style>
        .alldm {
            display: flex;
            justify-content: center;
            align-items: center;
            margin:auto;
        }
        .lb{
            margin:auto;
            background: linear-gradient(45deg, #ffcc00, #ff6699);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
             text-shadow: 2px 2px 5px rgba(0,0,0,0.3);
             font-size:30px;
        }
        .products {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-around;
            max-width: 1200px;
        }

        .product-item {
            margin: 20px;
            padding: 20px;
            width: 200px;
            border: 1px solid #ddd;
            border-radius: 8px;
            text-align: center;
            background-color: #f9f9f9;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .product-item img {
            max-width: 150px;
            height: auto;
            margin-bottom: 10px;
        }

        .product-item .product-name {
            font-weight: bold;
        }

        .product-item .product-price {
            font-size: 16px;
            color: #4CAF50;
        }

        .product-item .buy-button {
            margin-top: 10px;
            padding: 8px 16px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .product-item .buy-button:hover {
            background-color: #45a049;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    

            <asp:Label ID="lblNoProducts" runat="server" CssClass="no-products" Text="Không có sản phẩm nào được tìm thấy." Visible="false"></asp:Label>
            <div class="alldm">
                <b class="lb">Tất cả sản phẩm</b>
<asp:DataList ID="DataList3" runat="server" RepeatDirection="Horizontal" RepeatColumns="4">
                <ItemTemplate>
                    <div class="product-item">
                        <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl='<%# Eval("hinh") %>' Width="150px" />
                        <br />
                        <span class="product-name"><%# Eval("tenhang") %></span>
                        <br />
                        <span class="product-price"><%# Eval("dongia","{0:0}")+" VND" %></span>
                        <br />
                        <asp:Button class="buy-button" ID="Button1" runat="server" Text="Buy" CommandArgument='<%# Eval("MaHang") %>' />                    </div>
                </ItemTemplate>
            </asp:DataList>
                </div>
</asp:Content>
