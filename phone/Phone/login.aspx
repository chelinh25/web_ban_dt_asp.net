<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="Phone.login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    <style>
        html, body {
            width: 100%;
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
            background-image: url('/img/hinh-nen-may-tinh-4k-5.jpg');
            background-size: cover;
            margin: 0;
            font-family: Arial, sans-serif;
        }

        .main {
            background: rgba(0, 0, 0, 0.7);
            padding: 40px;
            border-radius: 10px;
            text-align: center;
            color: white;
            width: 300px;
        }

        .main b {
            font-size: 32px;
            margin-bottom: 20px;
            display: block;
        }

        #Login1 {
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        .aspNetLogin {
            margin: 10px 0;
            width: 100%;
        }

        .aspNetLogin input[type="text"],
        .aspNetLogin input[type="password"] {
            width: calc(100% - 20px);
            padding: 10px;
            margin: 5px 0;
            border-radius: 5px;
            border: 1px solid #ccc;
        }

        .aspNetLogin input[type="submit"] {
            padding: 10px;
            border-radius: 5px;
            border: none;
            background-color: #4CAF50;
            color: white;
            cursor: pointer;
            width: 100%;
            margin-top: 10px;
        }

        .aspNetLogin input[type="submit"]:hover {
            background-color: #45a049;
        }

    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="main">
            <b>Đăng Nhập</b>
            <asp:Login ID="Login1" runat="server" OnAuthenticate="Login1_Authenticate" CssClass="aspNetLogin">
                <LayoutTemplate>
                    <div>
                        <asp:TextBox ID="UserName" runat="server" CssClass="textEntry" Placeholder="Tên đăng nhập"></asp:TextBox>
                    </div>
                    <div>
                        <asp:TextBox ID="Password" runat="server" TextMode="Password" CssClass="textEntry" Placeholder="Mật khẩu"></asp:TextBox>
                    </div>
                    <div>
                        <asp:CheckBox ID="RememberMe" runat="server" Text="Ghi nhớ đăng nhập" />
                    </div>
                    <div>
                        <asp:Button ID="LoginButton" runat="server" CommandName="Login" Text="Đăng nhập" />
                    </div>
                </LayoutTemplate>
            </asp:Login>
        </div>
    </form>
</body>
</html>
