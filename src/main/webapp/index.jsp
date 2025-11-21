<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
    <title>Trang chủ - IoTStar</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.0/font/bootstrap-icons.css">
    
    <style>
        /* Tạo màu nền Gradient đẹp mắt */
        .hero-section {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 15px;
            padding: 4rem 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 10px 20px rgba(102, 126, 234, 0.2);
        }
        
        /* Hiệu ứng thẻ Card */
        .feature-card {
            border: none;
            border-radius: 15px;
            transition: all 0.3s ease;
            height: 100%;
            background: white;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
        }
        
        /* Hiệu ứng khi di chuột vào thẻ */
        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.1);
        }

        .icon-box {
            font-size: 3rem;
            margin-bottom: 1rem;
        }

        .tech-badge {
            background: rgba(255, 255, 255, 0.2);
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
            margin-right: 5px;
            display: inline-block;
            margin-bottom: 5px;
        }
    </style>
</head>
<body>
    <div class="container py-4">
        <div class="hero-section text-center">
            <h1 class="display-4 fw-bold mb-3">Hệ thống Lập trình Web</h1>
            <p class="lead mb-4">Chào mừng bạn đến với đồ án cuối kỳ. Hệ thống quản lý video và danh mục trực tuyến.</p>
            
            <div class="mb-4">
                <span class="tech-badge"><i class="bi bi-cup-hot"></i> Java Servlet</span>
                <span class="tech-badge"><i class="bi bi-filetype-jsp"></i> JSP</span>
                <span class="tech-badge"><i class="bi bi-database"></i> JPA (Hibernate)</span>
                <span class="tech-badge"><i class="bi bi-layout-text-window-reverse"></i> SiteMesh 3</span>
                <span class="tech-badge"><i class="bi bi-bootstrap"></i> Bootstrap 5</span>
            </div>

            <div class="d-flex justify-content-center gap-3">
                <a href="<c:url value='/admin/categories'/>" class="btn btn-light btn-lg fw-bold px-4">
                    <i class="bi bi-gear-fill text-primary"></i> Quản trị Admin
                </a>
                <a href="<c:url value='/login'/>" class="btn btn-outline-light btn-lg px-4">
                    <i class="bi bi-box-arrow-in-right"></i> Đăng nhập
                </a>
            </div>
        </div>

        <div class="row g-4">
            <div class="col-md-4">
                <div class="card feature-card p-4 text-center">
                    <div class="icon-box text-danger">
                        <i class="bi bi-youtube"></i>
                    </div>
                    <h3 class="h4">Kho Video</h3>
                    <p class="text-muted">Tìm kiếm và xem danh sách các video bài giảng chất lượng cao.</p>
                    <a href="<c:url value='/video/search'/>" class="btn btn-outline-danger mt-auto stretched-link">
                        Khám phá ngay
                    </a>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card feature-card p-4 text-center">
                    <div class="icon-box text-primary">
                        <i class="bi bi-person-circle"></i>
                    </div>
                    <h3 class="h4">Hồ sơ cá nhân</h3>
                    <p class="text-muted">Quản lý thông tin tài khoản, cập nhật ảnh đại diện và bảo mật.</p>
                    <a href="<c:url value='/profile'/>" class="btn btn-outline-primary mt-auto stretched-link">
                        Xem hồ sơ
                    </a>
                </div>
            </div>

            <div class="col-md-4">
                <div class="card feature-card p-4 text-center bg-light">
                    <div class="icon-box text-success">
                        <i class="bi bi-code-slash"></i>
                    </div>
                    <h3 class="h4">Thông tin sinh viên</h3>
                    <ul class="list-unstyled text-start d-inline-block text-muted mt-2">
                        <li><i class="bi bi-person-badge me-2"></i>SV: <strong>Phạm Văn Hậu</strong></li>
                        <li><i class="bi bi-card-id me-2"></i>MSSV: <strong>23110098</strong></li>
                        <li><i class="bi bi-envelope me-2"></i>Lớp: Lập trình Web</li>
                    </ul>
                    <button class="btn btn-outline-success mt-3" type="button">Liên hệ</button>
                </div>
            </div>
        </div>
    </div>
</body>
</html>