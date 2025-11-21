<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserLogin.aspx.cs" Inherits="GroceryStore.UserLogin" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>User Login</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #96e6a1, #d4fc79);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .login-box {
            background: white;
            padding: 40px;
            border-radius: 10px;
            width: 400px;
            text-align: center;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
        }
        h2 {
            color: #2e7d32;
            margin-bottom: 20px;
        }
        input[type=text], input[type=password], input[type=email] {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        .btn {
            background-color: #2e7d32;
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.3s;
        }
        .btn:hover {
            background-color: #256828;
        }
        .register-link {
            margin-top: 15px;
            display: block;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-box">
            <h2>Login</h2>

            <asp:TextBox ID="txtEmail" runat="server" placeholder="Enter your email" CssClass="input-field"></asp:TextBox>
<asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter your password" CssClass="input-field"></asp:TextBox>

<asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn" OnClick="btnLogin_Click" />
<asp:Label ID="lblMsg" runat="server" Text=""></asp:Label>


            <a href="UserRegister.aspx" class="register-link">Don’t have an account? Register</a>
        </div>
    </form>
</body>
</html>
