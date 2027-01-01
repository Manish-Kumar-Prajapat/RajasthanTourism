using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace RajasthanTourism
{
    public partial class PaymentForm : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        // --- STEP 5 POINT 2 CODE PLACED HERE ---
        // Payment Button par click hote hi browser user ko Success Receipt page par bhej dega
        protected void btn_submit_payment_Click(object sender, EventArgs e)
        {
            Response.Redirect("SuccessPage.aspx");
        }
    }
}
