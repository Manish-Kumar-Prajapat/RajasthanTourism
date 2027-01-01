<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="RajasthanTourism.Login" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>User Login Portal</title>
    <style type="text/css">
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, sans-serif; }
        
        body { 
            background: linear-gradient(rgba(26, 5, 8, 0.55), rgba(0, 0, 0, 0.65)), url('image/fort.jpg') no-repeat center center/cover; 
            height: 100vh; 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            overflow: hidden;
            position: relative;
        }
        
        /* --- Moving Photo Cards (Register Page jaisa same continuous sync) --- */
        .marquee-container {
            position: absolute;
            top: 50%; 
            left: 0;
            width: 100%;
            overflow: hidden;
            z-index: 1; 
            transform: translateY(-50%); 
            padding: 20px 0;
        }
        .marquee-track {
            display: flex;
            width: max-content;
            gap: 40px; 
            animation: moveCardsRight 30s linear infinite; 
        }
        .moving-card {
            width: 260px; 
            height: 160px; 
            border-radius: 12px;
            background-size: cover;
            background-position: center;
            border: 3px solid #D4AF37; 
            box-shadow: 0 10px 25px rgba(0,0,0,0.5);
            position: relative;
        }
        .card-label {
            position: absolute;
            bottom: 0; left: 0; width: 100%;
            background: rgba(128, 0, 32, 0.85); 
            color: #fff; font-size: 14px; text-align: center; padding: 6px 0;
            border-bottom-left-radius: 10px; border-bottom-right-radius: 10px; font-weight: bold;
        }
        @keyframes moveCardsRight {
            0% { transform: translateX(-50%); }
            100% { transform: translateX(0); }
        }

        /* --- Login Box Framework Design --- */
        .login-card { 
            background: rgba(255, 255, 255, 0.96); 
            padding: 40px; 
            border-radius: 14px; 
            box-shadow: 0 20px 45px rgba(0,0,0,0.5); 
            width: 440px; 
            border-top: 6px solid #800020;
            position: relative;
            z-index: 10; 
        }
        .login-card h2 { color: #800020; text-align: center; margin-bottom: 5px; font-family: 'Georgia', serif; font-size: 32px; }
        .sub-desc { text-align: center; color: #666; font-size: 14px; margin-bottom: 30px; }
        
        .field-group { margin-bottom: 22px; }
        .field-group label { display: block; font-size: 14px; font-weight: 600; color: #333; margin-bottom: 8px; text-transform: uppercase; letter-spacing: 0.5px; }
        .field-group input { width: 100%; padding: 12px 15px; border: 1px solid #ccc; border-radius: 6px; font-size: 15px; outline: none; }
        .field-group input:focus { border-color: #800020; }
        
        .btn-login-submit { 
            width: 100%; 
            background-color: #800020; 
            color: #fff; 
            border: none; 
            padding: 14px; 
            font-size: 16px; 
            font-weight: bold; 
            border-radius: 6px; 
            cursor: pointer; 
            text-transform: uppercase; 
            margin-top: 10px; 
            box-shadow: 0 4px 12px rgba(128,0,32,0.25); 
        }
        .btn-login-submit:hover { background-color: #650019; }
        
        .status-msg { text-align: center; font-size: 14px; margin-bottom: 15px; font-weight: bold; color: #800020; display: block; }
        .redirect-link { text-align: center; margin-top: 25px; font-size: 14px; color: #555; }
        .redirect-link a { color: #800020; text-decoration: none; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    
        <!-- Background Moving Cards Row -->
        <div class="marquee-container">
            <div class="marquee-track">
                <div class="moving-card" style="background-image: url('image/fort.jpg');"><div class="card-label">Amer Fort</div></div>
                <div class="moving-card" style="background-image: url('image/lake.jpg');"><div class="card-label">Udaipur Lake</div></div>
                <div class="moving-card" style="background-image: url('image/palace.jpg');"><div class="card-label">Hawa Mahal</div></div>
                <div class="moving-card" style="background-image: url('image/fort.jpg');"><div class="card-label">Jodhpur Fort</div></div>
                <div class="moving-card" style="background-image: url('image/lake.jpg');"><div class="card-label">Pushkar Lake</div></div>
                
                <div class="moving-card" style="background-image: url('image/fort.jpg');"><div class="card-label">Amer Fort</div></div>
                <div class="moving-card" style="background-image: url('image/lake.jpg');"><div class="card-label">Udaipur Lake</div></div>
                <div class="moving-card" style="background-image: url('image/palace.jpg');"><div class="card-label">Hawa Mahal</div></div>
                <div class="moving-card" style="background-image: url('image/fort.jpg');"><div class="card-label">Jodhpur Fort</div></div>
                <div class="moving-card" style="background-image: url('image/lake.jpg');"><div class="card-label">Pushkar Lake</div></div>
            </div>
        </div>

        <!-- Main Center Login Card Panel -->
        <div class="login-card">
            <h2>User Login</h2>
            <p class="sub-desc">Sign in to manage your premium tour systems</p>
            
            <asp:Label ID="lbl_login_status" runat="server" class="status-msg" text=""></asp:Label>

            <!-- Email Field Box -->
            <div class="field-group">
                <label>Registered Email</label>
                <asp:TextBox ID="txt_login_email" runat="server" placeholder="Enter your email address"></asp:TextBox>
            </div>

            <!-- Password Field Box -->
            <div class="field-group">
                <label>Password</label>
                <asp:TextBox ID="txt_login_password" runat="server" TextMode="Password" placeholder="Enter your secure password"></asp:TextBox>
            </div>

            <!-- Secure Login Submit Button -->
            <asp:Button ID="btn_login_verify" runat="server" Text="Log In" class="btn-login-submit" OnClick="btn_login_verify_Click" />

            <div class="redirect-link">
                Don't have an account? <a href="Register.aspx">Register Here</a>
            </div>
        </div>
        
    </form>
</body>
</html>
