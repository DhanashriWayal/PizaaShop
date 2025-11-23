using System;
using System.Web.UI;
using System.Web.UI.HtmlControls;

namespace PizzaShopPro
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UpdateCartCount();
            }
        }

        public void UpdateCartCount(int? count = null)
        {
            // Find the cartCount span using FindControl
            HtmlGenericControl cartCountSpan = FindControl("cartCount") as HtmlGenericControl;

            if (cartCountSpan != null)
            {
                if (count.HasValue)
                {
                    cartCountSpan.InnerText = count.Value.ToString();
                }
                else
                {
                    var cart = Session["Cart"] as System.Collections.Generic.List<string>;
                    cartCountSpan.InnerText = (cart?.Count ?? 0).ToString();
                }
            }
        }
    }
}