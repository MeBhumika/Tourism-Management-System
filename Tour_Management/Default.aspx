<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Tour_Management.Default" %>

<!DOCTYPE html>
<html xmlns="http://w3.org">
<head runat="server">
    <title>Tourism Management System | Home</title>
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            margin: 0;
            background-color: #f4f6f9;
            color: #333;
        }
        .navbar {
            background-color: #1e272e;
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }
        .navbar .brand {
            font-size: 22px;
            font-weight: bold;
            letter-spacing: 0.5px;
        }
        .navbar .nav-links a {
            color: white;
            text-decoration: none;
            margin-left: 18px;
            padding: 8px 16px;
            border-radius: 5px;
            font-weight: 500;
            transition: 0.2s;
        }
        .navbar .nav-links a.btn-login { background-color: #04AA6D; }
        .navbar .nav-links a.btn-login:hover { background-color: #038c58; }
        .navbar .nav-links a.btn-admin { background-color: #cc6600; }
        .navbar .nav-links a.btn-admin:hover { background-color: #b35900; }

        .hero {
            background: linear-gradient(135deg, #0f2027 0%, #203a43 50%, #2c5364 100%);
            color: white;
            text-align: center;
            padding: 75px 20px;
        }
        .hero h1 { font-size: 40px; margin: 0 0 12px 0; }
        .hero p { font-size: 18px; color: #d1d8e0; max-width: 650px; margin: 0 auto 30px auto; }
        .hero-btns { display: flex; justify-content: center; gap: 15px; flex-wrap: wrap; }
        .hero-btns a {
            padding: 13px 26px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            font-size: 16px;
            color: white;
        }
        .btn-primary { background-color: #04AA6D; }
        .btn-secondary { background-color: #cc6600; }

        .stats-bar {
            display: flex;
            justify-content: center;
            gap: 40px;
            background: white;
            width: 75%;
            max-width: 850px;
            margin: -30px auto 40px auto;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            text-align: center;
        }
        .stat-item h3 { margin: 0; font-size: 28px; color: #04AA6D; }
        .stat-item span { font-size: 14px; color: #666; font-weight: 600; }

        .section { width: 85%; max-width: 1100px; margin: 0 auto 50px auto; }
        .section h2 { text-align: center; color: #1e272e; margin-bottom: 25px; }
        .tour-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 22px;
        }
        .tour-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
            display: flex;
            flex-direction: column;
        }
        .tour-card img { width: 100%; height: 190px; object-fit: cover; }
        .tour-card-body { padding: 18px; flex: 1; display: flex; flex-direction: column; justify-content: space-between; }
        .tour-card-body h3 { margin: 0 0 8px 0; color: #203a43; }
        .tour-meta { font-size: 14px; color: #666; margin-bottom: 10px; }
        .tour-price { font-size: 20px; font-weight: bold; color: #04AA6D; margin-bottom: 14px; }
        .btn-book {
            display: block;
            text-align: center;
            background-color: #cc6600;
            color: white;
            padding: 10px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
        }
        .btn-book:hover { background-color: #b35900; }
        footer { background-color: #1e272e; color: #aaa; text-align: center; padding: 16px; font-size: 14px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="navbar">
            <div class="brand">Tourism Management System</div>
            <div class="nav-links">
                <a href="userlogin.aspx" class="btn-login">User Login</a>
                <a href="SignUpForm.aspx">Sign Up</a>
                <a href="AdminLogin2.aspx" class="btn-admin">Admin Portal</a>
            </div>
        </div>

        <div class="hero">
            <h1>Discover Your Next Dream Destination</h1>
            <p>Browse curated holiday packages, calculate group trip pricing instantly, and manage your travel bookings online.</p>
            <div class="hero-btns">
                <a href="userlogin.aspx" class="btn-primary">Traveler Login</a>
                <a href="SignUpForm.aspx" class="btn-secondary">Create Free Account</a>
            </div>
        </div>

        <div class="stats-bar">
            <div class="stat-item">
                <h3><asp:Label ID="lblTourCount" runat="server" Text="0"></asp:Label>+</h3>
                <span>Curated Packages</span>
            </div>
            <div class="stat-item">
                <h3><asp:Label ID="lblUserCount" runat="server" Text="0"></asp:Label>+</h3>
                <span>Registered Travelers</span>
            </div>
            <div class="stat-item">
                <h3><asp:Label ID="lblBookingCount" runat="server" Text="0"></asp:Label>+</h3>
                <span>Trips Booked</span>
            </div>
        </div>

        <div class="section">
            <h2>Featured Tour Packages</h2>
            <div class="tour-cards">
                <asp:Repeater ID="rptFeaturedTours" runat="server">
                    <ItemTemplate>
                        <div class="tour-card">
                            <img src='Tour_pics/<%# Eval("pic") %>' alt='<%# Eval("TOUR_NAME") %>' />
                            <div class="tour-card-body">
                                <div>
                                    <h3><%# Eval("TOUR_NAME") %></h3>
                                    <div class="tour-meta"><%# Eval("PLACE") %> &bull; <%# Eval("DAYS") %> Days</div>
                                    <p style="font-size:14px; color:#555;"><%# Eval("TOUR_INFO") %></p>
                                </div>
                                <div>
                                    <div class="tour-price">₹<%# Eval("PRICE", "{0:N0}") %> <span style="font-size:13px; color:#777; font-weight:normal;">/ person</span></div>
                                    <a href='userlogin.aspx' class="btn-book">Login to Book</a>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <footer>
            MCA Semester Project &bull; ASP.NET Web Forms &amp; SQL Server LocalDB
        </footer>
    </form>
</body>
</html>
