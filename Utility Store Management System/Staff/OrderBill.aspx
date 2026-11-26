
<%@ Page Title="View Bill"
    Language="C#"
    MasterPageFile="~/Staff/Staff.master"
    AutoEventWireup="true"
    CodeBehind="OrderBill.aspx.cs"
    Inherits="Utility_Store_Management_System.OrderBill" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="container py-4">

        <div class="d-flex justify-content-between align-items-center mb-4">
            <div>
                <h2 style="color:#17165c;">Customer Bill</h2>
                <p class="text-muted mb-0">
                    View order details and bill summary.
                </p>
            </div>

            <asp:Button ID="btnBack" runat="server"
                Text="Back to Orders"
                CssClass="btn btn-outline-primary"
                OnClick="btnBack_Click"
                CausesValidation="false" />
        </div>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="d-block mb-3" />

        <asp:Panel ID="pnlBill" runat="server"
            Visible="false">

            <div class="card shadow-sm border-0">
                <div class="card-header text-white"
                    style="background:#17165c;">
                    <div class="d-flex justify-content-between align-items-center">
                        <h4 class="mb-0">Online Utility Store</h4>
                        <strong>SALES BILL</strong>
                    </div>
                </div>

                <div class="card-body p-4">

                    <div class="row mb-4">
                        <div class="col-md-6">
                            <h5 style="color:#17165c;">Customer Details</h5>

                            <p class="mb-1">
                                <strong>Name:</strong>
                                <asp:Label ID="lblCustomerName"
                                    runat="server" />
                            </p>

                            <p class="mb-1">
                                <strong>Phone:</strong>
                                <asp:Label ID="lblPhone"
                                    runat="server" />
                            </p>

                            <p class="mb-1">
                                <strong>Address:</strong>
                                <asp:Label ID="lblAddress"
                                    runat="server" />
                            </p>
                        </div>

                        <div class="col-md-6 text-md-end mt-3 mt-md-0">
                            <p class="mb-1">
                                <strong>Order ID:</strong>
                                <asp:Label ID="lblOrderID"
                                    runat="server" />
                            </p>

                            <p class="mb-1">
                                <strong>Order Date:</strong>
                                <asp:Label ID="lblOrderDate"
                                    runat="server" />
                            </p>

                            <p class="mb-1">
                                <strong>Status:</strong>
                                <asp:Label ID="lblOrderStatus"
                                    runat="server" />
                            </p>
                        </div>
                    </div>

                    <div class="table-responsive">
                        <asp:GridView ID="gvBillDetails"
                            runat="server"
                            AutoGenerateColumns="False"
                            CssClass="table table-bordered table-hover align-middle"
                            EmptyDataText="No products found in this order.">

                            <HeaderStyle BackColor="#17165c"
                                ForeColor="White" />

                            <Columns>
                                <asp:BoundField DataField="ProductName"
                                    HeaderText="Product" />

                                <asp:BoundField DataField="Price"
                                    HeaderText="Unit Price (Rs.)"
                                    DataFormatString="{0:N2}" />

                                <asp:BoundField DataField="Quantity"
                                    HeaderText="Quantity" />

                                <asp:BoundField DataField="Subtotal"
                                    HeaderText="Subtotal (Rs.)"
                                    DataFormatString="{0:N2}" />
                            </Columns>
                        </asp:GridView>
                    </div>

                    <div class="row justify-content-end mt-3">
                        <div class="col-md-5 col-lg-4">
                            <div class="d-flex justify-content-between
                                border-top pt-3">
                                <h5>Total Amount</h5>

                                <h5 style="color:#17165c;">
                                    Rs.
                                    <asp:Label ID="lblTotalAmount"
                                        runat="server" />
                                </h5>
                            </div>
                        </div>
                    </div>

                    <div class="text-center mt-4">
                        <p class="text-muted mb-3">
                            Thank you for shopping with us!
                        </p>

                        <asp:Button ID="btnPrint" runat="server"
                            Text="Print Bill"
                            CssClass="btn btn-warning"
                            OnClientClick="window.print(); return false;"
                            CausesValidation="false" />
                    </div>

                </div>
            </div>

        </asp:Panel>

    </div>

    <style>
        @media print {
            body * {
                visibility: hidden;
            }

            #<%= pnlBill.ClientID %>,
            #<%= pnlBill.ClientID %> * {
                visibility: visible;
            }

            #<%= pnlBill.ClientID %> {
                position: absolute;
                left: 0;
                top: 0;
                width: 100%;
            }

            #<%= btnBack.ClientID %>,
            #<%= btnPrint.ClientID %> {
                display: none !important;
            }

            .card {
                box-shadow: none !important;
            }
        }
    </style>

</asp:Content>
