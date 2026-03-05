<%@tag description="Admin Layout" pageEncoding="UTF-8"%>
<%@attribute name="title" fragment="true" %>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title><jsp:invoke fragment="title"/></title>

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
            background-color: #f8f9fa; /* Slightly different shade to distinguish Admin area */
            color: #333;
            padding-top: 40px;
        }

        /* Status Bar for Admin */
        .admin-badge {
            text-align: center;
            margin-bottom: 10px;
        }
        .admin-badge span {
            background: #e74c3c;
            color: white;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
            text-transform: uppercase;
        }

        .layout-wrapper {
            width: 95%;
            max-width: 1200px;
            margin: 0 auto;
        }

        .nav {
            display: flex;
            justify-content: center;
            gap: 20px;
            padding-bottom: 30px;
        }

        .nav-item {
            border: 1px solid #e0e0e0;
            background-color: white;
            padding: 20px;
            border-radius: 16px;
            width: 190px;
            display: flex;
            flex-direction: column;
            align-items: center;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.25, 0.8, 0.25, 1);
            text-decoration: none;
            color: #555;
            text-align: center;
        }

        .nav-item img {
            width: 42px;
            height: 42px;
            margin-bottom: 12px;
            object-fit: contain;
        }

        .nav-item p {
            font-size: 13px;
            font-weight: 600;
            line-height: 1.2;
        }

        /* Admin Theme color: Red/Dark Blue instead of Light Blue */
        .nav-item:hover {
            transform: translateY(-5px);
            border-color: #2c3e50;
            box-shadow: 0 10px 20px rgba(0,0,0,0.08);
            color: #2c3e50;
        }

        .container {
            margin-top: 30px;
            padding: 30px;
            width: 100%;
            max-width: 800px; /* Slightly wider for admin tables/analytics */
            margin-left: auto;
            margin-right: auto;
            border-radius: 12px;
        }

        .container h1, .container h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2c3e50;
            font-weight: 600;
        }
    </style>
</head>

<body>
<div class="layout-wrapper">
    <div class="admin-badge">
        <span>Employeur Dashboard</span>
    </div>

    <div class="nav">
        <a href="${pageContext.request.contextPath}/employeur" class="nav-item">
            <img src="${pageContext.request.contextPath}/assets/icons/home_icon_184026.png" alt="Home" />
            <p>Home</p>
        </a>

        <a href="${pageContext.request.contextPath}/employeur?action=panel" class="nav-item">
            <img src="${pageContext.request.contextPath}/assets/icons/user_icon_183985.png" alt="Employees" />
            <p>Employees Management</p>
        </a>

        <a href="${pageContext.request.contextPath}/declaration?action=panel" class="nav-item">
            <img src="${pageContext.request.contextPath}/assets/icons/paper_icon_184014.png" alt="Declarations" />
            <p>Declaration Management</p>
        </a>

        <a href="${pageContext.request.contextPath}/employeur" class="nav-item">
            <img src="${pageContext.request.contextPath}/assets/icons/chart_icon_183974.png" alt="Stats" />
            <p>Statistiques</p>
        </a>
    </div>

    <div class="container">
        <jsp:doBody />
    </div>
</div>
</body>
</html>