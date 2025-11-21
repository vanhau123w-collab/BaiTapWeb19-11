<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="col-md-6 offset-md-3">
    <div class="card">
        <div class="card-header">
            <h3>Cập nhật danh mục</h3>
        </div>
        <div class="card-body">
            <form action="<c:url value='/admin/category/update'/>" method="post">
                <input type="hidden" name="categoryid" value="${cate.categoryId}">
                
                <div class="mb-3">
                    <label>Tên danh mục</label>
                    <input type="text" name="categoryname" class="form-control" value="${cate.categoryName}" required>
                </div>
                <div class="mb-3">
                    <label>Mã danh mục</label>
                    <input type="text" name="categorycode" class="form-control" value="${cate.categoryCode}" required>
                </div>
                <div class="mb-3">
                    <label>Hình ảnh</label>
                    <input type="text" name="images" class="form-control" value="${cate.images}">
                </div>
                <div class="mb-3">
                    <label>Trạng thái</label>
                    <select name="status" class="form-select">
                        <option value="1" ${cate.status == 1 ? 'selected' : ''}>Hoạt động</option>
                        <option value="0" ${cate.status == 0 ? 'selected' : ''}>Khóa</option>
                    </select>
                </div>
                <button type="submit" class="btn btn-warning">Cập nhật</button>
                <a href="<c:url value='/admin/categories'/>" class="btn btn-secondary">Hủy</a>
            </form>
        </div>
    </div>
</div>