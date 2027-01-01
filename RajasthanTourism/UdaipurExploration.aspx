<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UdaipurExploration.aspx.cs" Inherits="RajasthanTourism.UdaipurExploration" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>Udaipur Exploration - City of Lakes</title>
    <style type="text/css">
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Georgia', serif; }
        body { background-color: #f3f4f6; overflow-x: hidden; width: 100%; }

        /* 1. New Advanced Video Layout Container (Black Bars System Fixed) */
        .udaipur-banner-view {
            position: relative; 
            height: 420px; 
            background-color: #1A0508; 
            display: flex; 
            justify-content: center; 
            align-items: center; 
            text-align: center; 
            overflow: hidden; 
            width: 100%;
        }
        
        /* Video wrapper forcing vertical footage into a wide scale fitment system */
        .udaipur-bg-video { 
            position: absolute; 
            top: 50%; 
            left: 50%; 
            width: 100%; 
            height: 100%; 
            z-index: 1; 
            /* object-fit mapping changed to cover + upscale system to eliminate empty sides */
            object-fit: cover; 
            transform: translate(-50%, -50%) scale(1.1); 
            image-rendering: -webkit-optimize-contrast;
            filter: brightness(0.95);
        }
        
        .udaipur-video-overlay {
            position: absolute;
            top: 0; left: 0; width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.2); 
            z-index: 2;
        }

        .udaipur-banner-view h1 {
            color: #ffffff;
            font-size: 38px;
            font-weight: bold;
            text-shadow: 3px 3px 12px rgba(0,0,0,0.95);
            letter-spacing: 1px;
            z-index: 5;
            position: relative;
        }

        /* 2. Titles Style */
        .grid-main-title {
            text-align: center;
            font-size: 22px;
            font-weight: bold;
            color: #111111;
            margin: 45px 0 25px 0;
        }

        /* 3. Horizontal Row Grid for 3 Cards */
        .cards-row-wrapper {
            display: flex;
            justify-content: center;
            gap: 35px;
            padding: 0 4%;
            max-width: 1250px;
            margin: 0 auto;
        }
        
        .attraction-figma-card {
            background: #ffffff;
            border-radius: 12px;
            width: 340px; 
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
            border: 1px solid #e5e7eb;
            text-align: center;
            padding-bottom: 25px;
        }
        
        .card-visual-area {
            height: 170px;
            background-size: cover;
            background-position: center;
            width: 100%;
            margin-bottom: 15px;
        }
        
        .img-lake-palace { background-image: url('image/Lake-Pichola.jpg'), url('image/Lack-Pichola.jpg'); background-color: #ddd; }
        .img-city-palace { background-image: url('image/city-palace2.jpg'); background-color: #ddd; }
        .img-chokhi-dhani { background-image: url('image/saheliyon-ki-Beri.jpg'); background-color: #ddd; }

        .attraction-figma-card h3 { 
            font-size: 16px; 
            color: #111111; 
            margin-bottom: 12px; 
            font-weight: bold; 
            padding: 0 10px;
        }
        .attraction-figma-card p { 
            font-size: 13px; 
            color: #555555; 
            line-height: 1.6; 
            padding: 0 15px; 
            font-family: 'Segoe UI', sans-serif;
        }

        /* 4. Available Packages Panel */
        .package-wide-panel {
            max-width: 950px;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.04);
            border: 1px solid #e5e7eb;
            margin: 0 auto 60px auto;
            padding: 30px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .pkg-left-side { text-align: left; }
        .pkg-left-side h4 { font-size: 18px; color: #111111; font-weight: bold; margin-bottom: 15px; }
        .pkg-left-side ul { list-style: none; }
        .pkg-left-side ul li { font-size: 14px; color: #555555; margin-bottom: 10px; padding-left: 20px; position: relative; font-family: 'Segoe UI', sans-serif; }
        .pkg-left-side ul li::before { content: "🔶"; position: absolute; left: 0; top: 0; font-size: 11px; }
        .pkg-right-side { text-align: right; }
        .pkg-right-side h4 { font-size: 15px; color: #111111; margin-bottom: 12px; font-weight: bold; }
        .pkg-right-side p { font-size: 18px; font-weight: bold; color: #111111; margin-bottom: 15px; }
        
        .btn-gold-action {
            display: block;
            width: 160px;
            background-color: #e6a13c; 
            color: #ffffff;
            text-align: center;
            padding: 10px 0;
            text-decoration: none;
            border-radius: 6px;
            font-weight: bold;
            font-size: 14px;
            box-shadow: 0 3px 8px rgba(230,161,60,0.2);
            border: none;
            font-family: 'Segoe UI', sans-serif;
        }

        /* 5. Figma Main Premium Dark Footer */
        .figma-main-footer { 
            background-color: #1A0508; 
            color: #ffffff; 
            padding: 50px 8% 30px 8%; 
            border-top: 5px solid #D4AF37; 
            text-align: left; 
            margin-top: 60px;
            width: 100%;
        }
        .footer-grid-container { 
            display: flex; 
            justify-content: space-between; 
            flex-wrap: wrap; 
            gap: 30px; 
            margin-bottom: 30px; 
        }
        .footer-column { flex: 1; min-width: 220px; }
        .footer-column h4 { color: #D4AF37; font-size: 20px; margin-bottom: 15px; font-weight: bold; }
        .footer-column p, .footer-column a { color: #ccc; font-size: 14px; font-family: 'Segoe UI', sans-serif; text-decoration: none; }
        .footer-column a:hover { color: #D4AF37; }
        .footer-bottom-bar { border-top: 1px solid rgba(212,175,55,0.2); padding-top: 20px; text-align: center; color: #aaa; font-size: 14px; font-family: 'Segoe UI', sans-serif; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>

        <!-- 1. Hero Video Banner Section with Up-scaled Fill View -->
        <div class="udaipur-banner-view">
            <video autoplay="autoplay" loop="loop" muted="muted" playsinline="playsinline" class="udaipur-bg-video">
                <source src="image/Udaipur-view.mp4" type="video/mp4" />
                Your browser does not support the video tag.
            </video>
            <div class="udaipur-video-overlay"></div>
            <h1>"Udaipur: The Lake City Experience"</h1>
        </div>

        <!-- 2. Attractions Heading -->
        <div class="grid-main-title">Top Attractions in Udaipur</div>
        
        <!-- Cards Flexbox Row -->
        <div class="cards-row-wrapper">
            <div class="attraction-figma-card">
                <div class="card-visual-area img-lake-palace"></div>
                <h3>Lake Pichola</h3>
                <p>⏱ 10:00 AM - 6:00 PM<br /><br />🎫 ₹250 Boat Ride Fee</p>
            </div>
            
            <div class="attraction-figma-card">
                <div class="card-visual-area img-city-palace"></div>
                <h3>City Palace</h3>
                <p>⏱ 9:30 AM - 5:35 PM<br /><br />🎫 ₹250 for Adults</p>
            </div>
            
            <div class="attraction-figma-card">
                <div class="card-visual-area img-chokhi-dhani"></div>
                <h3>Saheliyon-ki-Bari</h3>
                <p>⏱ 8:00 AM - 8:00 PM<br /><br />🎫 ₹50 for Indians</p>
            </div>
        </div>

        <!-- 3. Tour Packages Section -->
        <div class="grid-main-title">Available Tour Packages</div>
        
        <div class="package-wide-panel">
            <div class="pkg-left-side">
                <h4>Udaipur Romantic 2-Day Tour Package</h4>
                <ul style="margin-top: 10px;">
                    <li>Includes Lake Facing Resort Stay</li>
                    <li>Private Boat Ride at Lake Pichola</li>
                    <li>City Palace Entry Tickets Included</li>
                </ul>
            </div>
            <div class="pkg-right-side">
                <h4>Price and Book Now</h4>
                <p>→ Price: ₹4,499 / Person</p>
                <a href="BookingForm.aspx" class="btn-gold-action">Book Now</a>
            </div>
        </div>

        <!-- 4. Premium Dark Footer Block -->
        <footer class="figma-main-footer">
            <div class="footer-grid-container">
                <div class="footer-column">
                    <h4>Rajasthan Tourism</h4>
                    <p style="margin-top:10px;">The official travel agency project framework built with ASP.NET to manage premium tour systems effortlessly.</p>
                </div>
                <div class="footer-column">
                    <h4>Quick Links</h4>
                    <p style="margin-top:10px;"><a href="Default.aspx">Home Portal</a><br /><br /><a href="Register.aspx">User Registration</a></p>
                </div>
                <div class="footer-column">
                    <h4>Contact Us</h4>
                    <p style="margin-top:10px;">Email: munnakp1838@gmail.com<br /><br />Phone: +91 9928171077</p>
                </div>
            </div>
            <div class="footer-bottom-bar">
                <p>&copy; 2026 Rajasthan Tourism Project Portal. All Rights Reserved.</p>
            </div>
        </footer>

    </div>
    </form>
</body>
</html>
