<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Log In</title>

    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet" />

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: "Poppins", sans-serif;
        }

        body {
            background-color: #fcfcfc;
            color: #333;
            /* Flexbox to center everything vertically and horizontally */
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        .layout-wrapper {
            width: 100%;
            max-width: 1200px;
        }

        .nav {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 40px; /* Increased gap between large cards */
            flex-wrap: wrap; /* Wraps cards on smaller screens */
        }

        .nav-item {
            border: 1px solid #e0e0e0;
            background-color: white;
            padding: 40px 20px; /* Increased internal padding */
            border-radius: 24px; /* Slightly more rounded for larger cards */

            /* Bigger Dimensions */
            width: 280px;
            height: 280px;

            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
            text-decoration: none;
            color: #555;
            text-align: center;
            box-shadow: 0 4px 6px rgba(0,0,0,0.02);
        }

        .nav-item img {
            width: 80px; /* Larger icons to match larger cards */
            height: 80px;
            margin-bottom: 20px;
            object-fit: contain;
        }

        .nav-item p {
            font-size: 18px; /* Larger text */
            font-weight: 600;
            color: #2c3e50;
        }

        .nav-item:hover {
            transform: translateY(-10px);
            border-color: #3498db;
            box-shadow: 0 15px 30px rgba(0,0,0,0.08);
            color: #3498db;
        }

        /* Adjustments for mobile devices */
        @media (max-width: 600px) {
            .nav-item {
                width: 100%;
                height: 200px;
            }
        }
    </style>
</head>

<body>
<div class="layout-wrapper">
    <div class="nav">
        <a href="${pageContext.request.contextPath}/adminPanel" class="nav-item">
            <img src="${pageContext.request.contextPath}/assets/icons/home_icon_184026.png" alt="Home" />
            <p>Admin</p>
        </a>

        <a href="${pageContext.request.contextPath}/employeur?action=panel" class="nav-item">
            <img src="${pageContext.request.contextPath}/assets/icons/user_icon_183985.png" alt="Employees" />
            <p>Employeur</p>
        </a>

        <a href="${pageContext.request.contextPath}/declarations" class="nav-item">
            <img src="${pageContext.request.contextPath}/assets/icons/human-man-people-person-profile.png" alt="Declarations" />
            <p>Employee</p>
        </a>
    </div>
</div>
</body>
</html>