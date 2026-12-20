<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DisplayTours.aspx.cs" Inherits="Tour_Management.DisplayTours" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Explore Tours | Tourism Management</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; background-color: #f4f6f9; color: #333; }
        ul.nav { list-style-type: none; margin: 0; padding: 0; overflow: hidden; background-color: #1e272e; box-shadow: 0 2px 6px rgba(0,0,0,0.2); }
        ul.nav li { float: left; border-right: 1px solid #333; }
        ul.nav li:last-child { float: right; border-right: none; }
        ul.nav li a { display: block; color: white; text-align: center; padding: 15px 20px; text-decoration: none; font-weight: 500; transition: 0.2s; }
        ul.nav li a:hover, ul.nav li a.active { background-color: #04AA6D; }
        .filter-bar { background: white; padding: 25px; margin: 30px auto 20px auto; width: 88%; max-width: 1150px; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); text-align: center; }
        .filter-bar h2 { margin-top: 0; color: #1e272e; }
        .filter-controls { display: flex; justify-content: center; gap: 10px; flex-wrap: wrap; margin-top: 15px; }
        .filter-controls input, .filter-controls select { padding: 9px 12px; font-size: 14px; border: 1px solid #ccc; border-radius: 6px; }
        .btn { padding: 9px 18px; border: none; border-radius: 6px; cursor: pointer; font-weight: bold; font-size: 14px; color: white; }
        .btn-search { background-color: #04AA6D; }
        .btn-search:hover { background-color: #038c58; }
        .btn-reset { background-color: #666; }
        .grid-wrap { width: 88%; max-width: 1150px; margin: 0 auto 40px auto; background: white; padding: 20px; border-radius: 10px; box-shadow: 0 4px 12px rgba(0,0,0,0.08); }
        .book-btn { background-color: #cc6600; color: white; padding: 9px 16px; text-decoration: none; border-radius: 6px; display: inline-block; font-weight: bold; transition: 0.2s; }
        .book-btn:hover { background-color: #b35900; }
    </style>
</head>
<body>
    <ul class="nav">
        <li><a href="MainProfilePage.aspx">Home</a></li>
        <li><a href="usercrud.aspx">Profile</a></li>
        <li><a href="DisplayTours.aspx" class="active">Tours</a></li>
        <li><a href="Order.aspx">Book Tour</a></li>
        <li><a href="mybooking.aspx">My Bookings</a></li>
        <li><a href="userlogin.aspx" style="background-color:#c0392b;">Logout</a></li>
    </ul>

    <form id="form1" runat="server">
        <div class="filter-bar">
            <h2>Explore Curated Tour Packages (<asp:Label ID="lblCount" runat="server" Text="0"></asp:Label> Available)</h2>
            <div class="filter-controls">
                <asp:TextBox ID="txtSearch" runat="server" placeholder="Search tour name, place, or city..."></asp:TextBox>
                <asp:TextBox ID="txtMaxPrice" runat="server" TextMode="Number" placeholder="Max Budget (₹)"></asp:TextBox>
                <asp:DropDownList ID="ddlSort" runat="server">
                    <asp:ListItem Text="Sort: Default" Value="TOUR_ID ASC"></asp:ListItem>
                    <asp:ListItem Text="Price: Low to High" Value="PRICE ASC"></asp:ListItem>
                    <asp:ListItem Text="Price: High to Low" Value="PRICE DESC"></asp:ListItem>
                    <asp:ListItem Text="Duration: Shortest First" Value="DAYS ASC"></asp:ListItem>
                </asp:DropDownList>
                <asp:Button ID="btnSearch" runat="server" Text="Apply Filter" CssClass="btn btn-search" OnClick="btnSearch_Click" />
                <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn btn-reset" OnClick="btnReset_Click" />
            </div>
        </div>

        <div class="grid-wrap">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="TOUR_ID"
                Width="100%" CellPadding="10" GridLines="Horizontal" BorderStyle="None" EmptyDataText="No matching tour packages found.">
                <HeaderStyle BackColor="#1e272e" Font-Bold="True" ForeColor="White" />
                <RowStyle HorizontalAlign="Center" BackColor="#FFFFFF" />
                <AlternatingRowStyle BackColor="#F8F9FA" />
                <Columns>
                    <asp:TemplateField HeaderText="Preview">
                        <ItemTemplate>
                            <img src='Tour_pics/<%# Eval("pic") %>' style="width:140px; height:95px; object-fit:cover; border-radius:6px;" />
                        </ItemTemplate>
                    </asp:TemplateField>
                    <asp:BoundField DataField="TOUR_NAME" HeaderText="Tour Package" ItemStyle-Font-Bold="True" />
                    <asp:BoundField DataField="PLACE" HeaderText="Destination" />
                    <asp:BoundField DataField="DAYS" HeaderText="Days" />
                    <asp:BoundField DataField="PRICE" HeaderText="Price (₹)" DataFormatString="₹{0:N0}" ItemStyle-Font-Bold="True" ItemStyle-ForeColor="#04AA6D" />
                    <asp:BoundField DataField="LOCATIONS" HeaderText="Locations Covered" />
                    <asp:BoundField DataField="TOUR_INFO" HeaderText="Highlights" />
                    <asp:TemplateField HeaderText="Action">
                        <ItemTemplate>
                            <asp:HyperLink ID="HyperLink1" runat="server" CssClass="book-btn"
                                NavigateUrl='<%# "Order.aspx?tour=" + Server.UrlEncode(Eval("TOUR_NAME").ToString()) + "&price=" + Eval("PRICE") %>'>
                                Book Now
                            </asp:HyperLink>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
