<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="addqlsp.aspx.cs" Inherits="Phone.addqlsp" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>add</title>
    <style>
                * {
    padding: 0;
    margin: 0;
}

html {
    width: 100%;
    height: 100%;
}

.menu {
    width: 100%;
    height: auto;
    background-color: rgb(31, 27, 27);
    display: flex;
    text-align: center;
}

.logo {
    width: 20%;
    height: auto;
    cursor: pointer;
}

    .logo img {
        width: 90%;
        height: auto;
    }

.search {
    width: 50%;
    height: auto;
    padding-top: 30px;
    padding-bottom: 30px;
}

    .search input {
        width: 30%;
        height: auto;
        outline: none;
        border: none;
        padding: 15px 10px;
        transition-duration: 0.5s;
        box-shadow: rgba(87, 168, 141, 0.4) 0px 2px 4px, rgba(0, 0, 0, 0.3) 0px 7px 13px -3px, rgba(0, 0, 0, 0.2) 0px -3px 0px inset;
        border-radius: 20px;
    }

        .search input:focus {
            width: 60%;
            transition-duration: 0.5s;
        }

    .search img {
        width: 5%;
        height: auto;
        cursor: pointer;
        transition-duration: 0.5s;
    }

        .search img:active {
            transition-duration: 0.5s;
            transform: scale(0.6);
        }
        .main{
            width:100%;
            height:auto;
            display:flex;
        }
        .main .left{
            width:30%;
            height:auto;
            display:grid;
        }
        .left a{
            width:80%;
            padding:10px 20px;
            color:dimgray;
            font-size:20px;
            border-bottom:solid 1px green;
            transition-duration:0.5s;
            cursor:pointer;
        }
        .left a:hover{
            transition-duration:0.5s;
            box-shadow: rgba(87, 168, 141, 0.4) 0px 2px 4px, rgba(0, 0, 0, 0.3) 0px 7px 13px -3px, rgba(0, 0, 0, 0.2) 0px -3px 0px inset;
        }
        #Button1{
            outline:none;
            width:40%;
            height:auto;
            border:none;
            font-size:20px;
            padding:10px 20px;
            background-color:chartreuse;
        }
        #Label1{
            color:greenyellow;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="menu">
        <div class="logo">
            <img src="/img/Logo-Apple-123-02.png">
        </div>
             <div class="search">
            <input type="text" name="" id="">
            <img src="/img/search-icon-2044x2048-psdrpqwp.png">
        </div>
    </div>
        <div class="main">
            <div class="left">
                <asp:HyperLink ID="HyperLink1" runat="server">Quản lý sản phẩm</asp:HyperLink>
                <asp:HyperLink ID="HyperLink2" runat="server">Quản lý đơn hàng</asp:HyperLink>
                <asp:HyperLink ID="HyperLink3" runat="server">Quản lý thông tin khách hàng</asp:HyperLink>
                <asp:HyperLink ID="HyperLink4" runat="server">Quản lý thành viên</asp:HyperLink>
            </div>
            <div class="right">
                <br />
                ma hang<br />
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox><br />
                ten hang<br />
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox><br />
                mo ta<br />
                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox><br />
                don gia<br />
                <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox><br />
                ma loai<br />
                <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox><br />
                hinh<br />
                <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox><br />
                                <asp:Button ID="Button1" runat="server" Text="add" OnClick="Button1_Click" />
                <br /><asp:Label ID="Label1" runat="server" Text=""></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>
