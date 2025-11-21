
<!DOCTYPE html>
<html>
<head runat="server">
    <title>About Us | Grocery Store</title>
    <style>
        body {
            font-family: "Poppins", sans-serif;
            margin: 0;
            background: #f6f9f6;
        }

        header {
            background: #2b9348;
            color: white;
            padding: 20px 60px;
            display: flex;
            justify-content: space-between;
        }

        header a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
        }

        .container {
            max-width: 900px;
            margin: 50px auto;
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }

        h2 {
            color: #2b9348;
            margin-bottom: 20px;
        }

        p {
            color: #555;
            line-height: 1.7;
        }

        footer {
            background: #2b9348;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 50px;
        }
    </style>
</head>
<body>
<form runat="server">
    <header>
        <div><strong>GrocFresh</strong></div>
        <div>
            <a href="Default.aspx">Home</a>
            <a href="Contact.aspx">Contact</a>
        </div>
    </header>

    <div class="container">
        <h2>About Us</h2>
        <p>
            GrocFresh is your trusted online grocery store providing fresh, organic, and affordable fruits and vegetables right at your doorstep.
            Our mission is to promote healthy living by delivering top-quality products sourced directly from farmers.
        </p>
        <p>
            Founded in 2025, GrocFresh continues to grow with thousands of satisfied customers who trust us for our quality and service.
        </p>
    </div>

    <footer>
        &copy; 2025 GrocFresh | All Rights Reserved
    </footer>
</form>
</body>
</html>
