<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="BoatRental.User.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <script>
        /*For disappearing alert message*/
        window.onload = function () {
            var seconds = 5;
            setTimeout(function () {
                document.getElementById("<%=lblMsg.ClientID %>").style.display = "none";
            }, seconds * 1000);
        };
    </script>
    <style>
        /* Container styling */
        .login-container
        {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-attachment:fixed;
            background-image: url('img/yachts/17.jpg');
            background-size: cover;
            background-position: center;
            padding: 0 10px;
        }

        /* Card styling */
        .login-card
        {
            width: 100%;
            max-width: 400px;
            background-color: #fff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.1);
        }

            /* Card title styling */
            .login-card h2
            {
                color: #007BFF;
                margin-bottom: 2px;
                font-size: 24px;
                font-weight: 600;
                text-align: center;
            }

        /* Form styling */
        .login-form
        {
            display: flex;
            flex-direction: column;
        }

            .login-form label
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
        .login-form input
        {
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 10px;
            transition: border-color 0.3s;
        }

            /* Input focus styling */
            .login-form input:focus
            {
                border-color: #007BFF;
            }

        /* Button styling */
        .LoginSubmit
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
            .LoginSubmit:hover
            {
                background-color: #0056b3;
            }

        /* Switch link styling */
        .login-switch
        {
            margin-top: 20px;
            font-size: 14px;
            color: #555;
        }

            .login-switch a
            {
                color: #007BFF;
                text-decoration: none;
                font-weight: 500;
            }

                .login-switch a:hover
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

    <div class="login-container">
        <div class="login-card">
            <h2>Login Form</h2>
            <asp:Panel ID="LoginFormPanel" runat="server">

                <div class="sectionElement">
                    <asp:Label ID="EmailLabel" runat="server" Text="Email"></asp:Label>
                    <asp:RequiredFieldValidator ID="EmailRequired" runat="server" ControlToValidate="EmailTextBox" ErrorMessage="Required." ForeColor="Red" Display="Dynamic" />
                    <asp:RegularExpressionValidator ID="EmailRegex" runat="server"
                        ControlToValidate="EmailTextBox" ErrorMessage="Invalid format." ValidationExpression="^\w+([-+.'']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$" ForeColor="Red" Display="Dynamic" />
                    <asp:TextBox ID="EmailTextBox" runat="server" TextMode="Email" Placeholder="Enter your email" Height="50px"></asp:TextBox>
                </div>

                <%--<div class="sectionElement">
                    <asp:Label ID="UsernameLabel" runat="server" Text="Username"></asp:Label>
                    <asp:RequiredFieldValidator ID="UsernameRequired" runat="server" ControlToValidate="UsernameTextBox" ErrorMessage="Username is required." ForeColor="Red" />
                    <asp:TextBox ID="UsernameTextBox" runat="server" Placeholder="Enter your username" Height="50px"></asp:TextBox>
                </div>--%>

                <div class="sectionElement">
                    <asp:Label ID="PasswordLabel" runat="server" Text="Password"></asp:Label>
                    <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" ControlToValidate="PasswordTextBox" ErrorMessage="Required." ForeColor="Red" />
                    <asp:TextBox ID="PasswordTextBox" runat="server" TextMode="Password" Placeholder="Enter your password" Height="50px"></asp:TextBox>
                </div>

                <div style="display: flex; justify-content: space-between;">
                    <asp:Button ID="LoginButton" runat="server" Text="Login" CssClass="LoginSubmit" OnClick="LoginButton_Click" />
                    <div class="align-align-self-end" style="padding-top: 10px;">
                        <asp:Label ID="lblMsg" runat="server" Visible="false"></asp:Label>
                    </div>
                </div>
            </asp:Panel>
            <div class="login-switch">
                Don't have an account? <a href="Register.aspx">Register here</a>
            </div>
        </div>
    </div>

</asp:Content>
