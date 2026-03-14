<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f4f6f9;
        }
    </style>
</head>
<body>

<nav class="navbar navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand fw-bold" href="index.jsp">StudentApp</a>
        <a href="view" class="btn btn-primary">View Students</a>
    </div>
</nav>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow-lg">
                <div class="card-body">
                    <h3 class="text-center mb-4">Edit Student</h3>

                    <form action="update" method="post">
                        <input type="hidden" name="id" value="${student.id}">

                        <div class="mb-3">
                            <input type="text" name="name" class="form-control"
                                   value="${student.name}" required>
                        </div>

                        <div class="mb-3">
                            <input type="email" name="email" class="form-control"
                                   value="${student.email}" required>
                        </div>

                        <div class="mb-3">
                            <input type="text" name="course" class="form-control"
                                   value="${student.course}" required>
                        </div>

                        <button type="submit" class="btn btn-success w-100">Update Student</button>
                    </form>

                    <div class="text-center mt-3">
                        <a href="view">⬅ Back to Student List</a>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>
