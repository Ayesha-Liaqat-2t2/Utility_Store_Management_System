
<%@ Page Title="Manage Customers"
    Language="C#"
    MasterPageFile="~/Admin/Admin.master"
    AutoEventWireup="true"
    CodeBehind="ManageCustomers.aspx.cs"
    Inherits="Utility_Store_Management_System.Admin.ManageCustomers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="TitleContent" runat="server">
    Manage Customers
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .customers-container {
            padding: 25px;
            background: #f8f8fc;
            min-height: 80vh;
        }

        .customers-heading {
            color: #17165c;
            font-weight: 700;
            margin-bottom: 20px;
        }

        .customers-card {
            background: white;
            padding: 22px;
            border-radius: 12px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
        }

        .btn-purple {
            background: #17165c;
            color: white;
            border: none;
        }

        .btn-purple:hover {
            background: #21156f;
            color: white;
        }

        .customers-grid {
            width: 100%;
            margin-top: 20px;
        }

        .customers-grid th {
            background: #17165c;
            color: white;
            padding: 12px;
        }

        .customers-grid td {
            padding: 11px;
            vertical-align: middle;
        }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <div class="customers-container">

        <h2 class="customers-heading">Manage Customers</h2>

        <div class="customers-card">

            <h5 style="color:#17165c; font-weight:600;">
                Customer Records
            </h5>

            <p class="text-muted">
                View and search registered customer accounts.
            </p>

            <div class="row g-2 mb-3">

                <div class="col-md-6">
                    <asp:TextBox
                        ID="txtSearch"
                        runat="server"
                        CssClass="form-control"
                        placeholder="Search by name, email or User ID">
                    </asp:TextBox>
                </div>

                <div class="col-md-3">
                    <asp:Button
                        ID="btnSearch"
                        runat="server"
                        Text="Search"
                        CssClass="btn btn-purple w-100"
                        OnClick="btnSearch_Click" />
                </div>

                <div class="col-md-3">
                    <asp:Button
                        ID="btnShowAll"
                        runat="server"
                        Text="Show All"
                        CssClass="btn btn-outline-secondary w-100"
                        OnClick="btnShowAll_Click" />
                </div>

            </div>

            <asp:Label
                ID="lblMessage"
                runat="server"
                CssClass="text-danger">
            </asp:Label>

            <div class="table-responsive">

                
<asp:GridView
    ID="gvCustomers"
    runat="server"
    AutoGenerateColumns="False"
    CssClass="table table-bordered table-hover customers-grid"
    GridLines="None"
    EmptyDataText="No customer records found."
    DataKeyNames="UserID">

    <Columns>

        <asp:BoundField
            DataField="UserID"
            HeaderText="Customer ID" />

        <asp:BoundField
            DataField="FullName"
            HeaderText="Full Name" />

        <asp:BoundField
            DataField="Email"
            HeaderText="Email Address" />

        <asp:BoundField
            DataField="PhoneNumber"
            HeaderText="Phone Number" />

        <asp:BoundField
            DataField="Role"
            HeaderText="Role" />

        <asp:TemplateField HeaderText="Orders">
            <ItemTemplate>
                <asp:HyperLink
                    ID="lnkViewOrders"
                    runat="server"
                    Text="View Orders"
                    CssClass="btn btn-sm btn-primary"
                    NavigateUrl='<%# "~/Admin/ManageOrders.aspx?name=" + Server.UrlEncode(Convert.ToString(Eval("FullName"))) + "&phone=" + Server.UrlEncode(Convert.ToString(Eval("PhoneNumber"))) %>'>
                </asp:HyperLink>
            </ItemTemplate>
        </asp:TemplateField>

    </Columns>

</asp:GridView>


            </div>

        </div>

    </div>

</asp:Content>
