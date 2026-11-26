
<%@ Page Title="Reports"
    Language="C#"
    MasterPageFile="~/Admin/Admin.master"
    AutoEventWireup="true"
    CodeBehind="Reports.aspx.cs"
    Inherits="Utility_Store_Management_System.Admin.Reports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Reports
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

        .report-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin-bottom: 25px;
        }

        .report-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 3px 12px rgba(0,0,0,.06);
            border-left: 5px solid #17165c;
        }

        .report-card h4 {
            color: #777;
            font-size: 14px;
            margin: 0 0 12px;
        }

        .report-card h2 {
            color: #17165c;
            font-size: 25px;
            font-weight: bold;
            margin: 0;
        }

        .report-card.delivered {
            border-left-color: #198754;
        }

        .report-card.pending {
            border-left-color: #ff8a00;
        }

        .report-card.processing {
            border-left-color: #0d6efd;
        }

        .report-card.cancelled {
            border-left-color: #dc3545;
        }

        .report-panel {
            background: white;
            padding: 24px;
            border-radius: 10px;
            margin-bottom: 25px;
            box-shadow: 0 3px 12px rgba(0,0,0,.05);
        }

        .panel-title {
            color: #17165c;
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 20px;
        }

        .filter-area {
            display: flex;
            flex-wrap: wrap;
            align-items: end;
            gap: 15px;
            margin-bottom: 22px;
        }

        .filter-field {
            display: flex;
            flex-direction: column;
            gap: 7px;
        }

        .filter-field label {
            font-size: 13px;
            font-weight: bold;
            color: #444;
        }

        .date-input {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
        }

        .btn-filter {
            background: #17165c;
            color: white;
            border: none;
            padding: 11px 18px;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
        }

        .btn-reset {
            background: #777;
            color: white;
            border: none;
            padding: 11px 18px;
            border-radius: 6px;
            font-weight: bold;
            cursor: pointer;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        .report-table {
            width: 100%;
            min-width: 700px;
            border-collapse: collapse;
        }

        .report-table th {
            background: #17165c;
            color: white;
            padding: 13px 10px;
            text-align: left;
            white-space: nowrap;
        }

        .report-table td {
            padding: 12px 10px;
            border-bottom: 1px solid #eee;
        }

        .report-table tr:hover td {
            background: #fafaff;
        }

        .status-delivered {
            color: #146c43;
            background: #d1e7dd;
            padding: 5px 9px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: bold;
        }

        .status-pending {
            color: #a65a00;
            background: #fff0d9;
            padding: 5px 9px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: bold;
        }

        .status-processing {
            color: #084298;
            background: #cfe2ff;
            padding: 5px 9px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: bold;
        }

        .status-cancelled {
            color: #842029;
            background: #f8d7da;
            padding: 5px 9px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: bold;
        }

        .message {
            display: block;
            margin-bottom: 15px;
            font-weight: bold;
        }

        .section-note {
            color: #777;
            font-size: 13px;
            margin-top: -12px;
            margin-bottom: 18px;
        }

        @media(max-width: 900px) {
            .report-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media(max-width: 550px) {
            .report-grid {
                grid-template-columns: 1fr;
            }

            .report-panel {
                padding: 15px;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <h2 class="page-heading">Reports &amp; Business Analysis</h2>

    <p class="page-description">
        View sales performance, order transactions and product stock reports.
    </p>

    <!-- Date Filters -->

    <div class="report-panel">

        <h3 class="panel-title">Sales Report Filter</h3>

        <div class="filter-area">

            <div class="filter-field">
                <label>Start Date</label>
                <asp:TextBox ID="txtStartDate" runat="server"
                    TextMode="Date" CssClass="date-input" />
            </div>

            <div class="filter-field">
                <label>End Date</label>
                <asp:TextBox ID="txtEndDate" runat="server"
                    TextMode="Date" CssClass="date-input" />
            </div>

            <asp:Button ID="btnFilter" runat="server"
                Text="Apply Filter"
                CssClass="btn-filter"
                OnClick="btnFilter_Click" />

            <asp:Button ID="btnReset" runat="server"
                Text="Reset"
                CssClass="btn-reset"
                CausesValidation="false"
                OnClick="btnReset_Click" />

        </div>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="message" />

    </div>

    <!-- Sales Summary Cards -->

    <div class="report-grid">

        <div class="report-card">
            <h4>Total Sales (Delivered)</h4>
            <h2>
                Rs. <asp:Label ID="lblTotalSales" runat="server" Text="0.00" />
            </h2>
        </div>

        <div class="report-card">
            <h4>Total Orders</h4>
            <h2>
                <asp:Label ID="lblTotalOrders" runat="server" Text="0" />
            </h2>
        </div>

        <div class="report-card delivered">
            <h4>Delivered Orders</h4>
            <h2>
                <asp:Label ID="lblDelivered" runat="server" Text="0" />
            </h2>
        </div>

        <div class="report-card pending">
            <h4>Pending Orders</h4>
            <h2>
                <asp:Label ID="lblPending" runat="server" Text="0" />
            </h2>
        </div>

        <div class="report-card processing">
            <h4>Processing Orders</h4>
            <h2>
                <asp:Label ID="lblProcessing" runat="server" Text="0" />
            </h2>
        </div>

        <div class="report-card cancelled">
            <h4>Cancelled Orders</h4>
            <h2>
                <asp:Label ID="lblCancelled" runat="server" Text="0" />
            </h2>
        </div>

    </div>

    <!-- Transaction History -->

    <div class="report-panel">

        <h3 class="panel-title">Transaction History</h3>

        <p class="section-note">
            Order records within the selected date range.
        </p>

        <div class="table-wrapper">

            <asp:GridView ID="gvTransactions" runat="server"
                AutoGenerateColumns="False"
                CssClass="report-table"
                GridLines="None"
                EmptyDataText="No order records found for this date range.">

                <Columns>

                    <asp:BoundField DataField="OrderID"
                        HeaderText="Order ID" />

                    <asp:BoundField DataField="CustomerName"
                        HeaderText="Customer Name" />

                    <asp:BoundField DataField="Phone"
                        HeaderText="Phone" />

                    <asp:BoundField DataField="OrderDate"
                        HeaderText="Order Date"
                        DataFormatString="{0:dd-MMM-yyyy}" />

                    <asp:BoundField DataField="TotalAmount"
                        HeaderText="Amount"
                        DataFormatString="Rs. {0:N2}" />

                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>

                            <asp:Label ID="lblOrderStatus"
                                runat="server"
                                Text='<%# Eval("OrderStatus") %>'
                                CssClass='<%# Convert.ToString(Eval("OrderStatus")) == "Delivered" ? "status-delivered" : (Convert.ToString(Eval("OrderStatus")) == "Pending" ? "status-pending" : (Convert.ToString(Eval("OrderStatus")) == "Processing" ? "status-processing" : "status-cancelled")) %>' />

                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>

            </asp:GridView>

        </div>

    </div>

    <!-- Stock Report -->

    <div class="report-panel">

        <h3 class="panel-title">Product Stock Report</h3>

        <p class="section-note">
            Current stock availability for all store products.
        </p>

        <div class="table-wrapper">

            <asp:GridView ID="gvStockReport" runat="server"
                AutoGenerateColumns="False"
                CssClass="report-table"
                GridLines="None"
                EmptyDataText="No products found.">

                <Columns>

                    <asp:BoundField DataField="ProductID"
                        HeaderText="Product ID" />

                    <asp:BoundField DataField="ProductName"
                        HeaderText="Product Name" />

                    <asp:BoundField DataField="Price"
                        HeaderText="Price"
                        DataFormatString="Rs. {0:N2}" />

                    <asp:BoundField DataField="Quantity"
                        HeaderText="Available Quantity" />

                    <asp:BoundField DataField="StockStatus"
                        HeaderText="Stock Status" />

                </Columns>

            </asp:GridView>

        </div>

    </div>

</asp:Content>
