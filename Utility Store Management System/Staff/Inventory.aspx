
<%@ Page Title="Inventory"
    Language="C#"
    MasterPageFile="~/Staff/Staff.master"
    AutoEventWireup="true"
    CodeBehind="Inventory.aspx.cs"
    Inherits="Utility_Store_Management_System.Inventory" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <div class="container py-4">

        <h2 style="color:#17165c;">Inventory Management</h2>
        <p class="text-muted">
            View available products and monitor stock levels.
        </p>

        <asp:Label ID="lblMessage" runat="server"
            CssClass="d-block mb-3" />

        <div class="card shadow-sm border-0 mb-4">
            <div class="card-body">
                <div class="row g-2">
                    <div class="col-md-9">
                        <asp:TextBox ID="txtSearch" runat="server"
                            CssClass="form-control"
                            placeholder="Search product by name..." />
                    </div>

                    <div class="col-md-3">
                        <asp:Button ID="btnSearch" runat="server"
                            Text="Search"
                            CssClass="btn btn-warning w-100"
                            OnClick="btnSearch_Click" />
                    </div>
                </div>
            </div>
        </div>

        <div class="row g-3 mb-4">

            <div class="col-md-4">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-body">
                        <p class="text-muted mb-1">Total Products</p>
                        <h3 style="color:#17165c;">
                            <asp:Label ID="lblTotalProducts"
                                runat="server" Text="0" />
                        </h3>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-body">
                        <p class="text-muted mb-1">Low Stock</p>
                        <h3 class="text-warning">
                            <asp:Label ID="lblLowStock"
                                runat="server" Text="0" />
                        </h3>
                    </div>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card shadow-sm border-0 h-100">
                    <div class="card-body">
                        <p class="text-muted mb-1">Out of Stock</p>
                        <h3 class="text-danger">
                            <asp:Label ID="lblOutOfStock"
                                runat="server" Text="0" />
                        </h3>
                    </div>
                </div>
            </div>

        </div>

        <div class="d-flex justify-content-between align-items-center mb-3">
            <h4 style="color:#17165c;">Product Stock Records</h4>

            <asp:Button ID="btnRefresh" runat="server"
                Text="Refresh"
                CssClass="btn btn-outline-primary"
                OnClick="btnRefresh_Click" />
        </div>

        <div class="table-responsive">
            <asp:GridView ID="gvInventory" runat="server"
                AutoGenerateColumns="False"
                CssClass="table table-bordered table-hover align-middle"
                DataKeyNames="ProductID"
                EmptyDataText="No products found."
                GridLines="None">

                <HeaderStyle BackColor="#17165c"
                    ForeColor="White" />

                <Columns>

                    <asp:BoundField DataField="ProductID"
                        HeaderText="Product ID" />

                    <asp:BoundField DataField="ProductName"
                        HeaderText="Product Name" />

                    <asp:BoundField DataField="CategoryName"
                        HeaderText="Category" />

                    <asp:BoundField DataField="Price"
                        HeaderText="Price (Rs.)"
                        DataFormatString="{0:N2}" />

                    <asp:BoundField DataField="Quantity"
                        HeaderText="Available Stock" />

                    <asp:TemplateField HeaderText="Stock Status">
                        <ItemTemplate>
                            <asp:Label ID="lblStockStatus"
                                runat="server"
                                Text='<%# GetStockStatus(Eval("Quantity")) %>'
                                CssClass='<%# GetStockCss(Eval("Quantity")) %>' />
                        </ItemTemplate>
                    </asp:TemplateField>

                </Columns>
            </asp:GridView>
        </div>

        <p class="text-muted small">
            Low stock means 5 or fewer units remaining.
            Out of stock means zero units remaining.
        </p>

    </div>

</asp:Content>
