<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Order.aspx.cs" Inherits="Tour_Management.Order" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Confirm Tour Booking | Tourism Management</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; background-color: #f4f6f9; color: #333; }
        ul.nav { list-style-type: none; margin: 0; padding: 0; overflow: hidden; background-color: #1e272e; box-shadow: 0 2px 6px rgba(0,0,0,0.2); }
        ul.nav li { float: left; border-right: 1px solid #333; }
        ul.nav li:last-child { float: right; border-right: none; }
        ul.nav li a { display: block; color: white; text-align: center; padding: 15px 20px; text-decoration: none; font-weight: 500; transition: 0.2s; }
        ul.nav li a:hover, ul.nav li a.active { background-color: #04AA6D; }

        .card { background: white; width: 480px; margin: 40px auto; padding: 32px; border-radius: 12px; box-shadow: 0 6px 18px rgba(0,0,0,0.1); border-top: 5px solid #cc6600; }
        .card h2 { text-align: center; margin-top: 0; margin-bottom: 22px; color: #1e272e; }
        .field { margin-bottom: 16px; }
        .field label { display: block; font-weight: 600; margin-bottom: 6px; color: #444; font-size: 14px; }
        .field input { width: 100%; padding: 10px 12px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 6px; font-size: 15px; }
        .field input:focus { border-color: #04AA6D; outline: none; }
        .total-box { background: #eef9f2; border: 1px solid #04AA6D; padding: 14px; border-radius: 8px; text-align: center; font-size: 18px; font-weight: bold; color: #04AA6D; margin: 18px 0; }
        .btn-row { display: flex; gap: 12px; }
        .btn-submit { flex: 2; background-color: #cc6600; color: white; border: none; padding: 12px; font-size: 16px; font-weight: bold; border-radius: 6px; cursor: pointer; transition: 0.2s; }
        .btn-submit:hover { background-color: #b35900; }
        .btn-reset { flex: 1; background-color: #666; color: white; border: none; padding: 12px; font-size: 15px; font-weight: bold; border-radius: 6px; cursor: pointer; }
    </style>
</head>
<body>
    <ul class="nav">
        <li><a href="MainProfilePage.aspx">Home</a></li>
        <li><a href="usercrud.aspx">Profile</a></li>
        <li><a href="DisplayTours.aspx">Tours</a></li>
        <li><a href="Order.aspx" class="active">Book Tour</a></li>
        <li><a href="mybooking.aspx">My Bookings</a></li>
        <li><a href="userlogin.aspx" style="background-color:#c0392b;">Logout</a></li>
    </ul>

    <form id="form1" runat="server">
        <div class="card">
            <h2>Confirm Tour Booking</h2>

            <div class="field">
                <label>Selected Tour Package</label>
                <asp:TextBox ID="tour_name" runat="server" required="true" placeholder="e.g. Golden Triangle Tour"></asp:TextBox>
            </div>

            <div class="field">
                <label>Traveler Full Name</label>
                <asp:TextBox ID="name" runat="server" required="true" placeholder="Enter your full name"></asp:TextBox>
            </div>

            <div class="field">
                <label>Departure City</label>
                <asp:TextBox ID="city" runat="server" required="true" placeholder="e.g. Mumbai"></asp:TextBox>
            </div>

            <div class="field">
                <label>10-Digit Mobile Number</label>
                <asp:TextBox ID="number" runat="server" MaxLength="10" required="true" placeholder="e.g. 9876543210"></asp:TextBox>
            </div>

            <div class="field">
                <label>Number of Travelers (1 - 20)</label>
                <asp:TextBox ID="txtPersons" runat="server" TextMode="Number" Text="1" AutoPostBack="true" OnTextChanged="txtPersons_TextChanged"></asp:TextBox>
            </div>

            <div class="total-box">
                Estimated Total: ₹<asp:Label ID="lblTotal" runat="server" Text="0"></asp:Label>
            </div>

            <div class="btn-row">
                <asp:Button ID="Book" runat="server" Text="Confirm & Book Tour" CssClass="btn-submit" OnClick="btn_click" />
                <input type="reset" value="Reset" class="btn-reset" />
            </div>
        </div>
    </form>
</body>
</html>
