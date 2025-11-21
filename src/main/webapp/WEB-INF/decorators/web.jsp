<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>\

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title><sitemesh:write property="title"/></title>
    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">

    <sitemesh:write property="head"/>
</head>
<body>
    <nav class="navbar navbar-expand-lg navbar-dark bg-primary shadow-sm">
        <div class="container">
            <a class="navbar-brand fw-bold" href="<c:url value='/index.jsp'/>">
                <i class="bi bi-code-square"></i> IoTStar System
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="<c:url value='/index.jsp'/>">Trang chủ</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="<c:url value='/admin/categories'/>">Admin</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="<c:url value='/video/search'/>">Video</a>
                    </li>
                    
                    <c:if test="${not empty sessionScope.account}">
                         <li class="nav-item dropdown">
                            <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                                Xin chào, ${sessionScope.account.fullname}
                            </a>
                            <ul class="dropdown-menu">
                                <li><a class="dropdown-item" href="<c:url value='/profile'/>">Hồ sơ</a></li>
                                <li><hr class="dropdown-divider"></li>
                                <li><a class="dropdown-item" href="<c:url value='/logout'/>">Đăng xuất</a></li>
                            </ul>
                        </li>
                    </c:if>
                    <c:if test="${empty sessionScope.account}">
                        <li class="nav-item">
                            <a class="nav-link" href="<c:url value='/login'/>">Đăng nhập</a>
                        </li>
                    </c:if>
                </ul>
            </div>
        </div>
    </nav>

    <div class="main-content">
        <sitemesh:write property="body"/>
    </div>

    <footer class="bg-light text-center text-lg-start mt-5 border-top">
        <div class="text-center p-3 text-secondary">
            © 2025 Copyright: 
            <a class="text-secondary text-decoration-none fw-bold" href="#">Phạm Văn Hậu - 23110098</a>
        </div>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>