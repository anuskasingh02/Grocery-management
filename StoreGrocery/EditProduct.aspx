<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditProduct.aspx.cs" Inherits="GroceryStore.EditProduct" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Edit Product | Grocery Store Admin</title>
    <style>
        body { font-family: 'Poppins', sans-serif; background: #f6f9f6; margin: 0; }

        .container {
            width: 600px;
            margin: 60px auto;
            background: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        h2 {
            color: #2b9348;
            text-align: center;
            margin-bottom: 30px;
        }

        input[type=text], input[type=number], select {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 8px;
        }

        .btn {
            background: #2b9348;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
        }
        .btn:hover { background: #1b5e20; }

        .back-link {
            display: inline-block;
            margin-top: 10px;
            color: #2b9348;
            text-decoration: none;
        }
        .back-link:hover { text-decoration: underline; }

        img {
            width: 120px;
            height: 120px;
            object-fit: cover;
            border-radius: 8px;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
<form id="form1" runat="server" enctype="multipart/form-data">
    <div class="container">
        <h2>Edit Product 🛒</h2>

        <asp:HiddenField ID="hfProductID" runat="server" />

        <label>Product Name:</label>
        <asp:TextBox ID="txtName" runat="server"></asp:TextBox>

        <label>Price (₹):</label>
        <asp:TextBox ID="txtPrice" runat="server" TextMode="Number"></asp:TextBox>

        <label>Category:</label>
        <asp:DropDownList ID="ddlCategory" runat="server">
            <asp:ListItem Value="">-- Select Category --</asp:ListItem>
            <asp:ListItem>Vegetable</asp:ListItem>
            <asp:ListItem>Fruit</asp:ListItem>
            <asp:ListItem>Dry Fruit</asp:ListItem>
            <asp:ListItem>Beverage</asp:ListItem>
        </asp:DropDownList>

        <label>Current Image:</label>
        <br />
        <asp:Image ID="imgProduct" runat="server" Width="120" Height="120" />
        <br />
        <asp:FileUpload ID="fuImage" runat="server" />

        <br /><br />
        <asp:Button ID="btnUpdate" runat="server" Text="Update Product" CssClass="btn" OnClick="btnUpdate_Click" />
        <br />
        <a href="ManageProducts.aspx" class="back-link">← Back to Manage Products</a>
    </div>
</form>
</body>
</html>
