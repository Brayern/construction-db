# 🏗️ Supersmart Construction Management System -- Database README

## 📌 Overview

The **Supersmart Database** is a relational database management system
(RDBMS) designed to streamline **construction project management**. It
manages clients, projects, contractors, employees, tasks, materials,
suppliers, and financials (invoices).

This schema provides: - Centralized storage of all construction-related
data\
- Clear relationships between projects, resources, and finances\
- Support for multi-project, multi-contractor, and multi-supplier
workflows

------------------------------------------------------------------------

## 🗄️ Database: `Supersmart`

### **Main Entities and Their Roles**

1.  **Clients**
    -   Stores information about project owners/customers.\
    -   One client can own multiple projects.
2.  **Projects**
    -   Core entity of the system.\
    -   Each project has a client, contractors, employees, tasks,
        materials, and invoices.
3.  **Contractors**
    -   Represents construction contractors or subcontractors.\
    -   A project may involve multiple contractors.
4.  **Employees**
    -   Tracks staff members (engineers, supervisors, workers).\
    -   Can be assigned to one or more projects.
5.  **Tasks**
    -   Breaks down projects into manageable activities.\
    -   Each task is linked to a project and assigned to an employee.
6.  **Suppliers**
    -   Stores vendors providing materials.\
    -   Each supplier can supply multiple materials.
7.  **Materials**
    -   Catalog of construction materials and unit costs.\
    -   Linked to suppliers.
8.  **Material_Usage**
    -   Tracks which materials are used in which projects and in what
        quantities.\
    -   Links Projects ↔ Materials.
9.  **Invoices**
    -   Financial records of project payments.\
    -   Tracks issued invoices, amounts, and payment status.

------------------------------------------------------------------------

## 🔗 Relationships (Illustrated)

-   **Clients → Projects** : 1 client can have many projects (1:M).\
-   **Projects → Contractors** : Many-to-Many (via
    `Project_Contractors`).\
-   **Projects → Employees** : Many-to-Many (via `Project_Employees`).\
-   **Projects → Tasks** : One project can have many tasks (1:M).\
-   **Employees → Tasks** : One employee can handle many tasks (1:M).\
-   **Suppliers → Materials** : One supplier provides many materials
    (1:M).\
-   **Projects → Materials** : Many-to-Many (via `Material_Usage`).\
-   **Projects → Invoices** : One project can generate many invoices
    (1:M).

------------------------------------------------------------------------

## 🖼️ ERD Diagram

The database structure can be visualized as follows:


------------------------------------------------------------------------

## 🛠️ Example Usage

### Insert a new client

``` sql
INSERT INTO Clients (name, contact_info, email, organization)
VALUES ('ABC Developers', 'Nairobi, Kenya', 'contact@abcdev.com', 'ABC Ltd');
```

### Create a new project

``` sql
INSERT INTO Projects (client_id, name, location, start_date, budget)
VALUES (1, 'Residential Apartments', 'Thika Town', '2025-09-01', 50000000.00);
```

### Assign contractors to a project

``` sql
INSERT INTO Project_Contractors (project_id, contractor_id)
VALUES (1, 2);
```

### Record material usage

``` sql
INSERT INTO Material_Usage (project_id, material_id, quantity, cost)
VALUES (1, 5, 200, 150000.00);
```

### Generate invoice

``` sql
INSERT INTO Invoices (project_id, amount, date_issued, status)
VALUES (1, 1200000.00, '2025-09-15', 'pending');
```

------------------------------------------------------------------------

## 📊 Benefits

✅ Ensures **data integrity** with foreign keys\
✅ Supports **scalability** for multiple projects\
✅ Simplifies **reporting** on costs, materials, and labor\
✅ Enables **automation** of tasks and invoice management

------------------------------------------------------------------------

✨ With Supersmart DB, you have a **solid backbone for a Construction
Management System**, ready for web, desktop, or mobile applications.
