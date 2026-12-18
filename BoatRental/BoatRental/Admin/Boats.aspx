<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Boats.aspx.cs" Inherits="BoatRental.Admin.Boats" %>

<%@ Import Namespace="BoatRental.Helpers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .text-success
        {
            font-size: 22px; /* Add font size */
            font-weight: bold;
            padding: 10px;
            border-radius: 0px 20px 20px 0px;
        }
    </style>
    <script>
        /*For disappearing alert message*/
        window.onload = function () {
            var seconds = 5;
            setTimeout(function () {
                document.getElementById("<%=lblMsg.ClientID %>").style.display = "none";
            }, seconds * 1000);
        };
    </script>
    <script>
        function ImagePreview(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    $('#<%=imgBoat.ClientID%>').prop('src', e.target.result)
                        .width(200)
                        .height(200);
                };
                reader.readAsDataURL(input.files[0])
            }
        }
    </script>
    <script>
        function Image1Preview(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    $('#<%=imgBoat1.ClientID%>').prop('src', e.target.result)
                        .width(200)
                        .height(200);
                };
                reader.readAsDataURL(input.files[0])
            }
        }
    </script>
    <script>
        function Image2Preview(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    $('#<%=imgBoat2.ClientID%>').prop('src', e.target.result)
                        .width(200)
                        .height(200);
                };
                reader.readAsDataURL(input.files[0])
            }
        }
    </script>
    <script>
        function Image3Preview(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    $('#<%=imgBoat3.ClientID%>').prop('src', e.target.result)
                        .width(200)
                        .height(200);
                };
                reader.readAsDataURL(input.files[0])
            }
        }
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
                    <li class="breadcrumb-item"><a href="Boats.aspx">Boats</a>
                    </li>
                </ul>
            </div>
        </div>
    </div>
    <!-- Danger-color Breadcrumb card end -->

    <div class="pcoded-inner-contect pt-0">

        <div class="align-align-self-end">
            <asp:Label ID="lblMsg" class="text-success" runat="server" Visible="false"></asp:Label>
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

                                        <div class="col-sm-6 col-md-4 col-lg-3">
                                            <h4 class="sub-title">Boats</h4>
                                            <div>

                                                <!-- Boat Category Dropdown -->
                                                <div class="form-group">
                                                    <label>Boat Category</label>
                                                    <div>

                                                        <asp:DropDownList ID="ddlCategories" runat="server" CssClass="form-control"
                                                            DataSourceID="SqlDataSource1" DataTextField="category_name" DataValueField="category_id"
                                                            AppendDataBoundItems="true">
                                                            <asp:ListItem Value="0">Select Category</asp:ListItem>
                                                        </asp:DropDownList>
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server"
                                                            ErrorMessage="Category is required" ForeColor="Red" Display="Dynamic"
                                                            SetFocusOnError="true" ControlToValidate="ddlCategories" InitialValue="0">
                                                        </asp:RequiredFieldValidator>
                                                        <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                                                            ConnectionString="<%$ ConnectionStrings:BoatRentalConnectionString %>"
                                                            SelectCommand="SELECT [category_id], [category_name] FROM [Categories]"></asp:SqlDataSource>
                                                    </div>
                                                </div>

                                                <!-- Boat Name -->
                                                <div class="form-group">
                                                    <label>Boats Name</label>
                                                    <div>
                                                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control"
                                                            placeholder="Enter Boat Name"></asp:TextBox>
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                                                            ErrorMessage="Name is required" ForeColor="Red" Display="Dynamic"
                                                            SetFocusOnError="true" ControlToValidate="txtName"></asp:RequiredFieldValidator>
                                                        <asp:HiddenField ID="hdnId" runat="server" Value="0" />
                                                    </div>
                                                </div>

                                                <!-- Boat Description -->
                                                <div class="form-group">
                                                    <label>Product Description</label>
                                                    <div>
                                                        <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control"
                                                            placeholder="Enter Boat Description" TextMode="MultiLine" Rows="9"></asp:TextBox>
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                                                            ErrorMessage="Description is required" ForeColor="Red" Display="Dynamic"
                                                            SetFocusOnError="true" ControlToValidate="txtDescription">
                                                        </asp:RequiredFieldValidator>
                                                    </div>
                                                </div>

                                                <!-- Boat Price -->
                                                <div class="form-group">
                                                    <label>Product Price(₹)</label>
                                                    <div>
                                                        <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control"
                                                            placeholder="Enter Boat Price"></asp:TextBox>
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server"
                                                            ErrorMessage="Price is required" ForeColor="Red" Display="Dynamic"
                                                            SetFocusOnError="true" ControlToValidate="txtPrice">
                                                        </asp:RequiredFieldValidator>
                                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                                                            ErrorMessage="Price must be in decimal" ForeColor="Red" Display="Dynamic"
                                                            SetFocusOnError="true" ControlToValidate="txtPrice"
                                                            ValidationExpression="^\d{0,8}(\.\d{1,4})?$">
                                                        </asp:RegularExpressionValidator>
                                                    </div>
                                                </div>

                                                <!-- Number of Guests -->
                                                <div class="form-group">
                                                    <label>No. of guest Allowed</label>
                                                    <div>
                                                        <asp:TextBox ID="txtGuest" runat="server" CssClass="form-control"
                                                            placeholder="Enter No. of Guest Allowed"></asp:TextBox>
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server"
                                                            ErrorMessage="No. of Guest is required" ForeColor="Red" Display="Dynamic"
                                                            SetFocusOnError="true" ControlToValidate="txtGuest">
                                                        </asp:RequiredFieldValidator>
                                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server"
                                                            ErrorMessage="Qunatity must be non negative" ForeColor="Red" Display="Dynamic"
                                                            SetFocusOnError="true" ControlToValidate="txtGuest"
                                                            ValidationExpression="^([1-9]\d*|0)$">
                                                        </asp:RegularExpressionValidator>
                                                    </div>
                                                </div>

                                                <!-- Build Year -->
                                                <div class="form-group">
                                                    <label>Build Year</label>
                                                    <div>
                                                        <asp:TextBox ID="txtBuildYear" runat="server" CssClass="form-control"
                                                            placeholder="Enter Build Year"></asp:TextBox>
                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server"
                                                            ErrorMessage="Build Year is required" ForeColor="Red" Display="Dynamic"
                                                            SetFocusOnError="true" ControlToValidate="txtBuildYear">
                                                        </asp:RequiredFieldValidator>
                                                        <asp:RegularExpressionValidator ID="RegularExpressionValidator3" runat="server"
                                                            ErrorMessage="Enter a valid year" ForeColor="Red" Display="Dynamic"
                                                            SetFocusOnError="true" ControlToValidate="txtBuildYear"
                                                            ValidationExpression="^(19|20)\d{2}$">
                                                        </asp:RegularExpressionValidator>
                                                    </div>
                                                </div>

                                                <!-- Boat Images Upload -->
                                                <div class="form-group">
                                                    <label>Boat Images</label>
                                                    <div>
                                                        <asp:FileUpload ID="fuBoatImage" runat="server" CssClass="form-control"
                                                            onchange="ImagePreview(this);" />
                                                    </div>
                                                </div>
                                                <!-- Boat Images 1 Upload -->
                                                <div class="form-group">
                                                    <label>Boat Images</label>
                                                    <div>
                                                        <asp:FileUpload ID="fuBoatImage1" runat="server" CssClass="form-control"
                                                            onchange="Image1Preview(this);" />
                                                    </div>
                                                </div>
                                                <!-- Boat Images 2 Upload -->
                                                <div class="form-group">
                                                    <label>Boat Images</label>
                                                    <div>
                                                        <asp:FileUpload ID="fuBoatImage2" runat="server" CssClass="form-control"
                                                            onchange="Image2Preview(this);" />
                                                    </div>
                                                </div>
                                                <!-- Boat Images 3 Upload -->
                                                <div class="form-group">
                                                    <label>Boat Images</label>
                                                    <div>
                                                        <asp:FileUpload ID="fuBoatImage3" runat="server" CssClass="form-control"
                                                            onchange="Image3Preview(this);" />
                                                    </div>
                                                </div>


                                                <!-- Submit and Clear Buttons -->
                                                <div class="pb-5">
                                                    <asp:Button ID="btnAddOrUpdate" runat="server" Text="Add" CssClass="btn btn-primary"
                                                        OnClick="btnAddOrUpdate_Click" />
                                                    &nbsp;
                                                    <asp:Button ID="btnClear" runat="server" Text="Clear" CssClass="btn btn-primary"
                                                        CausesValidation="false" OnClick="btnClear_Click" />
                                                </div>

                                                <!-- Image Previews1 -->
                                                <div>
                                                    <!-- Multiple images will be displayed here -->
                                                    <asp:Image ID="imgBoat" runat="server" CssClass="img-thumbnail" alt="Boat Image" />
                                                </div>
                                                <!-- Image Previews2 -->
                                                <div>
                                                    <!-- Multiple images will be displayed here -->
                                                    <asp:Image ID="imgBoat1" runat="server" CssClass="img-thumbnail" alt="Boat Image" />
                                                </div>
                                                <!-- Image Previews3 -->
                                                <div>
                                                    <!-- Multiple images will be displayed here -->
                                                    <asp:Image ID="imgBoat2" runat="server" CssClass="img-thumbnail" alt="Boat Image" />
                                                </div>
                                                <!-- Image Previews4 -->
                                                <div>
                                                    <!-- Multiple images will be displayed here -->
                                                    <asp:Image ID="imgBoat3" runat="server" CssClass="img-thumbnail" alt="Boat Image" />
                                                </div>
                                            </div>
                                        </div>

                                        <!-- Boat List Table -->
                                        <div class="col-sm-6 col-md-8 col-lg-9 mobile-inputs">
                                            <h4 class="sub-title">Boat Lists</h4>
                                            <div class="card-block table-border-style">
                                                <div class="table-responsive">

                                                    <asp:Repeater ID="rBoat" runat="server" OnItemCommand="rBoat_ItemCommand"
                                                        OnItemDataBound="rBoat_ItemDataBound">
                                                        <HeaderTemplate>
                                                            <table class="table data-table-export table-hover nowrap table-bordered">
                                                                <thead>
                                                                    <tr>
                                                                        <th class="table-plus">SrNo</th>
                                                                        <th class="datatable-nosort">Images</th>
                                                                        <th>Category</th>
                                                                        <th>Boat name</th>
                                                                        <th>Price</th>
                                                                        <th class="datatable-nosort">Guest</th>
                                                                        <%--<th>Description</th>--%>
                                                                        <th>Build Year</th>

                                                                        <%--<th>Image1</th>
                                                                        <th>Image2</th>
                                                                        <th>Image3</th>--%>
                                                                        <th class="datatable-nosort">Action</th>
                                                                        <th>CreatedDate</th>
                                                                    </tr>
                                                                </thead>
                                                                <tbody>
                                                        </HeaderTemplate>
                                                        <ItemTemplate>
                                                            <tr>
                                                                <td><%# Eval("category_id") %> </td>
                                                                <td>
                                                                    <img alt="Boat Image" class="img-thumbnail" height="90" width="90" src='../<%# Utils.GetImageUrl( Eval("image_path")) %>' />
                                                                    <img alt="Boat Image" class="img-thumbnail" height="90" width="90" src='../<%# Utils.GetImageUrl( Eval("image_path1")) %>' /><br />
                                                                    <img alt="Boat Image" class="img-thumbnail" height="90" width="90" src='../<%# Utils.GetImageUrl( Eval("image_path2")) %>' />
                                                                    <img alt="Boat Image" class="img-thumbnail" height="90" width="90" src='../<%# Utils.GetImageUrl( Eval("image_path3")) %>' />
                                                                </td>

                                                                <td><%# Eval("category_name") %> </td>

                                                                <td><%# Eval("Boat_name") %> </td>


                                                                <td>₹<%# Eval("price") %> </td>

                                                                <td>
                                                                    <asp:Label ID="lblQuantity" runat="server" Text='<%# Eval("guests") %>'>
                                                                    </asp:Label>
                                                                </td>

                                                                <%--<td><%# Eval("description") %> </td>--%>

                                                                <td><%# Eval("build_year") %> </td>





                                                                <td>
                                                                    <asp:LinkButton ID="lnkEdit" Text="Edit" runat="server"
                                                                        CssClass="badge badge-primary" CausesValidation="false"
                                                                        CommandArgument='<%# Eval("boat_id") %>' CommandName="edit">
                                                                        <i class="ti-pencil"></i>
                                                                    </asp:LinkButton>
                                                                    <asp:LinkButton ID="lnkDelete" Text="Delete" runat="server" CommandName="delete"
                                                                        CssClass="badge bg-danger" CommandArgument='<%# Eval("boat_id") %>'
                                                                        OnClientClick="return confirm('Do you want to delete this product');"
                                                                        CausesValidation="false">
                                                                        <i class="ti-trash"></i>
                                                                    </asp:LinkButton>
                                                                </td>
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
