<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddTour.aspx.cs" Inherits="Tour_Management.AddTour" %>

<!DOCTYPE html>
<html xmlns="http://w3.org">
<head runat="server">
    <title>Add New Tour | Admin</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; background-color: #f4f6f9; }
        ul.nav { list-style: none; margin: 0; padding: 0; overflow: hidden; background-color: #222; }
        ul.nav li { float: left; border-right: 1px solid #444; }
        ul.nav li a { display: block; color: white; text-align: center; padding: 14px 18px; text-decoration: none; }
        ul.nav li a:hover { background-color: #04AA6D; }
        .card { background: white; width: 580px; margin: 35px auto; padding: 30px; border-radius: 10px; box-shadow: 0 4px 14px rgba(0,0,0,0.1); }
        .card h2 { text-align: center; color: #222; margin-top: 0; }
        .grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .field { margin-bottom: 14px; }
        .field label { display: block; font-weight: 600; margin-bottom: 5px; color: #444; font-size: 14px; }
        .field input, .field textarea { width: 100%; padding: 9px; border: 1px solid #ccc; border-radius: 6px; font-size: 14px; box-sizing: border-box; }
        .btn-row { display: flex; gap: 12px; margin-top: 18px; }
        .btn { flex: 1; padding: 11px; border: none; border-radius: 6px; font-size: 15px; font-weight: bold; cursor: pointer; color: white; }
        .btn-add { background: #04AA6D; }
        .btn-add:hover { background: #038c58; }
        .btn-rst { background: #666; }
    </style>
</head>
<body>
    <ul class="nav">
        <li><a href="AdminProfile.aspx">Dashboard</a></li>
        <li><a href="AddTour.aspx">Add Tours</a></li>
        <li><a href="TourCrud.aspx">Manage Tours</a></li>
        <li><a href="allbooking.aspx">All Bookings</a></li>
        <li style="float:right"><a href="AdminLogin2.aspx">Logout</a></li>
    </ul>

    <form id="form1" runat="server">
        <div class="card">
            <h2>Add New Tour Package</h2>
            <div class="grid-2">
                <div class="field">
                    <label>Tour Name</label>
                    <asp:TextBox ID="tour_name" required="true" runat="server" placeholder="e.g. Kerala Backwaters" />
                </div>
                <div class="field">
                    <label>Destination / State</label>
                    <asp:TextBox ID="place" required="true" runat="server" placeholder="e.g. Kerala" />
                </div>
                <div class="field">
                    <label>Duration (Days)</label>
                    <asp:TextBox ID="days" TextMode="Number" required="true" runat="server" placeholder="e.g. 5" />
                </div>
                <div class="field">
                    <label>Price per Person (₹)</label>
                    <asp:TextBox ID="price" TextMode="Number" required="true" runat="server" placeholder="e.g. 14000" />
                </div>
            </div>
            <div class="field">
                <label>Locations Covered</label>
                <asp:TextBox ID="locations" required="true" runat="server" placeholder="e.g. Munnar, Alleppey, Kochi" />
            </div>
            <div class="field">
                <label>Tour Description (Max 250 chars)</label>
                <asp:TextBox ID="tour_info" required="true" runat="server" TextMode="MultiLine" Rows="3" />
                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" Display="Dynamic" ForeColor="Red"
                    ControlToValidate="tour_info" ValidationExpression="^[\s\S]{0,250}$" runat="server"
                    ErrorMessage="Maximum 250 characters allowed." />
            </div>
            <div class="field">
                <label>Tour Cover Image (.jpg, .png)</label>
                <asp:FileUpload ID="FileUpload1" runat="server" />
            </div>
            <div class="btn-row">
                <asp:Button ID="Register" runat="server" Text="Publish Tour" CssClass="btn btn-add" OnClick="Register_Click" />
                <input type="reset" value="Reset" class="btn btn-rst" />
            </div>
        </div>
    </form>
</body>
</html>
