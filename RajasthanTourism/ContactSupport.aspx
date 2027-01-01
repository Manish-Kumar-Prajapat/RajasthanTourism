<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ContactSupport.aspx.cs" Inherits="RajasthanTourism.ContactSupport" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Contact Us - Rajasthan Tourism</title>
    <style type="text/css">
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }
        body { background: linear-gradient(rgba(26, 5, 8, 0.6), rgba(0, 0, 0, 0.75)), url('image/Lake-Pichola.jpg') no-repeat center center/cover; height: 100vh; display: flex; justify-content: center; align-items: center; }
        
        .contact-card { background: rgba(255, 255, 255, 0.96); padding: 35px; border-radius: 14px; box-shadow: 0 20px 45px rgba(0,0,0,0.5); width: 450px; border-top: 6px solid #800020; }
        .contact-card h2 { color: #800020; text-align: center; margin-bottom: 5px; font-family: 'Georgia', serif; font-size: 28px; }
        .sub-desc { text-align: center; color: #666; font-size: 14px; margin-bottom: 25px; }
        
        .field-group { margin-bottom: 16px; }
        .field-group label { display: block; font-size: 13px; font-weight: 600; color: #333; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.5px; }
        .field-group input, .field-group textarea { width: 100%; padding: 11px 15px; border: 1px solid #ccc; border-radius: 6px; font-size: 14px; outline: none; background: white; }
        .field-group input:focus, .field-group textarea:focus { border-color: #800020; }
        
        .btn-contact-submit { width: 100%; background-color: #800020; color: #fff; border: none; padding: 14px; font-size: 15px; font-weight: bold; border-radius: 6px; cursor: pointer; text-transform: uppercase; margin-top: 10px; box-shadow: 0 4px 12px rgba(128,0,32,0.25); }
        .btn-contact-submit:hover { background-color: #650019; }
        .status-msg { text-align: center; font-size: 14px; margin-bottom: 10px; font-weight: bold; color: #800020; display: block; }
        .back-link { text-align: center; margin-top: 20px; font-size: 14px; }
        .back-link a { color: #800020; text-decoration: none; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div class="contact-card">
        <h2>Contact Support</h2>
        <p class="sub-desc">Have questions? Drop us a message instantly!</p>
        
        <asp:Label ID="lbl_contact_status" runat="server" class="status-msg" text=""></asp:Label>

        <!-- User Name -->
        <div class="field-group">
            <label>Your Name</label>
            <asp:TextBox ID="txt_contact_name" runat="server" placeholder="Enter your full name"></asp:TextBox>
        </div>

        <!-- User Email -->
        <div class="field-group">
            <label>Email Address</label>
            <asp:TextBox ID="txt_contact_email" runat="server" placeholder="username@example.com"></asp:TextBox>
        </div>

        <!-- Message Body -->
        <div class="field-group">
            <label>Your Message</label>
            <asp:TextBox ID="txt_contact_msg" runat="server" TextMode="MultiLine" Rows="4" placeholder="Type your query here..."></asp:TextBox>
        </div>

        <!-- Submit Button -->
        <asp:Button ID="btn_submit_contact" runat="server" Text="Send Message" class="btn-contact-submit" OnClick="btn_submit_contact_Click" />

        <div class="back-link">
            <a href="Default.aspx">Back to Home Portal</a>
        </div>
    </div>
    </form>
</body>
</html>
