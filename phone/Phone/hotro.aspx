<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="hotro.aspx.cs" Inherits="Phone.hotro" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
   <style>
       /* Reset CSS */
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

/* Body Styles */
body {
    font-family: Arial, sans-serif;
    line-height: 1.6;
    background-color: #f7f7f7;
    color: #333;
    margin: 0;
    padding: 0;
}

/* Header Styles */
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

/* Content Styles */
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
                <h1>Support Page</h1>
                <p>Welcome to our support page!</p>
                <p>If you need assistance, please contact us.</p>
            </div>
        
            <footer>
                <p>&copy; 2024 Your Company. All rights reserved.</p>
            </footer>
        </form>
    </body>
</html>
