<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="BoatRental.User.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <!-- Header Video -->
    <header class="header">
        <div class="video-fullscreen-wrap">
            <!-- The opacity on the image is made with "data-overlay-dark="number". You can change it using the numbers 0-9. -->
            <div class="video-fullscreen-video" data-overlay-dark="5">
                <video playsinline="" autoplay="" loop="" muted="">
                    <source src="https://duruthemes.com/demo/html/harbour/video.mp4" type="video/mp4" autoplay="" loop="" muted="">
                    <%--<source src="https://duruthemes.com/demo/html/harbour/video.mp4" type="video/webm" autoplay="" loop="" muted="">--%>
                </video>
            </div>
            <div class="v-middle caption overlay">
                <div class="container">
                    <div class="row">
                        <div class="col-md-12 text-center">
                            <h4><span>↗ Yacht &amp; Boats</span></h4>
                            <h1 style="text-align: center;">Make<img src="img/sticker1.png" alt="" style="width: 220px; vertical-align: middle;">it a<br />
                                <img src="img/sticker13.png" alt="" style="width: 180px; vertical-align: middle;"> Boat Day<img src="img/sticker7.png" alt="" style="width: 200px; vertical-align: middle;"><img src="img/sticker2.png" alt="Boat Sticker" style="width: 80px; vertical-align: central;"></h1>
                            <p>Captained Yacht Charters and Boat Rentals.</p>
                            <a href="BoatDetails.aspx" class="button-4" style="margin-top: 40px;">Discover More ↗</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </header>
    <!-- Services 4 -->
    <section class="services4 section-padding">
        <div class="container">
            <div class="row mb-30">
                <div class="col-md-12 text-center">
                    <div class="section-subtitle">↗ Explore</div>
                    <div class="section-title whte"><span>Choose</span> <img src="img/sticker13.png" alt="" style="width: 150px; vertical-align: middle;"> Type Of<img src="img/sticker3.png" alt="" style="width: 150px; vertical-align: middle;">Boats</div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-12">
                    <div class="owl-carousel owl-theme">
                        <div class="item">
                            <span class="number">01</span>
                            <div class="icon"><i class="flaticon-boat"></i></div>
                            <h5><a href="Boats.aspx">Sailing Yachts</a></h5>
                            <p>Experience the thrill of the open sea with our premium sailing yachts on water.</p>
                            <div class="arrow"><a href="Boats.aspx"><span class="ti-arrow-right"></span></a></div>
                        </div>
                        <div class="item">
                            <span class="number">02</span>
                            <div class="icon"><i class="flaticon-boat-3"></i></div>
                            <h5><a href="Boats.aspx">Motor Boats</a></h5>
                            <p>Powerful and sleek motor boats for fast and smooth rides on the water.</p>
                            <div class="arrow"><a href="Boats.aspx"><span class="ti-arrow-right"></span></a></div>
                        </div>
                        <div class="item">
                            <span class="number">03</span>
                            <div class="icon"><i class="flaticon-catamaran"></i></div>
                            <h5><a href="Watersports.aspx">Jet Ski</a></h5>
                            <p>High-speed jet skis for an exciting and adrenaline-filled ride on the water.</p>
                            <div class="arrow"><a href="Watersports.aspx"><span class="ti-arrow-right"></span></a></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Yachts -->
    <section class="yachts1 section-padding">
        <div class="container">
            <div class="row">
                <div class="col-md-12 mb-30 text-center">
                    <div class="section-subtitle">↗ Premium Yachts</div>
                    <div class="section-title whte">
                        <img src="img/sticker1.png" alt="Boat Sticker" style="width: 200px; vertical-align: middle;">Yachts<img src="img/sticker11.png" alt="Boat Stcker" style="width: 80px; vertical-align: middle;">Boats<img src="img/sticker7.png" alt="Boat Sticker" style="width: 180px; vertical-align: middle;">
                    </div>
                </div>
            </div>
            <div class="yachts1-carousel owl-theme owl-carousel">

                <asp:Repeater ID="rptGalleryImages" runat="server">
                    <ItemTemplate>
                        <div class="item">
                            <div class="img">
                                <img src="../<%# Eval("image_path") %>" alt="Boat Images">
                            </div>
                            <div class="wrapper">
                                <div class="row">
                                    <div class="col-md-10">
                                        <div class="title"><a href="BoatDetails.aspx?id=<%# Eval("boat_id") %>"><%# Eval("Boat_Name") %></a></div>
                                        <div class="details"><span><i class="flaticon-user"></i>Guests: <%# Eval("guests") %></span> <span><i class="flaticon-rudder"></i>Build: <%# Eval("build_year") %></span> <span><i class="fa fa-map-marker-alt"></i>Location : Goa</span></div>
                                    </div>
                                    <div class="col-md-2 justify-content-end">
                                        <div class="arrow"><a href="BoatDetails.aspx?id=<%# Eval("boat_id") %>"><span class="ti-arrow-right"></span></a></div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

            </div>
        </div>
    </section>

    <!-- Watersports -->
    <section class="watersports section-padding bg-lightblue" data-scroll-index="1">
        <div class="container">
            <div class="row">
                <div class="col-md-12 mb-30 text-center">
                    <div class="section-subtitle">↗ Our Activities</div>
                    <div class="section-title">
                        <img src="img/sticker15.png" alt="Boat Sticker" style="width: 150px; vertical-align: middle;">Other<span> Watersports</span><img src="img/sticker12.png" alt="Boat Sticker" style="width: 150px; vertical-align: middle;">
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-12">
                    <div class="owl-theme owl-carousel">

                        <asp:Repeater ID="rptWaterSports" runat="server">
                            <ItemTemplate>
                                <div class="watersports">
                                    <figure>
                                        <img src="<%# Eval("image_path") %>" alt="Boat Images" class="img-fluid">
                                    </figure>
                                    <div class="caption padding-left">
                                        <h4><a href="BoatDetails.aspx?id=<%# Eval("boat_id") %>"><%# Eval("Boat_Name") %></a></h4>
                                        <p><%# Eval("description") %></p>
                                        <%--<div class="ullist">
                                    <ul>
                                        <li>Lorem amet ipsum.</li>
                                        <li>Molestie elit vel cursus.</li>
                                    </ul>
                                </div>--%>
                                        <div class="line-dec"></div>
                                        <div class="book">
                                            <div><a href="BoatDetails.aspx?id=<%# Eval("boat_id") %>" class="button-1">Know More</a></div>
                                            <div>
                                                <span>From</span>
                                                <div class="price">₹ <%# Eval("price") %> <span>/ Hour</span></div>
                                            </div>
                                        </div>
                                        <div class="iconso"><span class="flaticon-rudder"></span></div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>

                     
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- About -->
    <section class="about cover section-padding">
        <div class="container">
            <div class="row">
                <div class="col-lg-5 col-md-12 mb-30 animate-box" data-animate-effect="fadeInUp">
                    <div class="owl-theme owl-carousel">
                        <div class="item">
                            <div class="img">
                                <img src="img/about.jpg" class="img-fluid" alt="">
                            </div>
                        </div>
                        <div class="item">
                            <div class="img">
                                <img src="img/about1.jpg" class="img-fluid" alt="">
                            </div>
                        </div>
                        <div class="item">
                            <div class="img">
                                <img src="img/about4.jpg" class="img-fluid" alt="">
                            </div>
                        </div>
                        <div class="item">
                            <div class="img">
                                <img src="img/about5.jpg" class="img-fluid" alt="">
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 offset-lg-1 col-md-12 animate-box" data-animate-effect="fadeInUp">
                    <div class="section-subtitle">↗ Since 1880</div>
                    <div class="section-title" style="width: 900px;">
                        <img src="img/sticker13.png" alt="" style="width: 120px; vertical-align: middle;">Harbour<img src="img/sticker10.png" alt="" style="width: 100px; vertical-align: middle;">Yachting<img src="img/sticker9.png" alt="" style="width: 100px; vertical-align: middle;">
                    </div>
                    <p>
                        Harbour Yachting has been providing luxurious water experiences for over a century. 
                        Our fleet of premium yachts combines elegance, performance, and comfort. 
                        With a focus on customer satisfaction, we ensure every journey, from weekend getaways to week-long adventures, is extraordinary. 
                        Our commitment to excellence has made us a leader in the industry.
                    </p>
                    <ul class="list-unstyled about-list mb-30">
                        <li>
                            <div class="about-list-icon"><span class="ti-check"></span></div>
                            <div class="about-list-text">
                                <p>Highly trained captains and crew</p>
                            </div>
                        </li>
                        <li>
                            <div class="about-list-icon"><span class="ti-check"></span></div>
                            <div class="about-list-text">
                                <p>Experienced service staff</p>
                            </div>
                        </li>
                        <li>
                            <div class="about-list-icon"><span class="ti-check"></span></div>
                            <div class="about-list-text">
                                <p>5-Star rated customer services</p>
                            </div>
                        </li>
                    </ul>
                    <div class="line-dec"></div>
                    <div class="row">
                        <div class="col-md-12">
                            <div class="about-call">
                                <div class="call-icon"><i class="fa-light fa-phone fa-beat"></i></div>
                                <div class="media-body">
                                    <p>Call To Ask Any Queary</p>
                                    <p class="call-number"><a href="tel:0800333444">0800 333 444</a></p>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="iconso"><span class="flaticon-rudder"></span></div>
                </div>
            </div>
        </div>
    </section>


    <!-- Testiominals -->
    <section class="section-padding bg-navy">
        <div class="container">
            <div class="row">
                <div class="col-md-12 text-center mb-30">
                    <div class="section-subtitle">↗ What Our Customers</div>
                    <div class="section-title whte" style="text-align: center;">
                        <span>Say</span><img src="img/sticker4.png" alt="" style="width: 100px; vertical-align: middle;">About Us
                        <img src="img/sticker12.png" alt="" style="width: 150px; vertical-align: middle;">
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-12">
                    <div class="testimonials left">
                        <figure>
                            <img src="img/events/05.jpg" alt="" class="img-fluid rounded-1">
                        </figure>
                        <div class="caption testimonials">
                            <div class="owl-carousel owl-theme">
                                <div class="item-box">
                                    <span class="quote"><i class="fa fa-quote-left"></i></span>
                                    <div class="rating"><i class="star active"></i><i class="star active"></i><i class="star active"></i><i class="star active"></i><i class="star active"></i></div>
                                    <h5>Highly recommended!</h5>
                                    <p>Fantastic service from Harbour, very easy to deal with, very smooth transaction and very happy with the boat. Thank you.</p>
                                    <div class="line-dec"></div>
                                    <div class="info">
                                        <div class="author-img">
                                            <img src="img/team/c1.png" alt="">
                                        </div>
                                        <div class="cont">
                                            <h6>Martin Brown</h6>
                                            <span>Customer</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="item-box">
                                    <span class="quote"><i class="fa fa-quote-left"></i></span>
                                    <div class="rating"><i class="star active"></i><i class="star active"></i><i class="star active"></i><i class="star active"></i><i class="star active"></i></div>
                                    <h5>Highly recommend Harbour!</h5>
                                    <p>Not a lot to say apart from a superb service from start to finish. Would highly recommend the team in Harbour. Thank you.</p>
                                    <div class="line-dec"></div>
                                    <div class="info">
                                        <div class="author-img">
                                            <img src="img/team/c2.png" alt="">
                                        </div>
                                        <div class="cont">
                                            <h6>Olivia White</h6>
                                            <span>Customer</span>
                                        </div>
                                    </div>
                                </div>
                                <div class="item-box">
                                    <span class="quote"><i class="fa fa-quote-left"></i></span>
                                    <div class="rating"><i class="star active"></i><i class="star active"></i><i class="star active"></i><i class="star active"></i><i class="star active"></i></div>
                                    <h5>Excellent and friendly!</h5>
                                    <p>Excellent, friendly and professional service through the process of buying our new boat. Thanks you.</p>
                                    <div class="line-dec"></div>
                                    <div class="info">
                                        <div class="author-img">
                                            <img src="img/team/c3.png" alt="">
                                        </div>
                                        <div class="cont">
                                            <h6>Daniel Woodman</h6>
                                            <span>Customer</span>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Promo Popup Video -->
    <section class="video-popup section-padding bg-img bg-fixed" data-overlay-dark="7" data-background="img/slider/2.jpg">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8 col-md-12 text-center">
                    <div class="section-subtitle">↗ Discover</div>
                    <div class="section-title"><span>Watch Yacht Video</span></div>
                </div>
            </div>
            <div class="row">
                <div class="col-md-12 text-center">
                    <a class="vid" href="https://www.youtube.com/watch?v=LGfimwqWvHE">
                        <div class="vid-butn"><span class="icon"><i class="flaticon-play-button"></i></span></div>
                    </a>
                </div>
            </div>
        </div>
    </section>

</asp:Content>