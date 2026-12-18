<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.Master" AutoEventWireup="true" CodeBehind="Boats.aspx.cs" Inherits="BoatRental.User.Boats" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Header Banner -->
    <div class="banner-header section-padding valign bg-img bg-fixed back-position-bottom" data-overlay-dark="7" data-background="img/slider/2.jpg">
        <div class="container">
            <div class="row">
                <div class="col-md-12 mt-30 caption text-center">
                    <h1><img src="img/sticker4.png" alt="" style="width: 80px; vertical-align: middle;"> <span>Explore</span><img src="img/sticker8.png" alt="" style="width: 80px; vertical-align: middle;">Ocean<img src="img/sticker9.png" alt="" style="width: 120px; vertical-align: middle;"><br />
                        <img src="img/sticker2-edited.png" alt="" style="width: 60px; vertical-align: middle;"><img src="img/sticker1.png" alt="" style="width: 210px; vertical-align: middle;">Rent <img src="img/sticker13.png" alt="" style="width: 170px; vertical-align: middle;"><span>Dream Boats</span><img src="img/sticker7.png" alt="" style="width: 180px; vertical-align: middle;"><h1>
                    <ul class="bread-crumb clearfix">
                        <li><a href="index.html">Home</a></li>
                        <li>Boats</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
    <!-- Yachts -->
    <section class="yachts1 section-padding bg-lightblue">
        <div class="container">
            <div class="row">

                <asp:Repeater ID="BoatRepeater" runat="server">
                    <ItemTemplate>

                <div class="col-lg-6 col-md-12 mb-60">
                    <div class="item">
                        <div class="img"> <img src='../<%# Eval("image_path")%>' alt="Boat Images"> </div>
                        <div class="wrapper active">
                            <div class="row">
                                <div class="col-md-10">
                                    <div class="title"><a href="BoatDetails.aspx?id=<%# Eval("boat_id")%>"><%# Eval("Boat_Name")%></a></div>
                                    <div class="details">Guests: <%# Eval("guests")%>, Build: <%# Eval("build_year")%>, Location: Goa</div>
                                </div>
                                <div class="col-md-2 justify-content-end">
                                    <div class="arrow"> <a href="BoatDetails.aspx?id=<%# Eval("boat_id")%>"><span class="ti-arrow-right"></span></a> </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                
                    </ItemTemplate>
                </asp:Repeater>

                <%--<div class="col-lg-6 col-md-12 mb-60">
                    <div class="item">
                        <div class="img"> <img src="img/yachts/02.jpg" alt=""> </div>
                        <div class="wrapper active">
                            <div class="row">
                                <div class="col-md-10">
                                    <div class="title"><a href="#">70ft Yacht - Dandelion</a></div>
                                    <div class="details">Length: 21m (70ft), Guests: 8, Build: 2013</div>
                                </div>
                                <div class="col-md-2 justify-content-end">
                                    <div class="arrow"> <a href="#"><span class="ti-arrow-right"></span></a> </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-12 mb-60">
                    <div class="item">
                        <div class="img"> <img src="img/yachts/03.jpg" alt=""> </div>
                        <div class="wrapper active">
                            <div class="row">
                                <div class="col-md-10">
                                    <div class="title"><a href="#">90ft Yacht - Norcon</a></div>
                                    <div class="details">Length: 28m (90ft), Guests: 10, Build: 2012</div>
                                </div>
                                <div class="col-md-2 justify-content-end">
                                    <div class="arrow"> <a href="#"><span class="ti-arrow-right"></span></a> </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-12 mb-60">
                    <div class="item">
                        <div class="img"> <img src="img/yachts/04.jpg" alt=""> </div>
                        <div class="wrapper active">
                            <div class="row">
                                <div class="col-md-10">
                                    <div class="title"><a href="#">100ft Yacht - Patara</a></div>
                                    <div class="details">Length: 31m (100ft), Guests: 12, Build: 2017</div>
                                </div>
                                <div class="col-md-2 justify-content-end">
                                    <div class="arrow"> <a href="#"><span class="ti-arrow-right"></span></a> </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-12">
                    <div class="item">
                        <div class="img"> <img src="img/yachts/05.jpg" alt=""> </div>
                        <div class="wrapper active">
                            <div class="row">
                                <div class="col-md-10">
                                    <div class="title"><a href="#">105ft Yacht - Vivanta</a></div>
                                    <div class="details">Length: 32m (105ft), Guests: 6, Build: 2018</div>
                                </div>
                                <div class="col-md-2 justify-content-end">
                                    <div class="arrow"> <a href="#"><span class="ti-arrow-right"></span></a> </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-12">
                    <div class="item">
                        <div class="img"> <img src="img/yachts/06.jpg" alt=""> </div>
                        <div class="wrapper active">
                            <div class="row">
                                <div class="col-md-10">
                                    <div class="title"><a href="#">120ft Yacht - Dorothea</a></div>
                                    <div class="details">Length: 37m (120ft), Guests: 10, Build: 2009</div>
                                </div>
                                <div class="col-md-2 justify-content-end">
                                    <div class="arrow"> <a href="#"><span class="ti-arrow-right"></span></a> </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>--%>
            </div>
        </div>
    </section>

</asp:Content>
