# Tourism Management System

A full-stack web application built using **ASP.NET Web Forms (C#)**, **ADO.NET**, and **Microsoft SQL Server LocalDB** to streamline tour package discovery, dynamic trip cost calculation, online bookings, and administrative tour management.

---

## Key Features

### Traveler Module
* **Dynamic Landing Page (`Default.aspx`):** Displays live platform statistics (available packages, registered travelers, total bookings) and featured holiday packages directly from SQL Server.
* **User Registration & Authentication (`SignUpForm.aspx`, `userlogin.aspx`):** Secure login and sign-up with server-side validations (duplicate email prevention, password confirmation, email regex validation, and past-date DOB checks) and `Session`-based state management.
* **Tour Explorer with Search & Budget Filter (`DisplayTours.aspx`):** Search packages by tour name, destination, or city; filter by maximum budget (`₹`); and sort by price or duration.
* **Interactive Booking & Live Cost Calculator (`Order.aspx`):** Auto-fills the selected tour and traveler details via `QueryString` and `Session`, validates 10-digit Indian mobile numbers, and dynamically calculates total payable cost based on the number of travelers.
* **Booking & Profile Management (`mybooking.aspx`, `usercrud.aspx`):** View active bookings, cancel reservations with confirmation prompts, and update personal profile details inline.

### Admin Module
* **Admin Control Panel (`AdminLogin2.aspx`, `AdminProfile.aspx`):** Displays real-time summary cards for total registered users, active tour packages, and customer bookings.
* **Tour Package Management (`AddTour.aspx`, `TourCrud.aspx`):** Publish new tour packages with image upload validation (`.jpg`, `.jpeg`, `.png`, `.webp`) and perform inline `Edit` and `Delete` CRUD operations.
* **Centralized Booking Oversight & CSV Export (`allbooking.aspx`):** Filter all customer bookings by name, tour, or city, cancel bookings, and download an Excel-compatible `.csv` report with one click.

---

## Technology Stack

* **Frontend:** HTML5, CSS3 (Flexbox & CSS Grid), ASP.NET Web Forms Server Controls
* **Backend:** C# (.NET Framework 4.7.2)
* **Data Access:** ADO.NET (`SqlConnection`, `SqlCommand`, `SqlDataAdapter`, `DataTable`, `SqlDataSource`) with Parameterized Queries
* **Database:** Microsoft SQL Server LocalDB (`App_Data/tourdb.mdf`)
* **IDE & Server:** Visual Studio 2022 & IIS Express

---

## Database Schema (`tourdb.mdf`)

1. **`UserInfo`**: `Email` (PK), `FirstName`, `LastName`, `Gender`, `Password`, `dob`, `Street`, `City`, `State`
2. **`Tour`**: `TOUR_ID` (PK, Identity), `TOUR_NAME`, `PLACE`, `DAYS`, `PRICE`, `LOCATIONS`, `TOUR_INFO`, `pic`
3. **`booking`**: `TOUR_ID` (PK, Identity), `TOUR_NAME`, `PLACE`, `Email`, `FirstName`

---

## How to Run Locally

1. Clone the repository:
   ```bash
   git clone https://github.com
   ```
2. Open **`Tour_Management.sln`** in **Visual Studio 2022**.
3. Ensure **SQL Server Express LocalDB (`(LocalDB)\MSSQLLocalDB`)** is installed and running.
4. Verify `Web.config` uses the `|DataDirectory|` connection string:
   ```xml
   <add name="dbconnection" connectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\tourdb.mdf;Integrated Security=True" providerName="System.Data.SqlClient" />
   ```
5. Right-click **`Default.aspx`** in Solution Explorer and select **Set As Start Page**.
6. Press **F5** (or click **IIS Express**) to run the application.

---

## Default Demo Credentials

* **Admin Portal (`AdminLogin2.aspx`):**
  * **Email:** `admin@gmail.com`
  * **Password:** `admin`
* **Sample Traveler Account (`userlogin.aspx`):**
  * **Email:** `student@gmail.com`
  * **Password:** `12345`
