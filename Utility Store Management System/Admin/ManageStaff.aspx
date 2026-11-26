
<%@ Page Title="Manage Staff"
    Language="C#"
    MasterPageFile="~/Admin/Admin.master"
    AutoEventWireup="true"
    CodeBehind="ManageStaff.aspx.cs"
    Inherits="Utility_Store_Management_System.Admin.ManageStaff" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="TitleContent"
    runat="server">
    Manage Staff
</asp:Content>

<asp:Content ID="Content2"
    ContentPlaceHolderID="MainContent"
    runat="server">

    <style>
        .page-heading {
            color: #17165c;
            margin-bottom: 8px;
        }

        .page-description {
            color: #777;
            margin-bottom: 25px;
        }

        .staff-panel {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 18px rgba(0,0,0,.06);
            margin-bottom: 25px;
        }

        .staff-panel h3 {
            color: #17165c;
            margin-top: 0;
            margin-bottom: 20px;
        }

        .staff-form {
            display: grid;
            grid-template-columns: repeat(2, minmax(0, 1fr));
            gap: 18px;
        }

        .field label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .field input {
            width: 100%;
            padding: 11px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        .action-button {
            background: #17165c;
            color: white;
            border: none;
            padding: 11px 18px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .secondary-button {
            background: #ff8a00;
            color: white;
            border: none;
            padding: 11px 18px;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .search-box {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }

        .search-box input {
            flex: 1;
            min-width: 0;
            padding: 11px;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        .message {
            display: block;
            margin-bottom: 15px;
            font-weight: bold;
        }

        .table-wrapper {
            overflow-x: auto;
        }

        .staff-table {
            width: 100%;
            border-collapse: collapse;
            min-width: 650px;
        }

        .staff-table th {
            background: #17165c;
            color: white;
            padding: 12px;
            text-align: left;
        }

        .staff-table td {
            padding: 12px;
            border-bottom: 1px solid #eee;
        }

        .staff-table tr:hover td {
            background: #f8f8fc;
        }

        @media(max-width: 600px) {
            .staff-form {
                grid-template-columns: 1fr;
            }

            .staff-panel {
                padding: 18px;
            }

            .search-box {
                flex-wrap: wrap;
            }
        }
    </style>

    <h1 class="page-heading">Manage Staff</h1>

    <p class="page-description">
        View staff accounts and manage staff information.
    </p>

    <asp:Label ID="lblMessage"
        runat="server"
        CssClass="message"
        EnableViewState="false" />

    <section class="staff-panel">
        <h3>Add Staff Account</h3>

        <div class="staff-form">

            <div class="field">
                <label for="txtFullName">Full Name</label>
                <asp:TextBox ID="txtFullName"
                    runat="server"
                    MaxLength="100"
                    placeholder="Enter full name" />
            </div>

            <div class="field">
                <label for="txtEmail">Email Address</label>
                <asp:TextBox ID="txtEmail"
                    runat="server"
                    TextMode="Email"
                    MaxLength="100"
                    placeholder="Enter email address" />
            </div>

            <div class="field">
                <label for="txtPhone">Phone Number</label>
                <asp:TextBox ID="txtPhone"
                    runat="server"
                    MaxLength="20"
                    placeholder="Enter phone number" />
            </div>

            <div class="field">
                <label for="txtPassword">Password</label>
                <asp:TextBox ID="txtPassword"
                    runat="server"
                    TextMode="Password"
                    MaxLength="256"
                    placeholder="Enter initial password" />
            </div>

        </div>

        <p>
            <asp:Button ID="btnAddStaff"
                runat="server"
                Text="Add Staff"
                CssClass="action-button"
                OnClick="btnAddStaff_Click" />
        </p>
    </section>

    <section class="staff-panel">
        <h3>Staff Accounts</h3>

        <div class="search-box">
            <asp:TextBox ID="txtSearch"
                runat="server"
                placeholder="Search by name or email" />

            <asp:Button ID="btnSearch"
                runat="server"
                Text="Search"
                CssClass="action-button"
                OnClick="btnSearch_Click" />

            <asp:Button ID="btnShowAll"
                runat="server"
                Text="Show All"
                CssClass="secondary-button"
                OnClick="btnShowAll_Click" />
        </div>

        <div class="table-wrapper">
            <asp:GridView ID="gvStaff"
                runat="server"
                AutoGenerateColumns="False"
                CssClass="staff-table"
                GridLines="None"
                EmptyDataText="No staff accounts found."
                DataKeyNames="StaffID"
                OnRowEditing="gvStaff_RowEditing"
                OnRowCancelingEdit="gvStaff_RowCancelingEdit"
                OnRowUpdating="gvStaff_RowUpdating">

                <Columns>
                    <asp:BoundField
                        DataField="StaffID"
                        HeaderText="Staff ID"
                        ReadOnly="True" />

                    <asp:BoundField
                        DataField="FullName"
                        HeaderText="Full Name" />

                    <asp:BoundField
                        DataField="Email"
                        HeaderText="Email" />

                    <asp:BoundField
                        DataField="PhoneNumber"
                        HeaderText="Phone Number" />

                    <asp:BoundField
                        DataField="CreatedDate"
                        HeaderText="Created Date"
                        DataFormatString="{0:dd MMM yyyy}"
                        ReadOnly="True" />

                    <asp:CommandField
                        ShowEditButton="True"
                        EditText="Edit"
                        UpdateText="Save"
                        CancelText="Cancel" />
                </Columns>
            </asp:GridView>
        </div>
    </section>

</asp:Content>
