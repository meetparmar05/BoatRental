<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="BookingRequests.aspx.cs" Inherits="BoatRental.Admin.BookingRequests" %>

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
                    <li class="breadcrumb-item"><a href="BookingRequests.aspx">Booking Requests</a>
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

                                        <div class="col-sm-6 col-md-8 col-lg-10">
                                            <h4 class="sub-title">Booking Request List</h4>

                                            <div class="card-block table-border-style">
                                                <div class="table-responsive">

                                                    <asp:Repeater ID="rBoatstatus" runat="server" OnItemCommand="rBoatstatus_ItemCommand">
                                                        <HeaderTemplate>
                                                            <table class="table data-table-export table-hover nowrap table-bordered">
                                                                <thead>
                                                                    <tr>
                                                                        <th class="table-plus">No.</th>
                                                                        <th class="datatable-nosort">User Name</th>
                                                                        <th class="datatable-nosort">User Email</th>
                                                                        <th class="datatable-nosort">Boat Name</th>
                                                                        <th>Request Date</th>
                                                                        <th class="datatable-nosort">Guest</th>
                                                                        <th class="datatable-nosort">Status</th>
                                                                        <th class="datatable-nosort">Edit</th>
                                                                        <th class="datatable-nosort">Enquiry</th>
                                                                        <th>Date</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>
                                                            <tr>
                                                                <td class="table-plus"><%# Eval("booking_id") %> </td>
                                                                <td><%# Eval("user_name") %> </td>
                                                                <td><%# Eval("user_email") %> </td>
                                                                <td><%# Eval("boat_name") %> </td>
                                                                <td><%# Eval("booking_date") %> </td>
                                                                <td><%# Eval("number_of_people") %> </td>
                                                                <td>
                                                                    <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("status") %>'
                                                                        CssClass='<%# Eval("status").ToString() == "Confirmed" ? "badge badge-success" : "badge badge-warning" %>'></asp:Label>
                                                                </td>
                                                                <td>
                                                                    <asp:LinkButton ID="lnkEdit" Text="Edit" runat="server" CssClass="badge badge-primary"
                                                                        CommandArgument='<%# Eval("booking_id") %>' CommandName="edit">
                                                                        <i class="ti-pencil"></i>
                                                                    </asp:LinkButton>
                                                                </td>
                                                                <td><%# Eval("enquiry") %> </td>
                                                                <td><%# Eval("created_at") %> </td>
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

                                        <div class="col-sm-6 col-md-4 col-lg-2 mobile-inputs">
                                            <asp:Panel ID="pUpdateOrderStatus" runat="server" BorderColor="#808080" BorderStyle="Solid" CssClass="p-15">
                                                <h4 class="sub-title">Update Status</h4>
                                                <div>
                                                    <div class="form-group">
                                                        <label>Booking No: </label>
                                                        <asp:Label ID="SelectedId" runat="server"></asp:Label>
                                                        <div>
                                                            <asp:DropDownList ID="ddlBoatStatus" runat="server" CssClass="form-control">
                                                                <asp:ListItem Value="0">Select Status</asp:ListItem>
                                                                <asp:ListItem>Confirmed</asp:ListItem>
                                                                <asp:ListItem>Pending</asp:ListItem>
                                                                <asp:ListItem>Cancelled</asp:ListItem>
                                                            </asp:DropDownList>
                                                            <asp:RequiredFieldValidator ID="rfvDdlBoatStatus" runat="server" ForeColor="Red" ControlToValidate="ddlBoatStatus"
                                                                ErrorMessage="Booking Status is required" SetFocusOnError="true" Display="Dynamic" InitialValue="0"></asp:RequiredFieldValidator>
                                                            <asp:HiddenField ID="hdnId" runat="server" Value="0" />
                                                        </div>
                                                    </div>
                                                    <div class="d-flex flex-column gap-2">
                                                        <asp:Button ID="btnUpdate" runat="server" Text="Update" CssClass="btn btn-primary"
                                                            OnClick="btnUpdate_Click" /><br />
                                                        &nbsp;
                                                    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-primary"
                                                        OnClick="btnCancel_Click" />
                                                    </div>
                                                </div>
                                            </asp:Panel>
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
