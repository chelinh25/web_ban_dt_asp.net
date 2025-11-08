<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="sanpham.aspx.cs" Inherits="Phone.sanpham" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .alldm {
            display: flex;
            justify-content: center;
            align-items: center;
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
    <div class="alldm">
        <div class="products">
            <asp:DataList ID="DataList2" runat="server">
                <ItemTemplate>
                    <asp:LinkButton ID="LinkButton2" runat="server" Text='<%# Eval("tenloai") %>'></asp:LinkButton>
                </ItemTemplate>
            </asp:DataList>
            <asp:DataList ID="DataList3" runat="server" RepeatDirection="Horizontal" RepeatColumns="4">
                <ItemTemplate>
                    <div class="product-item">
                        <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl='<%# Eval("hinh") %>' Width="150px" />
                        <br />
                        <span class="product-name"><%# Eval("tenhang") %></span>
                        <br />
                        <span class="product-price"><%# Eval("dongia","{0:0}")+" VND" %></span>
                        <br />
                        <asp:Button class="buy-button" ID="Button1" runat="server" Text="Buy" CommandArgument='<%# Eval("MaHang") %>' OnClick="LinkButton_Click"/>
                    </div>
                </ItemTemplate>
            </asp:DataList>
        </div>
    </div>
</asp:Content>
