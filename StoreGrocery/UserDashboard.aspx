<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UserDashboard.aspx.cs" Inherits="GroceryStore.UserDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>User Dashboard | Grocery Store</title>
    <style>
        /* ===== Base ===== */
        body {
            margin: 0;
            font-family: "Poppins", sans-serif;
            background-color: #ffffff;
        }

        header {
            background-color: #2b9348;
            padding: 20px 60px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
        }

        .logo {
            font-size: 28px;
            font-weight: 700;
        }

        .logo span {
            color: #d9fdd3;
        }

        nav ul {
            list-style: none;
            display: flex;
            gap: 30px;
            margin: 0;
            padding: 0;
        }

        nav ul li a {
            text-decoration: none;
            color: white;
            font-weight: 500;
        }

        nav ul li a:hover {
            color: #c5ffb6;
        }

        .search-bar {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .search-bar input {
            padding: 8px 12px;
            border-radius: 6px;
            border: none;
            width: 200px;
        }

        .search-bar button {
            background: #1b5e20;
            border: none;
            color: white;
            padding: 8px 14px;
            border-radius: 6px;
            cursor: pointer;
        }

        .search-bar button:hover {
            background: #14541a;
        }

        /* ===== Hero Section ===== */
        .hero {
            background: linear-gradient(135deg, #e8f5e9 50%, #ffffff 50%);
            padding: 50px 80px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .hero-text {
            max-width: 550px;
        }

        .hero-text h1 {
            font-size: 40px;
            color: #2b9348;
        }

        .hero-text p {
            font-size: 18px;
            color: #444;
            margin-top: 10px;
        }

        .hero-text button {
            margin-top: 20px;
            background: #2b9348;
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            cursor: pointer;
        }

        .hero-text button:hover {
            background: #1b5e20;
        }

        .hero img {
            width: 400px;
            border-radius: 20px;
        }

        /* ===== Section Titles ===== */
        section {
            text-align: center;
            padding: 50px 60px;
        }

        section h2 {
            color: #2b9348;
            margin-bottom: 10px;
        }

        section p {
            color: #555;
        }

        /* ===== Product Section ===== */
        .filter-buttons {
            margin: 25px 0;
        }

        .filter-buttons button {
            background-color: #eaf6ec;
            border: 1px solid #2b9348;
            color: #2b9348;
            padding: 8px 20px;
            border-radius: 8px;
            margin: 0 10px;
            cursor: pointer;
            transition: 0.3s;
        }

        .filter-buttons button.active,
        .filter-buttons button:hover {
            background-color: #2b9348;
            color: white;
        }

        .product-grid {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 25px;
        }

        .product-card {
            background: #fff;
            border: 1px solid #ddd;
            border-radius: 12px;
            width: 220px;
            padding: 15px;
            text-align: center;
            transition: 0.3s;
            box-shadow: 0 3px 6px rgba(0,0,0,0.1);
        }

        .product-card:hover {
            transform: translateY(-5px);
        }

        .product-card img {
            width: 100%;
            height: 160px;
            object-fit: cover;
            border-radius: 10px;
        }

        .product-card h4 {
            color: #333;
            margin: 10px 0 5px;
        }

        .product-card p {
            color: #2b9348;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .btn-add {
            background: #2b9348;
            color: white;
            border: none;
            padding: 8px 18px;
            border-radius: 6px;
            cursor: pointer;
        }

        .btn-add:hover {
            background: #1b5e20;
        }

        /* ===== Footer ===== */
        footer {
            background-color: #2b9348;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 50px;
        }
    </style>
</head>
<body>
<form runat="server">
    <!-- Header -->
    <header>
        <div class="logo">Groc<span>Fresh</span></div>
        <nav>
            <ul>
                <li><a href="UserDashboard.aspx" class="active">Home</a></li>
                <li><a href="Products.aspx">Shop</a></li>
                <li><a href="Cart.aspx">Cart</a></li>
                <li><a href="UserViewOrders.aspx">My Orders</a></li>
            </ul>
        </nav>
       
    </header>

    <!-- Hero -->
    <div class="hero">
        <div class="hero-text">
            <h1>Up to 50% Off Fresh Vegetables & Fruits 🥬</h1>
            <p>Get your daily fresh vegetables and fruits delivered right to your doorstep.</p>
            <button type="button" onclick="location.href='Products.aspx'">Shop Now</button>
        </div>
        <img src="images/hero-fresh.jpg" alt="Fresh Vegetables" />
    </div>

    <!-- About Section -->
    <section>
        <h2>Welcome To Our Store</h2>
        <p>We provide high-quality, fresh, and organic vegetables and fruits at the best prices.</p>
        <img src="images/about-fruits.jpg" width="300" style="margin-top:20px;border-radius:15px;" />
    </section>

    <!-- All Products -->
    <section>
        <h2>All Products</h2>
        <div class="filter-buttons">
            <button type="button" class="active">All</button>
            <button type="button">Vegetables</button>
            <button type="button">Fruits</button>
            <button type="button">Dry Fruits</button>
        </div>

        <div class="product-grid">
            <asp:Repeater ID="RepeaterProducts" runat="server">
                <ItemTemplate>
                    <div class="product-card">
                        <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>' 
     onerror="this.onerror=null;this.src='ProductImages/noimage.png';"
     alt="Product" 
     style="width:120px;height:120px;object-fit:cover;border-radius:10px;" />

                        <h4><%# Eval("ProductName") %></h4>
                        <p>₹ <%# Eval("Price") %> / kg</p>
                        <asp:Button ID="btnAddToCart" runat="server" Text="Add to Cart" CssClass="btn-add"
                            CommandArgument='<%# Eval("ProductID") %>' OnClick="btnAddToCart_Click" />
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </section>

    <footer>
        &copy; 2025 Grocery Store | All Rights Reserved
    </footer>
</form>
</body>
</html>
