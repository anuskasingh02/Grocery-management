<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Products.aspx.cs" Inherits="GroceryStore.Products" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Shop | Grocery Store</title>
    <style>
        body {
            margin: 0;
            font-family: "Poppins", sans-serif;
            background-color: #f6f9f6;
        }

        /* ===== Navbar ===== */
        header {
            background-color: #2b9348;
            padding: 20px 60px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
        }

        .logo {
            font-size: 26px;
            font-weight: bold;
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

        /* ===== Hero Section ===== */
        .hero {
            background: linear-gradient(135deg, #eaf6ec, #ffffff);
            text-align: center;
            padding: 50px 20px;
        }

        .hero h1 {
            color: #2b9348;
            font-size: 38px;
            margin-bottom: 10px;
        }

        .hero p {
            color: #555;
            font-size: 18px;
        }

        /* ===== Filter Buttons ===== */
        .filter-container {
            text-align: center;
            margin: 30px 0;
        }

        .filter-container button {
            background-color: #eaf6ec;
            border: 1px solid #2b9348;
            color: #2b9348;
            padding: 8px 20px;
            border-radius: 8px;
            margin: 0 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        .filter-container button.active,
        .filter-container button:hover {
            background-color: #2b9348;
            color: white;
        }

        /* ===== Product Grid ===== */
        .product-grid {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 25px;
            padding: 0 40px 60px;
        }

        .product-card {
            width: 230px;
            background-color: white;
            border-radius: 12px;
            box-shadow: 0 3px 8px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            text-align: center;
            transition: 0.3s;
        }

        .product-card:hover {
            transform: translateY(-6px);
        }

        .product-card img {
            width: 100%;
            height: 180px;
            object-fit: cover;
        }

        .product-info {
            padding: 15px;
        }

        .product-info h4 {
            color: #333;
            margin-bottom: 6px;
            font-size: 17px;
        }

        .product-info p {
            color: #2b9348;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .btn-add {
            background-color: #2b9348;
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 6px;
            cursor: pointer;
            transition: 0.3s;
        }

        .btn-add:hover {
            background-color: #1b5e20;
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

    <!-- Navbar -->
    <header>
        <div class="logo">Groc<span>Fresh</span></div>
        <nav>
            <ul>
                <li><a href="UserDashboard.aspx">Home</a></li>
                <li><a href="Products.aspx" class="active">Shop</a></li>
                <li><a href="Cart.aspx">Cart</a></li>
                <li><a href="UserViewOrders.aspx">My Orders</a></li>
                <li><a href="Default.aspx">Logout</a></li>
            </ul>
        </nav>
    </header>

    <!-- Hero -->
    <div class="hero">
        <h1>Fresh & Organic Products 🥦</h1>
        <p>Buy the best groceries at affordable prices — fresh from the farm to your home.</p>
    </div>

    <!-- Filter Buttons -->
    <div class="filter-container">
        <asp:Button ID="btnAll" runat="server" Text="All" CssClass="filter-btn active" OnClick="Filter_Click" CommandArgument="All" />
        <asp:Button ID="btnVeg" runat="server" Text="Vegetables" CssClass="filter-btn" OnClick="Filter_Click" CommandArgument="Vegetable" />
        <asp:Button ID="btnFruit" runat="server" Text="Fruits" CssClass="filter-btn" OnClick="Filter_Click" CommandArgument="Fruit" />
        <asp:Button ID="btnDry" runat="server" Text="Dry Fruits" CssClass="filter-btn" OnClick="Filter_Click" CommandArgument="Dry Fruit" />
    </div>

    <!-- Product Grid -->
    <div class="product-grid">
        <asp:Repeater ID="RepeaterProducts" runat="server">
    <ItemTemplate>
        <div class="product-card">
            <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>' 
                 onerror="this.onerror=null;this.src='ProductImages/noimage.png';" 
                 alt="Product" />

            <h4><%# Eval("ProductName") %></h4>
            <p style="color:green; font-weight:bold;">
                ₹ <%# String.Format("{0:0.00}", Eval("Price")) %> / kg
            </p>
            <asp:Button ID="btnAdd" runat="server" Text="Add to Cart" CssClass="add-btn"
                CommandArgument='<%# Eval("ProductID") %>' OnClick="btnAdd_Click" />
        </div>
    </ItemTemplate>
</asp:Repeater>

    </div>

    <footer>
        &copy; 2025 Grocery Store | All Rights Reserved
    </footer>

</form>
</body>
</html>
