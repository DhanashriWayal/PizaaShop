using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Text.RegularExpressions;

namespace PizzaShopPro.Pages
{
    public partial class Order : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CalculateTotal(sender, e);
            }
        }

        protected void CalculateTotal(object sender, EventArgs e)
        {
            try
            {
                // Validate quantity first
                if (!ValidateQuantity())
                    return;

                decimal basePrice = decimal.Parse(ddlPizzaType.SelectedValue);
                decimal sizePrice = decimal.Parse(rblSize.SelectedValue);
                decimal crustPrice = decimal.Parse(rblCrust.SelectedValue);

                decimal toppingsPrice = 0;
                foreach (ListItem item in cblToppings.Items)
                {
                    if (item.Selected)
                        toppingsPrice += decimal.Parse(item.Value);
                }

                int quantity = GetValidatedQuantity();
                if (quantity <= 0)
                {
                    quantity = 1;
                    txtQuantity.Text = "1";
                }

                decimal subtotal = (basePrice + sizePrice + crustPrice + toppingsPrice) * quantity;
                decimal tax = subtotal * 0.05m; // 5% GST
                decimal deliveryFee = 30m; // ₹30 delivery fee
                decimal total = subtotal + tax + deliveryFee;

                // Update labels with Indian Rupees symbol
                lblBasePrice.Text = $"₹{basePrice:F0}";
                lblSizePrice.Text = $"₹{sizePrice:F0}";
                lblCrustPrice.Text = $"₹{crustPrice:F0}";
                lblToppingsPrice.Text = $"₹{toppingsPrice:F0}";
                lblSubtotal.Text = $"₹{subtotal:F0}";
                lblTax.Text = $"₹{tax:F0}";
                lblDelivery.Text = $"₹{deliveryFee:F0}";
                lblTotal.Text = $"₹{total:F0}";
            }
            catch (Exception ex)
            {
                lblOrderStatus.Text = $"<div style='color: #ff6b6b; background: #2d2d2d; padding: 1rem; border-radius: 8px;'>Error calculating total: {ex.Message}</div>";
            }
        }

        protected void btnSubmitOrder_Click(object sender, EventArgs e)
        {
            try
            {
                // Validate all fields
                if (!ValidateAllFields())
                    return;

                // Calculate final total
                CalculateTotal(sender, e);
                decimal total = decimal.Parse(lblTotal.Text.Replace("₹", ""));

                // Generate order confirmation
                string orderDetails = $@"
                    <div class='order-summary' style='background: linear-gradient(145deg, #1a3a1a, #2d5a2d); border-color: #4CAF50;'>
                        <h3 style='color: #4CAF50;'>🎉 ORDER CONFIRMED!</h3>
                        <div style='margin: 1rem 0;'>
                            <p><strong>Order #:</strong> {DateTime.Now:yyyyMMddHHmmss}</p>
                            <p><strong>Pizza:</strong> {ddlPizzaType.SelectedItem.Text.Split('-')[0].Trim()}</p>
                            <p><strong>Size:</strong> {rblSize.SelectedItem.Text.Split('(')[0].Trim()}</p>
                            <p><strong>Crust:</strong> {rblCrust.SelectedItem.Text.Split('(')[0].Trim()}</p>
                            <p><strong>Quantity:</strong> {GetValidatedQuantity()}</p>
                            <p><strong>Toppings:</strong> {GetSelectedToppings()}</p>
                            <p><strong>Special Instructions:</strong> {(string.IsNullOrEmpty(txtInstructions.Text) ? "None" : txtInstructions.Text)}</p>
                            <p><strong>Delivery to:</strong> {txtAddress.Text}</p>
                            <p><strong>Mobile:</strong> {txtPhone.Text}</p>
                            <hr style='border-color: #4CAF50; margin: 1rem 0;' />
                            <p style='font-size: 1.3rem; font-weight: bold; color: #4CAF50;'>Total Amount: ₹{total:F0}</p>
                            <p style='margin-top: 1rem;'>⏰ Estimated delivery: 25-35 minutes</p>
                            <p>📱 We'll send WhatsApp updates to your mobile</p>
                        </div>
                    </div>";

                lblOrderStatus.Text = orderDetails;
            }
            catch (Exception ex)
            {
                lblOrderStatus.Text = $"<div style='color: #ff6b6b; background: #2d2d2d; padding: 1rem; border-radius: 8px;'>Error processing order: {ex.Message}</div>";
            }
        }

        private bool ValidateAllFields()
        {
            // Validate Mobile Number
            if (!ValidateMobileNumber(txtPhone.Text.Trim()))
            {
                lblOrderStatus.Text = "<div style='color: #ff6b6b; background: #2d2d2d; padding: 1rem; border-radius: 8px;'>Please enter a valid 10-digit mobile number starting with 6-9.</div>";
                return false;
            }

            // Validate Address
            if (string.IsNullOrEmpty(txtAddress.Text.Trim()))
            {
                lblOrderStatus.Text = "<div style='color: #ff6b6b; background: #2d2d2d; padding: 1rem; border-radius: 8px;'>Please enter your delivery address.</div>";
                return false;
            }

            // Validate Quantity
            if (!ValidateQuantity())
            {
                return false;
            }

            return true;
        }

        private bool ValidateMobileNumber(string mobile)
        {
            // Validate exactly 10 digits - any digits allowed
            return Regex.IsMatch(mobile, @"^\d{10}$");
        }

        private bool ValidateQuantity()
        {
            int quantity = GetValidatedQuantity();
            if (quantity <= 0 || quantity > 10)
            {
                lblOrderStatus.Text = "<div style='color: #ff6b6b; background: #2d2d2d; padding: 1rem; border-radius: 8px;'>Please enter a valid quantity between 1 and 10.</div>";
                txtQuantity.Text = "1";
                CalculateTotal(null, null);
                return false;
            }
            return true;
        }

        private int GetValidatedQuantity()
        {
            if (int.TryParse(txtQuantity.Text, out int quantity) && quantity > 0 && quantity <= 10)
            {
                return quantity;
            }
            return 1; // Default to 1 if invalid
        }

        private string GetSelectedToppings()
        {
            StringBuilder toppings = new StringBuilder();
            foreach (ListItem item in cblToppings.Items)
            {
                if (item.Selected)
                {
                    if (toppings.Length > 0) toppings.Append(", ");
                    toppings.Append(item.Text);
                }
            }
            return toppings.Length > 0 ? toppings.ToString() : "None";
        }
    }
}