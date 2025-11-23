<%@ Page Title="Menu" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Menu.aspx.cs" Inherits="PizzaShopPro.Pages.Menu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h1 style="text-align: center; color: #ffd700; margin-bottom: 2rem; font-size: 3rem;">OUR PREMIUM MENU</h1>
        
        <!-- Vegetarian Pizzas -->
        <h2 style="color: #ff6b35; margin: 3rem 0 1rem 0; border-bottom: 2px solid #ff6b35; padding-bottom: 0.5rem;">🍃 VEGETARIAN DELIGHTS</h2>
        <div class="pizza-grid">
            <div class="pizza-card">
                <img src="https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400&h=300&fit=crop" alt="Margherita Classica" />
                <h3>Margherita Classica</h3>
                <div class="rating">⭐⭐⭐⭐⭐ (4.9)</div>
                <p class="description">San Marzano tomatoes, fresh mozzarella, basil, extra virgin olive oil</p>
                <div class="price">₹349</div>
                <asp:Button ID="btnMargherita" runat="server" Text="Add to Cart" CssClass="btn" OnClick="AddToCart_Click" CommandArgument="Margherita Classica" />
            </div>
            
            <div class="pizza-card">
                <img src="https://images.unsplash.com/photo-1593560708920-61dd98c46a4e?w=400&h=300&fit=crop" alt="Vegetarian Supreme" />
                <h3>Vegetarian Supreme</h3>
                <div class="rating">⭐⭐⭐⭐⭐ (4.8)</div>
                <p class="description">Bell peppers, mushrooms, olives, onions, tomatoes, mozzarella</p>
                <div class="price">₹399</div>
                <asp:Button ID="btnVegSupreme" runat="server" Text="Add to Cart" CssClass="btn" OnClick="AddToCart_Click" CommandArgument="Vegetarian Supreme" />
            </div>
            
            <div class="pizza-card">
                <img src="https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400&h=300&fit=crop" alt="Truffle Mushroom" />
                <h3>Truffle Mushroom</h3>
                <div class="rating">⭐⭐⭐⭐⭐ (4.9)</div>
                <p class="description">Wild mushrooms, truffle oil, rosemary, garlic, mozzarella</p>
                <div class="price">₹499</div>
                <asp:Button ID="btnTruffle" runat="server" Text="Add to Cart" CssClass="btn" OnClick="AddToCart_Click" CommandArgument="Truffle Mushroom" />
            </div>
        </div>

        <!-- Meat Lovers -->
        <h2 style="color: #ff6b35; margin: 3rem 0 1rem 0; border-bottom: 2px solid #ff6b35; padding-bottom: 0.5rem;">🍖 MEAT LOVERS</h2>
        <div class="pizza-grid">
            <div class="pizza-card">
                <img src="https://images.unsplash.com/photo-1628840042765-356cda07504e?w=400&h=300&fit=crop" alt="Pepperoni Supreme" />
                <h3>Pepperoni Supreme</h3>
                <div class="rating">⭐⭐⭐⭐⭐ (4.9)</div>
                <p class="description">Double pepperoni, mozzarella, parmesan, organic tomato sauce</p>
                <div class="price">₹399</div>
                <asp:Button ID="btnPepperoni" runat="server" Text="Add to Cart" CssClass="btn" OnClick="AddToCart_Click" CommandArgument="Pepperoni Supreme" />
            </div>
            
            <div class="pizza-card">
                <img src="https://images.unsplash.com/photo-1595708684082-a173bb3a06c5?w=400&h=300&fit=crop" alt="BBQ Chicken" />
                <h3>BBQ Chicken</h3>
                <div class="rating">⭐⭐⭐⭐⭐ (4.8)</div>
                <p class="description">Grilled chicken, BBQ sauce, red onions, cilantro, mozzarella</p>
                <div class="price">₹479</div>
                <asp:Button ID="btnBBQ" runat="server" Text="Add to Cart" CssClass="btn" OnClick="AddToCart_Click" CommandArgument="BBQ Chicken" />
            </div>
            
            <div class="pizza-card">
    <img src="https://images.unsplash.com/photo-1601924582970-9238bcb495d9?w=400&h=300&fit=crop" alt="Meat Lovers" />
    <h3>Meat Lovers</h3>
    <div class="rating">⭐⭐⭐⭐⭐ (4.9)</div>
    <p class="description">Pepperoni, ham, sausage, bacon, ground beef, mozzarella</p>
    <div class="price">₹599</div>
    <asp:Button ID="btnMeatLovers" runat="server" Text="Add to Cart" CssClass="btn" OnClick="AddToCart_Click" CommandArgument="Meat Lovers" />
</div>
        </div>

        <!-- Specialty Pizzas -->
        <h2 style="color: #ff6b35; margin: 3rem 0 1rem 0; border-bottom: 2px solid #ff6b35; padding-bottom: 0.5rem;">🌟 SPECIALTY PIZZAS</h2>
        <div class="pizza-grid">
           <div class="pizza-card">
    <img src="https://images.unsplash.com/photo-1604382355076-af4b0eb60143?w=400&h=300&fit=crop" alt="Hawaiian Paradise" />
    <h3>Hawaiian Paradise</h3>
    <div class="rating">⭐⭐⭐⭐ (4.5)</div>
    <p class="description">Ham, pineapple, mozzarella, tomato sauce</p>
    <div class="price">₹399</div>
    <asp:Button ID="btnHawaiian" runat="server" Text="Add to Cart" CssClass="btn" OnClick="AddToCart_Click" CommandArgument="Hawaiian Paradise" />
</div>
            
            <div class="pizza-card">
                <img src="https://images.unsplash.com/photo-1593560708920-61dd98c46a4e?w=400&h=300&fit=crop" alt="Spicy Diavola" />
                <h3>Spicy Diavola</h3>
                <div class="rating">⭐⭐⭐⭐⭐ (4.7)</div>
                <p class="description">Spicy salami, chili flakes, mozzarella, basil</p>
                <div class="price">₹399</div>
                <asp:Button ID="btnDiavola" runat="server" Text="Add to Cart" CssClass="btn" OnClick="AddToCart_Click" CommandArgument="Spicy Diavola" />
            </div>
            
            <div class="pizza-card">
                <img src="https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=400&h=300&fit=crop" alt="Quattro Formaggi" />
                <h3>Quattro Formaggi</h3>
                <div class="rating">⭐⭐⭐⭐⭐ (4.8)</div>
                <p class="description">Mozzarella, gorgonzola, parmesan, ricotta cheeses</p>
                <div class="price">₹499</div>
                <asp:Button ID="btnQuattro" runat="server" Text="Add to Cart" CssClass="btn" OnClick="AddToCart_Click" CommandArgument="Quattro Formaggi" />
            </div>
        </div>
    </div>
</asp:Content>