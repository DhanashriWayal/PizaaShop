<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="PizzaShopPro.Pages.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h1 style="text-align: center; color: #ffd700; margin-bottom: 2rem;">CONTACT US</h1>
        
        <div class="pizza-grid">
            <div class="pizza-card">
                <h3>📍 Address</h3>
                <p>123 Pizza Street<br />New York, NY 10001</p>
            </div>
            
            <div class="pizza-card">
                <h3>📞 Phone</h3>
                <p>(555) 123-PIZZA</p>
            </div>
        </div>
    </div>
</asp:Content>