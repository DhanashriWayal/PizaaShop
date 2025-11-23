<%@ Page Title="Order" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Order.aspx.cs" Inherits="PizzaShopPro.Pages.Order" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h1 style="text-align: center; color: #ffd700; margin-bottom: 2rem;">BUILD YOUR PIZZA</h1>
        
        <div style="display: grid; grid-template-columns: 2fr 1fr; gap: 3rem;">
            <!-- Left Column - Order Form -->
            <div>
                <!-- Pizza Selection -->
                <div class="form-group">
                    <label>🍕 Select Pizza Type:</label>
                    <asp:DropDownList ID="ddlPizzaType" runat="server" CssClass="form-control" AutoPostBack="true" OnSelectedIndexChanged="CalculateTotal">
                        <asp:ListItem Text="Margherita Classica - ₹399" Value="399"></asp:ListItem>
                        <asp:ListItem Text="Vegetarian Supreme - ₹449" Value="449"></asp:ListItem>
                        <asp:ListItem Text="Truffle Mushroom - ₹499" Value="499"></asp:ListItem>
                        <asp:ListItem Text="Pepperoni Supreme - ₹479" Value="479"></asp:ListItem>
                        <asp:ListItem Text="BBQ Chicken - ₹499" Value="499"></asp:ListItem>
                        <asp:ListItem Text="Meat Lovers - ₹529" Value="529"></asp:ListItem>
                        <asp:ListItem Text="Hawaiian Paradise - ₹449" Value="449"></asp:ListItem>
                        <asp:ListItem Text="Spicy Diavola - ₹479" Value="479"></asp:ListItem>
                        <asp:ListItem Text="Quattro Formaggi - ₹499" Value="499"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <!-- Size Selection -->
                <div class="form-group">
                    <label>📏 Pizza Size:</label>
                    <div class="radio-group">
                        <asp:RadioButtonList ID="rblSize" runat="server" RepeatDirection="Horizontal" AutoPostBack="true" OnSelectedIndexChanged="CalculateTotal">
                            <asp:ListItem Text="Regular (+₹0)" Value="0" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Medium (+₹80)" Value="80"></asp:ListItem>
                            <asp:ListItem Text="Large (+₹150)" Value="150"></asp:ListItem>
                            <asp:ListItem Text="X-Large (+₹220)" Value="220"></asp:ListItem>
                        </asp:RadioButtonList>
                    </div>
                </div>

                <!-- Crust Type -->
                <div class="form-group">
                    <label>🥖 Crust Type:</label>
                    <div class="radio-group">
                        <asp:RadioButtonList ID="rblCrust" runat="server" RepeatDirection="Horizontal" AutoPostBack="true" OnSelectedIndexChanged="CalculateTotal">
                            <asp:ListItem Text="Classic Hand-Tossed" Value="0" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Thin Crust" Value="0"></asp:ListItem>
                            <asp:ListItem Text="Cheese Burst (+₹60)" Value="60"></asp:ListItem>
                            <asp:ListItem Text="Wheat Thin Crust (+₹40)" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Gluten-Free (+₹80)" Value="80"></asp:ListItem>
                        </asp:RadioButtonList>
                    </div>
                </div>

                <!-- Toppings -->
                <div class="form-group">
                    <label>🎯 Extra Toppings (₹40 each):</label>
                    <div class="checkbox-group">
                        <asp:CheckBoxList ID="cblToppings" runat="server" RepeatColumns="2" AutoPostBack="true" OnSelectedIndexChanged="CalculateTotal">
                            <asp:ListItem Text="Extra Cheese" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Mushrooms" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Olives" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Bell Peppers" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Onions" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Tomatoes" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Pineapple" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Jalapeños" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Sweet Corn" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Paneer" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Pepperoni" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Sausage" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Bacon" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Chicken" Value="40"></asp:ListItem>
                            <asp:ListItem Text="BBQ Chicken" Value="40"></asp:ListItem>
                            <asp:ListItem Text="Capsicum" Value="40"></asp:ListItem>
                        </asp:CheckBoxList>
                    </div>
                </div>

                <!-- Quantity -->
                <div class="form-group">
                    <label>🔢 Quantity:</label>
                    <asp:TextBox ID="txtQuantity" runat="server" TextMode="Number" CssClass="form-control" 
                        Text="1" Min="1" Max="10" AutoPostBack="true" OnTextChanged="CalculateTotal"></asp:TextBox>
                    <small style="color: #ff6b6b; display: block;">Please enter quantity between 1-10</small>
                </div>

                <!-- Special Instructions -->
                <div class="form-group">
                    <label>📝 Special Instructions:</label>
                    <asp:TextBox ID="txtInstructions" runat="server" TextMode="MultiLine" Rows="3" 
                        CssClass="form-control" placeholder="Any special requests or cooking instructions..."></asp:TextBox>
                </div>
            </div>

            <!-- Right Column - Order Summary -->
            <div>
                <div class="order-summary">
                    <h3>🛒 ORDER SUMMARY</h3>
                    <div style="margin: 1rem 0;">
                        <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;">
                            <span>Base Price:</span>
                            <span><asp:Label ID="lblBasePrice" runat="server" Text="₹399"></asp:Label></span>
                        </div>
                        <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;">
                            <span>Size Upgrade:</span>
                            <span><asp:Label ID="lblSizePrice" runat="server" Text="₹0"></asp:Label></span>
                        </div>
                        <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;">
                            <span>Crust Upgrade:</span>
                            <span><asp:Label ID="lblCrustPrice" runat="server" Text="₹0"></asp:Label></span>
                        </div>
                        <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;">
                            <span>Toppings:</span>
                            <span><asp:Label ID="lblToppingsPrice" runat="server" Text="₹0"></asp:Label></span>
                        </div>
                        <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem; font-weight: bold;">
                            <span>Subtotal:</span>
                            <span><asp:Label ID="lblSubtotal" runat="server" Text="₹399"></asp:Label></span>
                        </div>
                        <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;">
                            <span>GST (5%):</span>
                            <span><asp:Label ID="lblTax" runat="server" Text="₹20"></asp:Label></span>
                        </div>
                        <div style="display: flex; justify-content: space-between; margin-bottom: 0.5rem;">
                            <span>Delivery Fee:</span>
                            <span><asp:Label ID="lblDelivery" runat="server" Text="₹30"></asp:Label></span>
                        </div>
                        <hr style="border-color: #ff6b35; margin: 1rem 0;" />
                        <div style="display: flex; justify-content: space-between; font-size: 1.2rem; font-weight: bold; color: #ffd700;">
                            <span>TOTAL:</span>
                            <span><asp:Label ID="lblTotal" runat="server" Text="₹449"></asp:Label></span>
                        </div>
                    </div>

                    <!-- Customer Information -->
                    <div class="form-group">
                        <label>📞 Mobile Number:</label>
                        <asp:TextBox ID="txtPhone" runat="server" TextMode="Phone" CssClass="form-control" 
                            placeholder="Enter 10-digit mobile number" MaxLength="10"></asp:TextBox>
                        <small style="color: #ff6b6b; display: block;">Please enter 10-digit mobile number</small>
                    </div>

                    <div class="form-group">
                        <label>🏠 Delivery Address:</label>
                        <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" Rows="3" 
                            CssClass="form-control" placeholder="Enter your complete delivery address..."></asp:TextBox>
                        <small style="color: #ff6b6b; display: block;">Delivery address is required</small>
                    </div>

                    <asp:Button ID="btnSubmitOrder" runat="server" Text="🚀 PLACE ORDER & PAY" 
                        CssClass="btn" OnClick="btnSubmitOrder_Click" style="width: 100%; font-size: 1.1rem;" />
                </div>
            </div>
        </div>

        <asp:Label ID="lblOrderStatus" runat="server" Text=""></asp:Label>
    </div>
</asp:Content>