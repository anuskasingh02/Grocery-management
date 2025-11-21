<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="GroceryStore.AdminDashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Dashboard | Grocery Store</title>

    <style>
        body {
            margin: 0;
            font-family: "Poppins", sans-serif;
            background: #f6f9f6;
        }

        .admin-container {
            display: flex;
            min-height: 100vh;
        }

        .admin-sidebar {
            width: 240px;
            background: #eaf6ec;
            padding: 20px;
        }

        .admin-sidebar .logo {
            font-size: 22px;
            font-weight: bold;
            color: #2b9348;
            margin-bottom: 25px;
        }

        .admin-sidebar .logo span {
            color: #1b5e20;
        }

        .admin-sidebar ul {
            list-style: none;
            padding: 0;
        }

        .admin-sidebar ul li {
            margin-bottom: 15px;
        }

        .admin-sidebar ul li a {
            text-decoration: none;
            color: #333;
            font-weight: 500;
        }

        .admin-sidebar ul li a.active {
            color: #2b9348;
            font-weight: 600;
        }

        .admin-main {
            flex: 1;
            padding: 30px;
        }

        h2 {
            color: #2b9348;
            margin-bottom: 25px;
        }

        .dashboard-cards {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .card {
            flex: 1;
            min-width: 220px;
            background: #ffffff;
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            text-align: center;
        }

        .card h3 {
            color: #2b9348;
            font-size: 16px;
            margin-bottom: 10px;
        }

        .card p {
            font-size: 22px;
            color: #333;
            font-weight: bold;
        }

        footer {
            text-align: center;
            margin-top: 40px;
            color: #666;
            font-size: 14px;
        }
    </style>
</head>

<body>
<form runat="server">
    <div class="admin-container">

        <!-- Sidebar -->
        <aside class="admin-sidebar">
            <div class="logo">Groc<span>Admin</span></div>
            <ul>
                <li><a href="AdminDashboard.aspx" class="active">Dashboard</a></li>
                <li><a href="ManageProducts.aspx">Manage Products</a></li>
                <li><a href="AdminOrders.aspx">View Orders</a></li>
                <li><a href="AdminReports.aspx">Reports</a></li>
                <li><a href="Default.aspx">Logout</a></li>
            </ul>
        </aside>

        <!-- Main Content -->
        <main class="admin-main">
            <h2>Welcome, Admin 👨‍💼</h2>

            <div class="dashboard-cards">
                <div class="card">
                    <h3>Total Products</h3>
                    <asp:Label ID="lblTotalProducts" runat="server" Text="0"></asp:Label>
                </div>
                <div class="card">
                    <h3>Total Orders</h3>
                    <asp:Label ID="lblTotalOrders" runat="server" Text="0"></asp:Label>
                </div>
                <div class="card">
                    <h3>Delivered Orders</h3>
                    <asp:Label ID="lblDelivered" runat="server" Text="0"></asp:Label>
                </div>
            </div>

            <footer>
                &copy; 2025 Grocery Store Admin Panel | All Rights Reserved
            </footer>
        </main>
    </div>
</form>
</body>
</html>
