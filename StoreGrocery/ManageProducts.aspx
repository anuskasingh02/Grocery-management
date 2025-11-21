<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageProducts.aspx.cs" Inherits="GroceryStore.ManageProducts" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Manage Products | Grocery Store Admin</title>
    <style>
        body { margin:0; font-family:"Poppins",sans-serif; background:#f6f9f6; }

        /* ===== Navbar ===== */
        header {
            background:#2b9348;
            padding:20px 60px;
            display:flex;
            justify-content:space-between;
            align-items:center;
            color:white;
        }
        .logo { font-size:26px; font-weight:bold; }
        .logo span { color:#d9fdd3; }
        nav ul { list-style:none; display:flex; gap:30px; margin:0; padding:0; }
        nav ul li a { text-decoration:none; color:white; font-weight:500; }
        nav ul li a:hover { color:#c5ffb6; }

        /* ===== Container ===== */
        .container {
            width:90%;
            margin:40px auto;
            background:white;
            border-radius:12px;
            box-shadow:0 2px 10px rgba(0,0,0,0.1);
            padding:30px;
        }

        h2 {
            color:#2b9348;
            text-align:center;
            margin-bottom:30px;
        }

        /* ===== Add Product Form ===== */
        .form-grid {
            display:grid;
            grid-template-columns:repeat(2,1fr);
            gap:20px;
            margin-bottom:30px;
        }

        input[type=text], input[type=number], select {
            width:100%;
            padding:10px;
            border:1px solid #ccc;
            border-radius:8px;
        }

        .btn {
            background:#2b9348;
            color:white;
            border:none;
            padding:10px 20px;
            border-radius:8px;
            cursor:pointer;
            font-size:16px;
            transition:0.3s;
        }
        .btn:hover { background:#1b5e20; }

        .btn-delete {
            background:#d9534f;
        }
        .btn-delete:hover {
            background:#b52b27;
        }

        .btn-edit {
            background:#0275d8;
        }
        .btn-edit:hover {
            background:#025aa5;
        }

        /* ===== Grid ===== */
        table {
            width:100%;
            border-collapse:collapse;
        }
        th,td {
            padding:12px;
            border-bottom:1px solid #ddd;
            text-align:center;
        }
        th {
            background:#eaf6ec;
            color:#333;
        }
        tr:hover { background:#f9f9f9; }

        img.product-img {
            width:80px;
            height:80px;
            border-radius:10px;
            object-fit:cover;
        }

        footer {
            background:#2b9348;
            color:white;
            text-align:center;
            padding:15px;
            margin-top:40px;
        }
    </style>
</head>
<body>
<form id="form1" runat="server" enctype="multipart/form-data">

    <!-- Navbar -->
    <header>
        <div class="logo">Groc<span>Fresh</span> Admin</div>
        <nav>
            <ul>
                <li><a href="AdminDashboard.aspx">Dashboard</a></li>
                <li><a href="ManageProducts.aspx" class="active">Manage Products</a></li>
                <li><a href="AdminOrders.aspx">View Orders</a></li>
                <li><a href="AdminReports.aspx">Reports</a></li>
                <li><a href="Default.aspx">Logout</a></li>
            </ul>
        </nav>
    </header>

    <!-- Main Content -->
    <div class="container">
        <h2>Manage Products 🛒</h2>

        <!-- Add Product Section -->
        <div class="form-grid">
            <input type="text" id="txtName" runat="server" placeholder="Product Name" />
            <input type="number" id="txtPrice" runat="server" placeholder="Price (₹)" />
            <select id="ddlCategory" runat="server">
                <option value="">-- Select Category --</option>
                <option value="Vegetable">Vegetable</option>
                <option value="Fruit">Fruit</option>
                <option value="Dry Fruit">Dry Fruit</option>
                <option value="Beverage">Beverage</option>
            </select>
            <asp:FileUpload ID="fuImage" runat="server" />
        </div>

        <div style="text-align:center;">
            <asp:Button ID="btnAdd" runat="server" Text="Add Product" CssClass="btn" OnClick="btnAdd_Click" />
        </div>

        <hr style="margin:30px 0;">

        <!-- Product List -->
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="ProductID"
            Width="100%" OnRowCommand="GridView1_RowCommand">
            <Columns>
                <asp:BoundField DataField="ProductID" HeaderText="ID" />
                <asp:BoundField DataField="ProductName" HeaderText="Product Name" />
                <asp:BoundField DataField="Category" HeaderText="Category" />
                <asp:BoundField DataField="Price" HeaderText="Price (₹)" />
                <asp:TemplateField HeaderText="Image">
    <ItemTemplate>
        <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>' alt="Product" class="product-img" />
    </ItemTemplate>
</asp:TemplateField>

                <asp:TemplateField HeaderText="Actions">
                    <ItemTemplate>
                        <asp:Button ID="btnEdit" runat="server" Text="Edit" CssClass="btn btn-edit" CommandName="EditProduct" CommandArgument='<%# Eval("ProductID") %>' />
                        <asp:Button ID="btnDelete" runat="server" Text="Delete" CssClass="btn btn-delete" CommandName="DeleteProduct" CommandArgument='<%# Eval("ProductID") %>' />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>

    <footer>
        &copy; 2025 Grocery Store Admin | All Rights Reserved
    </footer>

</form>
</body>
</html>
