<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin2.aspx.cs" Inherits="Tour_Management.AdminLogin2" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Login | Tourism Management</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; background: linear-gradient(135deg, #141e30, #243b55); min-height: 100vh; display: flex; flex-direction: column; }
        ul.nav { list-style: none; margin: 0; padding: 0; background: rgba(0,0,0,0.45); overflow: hidden; }
        ul.nav li { float: left; }
        ul.nav li a { display: block; color: white; padding: 14px 20px; text-decoration: none; }
        ul.nav li a:hover { background: #cc6600; }
        .card { background: white; width: 380px; margin: auto; padding: 35px; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.35); border-top: 5px solid #cc6600; }
        .card h2 { text-align: center; color: #141e30; margin-top: 0; margin-bottom: 22px; }
        .field { margin-bottom: 16px; }
        .field label { display: block; font-weight: 600; margin-bottom: 6px; color: #444; }
        .field input { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 6px; font-size: 15px; box-sizing: border-box; }
        .btn-admin { width: 100%; padding: 12px; background: #cc6600; color: white; border: none; border-radius: 6px; font-size: 16px; font-weight: bold; cursor: pointer; margin-top: 10px; }
        .btn-admin:hover { background: #b35900; }
    </style>
</head>
<body>
    <ul class="nav">
        <li><a href="Default.aspx">Home</a></li>
        <li><a href="userlogin.aspx">User Login</a></li>
    </ul>

    <form id="form1" runat="server" style="margin:auto;">
        <div class="card">
            <h2>Admin Portal Login</h2>
            <div class="field">
                <label>Admin Email</label>
                <asp:TextBox ID="name" runat="server" required="true" placeholder="admin@gmail.com"></asp:TextBox>
            </div>
            <div class="field">
                <label>Password</label>
                <asp:TextBox ID="password" runat="server" TextMode="Password" required="true" placeholder="•••••"></asp:TextBox>
            </div>
            <asp:Button ID="Button1" runat="server" Text="Login as Admin" CssClass="btn-admin" OnClick="Button1_Click" />
        </div>
    </form>
</body>
</html>
