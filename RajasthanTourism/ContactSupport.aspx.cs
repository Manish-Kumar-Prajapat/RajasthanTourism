using System;

namespace RajasthanTourism
{
    public partial class ContactSupport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lbl_contact_status.Text = "";
            }
        }

        protected void btn_submit_contact_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(txt_contact_name.Text) || string.IsNullOrEmpty(txt_contact_email.Text) || string.IsNullOrEmpty(txt_contact_msg.Text))
            {
                lbl_contact_status.Text = "All inquiry fields are mandatory!";
                lbl_contact_status.Style["color"] = "red";
                return;
            }

            // संदेश सफल होने का शशांक संदेश
            lbl_contact_status.Text = "Thank you! Message sent to Tourism Admin successfully.";
            lbl_contact_status.Style["color"] = "green";

            // फॉर्म को रीसेट करना
            txt_contact_name.Text = "";
            txt_contact_email.Text = "";
            txt_contact_msg.Text = "";
        }
    }
}
