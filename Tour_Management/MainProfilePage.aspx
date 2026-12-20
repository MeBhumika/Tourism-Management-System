<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="MainProfilePage.aspx.cs" Inherits="Tour_Management.MainProfilePage" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Traveler Dashboard | Tourism Management</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; background-color: #f4f6f9; color: #333; }
        ul.nav { list-style-type: none; margin: 0; padding: 0; overflow: hidden; background-color: #1e272e; box-shadow: 0 2px 6px rgba(0,0,0,0.2); }
        ul.nav li { float: left; border-right: 1px solid #333; }
        ul.nav li:last-child { float: right; border-right: none; }
        ul.nav li a { display: block; color: white; text-align: center; padding: 15px 20px; text-decoration: none; font-weight: 500; transition: 0.2s; }
        ul.nav li a:hover, ul.nav li a.active { background-color: #04AA6D; }

        .hero-section {
            background: linear-gradient(135deg, #0f2027 0%, #203a43 50%, #2c5364 100%);
            color: white;
            text-align: center;
            padding: 65px 20px;
        }
        .hero-section h1 { margin: 0 0 12px 0; font-size: 34px; }
        .hero-section p { font-size: 17px; color: #d1d8e0; max-width: 600px; margin: 0 auto 28px auto; }
        .btn-explore {
            display: inline-block;
            background-color: #04AA6D;
            color: white;
            padding: 14px 32px;
            font-size: 18px;
            font-weight: bold;
            text-decoration: none;
            border-radius: 8px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.25);
            transition: 0.2s;
        }
        .btn-explore:hover { background-color: #038c58; }

        .cards-wrap {
            width: 85%;
            max-width: 1000px;
            margin: -30px auto 40px auto;
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }
        .info-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            text-align: center;
            border-top: 4px solid #04AA6D;
        }
        .info-card.orange { border-top-color: #cc6600; }
        .info-card.blue { border-top-color: #007bff; }
        .info-card h3 { margin: 0 0 8px 0; color: #1e272e; font-size: 18px; }
        .info-card p { font-size: 14px; color: #666; margin-bottom: 16px; }
        .card-link {
            display: inline-block;
            padding: 8px 16px;
            background-color: #203a43;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 14px;
            font-weight: bold;
        }
        .card-link:hover { background-color: #04AA6D; }
    </style>
</head>
<body>
    <ul class="nav">
        <li><a href="MainProfilePage.aspx" class="active">Home</a></li>
        <li><a href="usercrud.aspx">Profile</a></li>
        <li><a href="DisplayTours.aspx">Tours</a></li>
        <li><a href="Order.aspx">Book Tour</a></li>
        <li><a href="mybooking.aspx">My Bookings</a></li>
        <li><a href="userlogin.aspx" style="background-color:#c0392b;">Logout</a></li>
    </ul>

    <form id="form1" runat="server">
        <div class="hero-section">
            <h1><asp:Label ID="Label1" runat="server" Text="Welcome to Your Traveler Portal"></asp:Label></h1>
            <p>Find the best tour packages without any hassle. Filter by destination or budget, book in seconds, and pack your luggage!</p>
            <a href="DisplayTours.aspx" class="btn-explore">Explore the Tours!</a>
        </div>

        <div class="cards-wrap">
            <div class="info-card">
                <h3>Available Packages</h3>
                <p>Browse <asp:Label ID="lblAvailableTours" runat="server" Font-Bold="True" Text="0"></asp:Label> curated holiday destinations with transparent pricing.</p>
                <a href="DisplayTours.aspx" class="card-link">Browse Tours</a>
            </div>
            <div class="info-card orange">
                <h3>Your Bookings</h3>
                <p>Currently <asp:Label ID="lblTotalBookings" runat="server" Font-Bold="True" Text="0"></asp:Label> active trip reservations recorded in the system.</p>
                <a href="mybooking.aspx" class="card-link">View Bookings</a>
            </div>
            <div class="info-card blue">
                <h3>Account Details</h3>
                <p>View or update your personal traveler profile, city, and contact information.</p>
                <a href="usercrud.aspx" class="card-link">Manage Profile</a>
            </div>
        </div>
    </form>
</body>
</html>
