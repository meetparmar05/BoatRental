<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="BoatRental.User.Dashboard" %>

<%@ Import Namespace="BoatRental.Helpers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Custom styles for enhanced professional look */
        nav
        {
            background-color: #061138;
        }

        body
        {
            background-color: #dee2e6;
        }

        .dashboard-card
        {
            border: 1px solid #dee2e6;
            border-radius: 0.5rem;
            background-color: #ffffff;
            box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
            padding: 20px;
        }

        .dashboard-header
        {
            font-size: 1.75rem;
            font-weight: 600;
            color: #1e90ff;
            margin-bottom: 20px;
        }


        .info-label
        {
            font-weight: bold;
            color: #061138;
        }

        .info-value
        {
            font-size: 1.1rem;
            font-weight: 500;
            color: #6c757d;
        }

        .booking-history-table
        {
            border: 1px solid #dee2e6;
            border-radius: 0.5rem;
            overflow: hidden;
        }

            .booking-history-table thead
            {
                background-color: #061138;
                color: #ffffff;
            }

        .table-row:hover
        {
            background-color: #f8f9fa;
        }

        .table-row td
        {
             border: 1px solid #dee2e6;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Header Banner -->
    <div class="banner-header section-padding valign bg-img bg-fixed back-position-bottom" data-overlay-dark="7" data-background="img/slider/2.jpg">
        <div class="container">
            <div class="row">
                <div class="col-md-12 caption text-center mt-30">
                    <%--<h5><span>↗</span> Welcome</h5>--%>
                    <h1>
                        <img src="img/sticker1.png" alt="" style="width: 200px; vertical-align: middle;">User <span>Dashboard</span><img src="img/sticker7.png" alt="" style="width: 200px; vertical-align: middle;"></h1> 
                    <ul class="bread-crumb clearfix">
                        <li><a href="Default.aspx">Home</a></li>
                        <li>Dashboard</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>

    <section class="container mt-5 mb-5">
        <!-- User Information Section -->
        <div class="row">
            <div class="col-lg-12">
                <div class="dashboard-card">
                    <div class="dashboard-header">User Information</div>
                   
                    <div class="row mb-3">
                        <div class="col-md-3 info-label">Full Name:</div>
                        <div class="col-md-9 info-value">
                            <asp:Label ID="lblUsername" runat="server"></asp:Label>
                        </div>
                    </div>
                    <div class="row mb-3">
                        <div class="col-md-3 info-label">Email Address:</div>
                        <div class="col-md-9 info-value">
                            <asp:Label ID="lblEmail" runat="server"></asp:Label>
                        </div>
                    </div>
                    <div class="row mb-3">
                        <div class="col-md-3 info-label">Mobile Number:</div>
                        <div class="col-md-9 info-value">
                            <asp:Label ID="lblMobileNo" runat="server"></asp:Label>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-md-3 info-label">Account Created On:</div>
                        <div class="col-md-9 info-value">
                            <asp:Label ID="lblCreatedDate" runat="server"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Booking History Section -->
        <div class="row mt-5">
            <div class="col-lg-12">
                <div class="dashboard-card">
                    <div class="dashboard-header">Booking Request History</div>
                    
                    <asp:Repeater ID="rBookingHistory" runat="server">
                        <HeaderTemplate>
                            <div class="booking-history-table">
                                <table class="table table-hover table-bordered">
                                    <thead>
                                        <tr>
                                            <th>No.</th>
                                            <!-- Added column for serial number -->
                                            <th>Category</th>
                                            <th>Boat Images</th>
                                            <th>Boat Name</th>
                                            <th>Price</th>
                                            <th>Booking Date</th>
                                            <th>No. of Guests</th>
                                            <th>Enquiry</th>
                                            <th>Status</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr class="table-row">
                                <!-- Display the serial number -->
                                <td><%# Container.ItemIndex + 1 %></td>

                                <td><%# Eval("CategoryName") %></td>
                                <td>
                                    <div class="gap-2">
                                        <a href='<%# Eval("image_path") %>' title="<%# Eval("Boat_Name") %>" class="img-zoom">
                                            <img alt="Boat Image" class="img-thumbnail" style="max-height: 100px; max-width: 100px;" src='<%# Utils.GetImageUrl(Eval("image_path")) %>' />
                                        </a>
                                        <a href='<%# Eval("image_path1") %>' title="<%# Eval("Boat_Name") %>" class="img-zoom">
                                            <img alt="Boat Image" class="img-thumbnail" style="max-height: 100px; max-width: 100px;" src='<%# Utils.GetImageUrl(Eval("image_path1")) %>' />
                                        </a>
                                        <br />
                                        <a href='<%# Eval("image_path2") %>' title="<%# Eval("Boat_Name") %>" class="img-zoom">
                                            <img alt="Boat Image" class="img-thumbnail" style="max-height: 100px; max-width: 100px;" src='<%# Utils.GetImageUrl(Eval("image_path2")) %>' />
                                        </a>
                                        <a href='<%# Eval("image_path3") %>' title="<%# Eval("Boat_Name") %>" class="img-zoom">
                                            <img alt="Boat Image" class="img-thumbnail" style="max-height: 100px; max-width: 100px;" src='<%# Utils.GetImageUrl(Eval("image_path3")) %>' />
                                        </a>
                                    </div>
                                </td>

                                <td><%# Eval("Boat_Name") %></td>
                                <td>₹<%# Eval("Price") %></td>
                                <td><%# Eval("Booking_Date", "{0:MMMM dd, yyyy}") %></td>
                                <td><%# Eval("Number_Of_People") %></td>
                                <td><%# Eval("Enquiry") %></td>
                                <td>
                                    <span class='<%# Eval("Status").ToString() == "Confirmed" ? "badge bg-success" : "badge bg-warning text-dark" %>'>
                                        <%# Eval("Status") %>
                                    </span>
                                </td>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                            </tbody>
                                </table>
                            </div>
                       
                        </FooterTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </section>

</asp:Content>
