<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="OrderSuccess.aspx.cs" Inherits="GroceryStore.OrderSuccess" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Order Success | Grocery Store</title>
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to right, #96e6a1, #d4fc79);
            text-align: center;
            padding-top: 120px;
            margin: 0;
        }

        .success-container {
            background: #fff;
            width: 420px;
            margin: auto;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .tick {
            font-size: 90px;
            color: #2b9348;
            margin-bottom: 15px;
        }

        h2 {
            color: #2b9348;
            font-size: 28px;
            margin-bottom: 10px;
        }

        p {
            color: #444;
            font-size: 16px;
            margin-bottom: 25px;
        }

        .order-details {
            background-color: #eaf6ec;
            padding: 15px;
            border-radius: 10px;
            text-align: left;
            margin: 20px 0;
        }

        .order-details p {
            margin: 5px 0;
            color: #333;
            font-weight: 500;
        }

        .btn {
            background-color: #2b9348;
            color: white;
            padding: 10px 25px;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s;
        }

        .btn:hover {
            background-color: #1b5e20;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="success-container">
            <div class="tick">✔</div>
            <h2>Order Placed Successfully!</h2>
            <p>Thank you for shopping with us. Your order has been placed successfully.</p>

            <!-- Order details section -->
            <div class="order-details">
                <p><strong>Order ID:</strong> <asp:Label ID="lblOrderID" runat="server" Text="ORD0001"></asp:Label></p>
                <p><strong>Total Amount:</strong> ₹ <asp:Label ID="lblTotal" runat="server" Text="0"></asp:Label></p>
                <p><strong>Order Date:</strong> <asp:Label ID="lblDate" runat="server" Text=""></asp:Label></p>
            </div>

            <asp:Button ID="btnBack" runat="server" Text="Go to Dashboard" CssClass="btn" OnClick="btnBack_Click" />
        </div>
    </form>
</body>
</html>
