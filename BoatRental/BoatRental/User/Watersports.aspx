<%@ Page Title="" Language="C#" MasterPageFile="~/User/User.Master" AutoEventWireup="true" CodeBehind="Watersports.aspx.cs" Inherits="BoatRental.User.Watersports" %>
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
    <div class="banner-header section-padding valign bg-img bg-fixed back-position-center" data-overlay-dark="7" data-background="img/watersports/donut-boat.jpg">
        <div class="container">
            <div class="row">
                <div class="col-md-12 text-center">
                    <h1><img src="img/sticker2-edited.png" alt="Boat Sticker" style="width: 100px; vertical-align: middle;"><img src="img/sticker10.png" alt="Boat Sticker" style="width: 120px; vertical-align: middle;">
                        Explore <img src="img/sticker15.png" alt="Boat Sticker" style="width: 150px; vertical-align: middle;"> World<img src="img/sticker6.png" alt="Boat Sticker" style="width: 150px; vertical-align: middle;"><img src="img/sticker14.png" alt="Boat Sticker" style="width: 30px; vertical-align: top;">
                        <br />
                        <img src="img/sticker16.png" alt="Boat Sticker" style="width: 150px; vertical-align: middle;"> of <span>WaterSports </span><img src="img/sticker12.png" alt="Boat Sticker" style="width: 150px; vertical-align: middle;"> <img src="img/sticker8.png" alt="Boat Sticker" style="width: 40px; vertical-align: bottom;"></h1>
                    <ul class="bread-crumb clearfix">
                        <li><a href="Default.aspx">Home</a></li>
                        <li>Watersports</li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
    <div class="align-align-self-end">
            <asp:Label ID="lblMsg" runat="server" Visible="false"></asp:Label>
        </div>
    <!-- Watersports -->
    <section class="watersports section-padding bg-lightblue" data-scroll-index="1">
        <div class="container">
            <div class="row">
                <div class="col-md-12">

                    <asp:Repeater ID="watersportsRepeater" runat="server">
                        <ItemTemplate>
                            <div class="watersports mb-90">
                                <figure>
                                    <img src='<%# Eval("image_path") %>' alt="Water Sports Image" class="img-fluid" />
                                </figure>
                                <div class="caption padding-left">
                                    <h4><a href="BoatDetails.aspx?id=<%# Eval("boat_id")%>"><%# Eval("Boat_Name") %></a></h4>
                                    <p><%# Eval("description") %></p>
                                    <div class="line-dec"></div>
                                    <div class="book">
                                        <div><a href="BoatDetails.aspx?id=<%# Eval("boat_id")%>" class="button-1">Know More</a></div>
                                        <div><span>From</span>
                                            <div class="price">₹ <%# Eval("price") %><span>/ Hour</span></div>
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
    </section>

</asp:Content>
