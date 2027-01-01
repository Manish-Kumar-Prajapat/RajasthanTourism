<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="BookingForm.aspx.cs" Inherits="RajasthanTourism.BookingForm" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Tour Package Booking Form</title>
    <style type="text/css">
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, sans-serif; }
        
        /* Background Image changed to Lake-Pichola.jpg */
        body { 
            background: linear-gradient(rgba(26, 5, 8, 0.55), rgba(0, 0, 0, 0.65)), url('image/Lake-Pichola.jpg') no-repeat center center/cover; 
            height: 100vh; 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            overflow: hidden; 
            position: relative;
        }
        
        /* Moving Photo Cards Background Layer Sync */
        .marquee-container { position: absolute; top: 50%; left: 0; width: 100%; overflow: hidden; z-index: 1; transform: translateY(-50%); padding: 20px 0; }
        .marquee-track { display: flex; width: max-content; gap: 40px; animation: moveCardsRight 30s linear infinite; }
        .moving-card { width: 260px; height: 160px; border-radius: 12px; background-size: cover; background-position: center; border: 3px solid #D4AF37; box-shadow: 0 10px 25px rgba(0,0,0,0.5); position: relative; }
        .card-label { position: absolute; bottom: 0; left: 0; width: 100%; background: rgba(128, 0, 32, 0.85); color: #fff; font-size: 14px; text-align: center; padding: 6px 0; border-bottom-left-radius: 10px; border-bottom-right-radius: 10px; font-weight: bold; }
        @keyframes moveCardsRight { 0% { transform: translateX(-50%); } 100% { transform: translateX(0); } }

        /* Floating Booking Card Layout Setup */
        .booking-card { 
            background: rgba(255, 255, 255, 0.96); padding: 35px; border-radius: 14px; 
            box-shadow: 0 20px 45px rgba(0,0,0,0.5); width: 450px; border-top: 6px solid #800020; position: relative; z-index: 10; 
        }
        .booking-card h2 { color: #800020; text-align: center; margin-bottom: 5px; font-family: 'Georgia', serif; font-size: 28px; }
        .sub-desc { text-align: center; color: #666; font-size: 14px; margin-bottom: 25px; }
        
        .field-group { margin-bottom: 16px; }
        .field-group label { display: block; font-size: 13px; font-weight: 600; color: #333; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.5px; }
        .field-group input, .field-group select { width: 100%; padding: 11px 15px; border: 1px solid #ccc; border-radius: 6px; font-size: 15px; outline: none; background: white; }
        .field-group input:focus, .field-group select:focus { border-color: #800020; }
        
        .btn-book-submit { width: 100%; background-color: #800020; color: #fff; border: none; padding: 14px; font-size: 16px; font-weight: bold; border-radius: 6px; cursor: pointer; text-transform: uppercase; margin-top: 10px; box-shadow: 0 4px 12px rgba(128,0,32,0.25); }
        .btn-book-submit:hover { background-color: #650019; }
        .status-msg { text-align: center; font-size: 14px; margin-bottom: 10px; font-weight: bold; color: #800020; display: block; }
        .back-portal-link { text-align: center; margin-top: 20px; font-size: 14px; }
        .back-portal-link a { color: #800020; text-decoration: none; font-weight: bold; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    
        <!-- Continuous Moving Background Cards -->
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

        <!-- Main Booking Panel Form -->
        <div class="booking-card">
            <h2>Book Your Tour</h2>
            <p class="sub-desc">Fill details to lock your heritage tour package</p>
            
            <asp:Label ID="lbl_book_status" runat="server" class="status-msg" text=""></asp:Label>

            <!-- Route Selection -->
            <div class="field-group">
                <label>Select Destination Route</label>
                <asp:DropDownList ID="ddl_route" runat="server">
                    <asp:ListItem Value="Jaipur Package">Jaipur Royal Heritage Pack - ₹3,999</asp:ListItem>
                    <asp:ListItem Value="Udaipur Package">Udaipur Romantic Lakes Pack - ₹4,499</asp:ListItem>
                    <asp:ListItem Value="Jodhpur Package">Jodhpur Blue City Pack - ₹4,499</asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- Travel Date Input Field -->
            <div class="field-group">
                <label>Choose Travel Date</label>
                <asp:TextBox ID="txt_travel_date" runat="server" placeholder="DD/MM/YYYY"></asp:TextBox>
            </div>

            <!-- Number of Persons Dropdown Box -->
            <div class="field-group">
                <label>Total Members / Persons</label>
                <asp:DropDownList ID="ddl_persons" runat="server">
                    <asp:ListItem Value="1">1 Person</asp:ListItem>
                    <asp:ListItem Value="2">2 Persons</asp:ListItem>
                    <asp:ListItem Value="3">3 Persons</asp:ListItem>
                    <asp:ListItem Value="4">4+ Persons</asp:ListItem>
                </asp:DropDownList>
            </div>

            <!-- Customer Contact Phone Field -->
            <div class="field-group">
                <label>Emergency Mobile Number</label>
                <asp:TextBox ID="txt_mobile" runat="server" placeholder="Enter 10-digit phone number" MaxLength="10"></asp:TextBox>
            </div>

            <!-- Primary Tour Booking Action Button -->
            <asp:Button ID="btn_confirm_booking" runat="server" Text="Confirm & Process Payment" class="btn-book-submit" OnClick="btn_confirm_booking_Click" />

            <div class="back-portal-link">
                Want to change route? <a href="JaipurExploration.aspx">Go Back</a>
            </div>
        </div>
        
    </form>
</body>
</html>
