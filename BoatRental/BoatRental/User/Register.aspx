<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="BoatRental.User.Register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Container styling */
        .register-container
        {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-image: url('img/yachts/17.jpg');
            background-size: cover;
            background-position: center;
            padding: 0 10px;
        }

        /* Card styling */
        .register-card
        {
            width: 100%;
            max-width: 400px;
            background-color: #fff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
        }

            /* Card title styling */
            .register-card h2
            {
                color: #007BFF;
                margin-bottom: 2px;
                font-size: 24px;
                font-weight: 600;
                text-align: center;
            }

        /* Form styling */
        .register-form
        {
            display: flex;
            flex-direction: column;
        }

            .register-form label
            {
                text-align: left;
                margin-bottom: 5px;
                font-size: 10px;
                color: #333;
                font-weight: 500;
            }

        .sectionElement
        {
            padding-top: 10px;
            padding-bottom: 10px;
        }

        /* Input field styling */
        .register-form input
        {
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 10px;
            transition: border-color 0.3s;
        }

            /* Input focus styling */
            .register-form input:focus
            {
                border-color: #007BFF;
            }

        /* Button styling */
        .RegisterSubmit
        {
            padding: 12px;
            background-color: #007BFF;
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 500;
            cursor: pointer;
            transition: background-color 0.3s;
        }

            /* Button hover effect */
            .RegisterSubmit:hover
            {
                background-color: #0056b3;
            }

        /* Switch link styling */
        .register-switch
        {
            margin-top: 20px;
            font-size: 14px;
            color: #555;
        }

            .register-switch a
            {
                color: #007BFF;
                text-decoration: none;
                font-weight: 500;
            }

                .register-switch a:hover
                {
                    text-decoration: underline;
                }

        /* Error message styling */
        .error-message
        {
            color: red;
            font-size: 12px;
            margin-top: -12px;
            margin-bottom: 18px;
        }
    </style>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="register-container">
        <div class="register-card">
            <h2>Register Form</h2>
            <%--  <asp:Panel ID="RegisterFormPanel" runat="server">

                <asp:Label ID="FullNameLabel" runat="server" Text="Full Name"></asp:Label>
                <asp:TextBox ID="FullNameTextBox" runat="server" Placeholder="Enter your full name"></asp:TextBox>

                <asp:Label ID="EmailLabel" runat="server" Text="Email"></asp:Label>
                <asp:TextBox ID="EmailTextBox" runat="server" TextMode="Email" Placeholder="Enter your email"></asp:TextBox>

                <asp:Label ID="PasswordLabel" runat="server" Text="New Password"></asp:Label>
                <asp:TextBox ID="PasswordTextBox" runat="server" TextMode="Password" Placeholder="Enter your new password"></asp:TextBox>

                <asp:Label ID="ContactLabel" runat="server" Text="Contact No."></asp:Label>
                <asp:TextBox ID="ContactTextBox" runat="server" Placeholder="Enter your contact number"></asp:TextBox>

                <asp:Button ID="RegisterButton" runat="server" Text="Register" CssClass="RegisterSubmit" OnClick="RegisterButton_Click" />
            </asp:Panel>--%>

            <asp:Panel ID="RegisterFormPanel" runat="server">

                <div>
                    <asp:Label ID="FullNameLabel" runat="server" Text="Full Name"></asp:Label>
                    <asp:RequiredFieldValidator ID="FullNameRequired" runat="server" ControlToValidate="FullNameTextBox" ErrorMessage="Required." ForeColor="Red" />
                    <asp:TextBox ID="FullNameTextBox" runat="server" Placeholder="Enter your full name" Height="45px"></asp:TextBox>
                </div>

                <div class="sectionElement">
                    <asp:Label ID="EmailLabel" runat="server" Text="Email"></asp:Label>
                    <asp:RequiredFieldValidator ID="EmailRequired" runat="server" ControlToValidate="EmailTextBox" ErrorMessage="Required." ForeColor="Red" Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="EmailRegex" runat="server"
                        ControlToValidate="EmailTextBox" ErrorMessage="Invalid format." ValidationExpression="^\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$" ForeColor="Red" Display="Dynamic" />
                    <asp:TextBox ID="EmailTextBox" runat="server" TextMode="Email" Placeholder="Enter your email" Height="45px"></asp:TextBox>
                </div>

                <div class="sectionElement">
                    <asp:Label ID="PasswordLabel" runat="server" Text="New Password"></asp:Label>
                    <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" ControlToValidate="PasswordTextBox" ErrorMessage="Required." ForeColor="Red" />
                    <asp:TextBox ID="PasswordTextBox" runat="server" TextMode="Password" Placeholder="Enter your new password" Height="45px"></asp:TextBox>
                </div>

                <div class="sectionElement">
                    <asp:Label ID="ContactLabel" runat="server" Text="Contact No."></asp:Label>
                    <asp:RequiredFieldValidator ID="ContactRequired" runat="server" ControlToValidate="ContactTextBox" ErrorMessage="Required." ForeColor="Red" Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="ContactRegex" runat="server" ControlToValidate="ContactTextBox" ErrorMessage="Invalid." ValidationExpression="^\d{10}$" ForeColor="Red" Display="Dynamic" />
                    <asp:TextBox ID="ContactTextBox" runat="server" Placeholder="Enter your contact number" TextMode="Number" Height="45px"></asp:TextBox>
                </div>


                <asp:Button ID="RegisterButton" runat="server" Text="Register" CssClass="RegisterSubmit" OnClick="RegisterButton_Click" />
            </asp:Panel>
            <div class="register-switch">
                Already have an account? <a href="Login.aspx">Login here</a>
            </div>
        </div>
    </div>

</asp:Content>
