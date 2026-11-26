
<%@ Page Title="Manage Products"
    Language="C#"
    MasterPageFile="~/Admin/Admin.master"
    AutoEventWireup="true"
    CodeBehind="ManageProducts.aspx.cs"
    Inherits="Utility_Store_Management_System.Admin.ManageProducts" %>

<asp:Content ID="TitleContent" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Products
</asp:Content>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">

    <style>
        /* Main Page */
        .product-page {
            background: #f8f8fc;
            padding: 30px 20px;
            min-height: 70vh;
        }

        .product-heading {
            color: #17165c;
            font-weight: 700;
            margin-bottom: 8px;
        }

        /* White Panels */
        .product-panel {
            background: #fff;
            border: 1px solid #e7e7f0;
            border-radius: 14px;
            padding: 25px;
            margin-bottom: 25px;
            box-shadow: 0 3px 12px rgba(23, 22, 92, 0.05);
        }

        .product-panel h4 {
            color: #17165c;
            font-weight: 700;
            margin-bottom: 24px;
        }

        /* Two Column Form */
        .product-form-grid {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            column-gap: 28px;
            row-gap: 22px;
        }

        .product-field {
            min-width: 0;
        }

        .product-field label {
            display: block;
            color: #333;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .product-field input,
        .product-field select,
        .product-field textarea {
            display: block;
            width: 100%;
            box-sizing: border-box;
            padding: 10px 12px;
            border: 1px solid #d8d8e5;
            border-radius: 7px;
            background: #fff;
            font-size: 14px;
            outline: none;
        }

        .product-field input:focus,
        .product-field select:focus,
        .product-field textarea:focus {
            border-color: #17165c;
            box-shadow: 0 0 0 3px rgba(23, 22, 92, 0.10);
        }

        .product-field textarea {
            resize: vertical;
        }

        .product-field input[type=file] {
            padding: 8px;
        }

        /* Buttons */
        .product-actions {
            display: flex;
            gap: 12px;
            margin-top: 25px;
            flex-wrap: wrap;
        }

        .btn-purple {
            background: #17165c;
            color: #fff;
            border: none;
            border-radius: 7px;
            padding: 10px 24px;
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
            padding: 10px 24px;
            font-weight: 600;
        }

        .btn-orange:hover {
            background: #e87900;
            color: #fff;
        }

        /* Search Area */
        .product-search {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 22px;
            flex-wrap: wrap;
        }

        .product-search input[type=text] {
            width: 100%;
            max-width: 400px;
            padding: 10px 12px;
            border: 1px solid #d8d8e5;
            border-radius: 7px;
        }

        /* Products Table */
        .products-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            border: 1px solid #e5e5ef;
            border-radius: 10px;
            overflow: hidden;
            font-size: 14px;
        }

        .products-table th {
            background: #17165c !important;
            color: #fff !important;
            padding: 15px 13px !important;
            text-align: left;
            white-space: nowrap;
            font-weight: 600;
            border: none !important;
        }

        .products-table td {
            padding: 13px !important;
            color: #333;
            border-bottom: 1px solid #eeeeF4 !important;
            vertical-align: middle;
        }

        .products-table tr:nth-child(even) td {
            background: #f7f7fc;
        }

        .products-table tr:nth-child(odd) td {
            background: #fff;
        }

        .products-table tr:hover td {
            background: #f0efff;
        }

        .products-table tr:last-child td {
            border-bottom: none !important;
        }

        /* Edit and Delete Links */
        .products-table a {
            display: inline-block;
            padding: 7px 12px;
            margin: 2px;
            border-radius: 5px;
            background: #ff8a00;
            color: #fff !important;
            text-decoration: none;
            font-size: 12px;
            font-weight: 600;
        }

        .products-table a:hover {
            background: #e87900;
        }

        /* Mobile Responsive */
        @media (max-width: 700px) {
            .product-form-grid {
                grid-template-columns: 1fr;
                row-gap: 16px;
            }

            .product-panel {
                padding: 18px;
            }

            .products-table {
                min-width: 850px;
            }

            .product-search input[type=text] {
                max-width: 100%;
            }
        }
    </style>

