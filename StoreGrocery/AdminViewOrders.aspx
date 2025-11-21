<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminViewOrders.aspx.cs" Inherits="GroceryStore.AdminViewOrders" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Admin - View Orders | Grocery Store</title>
    <style>
        body { margin:0; font-family:"Poppins",sans-serif; background:#f6f9f6; }
        header { background:#2b9348; padding:20px 60px; display:flex; justify-content:space-between; align-items:center; color:#fff; }
        .logo{font-size:26px;font-weight:700;}.logo span{color:#d9fdd3;}
        nav ul{list-style:none;display:flex;gap:30px;margin:0;padding:0;}
        nav ul li a{color:#fff;text-decoration:none;font-weight:500;}
        nav ul li a:hover{color:#c5ffb6;}

        .container { width:90%; margin:40px auto; background:#fff; border-radius:12px; padding:30px;
                     box-shadow:0 2px 10px rgba(0,0,0,0.1); }
        h2 { color:#2b9348; text-align:center; margin-bottom:25px; }
        table { width:100%; border-collapse:collapse; }
        th,td { padding:12px; border-bottom:1px solid #ddd; text-align:center; }
        th { background:#eaf6ec; color:#333; }
        tr:hover { background:#f9f9f9; }
        .status { padding:5px 10px; border-radius:8px; font-size:13px; font-weight:500; }
        .delivered { background:#d2f8d2; color:#2b9348; }
        .pending { background:#fff6d6; color:#b58a00; }
        .btn { background:#2b9348; color:white; padding:6px 12px; border:none; border-radius:6px; cursor:pointer; font-size:14px; }
        .btn:hover { background:#1b5e20; }
        .btn-disabled { background:#ccc; color:#555; cursor:not-allowed; }
    </style>
</head>
<body>
<form runat="server">
    <!-- Navbar -->
    <header>
        <div class="logo">Groc<span>Fresh</span> Admin</div>
        <nav>
            <ul>
                <li><a href="Dashboard.aspx">Dashboard</a></li>
                <li><a href="ManageProducts.aspx">Manage Products</a></li>
                <li><a href="AdminViewOrders.aspx" class="active">View Orders</a></li>
                <li><a href="AdminReports.aspx">Reports</a></li>
                <li><a href="Default.aspx">Logout</a></li>
            </ul>
        </nav>
    </header>

    <div class="container">
        <h2>All Customer Orders 📦</h2>
        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" Width="100%" OnRowCommand="GridView1_RowCommand">
            <Columns>
                <asp:BoundField DataField="OrderID" HeaderText="Order ID" />
                <asp:BoundField DataField="UserName" HeaderText="Customer" />
                <asp:BoundField DataField="TotalAmount" HeaderText="Total (₹)" DataFormatString="{0:0.##}" />
                <asp:BoundField DataField="PaymentMode" HeaderText="Payment Mode" />
                <asp:BoundField DataField="OrderDate" HeaderText="Order Date" DataFormatString="{0:dd MMM yyyy, hh:mm tt}" />
                <asp:TemplateField HeaderText="Status">
                    <ItemTemplate>
                        <span class='<%# Eval("Status").ToString() == "Delivered" ? "status delivered" : "status pending" %>'>
                            <%# Eval("Status") %>
                        </span>
                    </ItemTemplate>
                </asp:TemplateField>
                <asp:TemplateField HeaderText="Action">
                    <ItemTemplate>
                        <asp:Button ID="btnDeliver" runat="server" Text="Mark Delivered"
                            CssClass='<%# Eval("Status").ToString() == "Delivered" ? "btn btn-disabled" : "btn" %>'
                            CommandName="MarkDelivered"
                            CommandArgument='<%# Eval("OrderID") %>'
                            Enabled='<%# Eval("Status").ToString() != "Delivered" %>' />
                    </ItemTemplate>
                </asp:TemplateField>
            </Columns>
        </asp:GridView>
    </div>
</form>
</body>
</html>
