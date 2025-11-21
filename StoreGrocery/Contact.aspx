<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="GroceryStore.Contact" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Contact Us | Grocery Store</title>
    <style>
        body {
            font-family: "Poppins", sans-serif;
            margin: 0;
            background: #f6f9f6;
        }

        header {
            background: #2b9348;
            color: white;
            padding: 20px 60px;
            display: flex;
            justify-content: space-between;
        }

        header a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
        }

        .contact-container {
            max-width: 800px;
            margin: 50px auto;
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        h2 {
            color: #2b9348;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-top: 15px;
            color: #333;
        }

        input, textarea {
            width: 100%;
            padding: 10px;
            margin-top: 5px;
            border-radius: 6px;
            border: 1px solid #ccc;
        }

        button {
            background: #2b9348;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            margin-top: 20px;
            cursor: pointer;
        }

        button:hover {
            background: #1b5e20;
        }

        footer {
            background: #2b9348;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 50px;
        }
    </style>
</head>
<body>
<form runat="server">
    <header>
        <div><strong>GrocFresh</strong></div>
        <div>
            <a href="Default.aspx">Home</a>
            <a href="About.aspx">About</a>
        </div>
    </header>

    <div class="contact-container">
        <h2>Contact Us</h2>
        <label for="txtName">Name</label>
        <asp:TextBox ID="txtName" runat="server"></asp:TextBox>

        <label for="txtEmail">Email</label>
        <asp:TextBox ID="txtEmail" runat="server" TextMode="Email"></asp:TextBox>

        <label for="txtMessage">Message</label>
        <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5"></asp:TextBox>

        <asp:Button ID="btnSend" runat="server" Text="Send Message" OnClick="btnSend_Click" />

        <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>
    </div>

    <footer>
        &copy; 2025 GrocFresh | All Rights Reserved
    </footer>
</form>
</body>
</html>
