<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="PizzaShopPro.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <section class="hero">
        <h2>PREMIUM ARTISAN PIZZAS</h2>
        <p>Handcrafted with authentic ingredients & baked to perfection in our stone-fired ovens</p>
        <asp:HyperLink ID="hlOrder" runat="server" NavigateUrl="~/Pages/Order.aspx" CssClass="btn">ORDER NOW 🚀</asp:HyperLink>
    </section>
    
    <div class="container">
        <!-- Special Offer -->
        <div class="special-offer">
            🎉 SPECIAL OFFER: Get 20% OFF on your first order! Use code: PIZZA20 🎉
        </div>

        <section class="features">
            <h2 style="text-align: center; color: #ffd700; margin-bottom: 2rem; font-size: 2.5rem;">WHY CHOOSE MARIO'S?</h2>
            <div class="pizza-grid">
                <div class="pizza-card">
                    <h3>🔥 Stone-Fired</h3>
                    <p>Authentic brick oven pizzas with perfect crust</p>
                </div>
                <div class="pizza-card">
                    <h3>🌱 Fresh Ingredients</h3>
                    <p>Daily sourced vegetables & premium meats</p>
                </div>
                <div class="pizza-card">
                    <h3>🚀 30-Min Delivery</h3>
                    <p>Hot & fresh pizza at your doorstep</p>
                </div>
                <div class="pizza-card">
                    <h3>💰 Best Value</h3>
                    <p>Premium quality at unbeatable prices</p>
                </div>
            </div>
        </section>

        <!-- Featured Pizzas -->
        <section style="margin-top: 4rem;">
            <h2 style="text-align: center; color: #ffd700; margin-bottom: 2rem; font-size: 2.5rem;">BESTSELLERS</h2>
            <div class="pizza-grid">
                <div class="pizza-card">
                    <img src="https://images.unsplash.com/photo-1604068549290-dea0e4a305ca?w=400&h=300&fit=crop" alt="Truffle Mushroom" />
                    <h3>Truffle Mushroom</h3>
                    <div class="rating">⭐⭐⭐⭐⭐ (4.9)</div>
                    <p class="description">Wild mushrooms, truffle oil, mozzarella, fresh herbs</p>
                    <div class="price">₹399</div>
                </div>
                
                <div class="pizza-card">
                    <img src="https://images.unsplash.com/photo-1628840042765-356cda07504e?w=400&h=300&fit=crop" alt="Spicy Diavola" />
                    <h3>Spicy Diavola</h3>
                    <div class="rating">⭐⭐⭐⭐⭐ (4.8)</div>
                    <p class="description">Spicy salami, chili flakes, mozzarella, basil</p>
                    <div class="price">₹359</div>
                </div>
                
                <div class="pizza-card">
                    <img src="https://images.unsplash.com/photo-1595708684082-a173bb3a06c5?w=400&h=300&fit=crop" alt="BBQ Chicken" />
                    <h3>BBQ Chicken</h3>
                    <div class="rating">⭐⭐⭐⭐⭐ (4.7)</div>
                    <p class="description">Grilled chicken, BBQ sauce, red onions, cilantro</p>
                    <div class="price">₹499</div>
                </div>
            </div>
        </section>
    </div>
</asp:Content>