
using System;
using System.Web;
using System.Web.UI;

namespace Utility_Store_Management_System.Admin
{
    public partial class AdminMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["AdminID"] == null)
            {
                Response.Redirect("~/Admin/AdminLogin.aspx");
                return;
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Remove("AdminID");
            Session.Remove("AdminEmail");
            Session.Abandon();

            Response.Redirect("~/Admin/AdminLogin.aspx");
        }
    }
}
