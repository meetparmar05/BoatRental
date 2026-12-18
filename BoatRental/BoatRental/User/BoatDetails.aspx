<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.Master" AutoEventWireup="true" CodeBehind="BoatDetails.aspx.cs" Inherits="BoatRental.User.BoatDetails" %>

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

    <%--slider--%>
    <header class="header slider" style="min-height: 80%; overflow: hidden; position: relative;">
        <div class="owl-carousel owl-theme" style="height: 80vh; max-height: 80vh;">
            <asp:Repeater ID="rptImages" runat="server">
                <ItemTemplate>
                    <div class="text-center item bg-img" style='background-image: url(<%# Eval("ImagePath") %>); background-size: 100% 100%; background-position: bottom; background-repeat: no-repeat; height: 100%; width: 100%;'></div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
        <!-- Boat Name in the Center -->
        <div class="boat-name" style="position: absolute; top: 90%; left: 20%; transform: translate(-50%, -50%); color: White; font-size: 36px; font-weight: bold; z-index: 1; background-color: #1e90ff; padding: 10px; border-radius: 10px;">
            <asp:Label ID="lblBoatName" runat="server"></asp:Label>
        </div>
    </header>

    <!-- Yacht Page -->
    <section class="yacht-detail" style="margin-top: 50px;">
        <div class="container">
            <div class="row">
                <div class="col-lg-8 col-md-12 mb-30">

                    <%--Rent Price--%>
                    <div class="section-title mb-30">
                        Rent - <span>₹<asp:Label ID="lblPrice" runat="server"></asp:Label></span>/ Hour
                    </div>

                    <!-- info -->
                    <p class="mb-0">
                        <asp:Label ID="lblBoatDescription" runat="server"></asp:Label>
                    </p>

                    <%--Location Year--%>
                    <div class="yacht-table">
                        <span><i class="fa fa-map-marker-alt"></i>Location</span>
                        <p>Goa</p>
                    </div>

                    <%--Guestes--%>
                    <div class="yacht-table">
                        <span><i class="flaticon-user"></i>Guests</span>
                        <p>
                            <asp:Label ID="lblGuests" runat="server"></asp:Label>
                        </p>
                    </div>

                    <%--Build Year--%>
                    <div class="yacht-table">
                        <span><i class="flaticon-rudder"></i>Build</span>
                        <p>
                            <asp:Label ID="lblBuildYear" runat="server"></asp:Label>
                        </p>
                    </div>
                    
                    <!-- cancel -->
                    <h6 class="mt-30">Cancellation Policy</h6>
                    <p>
                        We strive to make booking simple and hassle-free. 
                        If you need to cancel or reschedule your Boat reservation, please Call Us for cancellation at least 48 hours before your scheduled departure.
                        No fees are charged for cancellations. If you wish to change your reservation, we’ll do our best to accommodate your new dates or preferences.
                        Thank you for your understanding. Any inquiries, feel free to contact us.
                    </p>
                </div>

                <!-- Sidebar -->
                <div class="col-lg-4 col-md-12">
                    <div class="sidebar-form">
                        <div class="head">
                            <h3>Make A Reservation</h3>
                            <p>Please Call Us To Ensure</p>
                        </div>
                        <div class="con">
                            <!-- Use a Panel instead of a form -->
                            <asp:Panel ID="pnlReservation" runat="server">
                                <div class="row">

                                    <!-- Name (Auto-filled from Session, shown as label) -->
                                    <div class="col-md-12 form-group">
                                        Name:
                                        <asp:Label ID="lblName" runat="server" Text="Name: " ForeColor="#1e90ff" Font-Bold="true" Font-Size="Large" />
                                    </div>

                                    <!-- Email Address (Auto-filled from Session, shown as label) -->
                                    <div class="col-md-12 form-group">
                                        Email:
                                        <asp:Label ID="lblEmail" runat="server" Text="Email: " ForeColor="#1e90ff" Font-Bold="true" Font-Size="Large" />
                                    </div>



                                    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

                                    <!-- AJAX UpdatePanel for partial postbacks -->
                                    <asp:UpdatePanel ID="UpdatePanel1" runat="server" UpdateMode="Conditional">
                                        <ContentTemplate>
                                            <div class="col-md-12 form-group">
                                                <!-- Travel Date Input -->
                                                <asp:TextBox ID="txtTravelDate" runat="server" CssClass="form-control" placeholder="Select Travel Date" TextMode="Date" AutoPostBack="True"
                                                    OnTextChanged="txtTravelDate_TextChanged">
                                                </asp:TextBox>
                                                <asp:Label ID="errorTravelDate" runat="server" Text="" ForeColor="Red" Visible="False"></asp:Label>
                                            </div>


                                            <div class="col-md-12 form-group">
                                                <!-- Number of People Dropdown List -->
                                                <asp:DropDownList
                                                    ID="ddlPeople"
                                                    runat="server"
                                                    CssClass="form-control">
                                                    <asp:ListItem Text="Select Number of People" Value="" />
                                                </asp:DropDownList>

                                                <asp:RequiredFieldValidator
                                                    ID="rfvPeople"
                                                    runat="server"
                                                    ControlToValidate="ddlPeople"
                                                    InitialValue="Select Number of People"
                                                    ErrorMessage="Number of People is required"
                                                    ForeColor="Red"
                                                    Display="Dynamic" />

                                                <asp:RangeValidator
                                                    ID="rvPeople"
                                                    runat="server"
                                                    ControlToValidate="ddlPeople"
                                                    MinimumValue="1"
                                                    MaximumValue="100"
                                                    Type="Integer"
                                                    ErrorMessage="Please select a valid number between 1 and 100"
                                                    ForeColor="Red"
                                                    Display="Dynamic" />
                                            </div>


                                            <!-- Your Enquiry -->
                                            <div class="col-md-12 form-group">
                                                <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4" placeholder="Your Enquiry"></asp:TextBox>
                                                <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="txtMessage" InitialValue="" ErrorMessage="Message is required" ForeColor="Red"></asp:RequiredFieldValidator>
                                            </div>

                                            <!-- Submit Button -->
                                            <div class="col-md-12">
                                                <asp:Button ID="btnSubmitBookingRequest" runat="server" Text="Book Now" CssClass="button-1" OnClick="btnSubmitBookingRequest_Click" />

                                            </div>

                                        </ContentTemplate>
                                    </asp:UpdatePanel>


                                </div>
                            </asp:Panel>
                            <div class="align-align-self-end" style="padding-top: 10px;">
                                <asp:Label ID="lblMsg" runat="server" Visible="false"></asp:Label>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>



    <!-- Gallery -->
    <section class="gallery-image pb-70">
        <div class="container">
            <div class="gallery-image-carousel owl-theme owl-carousel">
                <asp:Repeater ID="rptGalleryImages" runat="server">
                    <ItemTemplate>
                        <div class="single-item">
                            <a href='<%# Eval("ImagePath") %>' title="" class="img-zoom">
                                <div class="gallery-box">
                                    <div class="gallery-img"">
                                        <img src='<%# Eval("ImagePath") %>' class="img-fluid mx-auto d-block" alt="Boat Image"  style="height:500px; width:100%; object-fit:cover;">
                                    </div>
                                </div>
                            </a>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </section>

</asp:Content>
