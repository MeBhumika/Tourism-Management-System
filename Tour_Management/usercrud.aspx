<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="usercrud.aspx.cs" Inherits="Tour_Management.usercrud" %>

<!DOCTYPE html>
<html xmlns="http://w3.org">
<head runat="server">
    <title>User Profile Management</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 0; background-color: #f4f6f9; }
        ul.nav { list-style-type: none; margin: 0; padding: 0; overflow: hidden; background-color: #333; }
        ul.nav li { float: left; border-right: 1px solid #555; }
        ul.nav li a { display: block; color: white; text-align: center; padding: 14px 18px; text-decoration: none; }
        ul.nav li a:hover { background-color: #04AA6D; }
        .wrap { width: 85%; margin: 35px auto; background: white; padding: 25px; border-radius: 8px; box-shadow: 0 2px 8px rgba(0,0,0,0.1); text-align: center; }
    </style>
</head>
<body>
    <ul class="nav">
        <li><a href="MainProfilePage.aspx">Home</a></li>
        <li><a href="usercrud.aspx">Profile</a></li>
        <li><a href="DisplayTours.aspx">Tours</a></li>
        <li><a href="Order.aspx">Book Tour</a></li>
        <li><a href="mybooking.aspx">My Bookings</a></li>
        <li style="float:right"><a href="userlogin.aspx">Logout</a></li>
    </ul>

    <form id="form1" runat="server">
        <div class="wrap">
            <h2>Registered User Details (Edit Profile)</h2>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" AutoGenerateEditButton="True"
                DataKeyNames="Email" DataSourceID="SqlDataSource1" Width="100%" CellPadding="8" GridLines="Horizontal"
                BorderStyle="None" EmptyDataText="No registered users found.">
                <HeaderStyle BackColor="#333333" Font-Bold="True" ForeColor="White" />
                <RowStyle HorizontalAlign="Center" BackColor="#FFFFFF" />
                <AlternatingRowStyle BackColor="#F9F9F9" />
                <Columns>
                    <asp:BoundField DataField="Email" HeaderText="Email" ReadOnly="True" />
                    <asp:BoundField DataField="FirstName" HeaderText="First Name" />
                    <asp:BoundField DataField="LastName" HeaderText="Last Name" />
                    <asp:BoundField DataField="Gender" HeaderText="Gender" />
                    <asp:BoundField DataField="Password" HeaderText="Password" />
                    <asp:BoundField DataField="City" HeaderText="City" />
                </Columns>
            </asp:GridView>

            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:dbconnection %>"
                SelectCommand="SELECT * FROM [UserInfo]"
                UpdateCommand="UPDATE [UserInfo] SET [FirstName]=@FirstName, [LastName]=@LastName, [Gender]=@Gender, [Password]=@Password, [City]=@City WHERE [Email]=@Email">
            </asp:SqlDataSource>
        </div>
    </form>
</body>
</html>
