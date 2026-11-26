
<%@ Page Title="Manage Orders"
    Language="C#"
    MasterPageFile="~/Admin/Admin.master"
    AutoEventWireup="true"
    CodeBehind="ManageOrders.aspx.cs"
    Inherits="Utility_Store_Management_System.Admin.ManageOrders" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">
    Manage Orders
</asp:Content>

<asp:Content ID="Content2"
    ContentPlaceHolderID="HeadContent"
    runat="server">

    <style>
        .orders-page {
            background: #f8f8fc;
            padding: 30px 20px;
            min-height: 70vh;
        }

        .orders-heading {
            color: #17165c;
            font-weight: 700;
            margin-bottom: 8px;
        }

        .orders-panel {
            background: #fff;
            border: 1px solid #e7e7f0;
            border-radius: 14px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 3px 12px rgba(23, 22, 92, 0.05);
        }

        .orders-panel h4 {
            color: #17165c;
            font-weight: 700;
            margin-bottom: 12px;
        }

        .filter-label {
            display: block;
            color: #17165c;
            background: #f0efff;
            border: 1px solid #dedcf7;
            border-radius: 8px;
            padding: 12px 15px;
            font-weight: 600;
            margin: 15px 0 20px;
        }

        .orders-search {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 20px 0;
            flex-wrap: wrap;
        }

        .orders-search input[type=text] {
            width: 100%;
            max-width: 420px;
            padding: 10px 12px;
            border: 1px solid #d8d8e5;
            border-radius: 7px;
        }

        .btn-purple {
            background: #17165c;
            color: #fff;
            border: none;
            border-radius: 7px;
            padding: 10px 22px;
            font-weight: 600;
        }

        .btn-purple:hover {
            background: #21156f;
            color: #fff;
        }

        .btn-orange {
            background: #ff8a00;
            color: #fff;
            border: none;
            border-radius: 7px;
            padding: 10px 22px;
            font-weight: 600;
        }

        .btn-orange:hover {
            background: #e87900;
            color: #fff;
        }

        .order-message {
            display: block;
            margin: 15px 0;
            font-weight: 600;
        }

        .orders-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            border: 1px solid #e5e5ef;
            border-radius: 10px;
            overflow: hidden;
            font-size: 14px;
        }

        .orders-table th {
            background: #17165c !important;
            color: #fff !important;
            padding: 15px 13px !important;
            text-align: left;
            white-space: nowrap;
            font-weight: 600;
            border: none !important;
        }

        .orders-table td {
            padding: 13px !important;
            color: #333;
            border-bottom: 1px solid #eeeeF4 !important;
            vertical-align: middle;
        }

        .orders-table tr:nth-child(even) td {
            background: #f7f7fc;
        }

        .orders-table tr:nth-child(odd) td {
            background: #fff;
        }

        .orders-table tr:hover td {
            background: #f0efff;
        }

        .orders-table tr:last-child td {
            border-bottom: none !important;
        }

        .orders-table a {
            display: inline-block;
            padding: 8px 13px;
            border-radius: 6px;
            background: #ff8a00;
            color: #fff !important;
            text-decoration: none;
            font-size: 12px;
            font-weight: 600;
            white-space: nowrap;
        }

        .orders-table a:hover {
            background: #e87900;
        }

        @media (max-width: 700px) {
            .orders-page {
                padding: 20px 12px;
            }

            .orders-panel {
                padding: 18px;
            }

            .orders-table {
                min-width: 1000px;
            }

            .orders-search input[type=text] {
                max-width: 100%;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content3"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="orders-page">
        <div class="container-fluid">

            <h2 class="orders-heading">
                Manage Orders
            </h2>

            <p class="text-muted mb-4">
                View, search and manage all customer orders
                and update their order status.
            </p>

            <div class="orders-panel">

                <h4>Customer Orders</h4>

                <p class="text-muted mb-3">
                    Manage customer orders, review order details
                    and keep track of delivery status.
                </p>

                <asp:Label
                    ID="lblCustomerFilter"
                    runat="server"
                    CssClass="filter-label">
                </asp:Label>

                <div class="orders-search">

                    <asp:TextBox
                        ID="txtSearch"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Search by Order ID, customer name or phone">
                    </asp:TextBox>

                    <asp:Button
                        ID="btnSearch"
                        runat="server"
                        Text="Search"
                        CssClass="btn btn-purple"
                        OnClick="btnSearch_Click" />

                    <asp:Button
                        ID="btnShowAll"
                        runat="server"
                        Text="Show All Orders"
                        CssClass="btn btn-orange"
                        CausesValidation="false"
                        OnClick="btnShowAll_Click" />

                </div>

                <asp:Label
                    ID="lblMessage"
                    runat="server"
                    CssClass="order-message">
                </asp:Label>

                <div class="table-responsive">

                    <asp:GridView
                        ID="gvOrders"
                        runat="server"
                        AutoGenerateColumns="False"
                        CssClass="orders-table"
                        DataKeyNames="OrderID"
                        GridLines="None"
                        EmptyDataText="No customer orders found."
                        OnRowCommand="gvOrders_RowCommand">

                        <Columns>

                            <asp:BoundField
                                DataField="OrderID"
                                HeaderText="Order ID" />

                            <asp:BoundField
                                DataField="CustomerName"
                                HeaderText="Customer Name" />

                            <asp:BoundField
                                DataField="Phone"
                                HeaderText="Phone" />

                            <asp:BoundField
                                DataField="Address"
                                HeaderText="Address" />

                            <asp:BoundField
                                DataField="OrderDate"
                                HeaderText="Order Date"
                                DataFormatString="{0:dd-MMM-yyyy}" />

                            <asp:BoundField
                                DataField="TotalAmount"
                                HeaderText="Total Amount (Rs.)"
                                DataFormatString="{0:N2}" />

                            <asp:TemplateField HeaderText="Order Status">
                                <ItemTemplate>
                                    <asp:Label
                                        ID="lblOrderStatus"
                                        runat="server"
                                        Text='<%# Eval("OrderStatus") %>'
                                        CssClass="fw-semibold">
                                    </asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton
                                        ID="btnUpdateStatus"
                                        runat="server"
                                        Text="Update Status"
                                        CommandName="UpdateStatus"
                                        CommandArgument='<%# Eval("OrderID") %>'
                                        CausesValidation="false">
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>

                        </Columns>

                    </asp:GridView>

                </div>

            </div>
        </div>
    </div>

    <asp:HiddenField
        ID="hfStatusOrderID"
        runat="server" />

    <asp:HiddenField
        ID="hfNewOrderStatus"
        runat="server" />

    <asp:Button
        ID="btnSaveOrderStatus"
        runat="server"
        Text="Save Status"
        OnClick="btnSaveOrderStatus_Click"
        Style="display:none;" />

</asp:Content>
