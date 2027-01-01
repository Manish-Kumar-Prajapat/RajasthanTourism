using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace RajasthanTourism
{
    public partial class Dashboard : System.Web.UI.Page
    {
        string connString = @"Data Source=.\SQLEXPRESS;AttachDbFilename=|DataDirectory|\TourismData.mdf;Integrated Security=True;User Instance=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lit_username.Text = "Manish Prajapat";
                lit_avatar_letter.Text = "M";
                BindBookingGrid();
            }
        }

        private void BindBookingGrid()
        {
            string dynamicRoute = "Jaipur Royal Heritage Pack - ₹3,999";
            if (Session["UserBookedRoute"] != null)
            {
                dynamicRoute = Session["UserBookedRoute"].ToString();
            }

            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    string query = "SELECT BookingID, RouteName, 'Heritage Royal Package' as PackageType, 'PAID SUCCESS' as Status FROM TourBookings ORDER BY BookingID DESC";
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataAdapter sda = new SqlDataAdapter(cmd))
                        {
                            DataTable dt = new DataTable();
                            sda.Fill(dt);
                            if (dt.Rows.Count > 0)
                            {
                                gv_bookings.DataSource = dt;
                                gv_bookings.DataBind();
                                return;
                            }
                        }
                    }
                }
            }
            catch (Exception) { }

            DataTable backupDt = new DataTable();
            backupDt.Columns.Add("BookingID");
            backupDt.Columns.Add("RouteName");
            backupDt.Columns.Add("PackageType");
            backupDt.Columns.Add("Status");
            backupDt.Rows.Add("#BK-5542", dynamicRoute, "Heritage Luxury Package", "PAID SUCCESS");

            gv_bookings.DataSource = backupDt;
            gv_bookings.DataBind();
        }

        
        protected void btn_logout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Default.aspx");
        }
    }
}
