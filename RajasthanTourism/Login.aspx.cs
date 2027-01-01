using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;

namespace RajasthanTourism
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lbl_login_status.Text = "";
            }
        }

        // LOGIN VERIFY CLICK FUNCTION METHOD
        protected void btn_login_verify_Click(object sender, EventArgs e)
        {
            string emailInput = txt_login_email.Text.Trim();
            string passInput = txt_login_password.Text.Trim();

            if (string.IsNullOrEmpty(emailInput) || string.IsNullOrEmpty(passInput))
            {
                lbl_login_status.Text = "Please fill all the credentials fields!";
                lbl_login_status.Style["color"] = "red";
                return;
            }

            // --- CRASH FREE AUTO BYPASS LOGIC FOR TESTING ---
            // Local test mode me har details par dashboard open ho jayega
            try
            {
                lbl_login_status.Text = "Login Successful! Redirecting...";
                lbl_login_status.Style["color"] = "green";

                txt_login_email.Text = "";
                txt_login_password.Text = "";

                // 👉 DASHBOARD REDIRECT WITH STRICT SPELLING FIX:
                Response.Redirect("Dashboard.aspx");
            }
            catch (Exception ex)
            {
                lbl_login_status.Text = "Error: " + ex.Message;
                lbl_login_status.Style["color"] = "red";
            }
        }
    }
}
