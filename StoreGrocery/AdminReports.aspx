<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminReports.aspx.cs" Inherits="GroceryStore.Admin.AdminReports" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin Reports | Grocery Store</title>
    <style>
        body {
            margin: 0;
            font-family: "Poppins", sans-serif;
            background-color: #f6f9f6;
        }

        .admin-container {
            display: flex;
            min-height: 100vh;
        }

        /* Sidebar */
        .admin-sidebar {
            width: 240px;
            background: #eaf6ec;
            padding: 20px;
        }

        .logo {
            font-size: 22px;
            font-weight: bold;
            color: #2b9348;
            margin-bottom: 25px;
        }

        .logo span {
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

        /* Main */
        .admin-main {
            flex: 1;
            padding: 30px;
        }

        h2 {
            color: #2b9348;
            margin-bottom: 25px;
        }

        /* Cards */
        .report-cards {
            display: flex;
            gap: 20px;
            flex-wrap: wrap;
        }

        .card {
            flex: 1;
            min-width: 220px;
            background: white;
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

        /* Table */
        .recent-orders {
            background: #fff;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            margin-top: 30px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px 16px;
            border-bottom: 1px solid #eee;
            text-align: left;
        }

        th {
            background: #eaf6ec;
            color: #333;
            font-weight: 600;
        }

        tr:hover {
            background: #f9f9f9;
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
            <div class="logo">Groc<span>Fresh</span> Admin</div>
            <ul>
                <li><a href="AdminDashboard.aspx">Dashboard</a></li>
                <li><a href="ManageProducts.aspx">Manage Products</a></li>
                <li><a href="AdminOrder.aspx" class="active">View Orders</a></li>
                <li><a href="AdminReports.aspx">Reports</a></li>
                <li><a href="Default.aspx">Logout</a></li>
            </ul>
        </aside>

        <!-- Main Content -->
        <main class="admin-main">
            <h2>📊 Reports Dashboard</h2>

            <div class="report-cards">
                <div class="card">
                    <h3>Total Users</h3>
                    <asp:Label ID="lblUsers" runat="server" Text="0"></asp:Label>
                </div>

                <div class="card">
                    <h3>Total Products</h3>
                    <asp:Label ID="lblProducts" runat="server" Text="0"></asp:Label>
                </div>

                <div class="card">
                    <h3>Total Orders</h3>
                    <asp:Label ID="lblOrders" runat="server" Text="0"></asp:Label>
                </div>

                <div class="card">
                    <h3>Total Revenue</h3>
                    <asp:Label ID="lblRevenue" runat="server" Text="₹0"></asp:Label>
                </div>
            </div>

            <div class="recent-orders">
                <h3>Recent Orders 📦</h3>
                <asp:GridView ID="GridViewOrders" runat="server" AutoGenerateColumns="False" GridLines="None">
                    <Columns>
                        <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                        <asp:BoundField DataField="UserName" HeaderText="Customer" />
                        <asp:BoundField DataField="OrderDate" HeaderText="Date" DataFormatString="{0:dd MMM yyyy}" />
                        <asp:BoundField DataField="TotalAmount" HeaderText="Total" DataFormatString="₹{0:N2}" />
                        <asp:BoundField DataField="Status" HeaderText="Status" />
                    </Columns>
                </asp:GridView>
            </div>

            <footer>
                &copy; 2025 Grocery Store Admin Reports | All Rights Reserved
            </footer>
        </main>
    </div>
</form>
</body>
</html>
