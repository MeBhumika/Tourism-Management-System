<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="mybooking.aspx.cs" Inherits="Tour_Management.mybooking" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Bookings | Tourism Management</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; background-color: #f4f6f9; color: #333; }
        ul.nav { list-style-type: none; margin: 0; padding: 0; overflow: hidden; background-color: #1e272e; box-shadow: 0 2px 6px rgba(0,0,0,0.2); }
        ul.nav li { float: left; border-right: 1px solid #333; }
        ul.nav li:last-child { float: right; border-right: none; }
        ul.nav li a { display: block; color: white; text-align: center; padding: 15px 20px; text-decoration: none; font-weight: 500; transition: 0.2s; }
        ul.nav li a:hover, ul.nav li a.active { background-color: #04AA6D; }

        .wrap {
            width: 85%;
            max-width: 1100px;
            margin: 40px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }
        .header-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 22px;
            padding-bottom: 14px;
            border-bottom: 2px solid #f0f2f5;
        }
        .header-row h2 { margin: 0; color: #1e272e; }
        .actions-right { display: flex; align-items: center; gap: 12px; }
        .badge {
            background: #eef9f2;
            color: #04AA6D;
            border: 1px solid #04AA6D;
            padding: 6px 14px;
            border-radius: 20px;
            font-weight: bold;
            font-size: 14px;
        }
        .btn-new {
            background-color: #cc6600;
            color: white;
            padding: 8px 16px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            font-size: 14px;
        }
        .btn-new:hover { background-color: #b35900; }
    </style>
</head>
<body>
    <ul class="nav">
        <li><a href="MainProfilePage.aspx">Home</a></li>
        <li><a href="usercrud.aspx">Profile</a></li>
        <li><a href="DisplayTours.aspx">Tours</a></li>
        <li><a href="Order.aspx">Book Tour</a></li>
        <li><a href="mybooking.aspx" class="active">My Bookings</a></li>
        <li><a href="userlogin.aspx" style="background-color:#c0392b;">Logout</a></li>
    </ul>

    <form id="form1" runat="server">
        <div class="wrap">
            <div class="header-row">
                <h2>Your Current Bookings</h2>
                <div class="actions-right">
                    <span class="badge">Active Bookings: <asp:Label ID="lblBookingCount" runat="server" Text="0"></asp:Label></span>
                    <a href="DisplayTours.aspx" class="btn-new">+ Book Another Tour</a>
                </div>
            </div>

            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="TOUR_ID"
                Width="100%" CellPadding="10" GridLines="Horizontal" BorderStyle="None"
                OnRowDeleting="GridView1_RowDeleting" EmptyDataText="You have no active tour bookings yet. Click '+ Book Another Tour' to explore packages!">
                <HeaderStyle BackColor="#1e272e" Font-Bold="True" ForeColor="White" />
                <RowStyle HorizontalAlign="Center" BackColor="#FFFFFF" />
                <AlternatingRowStyle BackColor="#F8F9FA" />
                <Columns>
                    <asp:BoundField DataField="TOUR_ID" HeaderText="Booking ID" ReadOnly="True" />
                    <asp:BoundField DataField="TOUR_NAME" HeaderText="Tour Package" ItemStyle-Font-Bold="True" />
                    <asp:BoundField DataField="PLACE" HeaderText="Departure City" />
                    <asp:BoundField DataField="FirstName" HeaderText="Traveler Name" />
                    <asp:BoundField DataField="Email" HeaderText="Contact Number" />
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="lnkCancel" runat="server" CommandName="Delete" ForeColor="#c0392b" Font-Bold="True"
                                OnClientClick="return confirm('Are you sure you want to cancel this booking?');">
                                Cancel Booking
                            </asp:LinkButton>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
