# Boat Rental Management System (ASP.NET Web Forms)

An ASP.NET Web Forms (.NET Framework 4.8.1) web application for browsing and booking boats, yachts, and watersports experiences, complete with an Admin Dashboard for managing listings, categories, booking requests, users, and contact inquiries.

---

## Screenshots

### User Portal
| Home | Boats Listing |
|---|---|
| ![Home Page](Website_ScreenShort_Overview/Home_page.png) | ![Boats Listing](Website_ScreenShort_Overview/BoatsListing_page.png) |

| WaterSports | User Dashboard |
|---|---|
| ![WaterSports Page](Website_ScreenShort_Overview/WaterSports_page.png) | ![User Dashboard](Website_ScreenShort_Overview/UserDashboard_page.png) |

| Login | Register |
|---|---|
| ![User Login](Website_ScreenShort_Overview/UserLogin_page.png) | ![User Register](Website_ScreenShort_Overview/UserRegister_page.png) |

### Admin Panel
| Admin Dashboard | Manage Boats |
|---|---|
| ![Admin Dashboard](Website_ScreenShort_Overview/Admin_Side_Images/AdminDashboard_page.png) | ![Manage Boats](Website_ScreenShort_Overview/Admin_Side_Images/AdminCRUDBoats_page.png) |

| Booking Requests | Categories |
|---|---|
| ![Booking Requests](Website_ScreenShort_Overview/Admin_Side_Images/AdminBookingRequest_page.png) | ![Categories](Website_ScreenShort_Overview/Admin_Side_Images/AdminCategory_page.png) |

---

## Features

### User Portal (`BoatRental/BoatRental/User/`)
- **Home & Listings:** Browse featured boats/yachts (`Default.aspx`, `Boats.aspx`) and watersports (`Watersports.aspx`).
- **Boat Details & Booking:** View boat specifications, multi-image gallery, and submit booking requests with travel date, guest count, and enquiry notes (`BoatDetails.aspx`).
- **User Authentication & Dashboard:** Register (`Register.aspx`), log in (`Login.aspx`), and view profile details and booking history/status (`Dashboard.aspx`).
- **Contact & Info Pages:** `About.aspx` and authenticated enquiry submission via `Contact.aspx`.

### Admin Panel (`BoatRental/BoatRental/Admin/`)
- **Admin Authentication:** Session-protected login (`LoginAdmin.aspx`).
- **Dashboard Overview:** Live counts of users, categories, boats, total/confirmed/pending/cancelled bookings, and contact messages (`Dashboard.aspx`).
- **Boat & Image Management:** Create, update, view, and delete boats with up to 4 uploaded images (`Boats.aspx`, `ViewBoats.aspx`).
- **Category Management:** Add, edit, and delete boat/watersport categories (`Category.aspx`).
- **Booking Management:** Review booking requests and update status (`Pending`, `Confirmed`, `Cancelled`) (`BookingRequests.aspx`).
- **Users & Inquiries:** View and delete registered users (`Users.aspx`) and contact messages (`Contacts.aspx`).

---

## Tech Stack
- **Framework:** ASP.NET Web Forms (.NET Framework 4.8.1)
- **Language:** C#
- **Database:** Microsoft SQL Server (`System.Data.SqlClient`)
- **Frontend:** HTML5, CSS3, Bootstrap, jQuery, DataTables, Font Awesome / IcoFont

---

## Project Structure

```text
├── BoatRental/
│   ├── BoatRental.sln
│   └── BoatRental/
│       ├── Admin/          # Admin MasterPage, pages, and template assets
│       ├── Helpers/        # Utility helpers (Utils.cs)
│       ├── Images/         # Boat, Yacht, and WaterSports images
│       ├── Properties/     # AssemblyInfo.cs
│       ├── User/           # User MasterPage, pages, CSS, JS, fonts, images
│       ├── Web.config      # Application & database connection config
│       └── packages.config # NuGet package references
├── Website_ScreenShort_Overview/
│   ├── Admin_Side_Images/  # Admin panel screenshots
│   └── *.png               # User portal screenshots
├── .gitignore
└── README.md
```

---

## Getting Started

### Prerequisites
- Visual Studio (2017 / 2019 / 2022) with **ASP.NET and web development** workload
- .NET Framework 4.8.1 Developer Pack
- Microsoft SQL Server / SQL Server Express

### Setup
1. **Clone the repository:**
   ```bash
   git clone <your-repository-url>
   ```
2. **Database setup:**
   Create a SQL Server database named `BoatRentalSystem`. Note that a `.sql` schema script is not included in the repository; the code expects the following tables and columns:
   - `Admins` (`admin_id`, `username`, `password`)
   - `Users` (`user_id`, `full_name`, `email`, `password`, `mobile_no`, `created_at`)
   - `Categories` (`category_id`, `category_name`)
   - `Boats` (`boat_id`, `category_id`, `Name`, `description`, `price`, `guests`, `build_year`, `created_at`)
   - `BoatImages` (`boat_id`, `image_path`, `image_path1`, `image_path2`, `image_path3`)
   - `BoatBookingRequests` (`booking_id`, `user_id`, `boat_id`, `booking_date`, `number_of_people`, `enquiry`, `status`, `created_at`)
   - `ContactUs` (`contact_id`, `user_id`, `subject`, `message`, `created_at`)
3. **Configure connection string:**
   Update `BoatRentalConnectionString` in `BoatRental/BoatRental/Web.config` to match your SQL Server instance:
   ```xml
   <add name="BoatRentalConnectionString"
        connectionString="Data Source=.\SQLEXPRESS;Initial Catalog=BoatRentalSystem;Integrated Security=True"
        providerName="System.Data.SqlClient" />
   ```
4. **Open and run:**
   Open `BoatRental/BoatRental.sln` in Visual Studio, restore NuGet packages (`Microsoft.CodeDom.Providers.DotNetCompilerPlatform`), build the solution, and run with IIS Express (`User/Default.aspx` for the user site, `Admin/LoginAdmin.aspx` for the admin panel).
