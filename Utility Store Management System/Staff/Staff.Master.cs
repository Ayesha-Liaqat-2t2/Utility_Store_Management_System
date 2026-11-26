using System;
using System.Web.UI;

namespace Utility_Store_Management_System.Staff
{
    public partial class staff_staff_master : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnStaffLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            Response.Redirect("~/Staff/StaffLogin.aspx");
        }

    }
}