<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="ViewBoats.aspx.cs" Inherits="BoatRental.Admin.ViewBoats" %>

<%@ Import Namespace="BoatRental.Helpers" %>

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
                    </li>
                    <li class="breadcrumb-item"><a href="ViewBoats.aspx">View Boats</a>
                    </li>
                </ul>
            </div>
        </div>
    </div>
    <!-- Danger-color Breadcrumb card end -->

    <div class="pcoded-inner-contect pt-0">

        <div class="align-align-self-end">
            <asp:Label ID="lblMsg" runat="server" Visible="false"></asp:Label>
        </div>

        <div class="main-body">
            <div class="page-wrapper">
                <div class="page-body">
                    <div class="row">
                        <div class="col-sm-12">
                            <div class="card">
                                <div class="card-header">
                                </div>
                                <div class="card-block">
                                    <div class="row">

                                        <div class="col-12 mobile-inputs">
                                            <h4 class="sub-title">Boats Lists</h4>
                                            <div class="card-block table-border-style">
                                                <div class="table-responsive">

                                                    <asp:Repeater ID="rBoats" runat="server" OnItemCommand="rBoats_ItemCommand">
                                                        <HeaderTemplate>
                                                            <table class="table data-table-export table-hover nowrap">
                                                                <thead>
                                                                    <tr>
                                                                        <th class="table-plus">SrNo</th>
                                                                        <th>Image</th>
                                                                        <th>Category Name</th>
                                                                        <th>Boats Name</th>
                                                                        <%--<th>Description: </th>--%>
                                                                        <th>Price</th>
                                                                        <th>Guests</th>
                                                                        <th>Build Year</th>
                                                                        <th>Record Created</th>
                                                                        <th class="datatable-nosort">Delete</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>
                                                            <tr>
                                                                <td class="table-plus"><%# Eval("boat_id") %> </td>
                                                                <td>
                                                                    <img alt="Boat Image" class="img-thumbnail" height="100" width="100" src='../<%# Utils.GetImageUrl( Eval("image_path")) %>' />
                                                                    <img alt="Boat Image" class="img-thumbnail" height="100" width="100" src='../<%# Utils.GetImageUrl( Eval("image_path1")) %>' /><br />
                                                                    <img alt="Boat Image" class="img-thumbnail" height="100" width="100" src='../<%# Utils.GetImageUrl( Eval("image_path2")) %>' />
                                                                    <img alt="Boat Image" class="img-thumbnail" height="100" width="100" src='../<%# Utils.GetImageUrl( Eval("image_path3")) %>' />
                                                                </td>
                                                                <td><%# Eval("category_name") %> </td>
                                                                <td><%# Eval("Boats_name") %> </td>
                                                                <%--<td> <%# Eval("description") %> </td>--%>
                                                                <td>₹ <%# Eval("price") %> </td>
                                                                <td><%# Eval("guests") %> </td>
                                                                <td><%# Eval("build_year") %> </td>
                                                                <td><%# Eval("created_at") %> </td>


                                                                <td>
                                                                    <asp:LinkButton ID="lnkDelete" Text="Delete" runat="server" CommandName="delete"
                                                                        CssClass="badge bg-danger" CommandArgument='<%# Eval("boat_id") %>'
                                                                        OnClientClick="return confirm('Do you want to delete this record');">
                                                                        <i class="ti-trash"></i>
                                                                    </asp:LinkButton>
                                                                </td>
                                                            </tr>
                                                        </ItemTemplate>
                                                        <FooterTemplate>
                                                            </tbody>
                                                               </table>
                                                        </FooterTemplate>
                                                    </asp:Repeater>

                                                </div>
                                            </div>
                                        </div>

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
