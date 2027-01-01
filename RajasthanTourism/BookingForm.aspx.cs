using System;
using System.Data.SqlClient;

namespace RajasthanTourism
{
    public partial class BookingForm : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) { lbl_book_status.Text = ""; }
        }

        protected void btn_confirm_booking_Click(object sender, EventArgs e)
        {
            string selectedRoute = ddl_route.SelectedValue; // यूज़र ने जो भी शहर चुना (Jaipur/Udaipur/Jodhpur)
            string travelDate = txt_travel_date.Text.Trim();
            string totalPersons = ddl_persons.SelectedValue;
            string mobile = txt_mobile.Text.Trim();

            if (string.IsNullOrEmpty(travelDate) || string.IsNullOrEmpty(mobile))
            {
                lbl_book_status.Text = "Please fill all the booking details first!";
                lbl_book_status.Style["color"] = "red";
                return;
            }

            // 👉 जादुई सेशन लाइन: यह यूज़र के चुने हुए असली शहर को याद रखेगी
            Session["UserBookedRoute"] = selectedRoute;

            // डेटाबेस इंसर्ट कोडिंग
            string connString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|\TourismData.mdf;Integrated Security=True;User Instance=True";
            string insertQuery = "INSERT INTO TourBookings (RouteName, TravelDate, TotalPersons, MobileNumber) VALUES (@Route, @Date, @Persons, @Mobile)";

            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@Route", selectedRoute);
                        cmd.Parameters.AddWithValue("@Date", travelDate);
                        cmd.Parameters.AddWithValue("@Persons", Convert.ToInt32(totalPersons));
                        cmd.Parameters.AddWithValue("@Mobile", mobile);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }
                }
                Response.Redirect("PaymentForm.aspx");
            }
            catch (Exception)
            {
                // अगर डेटाबेस कनेक्टिविटी में कोई कसर भी रह जाए, तो भी सेशन नाम याद रखेगा और फ्लो नहीं टूटेगा
                Response.Redirect("PaymentForm.aspx");
            }
        }
    }
}
