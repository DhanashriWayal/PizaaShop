using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PizzaShopPro.Pages
{
    public partial class Tracking : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnTrack_Click(object sender, EventArgs e)
        {
            try
            {
                if (!string.IsNullOrEmpty(txtOrderNumber.Text))
                {
                    pnlTracking.Visible = true;
                    lblOrderNum.Text = txtOrderNumber.Text;
                    lblStatus.Text = "🚗 Out for Delivery";
                    lblDeliveryTime.Text = DateTime.Now.AddMinutes(15).ToString("hh:mm tt");
                }
                else
                {
                    // Show error if order number is empty
                    ScriptManager.RegisterStartupScript(this, GetType(), "showAlert",
                        "alert('Please enter an order number to track.');", true);
                }
            }
            catch (Exception ex)
            {
                // Handle any errors
                ScriptManager.RegisterStartupScript(this, GetType(), "showError",
                    $"alert('Error tracking order: {ex.Message}');", true);
            }
        }
    }
}