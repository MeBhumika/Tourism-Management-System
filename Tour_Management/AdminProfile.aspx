<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminProfile.aspx.cs" Inherits="Tour_Management.AdminProfile" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard | Tourism Management</title>
    <style type="text/css">
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            background-color: #f4f6f9;
            color: #333;
        }
        ul.nav {
            list-style-type: none;
            margin: 0;
            padding: 0;
            overflow: hidden;
            background-color: #1e272e;
            box-shadow: 0 2px 6px rgba(0,0,0,0.2);
        }
        ul.nav li {
            float: left;
            border-right: 1px solid #333;
        }
        ul.nav li:last-child {
            border-right: none;
            float: right;
        }
        ul.nav li a {
            display: block;
            color: white;
            text-align: center;
            padding: 15px 20px;
            text-decoration: none;
            font-weight: 500;
            transition: 0.2s;
        }
        ul.nav li a:hover {
            background-color: #04AA6D;
        }
        ul.nav li a.active {
            background-color: #04AA6D;
        }
        .hero-banner {
            background: linear-gradient(135deg, #141e30 0%, #243b55 100%);
            color: white;
            padding: 50px 20px;
            text-align: center;
        }
        .hero-banner h1 {
            margin: 0 0 10px 0;
            font-size: 32px;
        }
        .hero-banner p {
            margin: 0;
            font-size: 16px;
            color: #d1d8e0;
        }
        .dashboard-container {
            width: 85%;
            max-width: 1100px;
            margin: -30px auto 40px auto;
        }
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }
        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            text-align: center;
            border-top: 5px solid #04AA6D;
        }
        .stat-card.tours { border-top-color: #cc6600; }
        .stat-card.bookings { border-top-color: #007bff; }
        .stat-card h3 {
            margin: 0;
            font-size: 15px;
            color: #666;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .stat-card .count {
            font-size: 40px;
            font-weight: bold;
            margin: 12px 0 5px 0;
            color: #1e272e;
        }
        .actions-section {
            margin-top: 35px;
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            text-align: center;
        }
        .actions-section h2 {
            margin-top: 0;
            font-size: 20px;
            color: #243b55;
        }
        .action-btns {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-top: 18px;
            flex-wrap: wrap;
        }
        .btn-action {
            padding: 12px 22px;
            border-radius: 6px;
            text-decoration: none;
            color: white;
            font-weight: bold;
            font-size: 14px;
            transition: 0.2s;
        }
        .btn-green { background-color: #04AA6D; }
        .btn-green:hover { background-color: #038c58; }
        .btn-orange { background-color: #cc6600; }
        .btn-orange:hover { background-color: #b35900; }
        .btn-blue { background-color: #007bff; }
        .btn-blue:hover { background-color: #0062cc; }
    </style>
</head>
<body>
    <ul class="nav">
        <li><a href="AdminProfile.aspx" class="active">Profile</a></li>
        <li><a href="AddTour.aspx">Add Tours</a></li>
        <li><a href="TourCrud.aspx">Manage Tours</a></li>
        <li><a href="allbooking.aspx">Current Booking</a></li>
        <li><a href="AdminLogin2.aspx" style="background-color:#c0392b;">Logout</a></li>
    </ul>

    <form id="form1" runat="server">
        <div class="hero-banner">
            <h1>Welcome to the Admin Section</h1>
            <p>Manage tour packages, add new destinations, and monitor customer bookings in real time.</p>
        </div>

        <div class="dashboard-container">
            <div class="stats-grid">
                <div class="stat-card">
                    <h3>Registered Travelers</h3>
                    <div class="count"><asp:Label ID="lblUsers" runat="server" Text="0"></asp:Label></div>
                </div>
                <div class="stat-card tours">
                    <h3>Active Tour Packages</h3>
                    <div class="count"><asp:Label ID="lblTours" runat="server" Text="0"></asp:Label></div>
                </div>
                <div class="stat-card bookings">
                    <h3>Total Customer Bookings</h3>
                    <div class="count"><asp:Label ID="lblBookings" runat="server" Text="0"></asp:Label></div>
                </div>
            </div>

            <div class="actions-section">
                <h2>Quick Admin Operations</h2>
                <div class="action-btns">
                    <a href="AddTour.aspx" class="btn-action btn-green">+ Add New Tour Package</a>
                    <a href="TourCrud.aspx" class="btn-action btn-orange">Edit / Delete Existing Tours</a>
                    <a href="allbooking.aspx" class="btn-action btn-blue">View All Customer Bookings</a>
                </div>
            </div>
        </div>
    </form>
</body>
</html>
