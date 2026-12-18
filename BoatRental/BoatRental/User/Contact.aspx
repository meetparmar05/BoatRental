<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="BoatRental.User.Contact" %>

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

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Header Banner -->
    <div class="banner-header section-padding valign bg-img bg-fixed back-position-center" data-overlay-dark="7" data-background="img/slider/2.jpg">
        <div class="container">
            <div class="row">
                <div class="col-md-12 mt-30 caption text-center">
                    <h1>
                        <img src="img/sticker8.png" alt="Boat Sticker" style="width: 100px; vertical-align: middle;"><span>Contact</span>
                        <img src="img/sticker13.png" alt="Boat Sticker" style="width: 150px; vertical-align: middle;">Us
                            <img src="img/sticker2.png" alt="Boat Sticker" style="width: 100px; vertical-align: middle;"></h1>
                    <ul class="bread-crumb clearfix">
                        <li><a href="Default.aspx">Home</a></li>
                        <li>Contact</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
    <!-- Contact -->
    <section class="contact section-padding">
        <div class="container">
            <div class="row">
                <!-- contact info -->
                <div class="col-lg-5 col-md-12">
                    <div class="item">
                        <h2>
                            <img src="img/sticker4.png" alt="" style="width: 40px; vertical-align: middle;">Contact Info</h2>
                        <div class="phone-call">
                            <div class="icon"><span class="fa-light fa-phone"></span></div>
                            <div class="text">
                                <p>Phone Number</p>
                                <a href="tel:+11234560606">+01 123 456 007</a>
                            </div>
                        </div>
                        <div class="line-dec"></div>
                        <div class="phone-call">
                            <div class="icon"><span class="fa-light fa-envelope"></span></div>
                            <div class="text">
                                <p>Email Address</p>
                                <a href="mailto:info@harbour.com">info@BoatRental.com</a>
                            </div>
                        </div>
                        <div class="line-dec"></div>
                        <div class="phone-call">
                            <div class="icon"><span class="fa-light fa-location-dot"></span></div>
                            <div class="text">
                                <p>Office Address</p>
                                24 King St, SC 29401 USA
                            </div>
                        </div>
                    </div>
                </div>
                <!-- leave a message -->
                <div class="col-lg-6 offset-lg-1 col-md-12 mt-0">
                    <h2>
                        <img src="img/sticker9.png" alt="" style="width: 110px; vertical-align: middle;">Leave a Message<img src="img/sticker14.png" alt="" style="width: 110px; vertical-align: middle;"></h2>
                    <%--<form method="post" class="contact__form" action="https://duruthemes.com/demo/html/harbour/demo2/mail.php">--%>
                    <!-- form message -->
                    <div class="row">
                        <div class="col-12">
                            <div class="alert alert-success contact__msg" style="display: none" role="alert">Your message was sent successfully. </div>
                        </div>
                    </div>
                    <!-- form elements -->

                    <asp:Panel ID="ContactFormPanel" runat="server">
                        <div class="row">
                            <div class="col-md-6 form-group">
                                Name: <asp:Label ID="lblName" runat="server" ForeColor="#1e90ff" Font-Bold="true" Font-Size="Large"></asp:Label>
                            </div>
                            <div class="col-md-6 form-group">
                                Email: <asp:Label ID="lblEmail" runat="server" ForeColor="#1e90ff" Font-Bold="true" Font-Size="Large"></asp:Label>
                            </div>
                            
                            <div class="col-md-6 form-group">
                                <asp:TextBox ID="SubjectTextBox" runat="server" placeholder="Suject *" Height="50px"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="SubjectRequired" runat="server" ControlToValidate="SubjectTextBox" ErrorMessage="Subject is Required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                                <%--<input name="subject" type="text" placeholder="Subject *" required>--%>
                            </div>
                            <div class="col-md-6 form-group">
                                Contact No: <asp:Label ID="lblContact" runat="server" ForeColor="#1e90ff" Font-Bold="true" Font-Size="Large"></asp:Label>
                            </div>
                            <div class="col-md-12 form-group">
                                <asp:TextBox ID="MessageTextBox" runat="server" TextMode="MultiLine" placeholder="Message *" Rows="4"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="MessageTextBox" ErrorMessage="Message is Required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>

                                <%--<textarea name="message" id="message" cols="30" rows="4" placeholder="Message *" required></textarea>--%>
                            </div>
                            <div class="col-md-12" style="display:flex; justify-content:space-between">
                                <asp:Button ID="ContactButton" runat="server" Text="Send Message" CssClass="button-1" OnClick="ContactButton_Click"/>
                                <div class="align-align-self-end" style="padding-top: 10px;">
                                    <asp:Label ID="lblMsg" runat="server" Visible="false"></asp:Label>
                                </div>
                                <%--<button class="button-1"><span>Send Message</span></button>--%>
                            </div>
                        </div>
                    </asp:Panel>

                    <%--</form>--%>
                </div>
            </div>
        </div>
    </section>

</asp:Content>
