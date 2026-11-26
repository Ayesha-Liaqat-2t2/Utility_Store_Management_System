
<%@ Page Title="Manage Orders"
    Language="C#"
    MasterPageFile="~/Staff/Staff.master"
    AutoEventWireup="true"
    CodeBehind="ManageOrders.aspx.cs"
    Inherits="Utility_Store_Management_System.ManageOrders" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="container py-4">
        <h2 style="color:#17165c;">Manage Customer Orders</h2>
        <p class="text-muted">
            View customer orders, check bills and update order status.
        </p>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="d-block mb-3" />

        <div class="table-responsive">
            <asp:GridView ID="gvOrders" runat="server"
                AutoGenerateColumns="False"
                CssClass="table table-bordered table-hover align-middle"
                DataKeyNames="OrderID"
                EmptyDataText="No customer orders found."
                OnRowCommand="gvOrders_RowCommand">

                <HeaderStyle BackColor="#17165c"
                    ForeColor="White" />

                <Columns>
                    <asp:BoundField DataField="OrderID"
                        HeaderText="Order ID" />

                    <asp:BoundField DataField="CustomerName"
                        HeaderText="Customer" />

                    <asp:BoundField DataField="Phone"
                        HeaderText="Phone" />

                    <asp:BoundField DataField="OrderDate"
                        HeaderText="Order Date"
                        DataFormatString="{0:dd-MMM-yyyy}" />

                    <asp:BoundField DataField="TotalAmount"
                        HeaderText="Total (Rs.)"
                        DataFormatString="{0:N2}" />

                   
<asp:TemplateField HeaderText="Order Status">
    <ItemTemplate>
        <asp:Label ID="lblOrderStatus"
            runat="server"
            Text='<%# Eval("OrderStatus") %>'
            CssClass="fw-semibold" />
    </ItemTemplate>
</asp:TemplateField>


                    <asp:TemplateField HeaderText="Actions">
                        <ItemTemplate>
                            <asp:LinkButton ID="btnViewBill"
                                runat="server"
                                Text="View Bill"
                                CssClass="btn btn-sm btn-outline-primary me-1"
                                CommandName="ViewBill"
                                CommandArgument='<%# Eval("OrderID") %>'
                                CausesValidation="false" />

                            <asp:LinkButton ID="btnUpdateStatus"
                                runat="server"
                                Text="Update Status"
                                CssClass="btn btn-sm btn-warning"
                                CommandName="UpdateStatus"
                                CommandArgument='<%# Eval("OrderID") %>'
                                CausesValidation="false" />
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </div>

    <asp:HiddenField ID="hfStatusOrderID" runat="server" />
<asp:HiddenField ID="hfNewOrderStatus" runat="server" />

<asp:Button ID="btnSaveOrderStatus"
    runat="server"
    Text="Save Status"
    OnClick="btnSaveOrderStatus_Click"
    Style="display:none;" />

</asp:Content>
