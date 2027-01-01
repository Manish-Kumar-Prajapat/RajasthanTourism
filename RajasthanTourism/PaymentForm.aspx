<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PaymentForm.aspx.cs" Inherits="RajasthanTourism.PaymentForm" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Secure Payment Gateway</title>
    <style type="text/css">
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }
        body { background: linear-gradient(rgba(26, 5, 8, 0.55), rgba(0, 0, 0, 0.65)), url('image/Lake-Pichola.jpg') no-repeat center center/cover; height: 100vh; display: flex; justify-content: center; align-items: center; }
        
        .payment-card { background: #ffffff; padding: 35px; border-radius: 14px; box-shadow: 0 15px 35px rgba(0,0,0,0.4); width: 460px; border-top: 6px solid #800020; max-height: 95vh; overflow-y: auto; }
        .payment-card h2 { color: #800020; text-align: center; margin-bottom: 5px; font-family: 'Georgia', serif; font-size: 26px; }
        .sub-desc { text-align: center; color: #666; font-size: 14px; margin-bottom: 20px; }
        
        /* Tab Selection for Methods */
        .method-title { font-size: 13px; font-weight: bold; color: #800020; text-transform: uppercase; margin-bottom: 12px; border-bottom: 2px solid #EAE0D5; padding-bottom: 5px; letter-spacing: 0.5px; }
        
        .field-group { margin-bottom: 15px; }
        .field-group label { display: block; font-size: 12px; font-weight: 600; color: #333; margin-bottom: 6px; text-transform: uppercase; letter-spacing: 0.5px; }
        .field-group input { width: 100%; padding: 11px 15px; border: 1px solid #ccc; border-radius: 6px; font-size: 14px; outline: none; }
        .field-group input:focus { border-color: #800020; }
        
        .card-row-split { display: flex; gap: 15px; }
        .card-row-split .field-group { flex: 1; }
        
        /* --- UPI SPECIFIC STYLES (नया सेक्शन) --- */
        .upi-apps-row { display: flex; justify-content: space-between; background: #fdfafb; padding: 12px; border-radius: 8px; border: 1px solid #EAE0D5; margin-bottom: 15px; }
        .upi-option { display: flex; align-items: center; gap: 8px; font-size: 14px; font-weight: bold; color: #444; cursor: pointer; }
        .upi-option input { width: auto; cursor: pointer; }
        
        .btn-pay-now { width: 100%; background-color: #800020; color: #fff; border: none; padding: 14px; font-size: 15px; font-weight: bold; border-radius: 6px; cursor: pointer; text-transform: uppercase; margin-top: 10px; box-shadow: 0 4px 12px rgba(128,0,32,0.25); }
        .btn-pay-now:hover { background-color: #650019; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    <div class="payment-card">
        <h2>Secure Checkout</h2>
        <p class="sub-desc">Total Amount to Pay: ₹3,999 INR</p>
        
        <!-- SECTION 1: CREDIT / DEBIT CARD DETAILS -->
        <div class="method-title">Option 1: Pay Via Card</div>
        
        <div class="field-group">
            <label>Cardholder Name</label>
            <asp:TextBox ID="txt_card_name" runat="server" placeholder="Enter name as on card"></asp:TextBox>
        </div>

        <div class="field-group">
            <label>Card Number</label>
            <asp:TextBox ID="txt_card_no" runat="server" placeholder="1234 5678 9101 1121" MaxLength="16"></asp:TextBox>
        </div>

        <div class="card-row-split">
            <div class="field-group">
                <label>Expiry Date</label>
                <asp:TextBox ID="txt_expiry" runat="server" placeholder="MM/YY" MaxLength="5"></asp:TextBox>
            </div>
            <div class="field-group">
                <label>CVV Code</label>
                <asp:TextBox ID="txt_cvv" runat="server" TextMode="Password" placeholder="123" MaxLength="3"></asp:TextBox>
            </div>
        </div>

        <!-- SECTION 2: UPI APP PAYMENTS (नया जुड़ा हुआ हिस्सा) -->
        <div class="method-title" style="margin-top: 20px;">Option 2: Pay Via UPI App</div>
        
        <!-- Radio Buttons Group for UPI Apps -->
        <div class="upi-apps-row">
            <label class="upi-option">
                <input type="radio" name="upi_app" value="GPay" checked="checked" /> 🟢 GPay
            </label>
            <label class="upi-option">
                <input type="radio" name="upi_app" value="PhonePe" /> 🔵 PhonePe
            </label>
            <label class="upi-option">
                <input type="radio" name="upi_app" value="Paytm" /> 🟤 Paytm
            </label>
        </div>

        <!-- Virtual Payment Address Input Box -->
        <div class="field-group">
            <label>Enter UPI ID / VPA</label>
            <asp:TextBox ID="txt_upi_id" runat="server" placeholder="username@okhdfcbank"></asp:TextBox>
        </div>

        <!-- Submit Button -->
        <asp:Button ID="btn_submit_payment" runat="server" Text="Pay & Confirm Booking" class="btn-pay-now" OnClick="btn_submit_payment_Click" />
    </div>
    </form>
</body>
</html>
