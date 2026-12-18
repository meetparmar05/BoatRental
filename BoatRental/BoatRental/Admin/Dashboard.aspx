<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="BoatRental.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Danger-color Breadcrumb card start -->
    <div class="card borderless-card">
        <div class="card-block danger-breadcrumb">
            <div class="page-header-breadcrumb">
                <ul class="breadcrumb-title">
                    <li class="breadcrumb-item">
                        <a href="#!">
                            <i class="icofont icofont-home"></i>
                        </a>
                    </li>
                    <li class="breadcrumb-item"><a href="Dashboard.aspx">Dashboard</a>
                </ul>
            </div>
        </div>
    </div>
    <!-- Danger-color Breadcrumb card end -->



    <div class="pcoded-inner-contect">

        <div class="main-body">
            <div class="page-wrapper">
                <div class="page-body">
                    <div class="row">

                        <div class="col-sm-6 col-xl-3">
                            <div class="card widget-card-1">
                                <div class="card-block-small">
                                    <i class="icofont icofont-users-social bg-c-blue card1-icon"></i>
                                    <span class="text-c-pink f-w-600">Users</span>
                                    <h4>
                                        <asp:Literal ID="litUserCount" runat="server"></asp:Literal></h4>
                                    <div>
                                        <span class="f-left m-t-10 text-muted">
                                            <a href="Users.aspx"><i class="text-c-pink f-16 icofont icofont-eye-alt m-r-10"></i>View Details</a>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6 col-xl-3">
                            <div class="card widget-card-1">
                                <div class="card-block-small">
                                    <i class="icofont icofont-anchor bg-c-blue card1-icon"></i>
                                    <span class="text-c-blue f-w-600">Categories</span>
                                    <h4>
                                        <asp:Literal ID="litCategoryCount" runat="server"></asp:Literal></h4>
                                    <div>
                                        <span class="f-left m-t-10 text-muted">
                                            <a href="Category.aspx"><i class="text-c-blue f-16 icofont icofont-eye-alt m-r-10"></i>View Details</a>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6 col-xl-3">
                            <div class="card widget-card-1">
                                <div class="card-block-small">
                                    <i class="icofont icofont-ship bg-c-pink card1-icon"></i>
                                    <span class="text-c-pink f-w-600">Boats</span>
                                    <h4>
                                        <asp:Literal ID="litBoatCount" runat="server"></asp:Literal></h4>
                                    <div>
                                        <span class="f-left m-t-10 text-muted">
                                            <a href="Boats.aspx"><i class="text-c-pink f-16 icofont icofont-eye-alt m-r-10"></i>View Details</a>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6 col-xl-3">
                            <div class="card widget-card-1">
                                <div class="card-block-small">
                                    <i class="icofont icofont-ui-calendar bg-c-blue card1-icon"></i>
                                    <span class="text-c-green f-w-600">Total Booking Request</span>
                                    <h4>
                                        <asp:Literal ID="litBookingCount" runat="server"></asp:Literal></h4>
                                    <div>
                                        <span class="f-left m-t-10 text-muted">
                                            <a href="BookingRequests.aspx"><i class="text-c-green f-16 icofont icofont-eye-alt m-r-10"></i>View Details</a>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>

                    <div class="row">

                        <div class="col-sm-6 col-xl-3">
                            <div class="card widget-card-1">
                                <div class="card-block-small">
                                    <i class="icofont icofont-check-circled bg-c-blue card1-icon"></i>
                                    <span class="text-c-yellow f-w-600">Confirmed Booking</span>
                                    <h4>
                                        <asp:Literal ID="litConfirmedBooking" runat="server"></asp:Literal></h4>
                                    <div>
                                        <span class="f-left m-t-10 text-muted">
                                            <a href="BookingRequests.aspx"><i class="text-c-yellow f-16 icofont icofont-eye-alt m-r-10"></i>View Details</a>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6 col-xl-3">
                            <div class="card widget-card-1">
                                <div class="card-block-small">
                                    <i class="icofont icofont-clock-time bg-c-pink card1-icon"></i>
                                    <span class="text-c-blue f-w-600">Pending Booking Request</span>
                                    <h4>
                                        <asp:Literal ID="litPendingBooking" runat="server"></asp:Literal></h4>
                                    <div>
                                        <span class="f-left m-t-10 text-muted">
                                            <a href="BookingRequests.aspx"><i class="text-c-blue f-16 icofont icofont-eye-alt m-r-10"></i>View Details</a>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6 col-xl-3">
                            <div class="card widget-card-1">
                                <div class="card-block-small">
                                    <i class="icofont icofont-check-circled bg-c-blue card1-icon"></i>
                                    <span class="text-c-yellow f-w-600">Cancelled Booking Request</span>
                                    <h4>
                                        <asp:Literal ID="litCancelledBooking" runat="server"></asp:Literal></h4>
                                    <div>
                                        <span class="f-left m-t-10 text-muted">
                                            <a href="BookingRequests.aspx"><i class="text-c-yellow f-16 icofont icofont-eye-alt m-r-10"></i>View Details</a>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="col-sm-6 col-xl-3">
                            <div class="card widget-card-1">
                                <div class="card-block-small">
                                    <i class="icofont icofont-support-faq bg-c-yellow card1-icon"></i>
                                    <span class="text-c-yellow f-w-600">Feedbacks</span>
                                    <h4>
                                        <asp:Literal ID="litContactCount" runat="server"></asp:Literal></h4>
                                    <div>
                                        <span class="f-left m-t-10 text-muted">
                                            <a href="Contacts.aspx"><i class="text-c-yellow f-16 icofont icofont-eye-alt m-r-10"></i>View Details</a>
                                        </span>
                                    </div>
                                </div>
                            </div>
                        </div>

                    </div>

                </div>
            </div>
        </div>
    </div>


</asp:Content>
