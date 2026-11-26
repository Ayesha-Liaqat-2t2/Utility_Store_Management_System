
<%@ Page Title="Inventory Management"
    Language="C#"
    MasterPageFile="~/Admin/Admin.master"
    AutoEventWireup="true"
    CodeBehind="Inventory.aspx.cs"
    Inherits="Utility_Store_Management_System.Admin.Inventory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Inventory Management
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">

    <style>
        .page-heading {
            color: #17165c;
            font-size: 27px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .page-description {
            color: #777;
            margin-bottom: 25px;
        }

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 18px;
            margin-bottom: 28px;
        }

        .summary-card {
            background: white;
            padding: 22px;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,.06);
            border-left: 5px solid #17165c;
        }

        .summary-card h4 {
            color: #777;
            font-size: 14px;
            margin: 0 0 12px;
        }

        .summary-card h2 {
            color: #17165c;
            font-size: 28px;
            margin: 0;
            font-weight: bold;
        }

        .summary-card.low {
            border-left-color: #ff8a00;
        }

        .summary-card.out {
            border-left-color: #dc3545;
        }

        .summary-card.available {
            border-left-color: #198754;
        }

        .inventory-panel {
            background: white;
            padding: 24px;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
        }

        .panel-title {
            color: #17165c;
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .search-box {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            max-width: 500px;
        }

        .search-box input {
            flex: 1;
            min-width: 0;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
        }

        .btn-search, .btn-reset {
            border: none;
            padding: 10px 17px;
            border-radius: 6px;
            color: white;
            cursor: pointer;
            font-weight: bold;
        }

        .btn-search {
            background: #17165c;
        }

        .btn-reset {
            background: #777;
        }

        .inventory-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 750px;
        }

        .inventory-table th {
            background: #17165c;
            color: white;
            padding: 13px 10px;
            text-align: left;
            white-space: nowrap;
        }

        .inventory-table td {
            padding: 12px 10px;
            border-bottom: 1px solid #eee;
            vertical-align: middle;
        }

        .inventory-table tr:hover td {
            background: #fafaff;
        }

        .quantity-input {
            width: 90px;
            padding: 7px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .btn-update {
            background: #ff8a00;
            color: white;
            border: none;
            padding: 8px 12px;
            border-radius: 5px;
            cursor: pointer;
            font-weight: bold;
        }

        .status-in {
            background: #d1e7dd;
            color: #146c43;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .status-low {
            background: #fff0d9;
            color: #a65a00;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .status-out {
            background: #f8d7da;
            color: #842029;
            padding: 6px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        .message {
            display: block;
            margin-bottom: 15px;
            font-weight: bold;
        }

        @media(max-width: 950px) {
            .summary-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 500px) {
            .summary-grid {
                grid-template-columns: 1fr;
            }

            .inventory-panel {
                padding: 15px;
            }

            .search-box {
                flex-wrap: wrap;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <h2 class="page-heading">Inventory Management</h2>

    <p class="page-description">
        Monitor product stock levels and update available quantities.
    </p>

    <!-- Inventory Summary -->

    <div class="summary-grid">

        <div class="summary-card">
            <h4>Total Products</h4>
            <h2>
                <asp:Label ID="lblTotalProducts" runat="server" Text="0" />
            </h2>
        </div>

        <div class="summary-card available">
            <h4>In Stock</h4>
            <h2>
                <asp:Label ID="lblInStock" runat="server" Text="0" />
            </h2>
        </div>

        <div class="summary-card low">
            <h4>Low Stock</h4>
            <h2>
                <asp:Label ID="lblLowStock" runat="server" Text="0" />
            </h2>
        </div>

        <div class="summary-card out">
            <h4>Out of Stock</h4>
            <h2>
                <asp:Label ID="lblOutOfStock" runat="server" Text="0" />
            </h2>
        </div>

    </div>

    <!-- Inventory Table -->

    <div class="inventory-panel">

        <h3 class="panel-title">Product Stock Details</h3>

        <div class="search-box">

            <asp:TextBox ID="txtSearch" runat="server"
                placeholder="Search product name..." />

            <asp:Button ID="btnSearch" runat="server"
                Text="Search"
                CssClass="btn-search"
                OnClick="btnSearch_Click" />

            <asp:Button ID="btnReset" runat="server"
                Text="Reset"
                CssClass="btn-reset"
                CausesValidation="false"
                OnClick="btnReset_Click" />

        </div>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="message" />

        <div class="table-wrapper">

            <asp:GridView ID="gvInventory" runat="server"
                AutoGenerateColumns="False"
                CssClass="inventory-table"
                GridLines="None"
                DataKeyNames="ProductID"
                EmptyDataText="No products found."
                OnRowCommand="gvInventory_RowCommand">

                <Columns>

                    <asp:BoundField DataField="ProductID"
                        HeaderText="ID" />

                    <asp:BoundField DataField="ProductName"
                        HeaderText="Product Name" />

                    <asp:BoundField DataField="Price"
                        HeaderText="Price"
                        DataFormatString="Rs. {0:N2}" />

                    <asp:BoundField DataField="Quantity"
                        HeaderText="Available Stock" />

                    <asp:TemplateField HeaderText="Stock Status">
                        <ItemTemplate>

                            <asp:Label ID="lblStockStatus"
                                runat="server"
                                Text='<%# Eval("StockStatus") %>'
                                CssClass='<%# Convert.ToString(Eval("StockStatus")) == "In Stock" ? "status-in" : (Convert.ToString(Eval("StockStatus")) == "Low Stock" ? "status-low" : "status-out") %>' />

                        </ItemTemplate>
                    </asp:TemplateField>

                    <asp:TemplateField HeaderText="Update Quantity">
                        <ItemTemplate>

                            <asp:TextBox ID="txtNewQuantity"
                                runat="server"
                                Text='<%# Eval("Quantity") %>'
                                TextMode="Number"
                                min="0"
                                CssClass="quantity-input" />

                            <asp:Button ID="btnUpdateStock"
                                runat="server"
                                Text="Update"
                                CssClass="btn-update"
                                CommandName="UpdateStock"
                                CommandArgument='<%# Eval("ProductID") %>'
                                CausesValidation="false" />

                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

    </div>

</asp:Content>
