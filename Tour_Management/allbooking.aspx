<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="allbooking.aspx.cs" Inherits="Tour_Management.allbooking" %>

<!DOCTYPE html>
<html xmlns="http://w3.org">
<head runat="server">
    <title>Current Bookings | Admin</title>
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
        ul.nav li a:hover, ul.nav li a.active {
            background-color: #04AA6D;
        }
        .wrap {
            width: 88%;
            max-width: 1150px;
            margin: 35px auto;
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.08);
        }
        .top-bar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f0f2f5;
        }
        .top-bar h2 {
            margin: 0;
            color: #1e272e;
        }
        .badge {
            background: #eef9f2;
            color: #04AA6D;
            border: 1px solid #04AA6D;
            padding: 6px 14px;
            border-radius: 20px;
            font-weight: bold;
            font-size: 14px;
        }
        .controls {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }
        .controls input {
            padding: 9px 12px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 14px;
            width: 260px;
        }
        .btn {
            padding: 9px 16px;
            border: none;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
            color: white;
            font-size: 14px;
        }
        .btn-search { background-color: #04AA6D; }
        .btn-reset { background-color: #666; }
        .btn-export { background-color: #007bff; margin-left: auto; }
    </style>
</head>
<body>
    <ul class="nav">
        <li><a href="AdminProfile.aspx">Profile</a></li>
        <li><a href="AddTour.aspx">Add Tours</a></li>
        <li><a href="TourCrud.aspx">Manage Tours</a></li>
        <li><a href="allbooking.aspx" class="active">Current Booking</a></li>
        <li><a href="AdminLogin2.aspx" style="background-color:#c0392b;">Logout</a></li>
    </ul>

    <form id="form1" runat="server">
        <div class="wrap">
            <div class="top-bar">
                <h2>All Customer Bookings</h2>
                <span class="badge">Total Bookings: <asp:Label ID="lblTotalCount" runat="server" Text="0"></asp:Label></span>
            </div>

            <div class="controls">
                <asp:TextBox ID="txtSearch" runat="server" placeholder="Search customer, tour, or city..."></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" Text="Filter" CssClass="btn btn-search" OnClick="btnSearch_Click" />
                <asp:Button ID="btnReset" runat="server" Text="Show All" CssClass="btn btn-reset" OnClick="btnReset_Click" />
                <asp:Button ID="btnExport" runat="server" Text="Export CSV Report" CssClass="btn btn-export" OnClick="btnExport_Click" />
            </div>

            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="TOUR_ID"
                Width="100%" CellPadding="10" GridLines="Horizontal" BorderStyle="None"
                OnRowDeleting="GridView1_RowDeleting" EmptyDataText="No matching customer bookings found.">
                <HeaderStyle BackColor="#1e272e" Font-Bold="True" ForeColor="White" />
                <RowStyle HorizontalAlign="Center" BackColor="#FFFFFF" />
                <AlternatingRowStyle BackColor="#F8F9FA" />
                <Columns>
                    <asp:BoundField DataField="TOUR_ID" HeaderText="Booking ID" ReadOnly="True" />
                    <asp:BoundField DataField="TOUR_NAME" HeaderText="Tour Package" />
                    <asp:BoundField DataField="PLACE" HeaderText="Departure City" />
                    <asp:BoundField DataField="FirstName" HeaderText="Customer Name" />
                    <asp:BoundField DataField="Email" HeaderText="Mobile / Contact" />
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:LinkButton ID="lnkDelete" runat="server" CommandName="Delete" ForeColor="#c0392b" Font-Bold="True"
                                OnClientClick="return confirm('Are you sure you want to cancel and remove this booking?');">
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
