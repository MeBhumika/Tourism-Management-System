<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUpForm.aspx.cs" Inherits="Tour_Management.SignUpForm" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Registration | Tourism Management</title>
    <style>
        body { font-family: 'Segoe UI', Arial, sans-serif; margin: 0; background: linear-gradient(135deg, #0f2027, #203a43, #2c5364); min-height: 100vh; }
        ul.nav { list-style: none; margin: 0; padding: 0; background: rgba(0,0,0,0.4); overflow: hidden; }
        ul.nav li { float: left; }
        ul.nav li a { display: block; color: white; padding: 14px 20px; text-decoration: none; font-weight: 500; }
        ul.nav li a:hover { background: #04AA6D; }
        .card { background: white; width: 650px; margin: 35px auto; padding: 35px; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.3); }
        .card h2 { text-align: center; color: #203a43; margin-top: 0; margin-bottom: 25px; }
        .grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; }
        .field { margin-bottom: 14px; }
        .field label { display: block; font-weight: 600; margin-bottom: 5px; color: #444; font-size: 14px; }
        .field input, .field select { width: 100%; padding: 9px 11px; border: 1px solid #ccc; border-radius: 6px; font-size: 14px; box-sizing: border-box; }
        .btn-row { display: flex; gap: 12px; margin-top: 22px; }
        .btn { flex: 1; padding: 12px; border: none; border-radius: 6px; font-size: 14px; font-weight: bold; cursor: pointer; color: white; text-align: center; text-decoration: none; display: inline-block; box-sizing: border-box; }
        .btn-reg { background: #04AA6D; }
        .btn-reg:hover { background: #038c58; }
        .btn-rst { background: #666; }
        .btn-rst:hover { background: #555; }
        .btn-login { background: #cc6600; }
        .btn-login:hover { background: #b35900; }
    </style>
</head>
<body>
    <ul class="nav">
        <li><a href="Default.aspx">Home</a></li>
        <li><a href="userlogin.aspx">User Login</a></li>
        <li style="float:right"><a href="AdminLogin2.aspx">Admin Portal</a></li>
    </ul>

    <form id="form1" runat="server">
        <div class="card">
            <h2>Create Traveler Account</h2>
            <div class="grid-2">
                <div class="field">
                    <label>First Name</label>
                    <asp:TextBox ID="fname" required="true" runat="server" placeholder="First name" />
                </div>
                <div class="field">
                    <label>Last Name</label>
                    <asp:TextBox ID="lname" required="true" runat="server" placeholder="Last name" />
                </div>
                <div class="field">
                    <label>Email Address</label>
                    <asp:TextBox ID="email" TextMode="Email" required="true" runat="server" placeholder="you@example.com" />
                </div>
                <div class="field">
                    <label>Gender</label>
                    <asp:DropDownList ID="gender" runat="server">
                        <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                        <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
                        <asp:ListItem Text="Other" Value="Other"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="field">
                    <label>Password (Min 5 chars)</label>
                    <asp:TextBox ID="password1" TextMode="Password" required="true" runat="server" />
                </div>
                <div class="field">
                    <label>Confirm Password</label>
                    <asp:TextBox ID="password2" TextMode="Password" required="true" runat="server" />
                </div>
                <div class="field">
                    <label>Date of Birth</label>
                    <asp:TextBox ID="dob" TextMode="Date" required="true" runat="server" />
                </div>
                <div class="field">
                    <label>Street Address</label>
                    <asp:TextBox ID="street" required="true" runat="server" />
                </div>
                <div class="field">
                    <label>City</label>
                    <asp:TextBox ID="city" required="true" runat="server" />
                </div>
                <div class="field">
                    <label>State</label>
                    <asp:TextBox ID="state" required="true" runat="server" />
                </div>
            </div>

            <div class="btn-row">
                <asp:Button ID="Register" runat="server" Text="Register Account" CssClass="btn btn-reg" OnClick="Register_Click" />
                <input type="reset" value="Reset" class="btn btn-rst" />
                <a href="userlogin.aspx" class="btn btn-login">Already Registered? Login</a>
            </div>
        </div>
    </form>
</body>
</html>
