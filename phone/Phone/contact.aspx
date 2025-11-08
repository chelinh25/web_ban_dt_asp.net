<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="contact.aspx.cs" Inherits="Phone.contact" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>/* Reset CSS */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* Form Styles */
.content {
    max-width: 400px;
    margin: 0 auto;
    padding: 20px;
    border: 1px solid #ccc;
    border-radius: 5px;
    background-color: #f9f9f9;
    margin-top:50px;
        margin-bottom:50px;
}

.content h2 {
    margin-bottom: 20px;
    text-align: center;
    color: #333;
}

.content label {
    display: block;
    margin-bottom: 5px;
    color: #333;
}

.content input[type="text"],
.content input[type="email"],
.content textarea {
    width: 100%;
    padding: 10px;
    margin-bottom: 10px;
    border: 1px solid #ccc;
    border-radius: 5px;
    font-size: 16px;
}

.content textarea {
    resize: vertical;
    min-height: 150px;
}

.content button {
    width: 100%;
    padding: 10px;
    border: none;
    border-radius: 5px;
    background-color: #333;
    color: #fff;
    font-size: 16px;
    cursor: pointer;
}

.content button:hover {
    background-color: #555;
}
header {
    background-color: #333;
    color: #fff;
    padding: 20px;
    display: flex;
    justify-content: space-between;
    align-items: center;
}

.logo img {
    max-width: 100px;
}

nav ul {
    list-style-type: none;
    margin: 0;
    padding: 0;
    display: flex;
}

nav ul li {
    margin-right: 20px;
}

nav ul li:last-child {
    margin-right: 0;
}

nav ul li a {
    text-decoration: none;
    color: #fff;
}

nav ul li.active a {
    font-weight: bold;
}
.content {
    padding: 20px;
}

.content h1 {
    font-size: 32px;
    margin-bottom: 10px;
}

.content p {
    font-size: 18px;
    margin-bottom: 20px;
}

/* Footer Styles */
footer {
    background-color: #333;
    color: #fff;
    text-align: center;
    padding: 20px;
}
</style>
</head>
<body>
        <form id="form1" runat="server">
            <header>
                <div class="logo">
                    <a href="index.aspx">
                        <img src="/img/Logo-Apple-123-02.png" alt="Logo">
                    </a>
                </div>
                <nav>
                    <ul>
                        <li><a href="index.aspx">Home</a></li>
                        <li><a href="sanpham.aspx">Products</a></li>
                        <li><a href="contact.aspx">Contact</a></li>
                        <li class="active"><a href="hotro.aspx">Support</a></li>
                    </ul>
                </nav>
            </header>
            <div class="content">
                <h2>Contact Us</h2>
            <asp:Label ID="lblMessage" runat="server" ForeColor="Red" Visible="false"></asp:Label>
            <div>
                <label for="txtName">Name:</label>
                <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
            </div>
            <div>
                <label for="txtEmail">Email:</label>
                <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
            </div>
            <div>
                <label for="txtMessage">Message:</label>
                <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine"></asp:TextBox>
            </div>
            <div>
                <asp:Button ID="Button1" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
            </div>
            </div>
            <footer>
                thinh@gmail.com
            </footer>
        </form>
    </body>
</html>
