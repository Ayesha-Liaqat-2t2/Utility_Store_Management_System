
<%@ Page Title="Manage Products"
    Language="C#"
    MasterPageFile="~/Staff/Staff.master"
    AutoEventWireup="true"
    CodeBehind="ManageProducts.aspx.cs"
    Inherits="Utility_Store_Management_System.ManageProducts" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <style>
        .product-page {
            background: #f8f8fc;
            padding: 30px 15px;
            min-height: 70vh;
        }

        .product-heading {
            color: #17165c;
            font-weight: 700;
        }

        .product-panel {
            background: #fff;
            border: 1px solid #e7e7f0;
            border-radius: 12px;
            padding: 24px;
            margin-bottom: 25px;
        }

        .product-panel h4 {
            color: #17165c;
            font-weight: 700;
            margin-bottom: 20px;
        }

        .form-label {
            color: #333;
            font-weight: 600;
        }

        .btn-purple {
            background: #17165c;
            color: #fff;
            border: none;
        }

        .btn-purple:hover {
            background: #21156f;
            color: #fff;
        }

        .btn-orange {
            background: #ff8a00;
            color: #fff;
            border: none;
        }

        .btn-orange:hover {
            background: #e87900;
            color: #fff;
        }

        .table thead th {
            background: #17165c;
            color: #fff;
            white-space: nowrap;
        }
    </style>

    <div class="product-page">
        <div class="container-fluid">

            <h2 class="product-heading">Manage Product Details</h2>
            <p class="text-muted mb-4">
                Add products, update prices and quantities,
                and maintain product descriptions.
            </p>

            <asp:Label ID="lblMessage" runat="server"
                EnableViewState="false" />

            <!-- Add or Edit Product -->
            <div class="product-panel">
                <h4>
                    <asp:Label ID="lblFormTitle" runat="server"
                        Text="Add New Product" />
                </h4>

                <asp:HiddenField ID="hfProductID" runat="server" />

                <div class="row g-3">

                    <div class="col-md-6">
                        <label class="form-label">Product Name</label>
                        <asp:TextBox ID="txtProductName" runat="server"
                            CssClass="form-control"
                            MaxLength="150"
                            placeholder="Enter product name" />
                    </div>

                    <div class="col-md-6">
                        <label class="form-label">Category ID</label>
                        <asp:TextBox ID="txtCategoryID" runat="server"
                            CssClass="form-control"
                            TextMode="Number"
                            placeholder="Enter category ID" />
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Price (Rs.)</label>
                        <asp:TextBox ID="txtPrice" runat="server"
                            CssClass="form-control"
                            TextMode="Number"
                            placeholder="Enter price" />
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Quantity</label>
                        <asp:TextBox ID="txtQuantity" runat="server"
                            CssClass="form-control"
                            TextMode="Number"
                            placeholder="Enter quantity" />
                    </div>

                    <div class="col-md-4">
                        <label class="form-label">Description</label>
                        <asp:TextBox ID="txtDescription" runat="server"
                            CssClass="form-control"
                            TextMode="MultiLine"
                            Rows="2"
                            placeholder="Enter product description" />
                    </div>

                    <div class="col-md-4">
    <label class="form-label">Discount (%)</label>
    <asp:TextBox ID="txtDiscount" runat="server"
        CssClass="form-control"
        TextMode="Number"
        placeholder="Enter discount percentage" />
</div>

<div class="col-md-6">
    <label class="form-label">Product Image Path</label>
    <asp:TextBox ID="txtImage" runat="server"
        CssClass="form-control"
        MaxLength="255"
        placeholder="Images/Products/bnana.jfif" />

    <asp:Image ID="imgProductPreview" runat="server"
        Width="100"
        Height="100"
        Visible="false"
        Style="object-fit:contain; margin-top:10px;" />
</div>

                </div>

                <div class="mt-4 d-flex gap-2 flex-wrap">
                    <asp:Button ID="btnSave" runat="server"
                        Text="Add Product"
                        CssClass="btn btn-purple px-4"
                        OnClick="btnSave_Click" />

                    <asp:Button ID="btnClear" runat="server"
                        Text="Clear"
                        CssClass="btn btn-orange px-4"
                        CausesValidation="false"
                        OnClick="btnClear_Click" />
                </div>
            </div>

            <!-- Existing Products -->
            <div class="product-panel">
                <h4>Existing Products</h4>

                <div class="table-responsive">
                    <asp:GridView ID="gvProducts" runat="server"
                        AutoGenerateColumns="False"
                        CssClass="table table-bordered table-hover align-middle"
                        GridLines="None"
                        EmptyDataText="No products found."
                        DataKeyNames="ProductID"
                        OnRowCommand="gvProducts_RowCommand">

                        <Columns>
                            <asp:BoundField DataField="ProductID"
                                HeaderText="ID" />

                            <asp:BoundField DataField="ProductName"
                                HeaderText="Product Name" />

                            <asp:BoundField DataField="Price"
                                HeaderText="Price (Rs.)"
                                DataFormatString="{0:N2}" />

                            
                            <asp:BoundField DataField="Discount"
                                 HeaderText="Discount (%)"
                                  DataFormatString="{0:N2}" />

                              <asp:BoundField DataField="Image"
                                     HeaderText="Image Path" />


                            <asp:BoundField DataField="Quantity"
                                HeaderText="Quantity" />

                            <asp:BoundField DataField="Description"
                                HeaderText="Description" />

                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnEdit" runat="server"
                                        Text="Edit"
                                        CssClass="btn btn-sm btn-orange"
                                        CommandName="EditProduct"
                                        CommandArgument='<%# Eval("ProductID") %>'
                                        CausesValidation="false" />
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>

                    </asp:GridView>
                </div>
            </div>

        </div>
    </div>

</asp:Content>
