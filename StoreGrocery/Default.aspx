<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="GroceryStore.Default" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Grocery Store | Home</title>
    <style>
        body {
            margin: 0;
            font-family: "Poppins", sans-serif;
            background-color: #ffffff;
        }

        /* Header */
        header {
            background-color: #2b9348;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 60px;
        }

        .logo {
            font-size: 28px;
            font-weight: bold;
        }

        nav ul {
            list-style: none;
            display: flex;
            gap: 25px;
            margin: 0;
            padding: 0;
        }

        nav ul li a {
            color: white;
            text-decoration: none;
            font-weight: 500;
        }

        nav ul li a:hover {
            color: #c5ffb6;
        }

        /* Hero Section */
        .hero {
            background: linear-gradient(135deg, #eaf6ec 50%, #ffffff 50%);
            padding: 80px 100px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .hero img {
            width: 400px;
            border-radius: 20px;
        }

        .hero-text {
            max-width: 550px;
        }

        .hero-text h1 {
            color: #2b9348;
            font-size: 42px;
        }

        .hero-text p {
            font-size: 18px;
            color: #555;
            margin-top: 10px;
        }

        .hero-text button {
            background: #2b9348;
            color: white;
            border: none;
            padding: 12px 25px;
            margin-top: 20px;
            border-radius: 8px;
            cursor: pointer;
        }

        .hero-text button:hover {
            background: #1b5e20;
        }

        /* Footer */
        footer {
            background-color: #2b9348;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 40px;
        }
    </style>
</head>
<body>
<form runat="server">
    <header>
        <div class="logo">Groc<span style="color:#d9fdd3;">Fresh</span></div>
        <nav>
            <ul>
                <li><a href="Default.aspx" class="active">Home</a></li>
                <li><a href="About.aspx">About</a></li>
                <li><a href="Contact.aspx">Contact</a></li>
                <li><a href="UserLogin.aspx">Login</a></li>
                <li><a href="UserRegister.aspx">Register</a></li>
            </ul>
        </nav>
    </header>

    <div class="hero">
        <div class="hero-text">
            <h1>Welcome to GrocFresh 🍎</h1>
            <p>Your one-stop shop for fresh fruits, vegetables, and groceries — delivered right to your home!</p>
            <button type="button" onclick="location.href='UserLogin.aspx'">Shop Now</button>
        </div>
        <img src="images/hero-fresh.jpg" alt="Fresh Vegetables" />
    </div>

    <footer>
        &copy; 2025 GrocFresh | All Rights Reserved
    </footer>
</form>
</body>
</html>
