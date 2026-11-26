using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace Utility_Store_Management_System
{
    public partial class OrderConfirmation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["LastOrderID"] == null)
                {
                    Response.Redirect("Home.aspx");
                    return;
                }

                lblOrderID.Text =
                    "#" + Session["LastOrderID"].ToString();
            }
        }
    }
}