<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="RajasthanTourism._Default" %>
<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>Welcome to Rajasthan</title>
    <style type="text/css">
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Georgia', serif; }
        body { background-color: #FAF6F0; overflow-x: hidden; width: 100%; }
        .official-navbar { background-color: #ffffff; display: flex; justify-content: space-between; align-items: center; padding: 0 4%; border-bottom: 4px solid #D4AF37; box-shadow: 0 4px 15px rgba(0,0,0,0.06); position: relative; z-index: 100; width: 100%; height: 90px; }
        .logo-photo-box img { height: 65px; width: auto; object-fit: contain; }
        .header-controls { display: flex; align-items: center; gap: 20px; }
        .header-login-btn { background-color: #800020; color: #ffffff; padding: 10px 24px; font-size: 14px; font-weight: bold; font-family: 'Segoe UI', sans-serif; text-transform: uppercase; text-decoration: none; border-radius: 4px; border: 2px solid #800020; }
        .menu-burger-btn { font-size: 40px; color: #800020; cursor: pointer; }
        
        /* Dropdown Menu Box CSS Settings */
        .navbar-links-group { position: absolute; top: 100%; right: 4%; background-color: #ffffff; border: 2px solid #D4AF37; border-radius: 8px; width: 250px; display: none; flex-direction: column; padding: 15px 0; box-shadow: 0 8px 25px rgba(0,0,0,0.15); z-index: 999; }
        .navbar-links-group a { color: #333; text-decoration: none; padding: 12px 25px; font-weight: bold; font-family: 'Segoe UI', sans-serif; text-transform: uppercase; font-size: 16px; display: block; }
        .navbar-links-group a:hover { background-color: #FAF6F0; color: #800020; }
        
        .luxury-hero-container { position: relative; height: 70vh; background-color: #111; display: flex; justify-content: center; align-items: center; text-align: center; overflow: hidden; width: 100%; }
        .luxury-bg-video { position: absolute; top: 0; left: 0; width: 100%; height: 100%; object-fit: fill; z-index: 1; }
        .luxury-video-overlay { position: absolute; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0, 0, 0, 0.25); z-index: 2; }
        .aesthetic-content-box { color: #ffffff; z-index: 5; position: relative; padding: 0 20px; width: 100%; }
        .aesthetic-content-box h1 { font-size: 56px; margin-bottom: 25px; font-weight: bold; text-shadow: 3px 3px 12px rgba(0,0,0,0.9); }
        .aesthetic-search-wrapper { margin-top: 15px; display: inline-flex; background: rgba(255, 255, 255, 0.85); padding: 8px 12px; border-radius: 40px; }
        .aesthetic-search-wrapper input { width: 400px; padding: 12px 20px; border: none; background: transparent; color: #000; font-size: 18px; outline: none; font-family: 'Segoe UI', sans-serif; }
        .aesthetic-search-wrapper button { padding: 12px 35px; border: none; background-color: #800020; color: #fff; font-weight: bold; border-radius: 30px; }
        .luxury-destinations-block { padding: 80px 2%; text-align: center; width: 100%; }
        .luxury-destinations-block h2 { font-size: 44px; color: #800020; margin-bottom: 55px; font-weight: bold; }
        .luxury-grid-layout { display: flex; justify-content: center; gap: 50px; flex-wrap: wrap; width: 100%; max-width: 1400px; margin: 0 auto; }
        .luxury-card-frame { background: #ffffff; border: 1px solid #EAE0D5; border-radius: 12px; overflow: hidden; width: 400px; text-decoration: none; text-align: left; display: block; box-shadow: 0 12px 30px rgba(0,0,0,0.07); transition: 0.3s; }
        .luxury-card-frame:hover { transform: translateY(-8px); }
        .luxury-card-visual { height: 250px; background-size: cover; background-position: center; width: 100%; }
        .img-jaipur { background-image: url('image/fort.jpg'); }
        .img-udaipur { background-image: url('image/lake.jpg'); }
        .img-jodhpur { background-image: url('image/palace.jpg'); }
        .luxury-card-body { padding: 30px; } 
        .luxury-card-body h3 { color: #800020; font-size: 26px; margin-bottom: 12px; font-weight: bold; }
        .luxury-card-body p { color: #555; font-size: 16px; line-height: 1.6; font-family: 'Segoe UI', sans-serif; }
        .figma-about-section { background-color: #ffffff; padding: 60px 5%; text-align: center; border-top: 1px solid #EAE0D5; width: 100%; }
        .about-content-wrapper { max-width: 850px; margin: 0 auto; }
        .figma-about-section h2 { color: #800020; font-size: 40px; margin-bottom: 25px; font-weight: bold; }
        .figma-about-section p { color: #444; font-size: 18px; line-height: 1.8; font-family: 'Segoe UI', sans-serif; }
        .figma-main-footer { background-color: #1A0508; color: #ffffff; padding: 50px 8% 30px 8%; border-top: 5px solid #D4AF37; text-align: left; }
        .footer-grid-container { display: flex; justify-content: space-between; flex-wrap: wrap; gap: 30px; margin-bottom: 30px; }
        .footer-column { flex: 1; min-width: 220px; }
        .footer-column h4 { color: #D4AF37; font-size: 20px; margin-bottom: 15px; }
        .footer-column p, .footer-column a { color: #ccc; font-size: 14px; font-family: 'Segoe UI', sans-serif; text-decoration: none; }
        .footer-bottom-bar { border-top: 1px solid rgba(212,175,55,0.2); padding-top: 20px; text-align: center; color: #aaa; font-size: 14px; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <div class="official-navbar">
            <div class="logo-photo-box" onclick="location.href='Default.aspx';"><img src="image/logo.png" alt="Logo" /></div>
            <div class="header-controls">
                <a href="Register.aspx" class="header-login-btn">Login / Register</a>
                <div class="menu-burger-btn" onclick="toggleHomeMenu()">☰</div>
            </div>
            
            <!-- 👉 यहाँ मैंने सभी मेनू लिंक्स का रास्ता Register.aspx पर फिक्स कर दिया है -->
            <div class="navbar-links-group" id="homeMenuLinks">
                <a href="Default.aspx">Home</a>
                <a href="Register.aspx">Register / Login</a>
                <a href="Register.aspx">Explore</a>
                <a href="Register.aspx">Contact</a>
            </div>
        </div>
        
        <div class="luxury-hero-container">
            <video autoplay="autoplay" loop="loop" muted="muted" class="luxury-bg-video"><source src="image/rajasthan-video.mp4" type="video/mp4" /></video>
            <div class="luxury-video-overlay"></div>
            <div class="aesthetic-content-box">
                <h1>The Incredible State of India</h1>
                <div class="aesthetic-search-wrapper"><input type="text" placeholder="Search destinations..." /><button type="button">Search</button></div>
            </div>
        </div>
        
        <!-- नीचे के मुख्य कार्ड्स भी पहले सीधे रजिस्ट्रेशन पेज पर ही भेजेंगे -->
        <div class="luxury-destinations-block">
            <h2>Popular Destinations</h2>
            <div class="luxury-grid-layout">
                <a href="Register.aspx" class="luxury-card-frame">
                    <div class="luxury-card-visual img-jaipur"></div>
                    <div class="luxury-card-body"><h3>Jaipur</h3><p>Immerse yourself in the timeless royalty of historic forts and world-class heritage infrastructure.</p></div>
                </a>
                <a href="Register.aspx" class="luxury-card-frame">
                    <div class="luxury-card-visual img-udaipur"></div>
                    <div class="luxury-card-body"><h3>Udaipur</h3><p>Experience romantic luxury palaces situated beautifully amidst serene clear blue lakes.</p></div>
                </a>
                <a href="Register.aspx" class="luxury-card-frame">
                    <div class="luxury-card-visual img-jodhpur"></div>
                    <div class="luxury-card-body"><h3>Jodhpur</h3><p>Witness the magnificent sights of indigo-colored old streets guarded heavily by mighty forts.</p></div>
                </a>
            </div>
        </div>
        
        <div class="figma-about-section">
            <div class="about-content-wrapper">
                <h2>About Royal Rajasthan</h2>
                <p>Rajasthan is India's most flamboyant state, packed with majestic hill forts, spectacular palaces, and the golden Thar Desert. Our portal provides seamless booking to experience the true essence of royal hospitality, dynamic folk culture, and historic architectural marvels.</p>
            </div>
        </div>
        
        <footer class="figma-main-footer">
            <div class="footer-grid-container">
                <div class="footer-column"><h4>Rajasthan Tourism</h4><p>The official travel agency project framework built with ASP.NET to manage premium tour systems effortlessly.</p></div>
                <div class="footer-column"><h4>Quick Links</h4><p><a href="Default.aspx">Home Portal</a><br /><a href="Register.aspx">User Registration</a></p></div>
            </div>
            <div class="footer-bottom-bar"><p>&copy; 2026 Rajasthan Tourism Project Portal. All Rights Reserved.</p></div>
        </footer>
    </div>
    </form>
    
    <script type="text/javascript">
        function toggleHomeMenu() {
            var menu = document.getElementById("homeMenuLinks");
            if (menu.style.display === "flex") {
                menu.style.display = "none";
            } else {
                menu.style.display = "flex";
            }
        }
    </script>
</body>
</html>
