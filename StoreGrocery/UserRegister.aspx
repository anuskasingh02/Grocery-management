<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserRegister.aspx.cs" Inherits="GroceryStore.UserRegister" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>User Registration</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #d4fc79, #96e6a1);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .register-box {
            background: white;
            padding: 40px;
            border-radius: 10px;
            width: 400px;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.1);
            text-align: center;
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
        .login-link {
            margin-top: 15px;
            display: block;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="register-box">
            <h2>Create Account</h2>

            <asp:TextBox ID="txtFullName" runat="server" placeholder="Full Name"></asp:TextBox><br />
            <asp:TextBox ID="txtEmail" runat="server" placeholder="Email" TextMode="Email"></asp:TextBox><br />
            <asp:TextBox ID="txtPassword" runat="server" placeholder="Password" TextMode="Password"></asp:TextBox><br />
            <asp:TextBox ID="txtContact" runat="server" placeholder="Contact No"></asp:TextBox><br />
            <asp:TextBox ID="txtAddress" runat="server" placeholder="Address"></asp:TextBox><br />

            <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn" OnClick="btnRegister_Click" /><br />

            <asp:Label ID="lblMsg" runat="server" ForeColor="Red"></asp:Label>

            <a href="UserLogin.aspx" class="login-link">Already have an account? Login</a>
        </div>
    </form>
</body>
</html>