</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="product-page">

        <div class="container-fluid">

            <!-- Page Heading -->
            <h2 class="product-heading">Manage Product Details</h2>

            <p class="text-muted mb-4">
                Add products, update prices and quantities,
                and maintain product descriptions.
            </p>

            <asp:Label ID="lblMessage" runat="server"
                EnableViewState="false" />

            <!-- ================================= -->
            <!-- ADD OR EDIT PRODUCT SECTION -->
            <!-- ================================= -->

            <div class="product-panel">

                <h4>
                    <asp:Label ID="lblFormTitle" runat="server"
                        Text="Add New Product" />
                </h4>

                <asp:HiddenField ID="hfProductID" runat="server" />

                <div class="product-form-grid">

                    <!-- Product Name -->
                    <div class="product-field">

                        <label>Product Name</label>

                        <asp:TextBox ID="txtProductName" runat="server"
                            CssClass="form-control"
                            MaxLength="150"
                            placeholder="Enter product name" />

                    </div>

                    <!-- Category -->
                    <div class="product-field">

                        <label>Category</label>

                        <asp:DropDownList ID="ddlCategory" runat="server"
                            CssClass="form-select"
                            AppendDataBoundItems="true">

                            <asp:ListItem Text="Select Category" Value="" />

                        </asp:DropDownList>

                    </div>

                    <!-- Price -->
                    <div class="product-field">

                        <label>Price (Rs.)</label>

                        <asp:TextBox ID="txtPrice" runat="server"
                            CssClass="form-control"
                            TextMode="Number"
                            placeholder="Enter price" />

                    </div>

                    <!-- Quantity -->
                    <div class="product-field">

                        <label>Quantity</label>

                        <asp:TextBox ID="txtQuantity" runat="server"
                            CssClass="form-control"
                            TextMode="Number"
                            placeholder="Enter quantity" />

                    </div>

                    <!-- Discount -->
                    <div class="product-field">

                        <label>Discount (%)</label>

                        <asp:TextBox ID="txtDiscount" runat="server"
                            CssClass="form-control"
                            TextMode="Number"
                            placeholder="Enter discount percentage" />

                    </div>

                    <!-- Description -->
                    <div class="product-field">

                        <label>Description</label>

                        <asp:TextBox ID="txtDescription" runat="server"
                            CssClass="form-control"
                            TextMode="MultiLine"
                            Rows="3"
                            placeholder="Enter product description" />

                    </div>

                    <!-- Product Image -->
                    <div class="product-field">

                        <label>Product Image</label>

                        <asp:FileUpload ID="fuProductImage" runat="server"
                            CssClass="form-control" />

                        <small class="text-muted">
                            Select an image for the product.
                        </small>

                    </div>

                </div>

                <!-- Form Buttons -->
                <div class="product-actions">

                    <asp:Button ID="btnSaveProduct" runat="server"
                        Text="Save Product"
                        CssClass="btn btn-purple"
                        OnClick="btnSaveProduct_Click" />

                    <asp:Button ID="btnClear" runat="server"
                        Text="Clear"
                        CssClass="btn btn-orange"
                        CausesValidation="false"
                        OnClick="btnClear_Click" />

                </div>

            </div>


            <!-- ================================= -->
            <!-- EXISTING PRODUCTS SECTION -->
            <!-- ================================= -->

            <div class="product-panel">

                <h4>Existing Products</h4>

                <!-- Search -->
                <div class="product-search">

                    <asp:TextBox ID="txtSearch" runat="server"
                        CssClass="form-control"
                        placeholder="Search products by name..." />

                    <asp:Button ID="btnSearch" runat="server"
                        Text="Search"
                        CssClass="btn btn-purple"
                        OnClick="btnSearch_Click" />

                    <asp:Button ID="btnShowAll" runat="server"
                        Text="Show All"
                        CssClass="btn btn-orange"
                        CausesValidation="false"
                        OnClick="btnShowAll_Click" />

                </div>

                <!-- Products Table -->
                <div class="table-responsive">

                    <asp:GridView ID="gvProducts" runat="server"
                        AutoGenerateColumns="False"
                        CssClass="products-table"
                        GridLines="None"
                        EmptyDataText="No products found."
                        DataKeyNames="ProductID"
                        OnRowEditing="gvProducts_RowEditing"
                        OnRowCancelingEdit="gvProducts_RowCancelingEdit"
                        OnRowUpdating="gvProducts_RowUpdating"
                        OnRowDeleting="gvProducts_RowDeleting">

                        <Columns>

                            <asp:BoundField DataField="ProductID"
                                HeaderText="ID" />

                            <asp:BoundField DataField="ProductName"
                                HeaderText="Product Name" />

                            <asp:BoundField DataField="Price"
                                HeaderText="Price (Rs.)"
                                DataFormatString="{0:N2}" />

                            <asp:BoundField DataField="Quantity"
                                HeaderText="Quantity" />

                            <asp:BoundField DataField="Discount"
                                HeaderText="Discount (%)"
                                DataFormatString="{0:N2}" />

                            <asp:BoundField DataField="Description"
                                HeaderText="Description" />

                            <asp:BoundField DataField="Image"
                                HeaderText="Image Path" />

                            <asp:CommandField
                                ShowEditButton="true"
                                ShowDeleteButton="true"
                                EditText="Edit"
                                DeleteText="Delete"
                                ControlStyle-CssClass="action-link"
                                CausesValidation="false" />

                        </Columns>

                    </asp:GridView>

                </div>

            </div>

        </div>

    </div>

</asp:Content>
