<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="RajasthanTourism.Register" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>User Registration & OTP Verification</title>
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
        
        /* --- 1. CENTERED INFINITE MOVING SLIDER (एकदम स्क्रीन के सेंटर में करने का कोड) --- */
        .marquee-container {
            position: absolute;
            top: 50%; /* Screen ke center me laya */
            left: 0;
            width: 100%;
            overflow: hidden;
            z-index: 1; /* Background photo aur Form ke beech ka level */
            transform: translateY(-50%); /* Vertical centering balance formula */
            padding: 20px 0;
        }

        .marquee-track {
            display: flex;
            width: max-content;
            gap: 40px; /* Gap thoda aur badha diya */
            animation: moveCardsRight 30s linear infinite; /* Smooth slow animation speed */
        }

        /* Cards size made much bigger according to your requirement */
        .moving-card {
            width: 260px; /* 180px se badha kar 260px kiya */
            height: 160px; /* 120px se badha kar 160px kiya */
            border-radius: 12px;
            background-size: cover;
            background-position: center;
            border: 3px solid #D4AF37; /* Metallic Gold Frame */
            box-shadow: 0 10px 25px rgba(0,0,0,0.5);
            position: relative;
            transition: 0.3s ease-in-out;
        }

        .moving-card:hover {
            transform: scale(1.08);
            border-color: #ffffff;
        }

        .card-label {
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            background: rgba(128, 0, 32, 0.85); /* Shahi Maroon bottom strip */
            color: #fff;
            font-size: 14px;
            text-align: center;
            padding: 6px 0;
            border-bottom-left-radius: 10px;
            border-bottom-right-radius: 10px;
            font-weight: bold;
            letter-spacing: 0.5px;
        }

        @keyframes moveCardsRight {
            0% { transform: translateX(-50%); }
            100% { transform: translateX(0); }
        }

        /* --- 2. REGISTRATION CARD FORM SETUP (3D Stack Layer) --- */
        .register-card { 
            background: rgba(255, 255, 255, 0.96); /* High opacity glass blend */
            padding: 35px; 
            border-radius: 14px; 
            box-shadow: 0 20px 45px rgba(0,0,0,0.5); 
            width: 440px; 
            border-top: 6px solid #800020;
            position: relative;
            z-index: 10; /* Cards ke upar float karega taaki interaction me block na ho */
        }
        
        .register-card h2 { color: #800020; text-align: center; margin-bottom: 5px; font-family: 'Georgia', serif; font-size: 28px; }
        .sub-desc { text-align: center; color: #666; font-size: 14px; margin-bottom: 25px; }
        
        .field-group { margin-bottom: 18px; }
        .field-group label { display: block; font-size: 14px; font-weight: 600; color: #333; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.5px; }
        .field-group input { width: 100%; padding: 12px 15px; border: 1px solid #ccc; border-radius: 6px; font-size: 15px; outline: none; }
        .field-group input:focus { border-color: #800020; }
        
        .email-inline-row { display: flex; gap: 10px; }
        .email-inline-row input { flex: 1; }
        
        .btn-otp-action { background-color: #D4AF37; color: #111; border: none; padding: 0 18px; font-weight: bold; border-radius: 6px; cursor: pointer; font-size: 13px; text-transform: uppercase; }
        .btn-otp-action:hover { background-color: #bfa030; }
        
        .btn-main-submit { width: 100%; background-color: #800020; color: #fff; border: none; padding: 14px; font-size: 16px; font-weight: bold; border-radius: 6px; cursor: pointer; text-transform: uppercase; margin-top: 10px; box-shadow: 0 4px 12px rgba(128,0,32,0.25); }
        .btn-main-submit:hover { background-color: #650019; }
        
        .status-msg { text-align: center; font-size: 14px; margin-bottom: 10px; font-weight: bold; color: #800020; display: block; }
        .redirect-link { text-align: center; margin-top: 25px; font-size: 14px; color: #555; }
        .redirect-link a { color: #800020; text-decoration: none; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    
        <!-- STEP 1: BIG SIZE CENTERED MOVING PHOTO CARDS -->
        <div class="marquee-container">
            <div class="marquee-track">
                <!-- Set 1 -->
                <div class="moving-card" style="background-image: url('image/fort.jpg');"><div class="card-label">Amer Fort</div></div>
                <div class="moving-card" style="background-image: url('image/lake.jpg');"><div class="card-label">Udaipur Lake</div></div>
                <div class="moving-card" style="background-image: url('image/palace.jpg');"><div class="card-label">Hawa Mahal</div></div>
                <div class="moving-card" style="background-image: url('image/fort.jpg');"><div class="card-label">Jodhpur Fort</div></div>
                <div class="moving-card" style="background-image: url('image/lake.jpg');"><div class="card-label">Pushkar Lake</div></div>
                
                <!-- Set 2 (Duplicate for Infinite Seamless Loop) -->
                <div class="moving-card" style="background-image: url('image/fort.jpg');"><div class="card-label">Amer Fort</div></div>
                <div class="moving-card" style="background-image: url('image/lake.jpg');"><div class="card-label">Udaipur Lake</div></div>
                <div class="moving-card" style="background-image: url('image/palace.jpg');"><div class="card-label">Hawa Mahal</div></div>
                <div class="moving-card" style="background-image: url('image/fort.jpg');"><div class="card-label">Jodhpur Fort</div></div>
                <div class="moving-card" style="background-image: url('image/lake.jpg');"><div class="card-label">Pushkar Lake</div></div>
            </div>
        </div>

        <!-- STEP 2: FLOATING REGISTRATION FORM CARD -->
        <div class="register-card">
            <h2>Create Account</h2>
            <p class="sub-desc">Register to explore and manage your royal trips</p>
            
            <asp:Label ID="lbl_status" runat="server" class="status-msg" text=""></asp:Label>

            <div class="field-group">
                <label>Full Name</label>
                <asp:TextBox ID="txt_username" runat="server" placeholder="Enter your full name"></asp:TextBox>
            </div>

            <div class="field-group">
                <label>Email Address</label>
                <div class="email-inline-row">
                    <asp:TextBox ID="txt_useremail" runat="server" placeholder="username@example.com"></asp:TextBox>
                    <asp:Button ID="btn_send_otp" runat="server" Text="Send OTP" class="btn-otp-action" OnClick="btn_send_otp_Click" />
                </div>
            </div>

            <div class="field-group">
                <label>Enter 6-Digit OTP</label>
                <asp:TextBox ID="txt_otp_verify" runat="server" placeholder="Enter recieved OTP code" MaxLength="6"></asp:TextBox>
            </div>

            <div class="field-group">
                <label>Secure Password</label>
                <asp:TextBox ID="txt_userpassword" runat="server" TextMode="Password" placeholder="Minimum 6 characters"></asp:TextBox>
            </div>

            <asp:Button ID="btn_register_account" runat="server" Text="Register Now" class="btn-main-submit" OnClick="btn_register_account_Click" />

            <div class="redirect-link">
                Already have an account? <a href="#">Login Here</a>
            </div>
        </div>
        
    </form>
</body>
</html>
