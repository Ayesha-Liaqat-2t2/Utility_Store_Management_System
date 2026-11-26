
<%@ Page Title="Contact Us"
    Language="C#"
    MasterPageFile="~/Site.Master"
    AutoEventWireup="true"
    CodeBehind="ContactUs.aspx.cs"
    Inherits="Utility_Store_Management_System.ContactUs" %>

<asp:Content ID="Content1"
    ContentPlaceHolderID="MainContent"
    runat="server">

<style>
    .contact-page {
        background: #f8f8fc;
        padding: 45px 20px;
        min-height: 650px;
    }

    .contact-heading {
        text-align: center;
        margin-bottom: 35px;
    }

    .contact-heading h1 {
        color: #17165c;
        font-weight: 700;
        font-size: 34px;
    }

    .contact-heading p {
        color: #666;
        margin-top: 10px;
    }

    .contact-container {
        max-width: 1100px;
        margin: auto;
        display: grid;
        grid-template-columns: 0.85fr 1.4fr;
        gap: 25px;
    }

    .contact-info, .contact-form {
        background: white;
        padding: 30px;
        border-radius: 14px;
        box-shadow: 0 4px 18px rgba(0,0,0,0.07);
    }

    .contact-info {
        background: #17165c;
        color: white;
    }

    .contact-info h2, .contact-form h2 {
        font-size: 23px;
        font-weight: 700;
        margin-bottom: 20px;
    }

    .contact-info p {
        color: #eee;
        line-height: 1.8;
        margin-bottom: 22px;
        overflow-wrap: anywhere;
    }

    .contact-info i {
        color: #ff8a00;
        font-size: 21px;
        margin-right: 10px;
    }

    .contact-form h2 {
        color: #17165c;
    }

    .contact-label {
        display: block;
        font-weight: 600;
        color: #333;
        margin: 14px 0 7px;
    }

    .contact-input {
        width: 100%;
        padding: 12px;
        border: 1px solid #ddd;
        border-radius: 7px;
        outline: none;
        box-sizing: border-box;
    }

    .contact-input:focus {
        border-color: #17165c;
    }

    .contact-submit {
        background: #ff8a00;
        color: white;
        border: none;
        border-radius: 7px;
        padding: 12px 28px;
        font-weight: 600;
        margin-top: 20px;
        cursor: pointer;
    }

    .contact-submit:hover {
        background: #e97800;
    }

    .contact-message {
        display: block;
        margin-top: 15px;
        font-weight: 600;
    }

    .contact-error {
        color: #dc3545;
        font-size: 13px;
    }

    @media(max-width: 768px) {
        .contact-container {
            grid-template-columns: 1fr;
        }

        .contact-page {
            padding: 30px 14px;
        }
    }
</style>

<div class="contact-page">

    <div class="contact-heading">
        <h1>Get in Touch</h1>
        <p>
            Have a question or need assistance?
            We are happy to help you.
        </p>
    </div>

    <div class="contact-container">

        <!-- Store Contact Information -->
        <div class="contact-info">

            <h2>Contact Information</h2>

            <p>
                <i class="bi bi-telephone-fill"></i>
                <strong>Phone</strong><br />
                0300-1234567
            </p>

            <p>
                <i class="bi bi-envelope-fill"></i>
                <strong>Email</strong><br />
                support@utilitystore.com
            </p>

            <p>
                <i class="bi bi-truck"></i>
                <strong>Delivery</strong><br />
                Free delivery on orders above Rs. 5,000.
            </p>

            <p>
                <i class="bi bi-headset"></i>
                <strong>Customer Support</strong><br />
                Send us your questions using the form.
                Our support team will review your message.
            </p>

        </div>

        <!-- Customer Contact Form -->
        <div class="contact-form">

            <h2>Send Us a Message</h2>

            <asp:Label ID="lblMessage"
                runat="server"
                CssClass="contact-message">
            </asp:Label>

            <asp:ValidationSummary
                ID="vsContact"
                runat="server"
                ValidationGroup="ContactForm"
                CssClass="contact-error"
                HeaderText="Please correct the following:" />

            <label class="contact-label">Full Name</label>

            <asp:TextBox ID="txtFullName"
                runat="server"
                CssClass="contact-input"
                MaxLength="100"
                placeholder="Enter your full name">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="rfvName"
                runat="server"
                ControlToValidate="txtFullName"
                ErrorMessage="Please enter your name."
                CssClass="contact-error"
                Display="Dynamic"
                ValidationGroup="ContactForm">
            </asp:RequiredFieldValidator>

            <label class="contact-label">Email Address</label>

            <asp:TextBox ID="txtEmail"
                runat="server"
                CssClass="contact-input"
                TextMode="Email"
                MaxLength="150"
                placeholder="Enter your email">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="rfvEmail"
                runat="server"
                ControlToValidate="txtEmail"
                ErrorMessage="Please enter your email."
                CssClass="contact-error"
                Display="Dynamic"
                ValidationGroup="ContactForm">
            </asp:RequiredFieldValidator>

            <asp:RegularExpressionValidator
                ID="revEmail"
                runat="server"
                ControlToValidate="txtEmail"
                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                ErrorMessage="Please enter a valid email address."
                CssClass="contact-error"
                Display="Dynamic"
                ValidationGroup="ContactForm">
            </asp:RegularExpressionValidator>

            <label class="contact-label">Subject</label>

            <asp:TextBox ID="txtSubject"
                runat="server"
                CssClass="contact-input"
                MaxLength="200"
                placeholder="Enter message subject">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="rfvSubject"
                runat="server"
                ControlToValidate="txtSubject"
                ErrorMessage="Please enter a subject."
                CssClass="contact-error"
                Display="Dynamic"
                ValidationGroup="ContactForm">
            </asp:RequiredFieldValidator>

            <label class="contact-label">Your Message</label>

            <asp:TextBox ID="txtUserMessage"
                runat="server"
                CssClass="contact-input"
                TextMode="MultiLine"
                Rows="5"
                placeholder="Write your message here">
            </asp:TextBox>

            <asp:RequiredFieldValidator
                ID="rfvMessage"
                runat="server"
                ControlToValidate="txtUserMessage"
                ErrorMessage="Please enter your message."
                CssClass="contact-error"
                Display="Dynamic"
                ValidationGroup="ContactForm">
            </asp:RequiredFieldValidator>

            <asp:Button ID="btnSendMessage"
                runat="server"
                Text="Send Message"
                CssClass="contact-submit"
                ValidationGroup="ContactForm"
                OnClick="btnSendMessage_Click" />

        </div>

    </div>
</div>

</asp:Content>
