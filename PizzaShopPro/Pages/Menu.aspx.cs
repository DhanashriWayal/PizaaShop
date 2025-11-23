using System;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls; // Required for Button control
using System.Collections.Generic; // Required for List<string>

namespace PizzaShopPro.Pages
{
    public partial class Menu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void AddToCart_Click(object sender, EventArgs e)
        {
            Button button = (Button)sender;
            string pizzaName = button.CommandArgument;

            // Add to session cart
            List<string> cart = Session["Cart"] as List<string> ?? new List<string>();
            cart.Add(pizzaName);
            Session["Cart"] = cart;

            // Update cart count using the master page method
            UpdateCartCount();

            // Show confirmation
            ScriptManager.RegisterStartupScript(this, GetType(), "addToCart",
                $"alert('{pizzaName} added to cart!');", true);
        }

        private void UpdateCartCount()
        {
            List<string> cart = Session["Cart"] as List<string>;
            int count = cart?.Count ?? 0;

            // Update master page cart count
            SiteMaster master = this.Master as SiteMaster;
            if (master != null)
            {
                master.UpdateCartCount(count);
            }
        }
    }
}