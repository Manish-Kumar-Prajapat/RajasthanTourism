<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SuccessPage.aspx.cs" Inherits="RajasthanTourism.SuccessPage" %>

<!DOCTYPE html>
<html lang="en">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Booking Confirmed Successfully</title>
    <style type="text/css">
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', sans-serif; }
        body { background-color: #FAF6F0; height: 100vh; display: flex; justify-content: center; align-items: center; }
        
        /* Printable Area Wrapper */
        .success-box { background: #ffffff; padding: 40px; border-radius: 14px; box-shadow: 0 10px 30px rgba(0,0,0,0.05); border: 1px solid #EAE0D5; text-align: center; width: 480px; }
        .success-icon { font-size: 65px; color: #2ebd7f; margin-bottom: 12px; }
        .success-box h2 { color: #800020; font-family: 'Georgia', serif; font-size: 30px; margin-bottom: 10px; }
        .success-box p { color: #555; font-size: 15px; margin-bottom: 25px; line-height: 1.5; }
        
        /* Receipt Table Style */
        .receipt-details { background-color: #fcfbfa; border: 2px dashed #D4AF37; border-radius: 8px; padding: 20px; text-align: left; margin-bottom: 25px; }
        .receipt-row { display: flex; justify-content: space-between; margin-bottom: 10px; font-size: 14px; }
        .receipt-row .label { color: #777; font-weight: bold; }
        .receipt-row .value { color: #111; font-weight: bold; }
        
        /* Control Buttons Container */
        .action-buttons-group { display: flex; flex-direction: column; gap: 12px; width: 100%; }
        
        /* Shahi PDF Download Button */
        .btn-download-pdf { width: 100%; background-color: #D4AF37; color: #111; border: none; padding: 12px; font-size: 15px; font-weight: bold; border-radius: 6px; cursor: pointer; text-transform: uppercase; box-shadow: 0 4px 10px rgba(212,175,55,0.2); }
        .btn-download-pdf:hover { background-color: #c4a030; }
        
        .btn-go-dash { width: 100%; background-color: #800020; color: #fff; border: none; padding: 12px; font-size: 15px; font-weight: bold; border-radius: 6px; cursor: pointer; text-transform: uppercase; text-decoration: none; display: inline-block; box-shadow: 0 4px 10px rgba(128,0,32,0.2); }
        .btn-go-dash:hover { background-color: #650019; }

        /* --- PRINT CSS CONFIGURATION (यह प्रिंट करते समय बटनों को छुपा देगा ताकी रसीद साफ़ आए) --- */
        @media print {
            body { background: #fff; }
            .success-box { box-shadow: none; border: none; padding: 0; width: 100%; }
            .action-buttons-group { display: none !important; } /* बटन्स पीडीएफ में नहीं दिखेंगे */
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
    
    <!-- यह पूरा बॉक्स पीडीएफ बनकर डाउनलोड होगा -->
    <div class="success-box">
        <div class="success-icon">✔</div>
        <h2>Booking Confirmed!</h2>
        <p>Padharo Mhare Desh. Your royal heritage tour package has been approved.</p>
        
        <!-- Digital Receipt Details -->
        <div class="receipt-details" id="printableReceipt">
            <div class="receipt-row"><span class="label">Transaction ID:</span><span class="value">TXN-90823471</span></div>
            <div class="receipt-row"><span class="label">Package Name:</span><span class="value">Rajasthan Royal Plan</span></div>
            <div class="receipt-row"><span class="label">Fare Amount:</span><span class="value" style="color:#2ebd7f;">₹3,999 INR (PAID)</span></div>
            <div class="receipt-row"><span class="label">Verification:</span><span class="value">Official Tour Locked</span></div>
        </div>

        <!-- Buttons Controls -->
        <div class="action-buttons-group">
            <!-- यह जादुई जावास्क्रिप्ट बटन है जो सीधे पीडीएफ डाउनलोड विंडो खोलेगा -->
            <button type="button" class="btn-download-pdf" onclick="window.print()">📥 Download PDF Receipt</button>
            
            <a href="Dashboard.aspx" class="btn-go-dash">Go To My Dashboard</a>
        </div>
    </div>
    
    </form>
</body>
</html>
