<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="userlogin.aspx.cs" Inherits="Tour_Management.userlogin" %>

<!DOCTYPE html>
<html xmlns="http://w3.org">
<head runat="server">
    <title>User Login | Tourism Management</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; background: linear-gradient(135deg, #0f2027, #203a43, #2c5364); min-height: 100vh; display: flex; flex-direction: column; }
        ul.nav { list-style: none; margin: 0; padding: 0; background: rgba(0,0,0,0.4); overflow: hidden; }
        ul.nav li { float: left; }
        ul.nav li a { display: block; color: white; padding: 14px 20px; text-decoration: none; font-weight: 500; }
        ul.nav li a:hover { background: #04AA6D; }
        .card { background: white; width: 400px; margin: auto; padding: 35px; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.3); }
        .card h2 { text-align: center; color: #203a43; margin-top: 0; margin-bottom: 25px; }
        .field { margin-bottom: 18px; }
        .field label { display: block; font-weight: 600; margin-bottom: 6px; color: #444; }
        .field input { width: 100%; padding: 10px 12px; border: 1px solid #ccc; border-radius: 6px; font-size: 15px; box-sizing: border-box; }
        .field input:focus { border-color: #04AA6D; outline: none; }
        .btn-row { display: flex; gap: 12px; margin-top: 22px; }
        .btn { flex: 1; padding: 11px; border: none; border-radius: 6px; font-size: 15px; font-weight: bold; cursor: pointer; color: white; transition: 0.2s; }
        .btn-login { background: #04AA6D; }
        .btn-login:hover { background: #038c58; }
        .btn-signup { background: #cc6600; }
        .btn-signup:hover { background: #b35900; }
    </style>
</head>
<body>
    <ul class="nav">
        <li><a href="Default.aspx">Home</a></li>
        <li><a href="SignUpForm.aspx">Register</a></li>
        <li style="float:right"><a href="AdminLogin2.aspx">Admin Portal</a></li>
    </ul>

    <form id="form1" runat="server" style="margin:auto;">
        <div class="card">
            <h2>Traveler Login</h2>
            <div class="field">
                <label>Email Address</label>
                <asp:TextBox ID="txtEmail" TextMode="Email" runat="server" placeholder="student@gmail.com" />
            </div>
            <div class="field">
                <label>Password</label>
                <asp:TextBox ID="txtPassword" TextMode="Password" runat="server" placeholder="Enter password" />
            </div>
            <div class="btn-row">
                <asp:Button ID="Register" runat="server" Text="Login" CssClass="btn btn-login" OnClick="Btn_Submit" />
                <asp:Button ID="Button1" runat="server" Text="Create Account" CssClass="btn btn-signup" OnClick="Btn_reg" CausesValidation="false" />
            </div>
        </div>
    </form>
</body>
</html>
