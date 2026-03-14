<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Font Awesome (icons) -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(to right, #1e3c72, #2a5298);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: Arial, sans-serif;
        }

        .login-card {
            background: white;
            width: 380px;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            animation: fadeIn 0.8s ease-in-out;
        }

        @keyframes fadeIn {
            from { transform: translateY(30px); opacity: 0; }
            to { transform: translateY(0); opacity: 1; }
        }

        .login-card h3 {
            font-weight: bold;
            color: #1e3c72;
        }

        .form-control {
            padding-left: 40px;
        }

        .input-icon {
            position: absolute;
            margin-left: 12px;
            margin-top: 10px;
            color: gray;
        }

        .btn-login {
            background: #1e3c72;
            color: white;
            font-weight: bold;
        }

        .btn-login:hover {
            background: #2a5298;
        }

        .back-link {
            text-decoration: none;
            color: #1e3c72;
            font-weight: bold;
        }
    </style>
</head>
<body>

<div class="login-card">
    <h3 class="text-center mb-4">
        <i class="fa-solid fa-user-shield"></i> Admin Login
    </h3>

    <!-- 🔒 LOGIC UNCHANGED -->
    <form action="adminLogin" method="post">

        <div class="mb-3 position-relative">
            <i class="fa fa-user input-icon"></i>
            <input type="text" name="username" class="form-control" placeholder="Enter Username" required>
        </div>

        <div class="mb-3 position-relative">
            <i class="fa fa-lock input-icon"></i>
            <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
        </div>

        <button type="submit" class="btn btn-login w-100 py-2">
            Login
        </button>
    </form>

    <div class="text-center mt-3">
        <a href="index.jsp" class="back-link"> Back to Dashboard</a>
    </div>
</div>

</body>
</html>

