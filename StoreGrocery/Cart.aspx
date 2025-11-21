<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Cart.aspx.cs" Inherits="GroceryStore.Cart" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>My Cart | Grocery Store</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: #f6f9f6;
            margin: 0;
            padding: 0;
        }

        header {
            background: #2b9348;
            padding: 15px 40px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        header .logo {
            font-size: 24px;
            font-weight: bold;
        }

        header nav a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            font-weight: 500;
        }

        .container {
            width: 90%;
            margin: 30px auto;
            background: white;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            color: #2b9348;
            margin-bottom: 25px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 30px;
        }

        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #eee;
        }

        th {
            background: #eaf6ec;
            color: #333;
        }

        td img {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: 8px;
        }

        .btn-remove {
            background: #e74c3c;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 6px;
            cursor: pointer;
        }

        .btn-remove:hover {
            background: #c0392b;
        }

        .total {
            text-align: right;
            font-size: 18px;
            font-weight: bold;
            color: #2b9348;
        }

        .checkout {
            margin-top: 20px;
        }

        .checkout label {
            display: block;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .checkout input, .checkout textarea {
            width: 100%;
            padding: 8px;
            margin-bottom: 15px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        .checkout input[type="radio"] {
            width: auto;
            margin-right: 5px;
        }

        .btn-buy {
            background: #2b9348;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            cursor: pointer;
        }

        .btn-buy:hover {
            background: #1b5e20;
        }

        footer {
            background: #2b9348;
            color: white;
            text-align: center;
            padding: 12px;
            margin-top: 40px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">
        <header>
            <div class="logo">GrocFresh</div>
            <nav>
                <a href="UserDashboard.aspx">Home</a>
                <a href="Products.aspx">Shop</a>
                <a href="Cart.aspx">Cart</a>
                <a href="UserOrders.aspx">My Orders</a>
                <a href="Logout.aspx">Logout</a>
            </nav>
        </header>

        <div class="container">
            <h2>Your Shopping Cart 🛒</h2>

            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="cart-table"
                OnRowCommand="GridView1_RowCommand">
                <Columns>
                    <asp:TemplateField HeaderText="Image">
                        <ItemTemplate>
                            <img src='<%# ResolveUrl(Eval("ImageUrl").ToString()) %>'
                                 alt="Product"
                                 onerror="this.src='ProductImages/noimage.png';" />
                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:BoundField DataField="ProductName" HeaderText="Product Name" />
                    <asp:BoundField DataField="Price" HeaderText="Price (₹)" DataFormatString="{0:N2}" />

                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:Button ID="btnRemove" runat="server" Text="Remove"
                                CssClass="btn-remove"
                                CommandName="RemoveItem"
                                CommandArgument='<%# Eval("ProductID") %>' />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>

            <div class="total">
                Total Amount: ₹<asp:Label ID="lblTotal" runat="server" Text="0"></asp:Label>
            </div>

            <div class="checkout">
                <h2>Checkout Details</h2>
                <asp:TextBox ID="txtName" runat="server" placeholder="Full Name"></asp:TextBox>
                <asp:TextBox ID="txtContact" runat="server" placeholder="Contact No"></asp:TextBox>
                <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" placeholder="Address"></asp:TextBox>

                <h4>Payment Mode</h4>
                <asp:RadioButtonList ID="rblPayment" runat="server">
                    <asp:ListItem Text="Cash on Delivery" Value="COD" Selected="True" />
                    <asp:ListItem Text="Credit/Debit Card" Value="Card" />
                </asp:RadioButtonList>

                <asp:Button ID="btnBuy" runat="server" Text="Place Order" CssClass="btn-buy" OnClick="btnBuy_Click" />
            </div>
        </div>

        <footer>
            © 2025 Grocery Store | All Rights Reserved
        </footer>
    </form>
</body>
</html>
