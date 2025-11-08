<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="chitietsp.aspx.cs" Inherits="Phone.chitietsp" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Container */
        .container {
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            padding: 20px;
        }

        /* Product Details */
        .product-details {
            display: flex;
            align-items: center;
            margin-bottom: 20px;
        }
        .product-imp {
            display: grid;
        }
        .product-image {
            width: 300px;
            border-radius: 10px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
        }

        .product-info {
            margin-left: 20px;
            display: grid;
        }

        .product-name {
            font-size: 24px;
            color: mediumpurple;
            margin-bottom: 10px;
            font-weight: bold;
        }

        .product-description {
            font-size: 16px;
            color: #666;
            margin-bottom: 20px;
        }

        .product-price {
            font-size: 24px;
            font-weight: bold;
            color: darkorange;
            padding: 5px 10px;
            border: 2px solid #4CAF50;
            border-radius: 5px;
            background-color: #f2f2f2;
            text-align: center;
        }

        /* Định dạng phân tách hàng nghìn */
        .product-price::before {
            content: "₫"; /* Kí hiệu tiền tệ */
        }

        .input-group {
            display: flex;
            align-items: center;
            margin-top: 20px;
        }

        .custom-label {
            font-size: 18px;
            font-weight: 600;
            color: #9c27b0;
            margin-right: 10px;
        }

        .custom-input {
            padding: 10px;
            font-size: 16px;
            border: 2px solid #9c27b0;
            border-radius: 5px;
            outline: none;
            transition: border-color 0.3s, box-shadow 0.3s;
        }

        .custom-input:focus {
            border-color: #7b1fa2;
            box-shadow: 0 0 10px rgba(123, 31, 162, 0.5);
        }

        .custom-button {
            padding: 15px 30px;
            font-size: 18px;
            font-weight: 500;
            color: #fff;
            border: none;
            border-radius: 50px;
            background: linear-gradient(135deg, #9c27b0, #673ab7);
            box-shadow: 0 10px 20px rgba(123, 31, 162, 0.5);
            transition: all 0.3s ease;
            cursor: pointer;
            outline: none;
            margin-left: 10px;
        }

        .custom-button:hover {
            box-shadow: 0 15px 25px rgba(123, 31, 162, 0.7);
            transform: translateY(-2px);
        }

        .custom-button:active {
            transform: translateY(0);
            box-shadow: 0 10px 20px rgba(123, 31, 162, 0.5);
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="container">
        <asp:DataList ID="DataList1" runat="server" RepeatColumns="3">
            <ItemTemplate>
                <div class="product-details">
                    <div class="product-imp">
                        <asp:Image class="product-image" src='<%# Eval("hinh") %>' runat="server" />
                        <asp:Label class="product-price" ID="Label1" runat="server" Text='<%# Eval("dongia","{0:0}") %>'></asp:Label>
                    </div>
                    <div class="product-info">
                        <asp:Label class="product-name" runat="server" Text='<%# Eval("tenhang") %>' BorderColor="YellowGreen"></asp:Label>
                        <asp:Label class="product-description" ID="Label2" runat="server" Text='<%# Eval("mota") %>'></asp:Label>
                    </div>
                </div>
            </ItemTemplate>
        </asp:DataList>
        <div class="input-group">
            <asp:Label Class="custom-label" ID="lbrelSL" runat="server" Text="Số lượng"></asp:Label>
            <asp:TextBox CssClass="custom-input" ID="TextBox1" runat="server"></asp:TextBox>
            <asp:Button ID="Button" class="custom-button" runat="server" Text="Thêm vào giỏ hàng" OnClick="Button2_Click" CommandArgument='<%# Eval("mahang") %>' />
        </div>
    </div>
</asp:Content>
