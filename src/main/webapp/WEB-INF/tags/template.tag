<%@tag description="Main Layout" pageEncoding="UTF-8"%>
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
            background-color: #fcfcfc;
            color: #333;
            padding-top: 40px;
        }

        .layout-wrapper {
            width: 90%;
            max-width: 1100px;
            margin: 0 auto;
        }

        .nav {
            display: flex;
            justify-content: center;
            gap: 25px;
            padding-bottom: 30px;
        }

        .nav-item {
            border: 1px solid #e0e0e0;
            background-color: white;
            padding: 20px;
            border-radius: 16px;
            width: 180px;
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
            width: 45px;
            height: 45px;
            margin-bottom: 12px;
            object-fit: contain;
        }

        .nav-item p {
            font-size: 14px;
            font-weight: 500;
        }

        .nav-item:hover {
            transform: translateY(-5px);
            border-color: #3498db;
            box-shadow: 0 10px 20px rgba(0,0,0,0.05);
            color: #3498db;
        }

        .container {
            margin-top: 40px;
            padding: 20px 0;
            width: 100%;
            max-width: 800px;
            margin-left: auto;
            margin-right: auto;
            display: flex;
            flex-direction: column;
            align-items: stretch;
        }


        .container h1, .container h2, .page-header {
            text-align: center;
        }

        h1, h2 {
            margin-bottom: 20px;
            color: #2c3e50;
            font-weight: 600;
        }
    </style>
</head>

<body>
<div class="layout-wrapper">
    <div class="nav">
        <a href="${pageContext.request.contextPath}/home" class="nav-item">
            <img src="${pageContext.request.contextPath}/assets/icons/home_icon_184026.png" alt="Home" />
            <p>Home</p>
        </a>

        <a href="${pageContext.request.contextPath}/employees" class="nav-item">
            <img src="${pageContext.request.contextPath}/assets/icons/user_icon_183985.png" alt="Employees" />
            <p>Employees Management</p>
        </a>

        <a href="${pageContext.request.contextPath}/declarations" class="nav-item">
            <img src="${pageContext.request.contextPath}/assets/icons/paper_icon_184014.png" alt="Declarations" />
            <p>Declaration Management</p>
        </a>

        <a href="${pageContext.request.contextPath}/stats" class="nav-item">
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