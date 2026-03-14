<!DOCTYPE html>
<html>
<head>
    <title>Student Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <style>
        body { background: #f4f6f9; }
        .sidebar {
            width: 230px;
            height: 100vh;
            position: fixed;
            background: #212529;
            color: white;
            padding: 20px;
        }
        .sidebar a {
            display: block;
            color: white;
            padding: 10px;
            text-decoration: none;
            border-radius: 6px;
        }
        .sidebar a:hover {
            background: #0d6efd;
        }
        .content {
            margin-left: 250px;
            padding: 30px;
        }
        .card { transition: transform 0.2s; }
        .card:hover { transform: scale(1.02); }
    </style>
</head>
<body>

<div class="sidebar">
    <h4><i class="fa-solid fa-graduation-cap"></i> StudentApp</h4>
    <hr>
    <a href="index.jsp"><i class="fa fa-home"></i> Dashboard</a>
    <a href="addStudent.jsp"><i class="fa fa-user-plus"></i> Add Student</a>
    <a href="view"><i class="fa fa-table"></i> View Students</a>
</div>

<div class="content">

    <h2>Dashboard</h2>

    <!-- Cards -->
    <div class="row g-4">
        <div class="col-md-4">
            <div class="card shadow p-3">
                <h5><i class="fa fa-users"></i> Manage Students</h5>
                <p>Add, update and delete student records easily.</p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow p-3">
                <h5><i class="fa fa-book"></i> Courses</h5>
                <p>Organize students by course and department.</p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card shadow p-3">
                <h5><i class="fa fa-shield-alt"></i> Secure Data</h5>
                <p>All records stored safely in database.</p>
            </div>
        </div>
    </div>

    <!-- Welcome Section (instead of statistics) -->
    <div class="card mt-5 p-4 shadow">
        <h4>Welcome to Student Management System </h4>
        <p>
            This application helps you manage student records professionally.  
            You can add new students, edit details, delete records, and view all students in a clean dashboard.
        </p>

        <div class="mt-3">
            <a href="addStudent.jsp" class="btn btn-success me-2">
                <i class="fa fa-user-plus"></i> Add Student
            </a>
            <a href="view" class="btn btn-primary">
                <i class="fa fa-table"></i> View Students
            </a>
        </div>
    </div>

</div>

</body>
</html>
