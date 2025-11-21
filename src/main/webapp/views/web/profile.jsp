<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="row">
    <div class="col-md-6 offset-md-3">
        <h3 class="text-center">Cập nhật hồ sơ</h3>
        
        <form action="profile" method="post" enctype="multipart/form-data">
            
            <input type="hidden" name="username" value="${sessionScope.account.username}">
            <input type="hidden" name="currentImage" value="${sessionScope.account.images}">

            <div class="mb-3">
                <label>Họ và tên:</label>
                <input type="text" class="form-control" name="fullname" value="${sessionScope.account.fullname}">
            </div>
            
            <div class="mb-3">
                <label>Số điện thoại:</label>
                <input type="text" class="form-control" name="phone" value="${sessionScope.account.phone}">
            </div>

            <div class="mb-3">
                <label>Ảnh đại diện:</label>
                <c:if test="${not empty sessionScope.account.images}">
                    <img src="${pageContext.request.contextPath}/uploads/${sessionScope.account.images}" width="100" class="d-block mb-2"/>
                </c:if>
                <input type="file" class="form-control" name="image">
            </div>

            <button type="submit" class="btn btn-primary">Cập nhật</button>
        </form>
    </div>
</div>