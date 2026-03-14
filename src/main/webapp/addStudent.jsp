<!DOCTYPE html>
<html>
<head>
    <title>Add Student</title>

    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: #f1f3f6;
        }
        .card img {
            height: 200px;
            object-fit: cover;
        }
    </style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container">
    <a class="navbar-brand fw-bold" href="index.jsp">StudentApp</a>
    <div>
      <a href="view" class="btn btn-primary">View Students</a>
    </div>
  </div>
</nav>

<!-- Form Card -->
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card shadow-lg">
                <img src="https://images.unsplash.com/photo-1522202176988-66273c2fd55f" class="card-img-top">

                <div class="card-body">
                    <h3 class="text-center mb-4">Add New Student</h3>

                    <form action="add" method="post">
                        <div class="mb-3">
                            <input type="text" name="name" class="form-control" placeholder="Enter Name" required>
                        </div>

                        <div class="mb-3">
                            <input type="email" name="email" class="form-control" placeholder="Enter Email" required>
                        </div>

                        <div class="mb-3">
                            <input type="text" name="course" class="form-control" placeholder="Enter Course" required>
                        </div>

                        <button type="submit" class="btn btn-success w-100">Add Student</button>
                    </form>

                    <div class="text-center mt-3">
                        <a href="index.jsp">Back to Home</a>
                    </div>
                </div>
            </div>

        </div>
    </div>
</div>

</body>
</html>
