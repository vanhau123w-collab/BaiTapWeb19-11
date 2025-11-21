<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<div class="col-md-12">
    <div class="card">
        <div class="card-header">
            <h3>Quản lý Video</h3>
            
            <form action="<c:url value='/admin/video/search'/>" method="get" class="row g-3 float-end">
                <div class="col-auto">
                    <input type="text" class="form-control" name="keyword" placeholder="Nhập tên video..." value="${keyword}">
                </div>
                <div class="col-auto">
                    <button type="submit" class="btn btn-primary">Tìm kiếm</button>
                </div>
            </form>
        </div>
        
        <div class="card-body">
            <table class="table table-bordered table-striped">
                <thead>
                    <tr>
                        <th>Video ID</th>
                        <th>Tiêu đề</th>
                        <th>Lượt xem</th>
                        <th>Trạng thái</th>
                        <th>Mô tả</th>
                        <th>Poster</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${listVideo}" var="video">
                        <tr>
                            <td>${video.videoId}</td>
                            <td>${video.title}</td>
                            <td>${video.views}</td>
                            <td>
                                <c:if test="${video.active}">
                                    <span class="badge bg-success">Active</span>
                                </c:if>
                                <c:if test="${!video.active}">
                                    <span class="badge bg-danger">Inactive</span>
                                </c:if>
                            </td>
                            <td>${video.description}</td>
                            <td>
                                <c:if test="${not empty video.poster}">
                                    <img src="${video.poster}" width="80" />
                                </c:if>
                            </td>
                        </tr>
                    </c:forEach>
                    
                    <c:if test="${empty listVideo}">
                        <tr>
                            <td colspan="6" class="text-center text-danger">Không tìm thấy video nào!</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>