<%@ Page Title="Track Order" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Tracking.aspx.cs" Inherits="PizzaShopPro.Pages.Tracking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <h1 style="text-align: center; color: #ffd700; margin-bottom: 2rem;">TRACK YOUR ORDER</h1>
        
        <div class="pizza-card" style="max-width: 600px; margin: 0 auto;">
            <div class="form-group">
                <label>🔍 Enter Order Number:</label>
                <asp:TextBox ID="txtOrderNumber" runat="server" CssClass="form-control" 
                    placeholder="e.g., 20241201143025"></asp:TextBox>
            </div>
            <asp:Button ID="btnTrack" runat="server" Text="Track Order" CssClass="btn" OnClick="btnTrack_Click" />
            
            <asp:Panel ID="pnlTracking" runat="server" Visible="false" style="margin-top: 2rem;">
                <div style="text-align: center;">
                    <h3 style="color: #ffd700;">Order Status: <asp:Label ID="lblStatus" runat="server" Text=""></asp:Label></h3>
                    
                    <!-- Tracking Timeline -->
                    <div style="display: flex; justify-content: space-between; align-items: center; margin: 2rem 0; position: relative;">
                        <div style="text-align: center;">
                            <div style="width: 30px; height: 30px; background: #ff6b35; border-radius: 50%; margin: 0 auto 0.5rem;"></div>
                            <div>Order Received</div>
                        </div>
                        <div style="text-align: center;">
                            <div style="width: 30px; height: 30px; background: #ff6b35; border-radius: 50%; margin: 0 auto 0.5rem;"></div>
                            <div>Preparing</div>
                        </div>
                        <div style="text-align: center;">
                            <div style="width: 30px; height: 30px; background: #ff6b35; border-radius: 50%; margin: 0 auto 0.5rem;"></div>
                            <div>Baking</div>
                        </div>
                        <div style="text-align: center;">
                            <div style="width: 30px; height: 30px; background: #ff6b35; border-radius: 50%; margin: 0 auto 0.5rem;"></div>
                            <div>Quality Check</div>
                        </div>
                        <div style="text-align: center;">
                            <div style="width: 30px; height: 30px; background: #ff6b35; border-radius: 50%; margin: 0 auto 0.5rem;"></div>
                            <div>Out for Delivery</div>
                        </div>
                        <div style="text-align: center;">
                            <div style="width: 30px; height: 30px; background: #333; border-radius: 50%; margin: 0 auto 0.5rem;"></div>
                            <div>Delivered</div>
                        </div>
                    </div>
                    
                    <div class="pizza-card" style="background: linear-gradient(145deg, #1a3a1a, #2d5a2d);">
                        <h4 style="color: #4CAF50;">Order Details</h4>
                        <p><strong>Order #:</strong> <asp:Label ID="lblOrderNum" runat="server" Text=""></asp:Label></p>
                        <p><strong>Estimated Delivery:</strong> <asp:Label ID="lblDeliveryTime" runat="server" Text=""></asp:Label></p>
                        <p><strong>Driver:</strong> Mario Rossi 🚗</p>
                        <p><strong>Contact:</strong> (555) 123-4567</p>
                    </div>
                </div>
            </asp:Panel>
        </div>
    </div>
</asp:Content>