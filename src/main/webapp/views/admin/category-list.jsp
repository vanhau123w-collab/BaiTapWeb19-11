<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="col-md-12">
    <div class="card">
        <div class="card-header">
            <h3>Danh sách danh mục</h3>
            <a href="<c:url value='/admin/category/add'/>" class="btn btn-primary float-end">Thêm mới</a>
        </div>
        <div class="card-body">
            <table class="table table-bordered table-hover">
                <thead>
                    <tr>
                        <th>STT</th>
                        <th>Tên danh mục</th>
                        <th>Mã danh mục</th>
                        <th>Trạng thái</th>
                        <th>Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${listCate}" var="cate" varStatus="status">
                        <tr>
                            <td>${status.index + 1}</td>
                            <td>${cate.categoryName}</td>
                            <td>${cate.categoryCode}</td>
                            <td>
                                <c:if test="${cate.status == 1}">
                                    <span class="badge bg-success">Hoạt động</span>
                                </c:if>
                                <c:if test="${cate.status != 1}">
                                    <span class="badge bg-secondary">Khóa</span>
                                </c:if>
                            </td>
                            <td>
                                <a href="<c:url value='/admin/category/edit?id=${cate.categoryId}'/>" class="btn btn-warning btn-sm">Sửa</a>
                                <a href="<c:url value='/admin/category/delete?id=${cate.categoryId}'/>" class="btn btn-danger btn-sm">Xóa</a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>