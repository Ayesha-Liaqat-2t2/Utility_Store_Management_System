
<%@ Page Title="Manage Customer Messages"
    Language="C#"
    MasterPageFile="~/Staff/Staff.master"
    AutoEventWireup="true"
    CodeBehind="ManageMessages.aspx.cs"
    Inherits="Utility_Store_Management_System.Staff.ManageMessages" %>

<asp:Content ID="HeadContent1"
    ContentPlaceHolderID="HeadContent"
    runat="server">

<style>
    .messages-page {
        padding: 35px 20px;
        background: #f8f8fc;
        min-height: 65vh;
    }

    .messages-container {
        max-width: 1250px;
        margin: auto;
    }

    .messages-title {
        color: #17165c;
        font-weight: 700;
        margin-bottom: 8px;
    }

    .messages-subtitle {
        color: #777;
        margin-bottom: 25px;
    }

    .messages-panel {
        background: white;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 4px 16px rgba(0,0,0,.06);
    }

    .messages-search {
        display: flex;
        gap: 10px;
        margin-bottom: 20px;
        flex-wrap: wrap;
    }

    .messages-search input {
        max-width: 350px;
    }

    .messages-table {
        width: 100%;
    }

    .messages-table th {
        background: #17165c;
        color: white;
        padding: 13px;
        white-space: nowrap;
    }

    .messages-table td {
        padding: 13px;
        vertical-align: middle;
    }

    .messages-btn {
        background: #17165c;
        color: white;
        border: none;
        border-radius: 6px;
        padding: 7px 13px;
        text-decoration: none;
        display: inline-block;
    }

    .messages-btn:hover {
        background: #ff8a00;
        color: white;
    }

    .message-status {
        font-weight: 600;
    }

    .message-details {
        background: white;
        padding: 25px;
        margin-top: 25px;
        border-radius: 12px;
        box-shadow: 0 4px 16px rgba(0,0,0,.06);
    }

    .message-details h3 {
        color: #17165c;
        font-weight: 700;
        margin-bottom: 20px;
    }

    .detail-label {
        font-weight: 700;
        color: #333;
    }

    .message-content {
        background: #f8f8fc;
        padding: 15px;
        border-radius: 7px;
        white-space: pre-wrap;
        overflow-wrap: anywhere;
    }

    .reply-link {
        background: #ff8a00;
        color: white;
        padding: 9px 15px;
        border-radius: 6px;
        text-decoration: none;
        display: inline-block;
        font-weight: 600;
    }

    .reply-link:hover {
        background: #e87900;
        color: white;
    }

    @media(max-width: 768px) {
        .messages-panel {
            padding: 12px;
        }

        .messages-page {
            padding: 25px 10px;
        }
    }
</style>

</asp:Content>

<asp:Content ID="MainContent1"
    ContentPlaceHolderID="MainContent"
    runat="server">

<div class="messages-page">
    <div class="messages-container">

        <h2 class="messages-title">
            <i class="bi bi-envelope"></i>
            Manage Customer Messages
        </h2>

        <p class="messages-subtitle">
            View customer questions and manage support requests.
        </p>

        <div class="messages-panel">

            <div class="messages-search">

                <asp:TextBox ID="txtSearch"
                    runat="server"
                    CssClass="form-control"
                    placeholder="Search name, email or subject">
                </asp:TextBox>

                <asp:Button ID="btnSearch"
                    runat="server"
                    Text="Search"
                    CssClass="btn btn-warning"
                    OnClick="btnSearch_Click" />

                <asp:Button ID="btnShowAll"
                    runat="server"
                    Text="Show All"
                    CssClass="btn btn-secondary"
                    OnClick="btnShowAll_Click" />

            </div>

            <asp:Label ID="lblListMessage"
                runat="server"
                CssClass="text-danger d-block mb-3">
            </asp:Label>

            <div class="table-responsive">

                <asp:GridView ID="gvMessages"
                    runat="server"
                    AutoGenerateColumns="False"
                    DataKeyNames="ContactMessageID"
                    CssClass="table table-bordered table-hover messages-table"
                    GridLines="None"
                    EmptyDataText="No customer messages found."
                    OnSelectedIndexChanged="gvMessages_SelectedIndexChanged">

                    <Columns>

                        <asp:BoundField
                            DataField="ContactMessageID"
                            HeaderText="ID" />

                        <asp:BoundField
                            DataField="FullName"
                            HeaderText="Customer" />

                        <asp:BoundField
                            DataField="Email"
                            HeaderText="Email" />

                        <asp:BoundField
                            DataField="Subject"
                            HeaderText="Subject" />

                        <asp:BoundField
                            DataField="SubmittedAt"
                            HeaderText="Date"
                            DataFormatString="{0:dd MMM yyyy}" />

                        <asp:BoundField
                            DataField="Status"
                            HeaderText="Status" />

                        <asp:CommandField
                            ShowSelectButton="True"
                            SelectText="View"
                            ControlStyle-CssClass="messages-btn" />

                    </Columns>

                </asp:GridView>

            </div>

        </div>

        <asp:Panel ID="pnlMessageDetails"
            runat="server"
            Visible="false"
            CssClass="message-details">

            <h3>Customer Message Details</h3>

            <p>
                <span class="detail-label">Customer:</span>
                <asp:Label ID="lblCustomerName" runat="server" />
            </p>

            <p>
                <span class="detail-label">Email:</span>
                <asp:Label ID="lblCustomerEmail" runat="server" />
            </p>

            <p>
                <span class="detail-label">Subject:</span>
                <asp:Label ID="lblSubject" runat="server" />
            </p>

            <p>
                <span class="detail-label">Submitted:</span>
                <asp:Label ID="lblSubmittedAt" runat="server" />
            </p>

            <p class="detail-label">Customer Message:</p>

            <div class="message-content">
                <asp:Literal ID="litCustomerMessage"
                    runat="server">
                </asp:Literal>
            </div>

            <div class="mt-4">

                <asp:HyperLink ID="lnkReplyEmail"
                    runat="server"
                    CssClass="reply-link"
                    Target="_blank">
                    <i class="bi bi-envelope"></i>
                    Reply by Email
                </asp:HyperLink>

            </div>

            <div class="mt-4">

                <label class="detail-label">
                    Update Message Status
                </label>

                <asp:DropDownList ID="ddlStatus"
                    runat="server"
                    CssClass="form-select mt-2"
                    Width="220px">

                    <asp:ListItem Text="New" Value="New" />
                    <asp:ListItem Text="In Progress" Value="In Progress" />
                    <asp:ListItem Text="Replied" Value="Replied" />
                    <asp:ListItem Text="Closed" Value="Closed" />

                </asp:DropDownList>

                <asp:Button ID="btnUpdateStatus"
                    runat="server"
                    Text="Save Status"
                    CssClass="btn btn-warning mt-3"
                    OnClick="btnUpdateStatus_Click" />

                <asp:Label ID="lblUpdateMessage"
                    runat="server"
                    CssClass="d-block mt-2">
                </asp:Label>

            </div>

        </asp:Panel>

    </div>
</div>

</asp:Content>
