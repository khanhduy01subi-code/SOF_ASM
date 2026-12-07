<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin - Quản lý Video</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #0f0f0f;
	color: #ffffff !important;
	font-family: "Roboto", "Arial", sans-serif;
}

/* Navbar Admin */
.navbar-custom {
	background-color: #161616;
	border-bottom: 1px solid #333;
}

.logo-text {
	color: #ffc107 !important;
	font-weight: 900;
	letter-spacing: -1px;
}

/* Sidebar Admin */
.sidebar {
	background-color: #161616;
	min-height: calc(100vh - 60px);
	border-right: 1px solid #333;
}

.sidebar-link {
	color: #ffffff !important;
	text-decoration: none;
	display: block;
	padding: 12px 20px;
	border-radius: 8px;
	font-weight: 600;
	margin-bottom: 5px;
}

.sidebar-link:hover, .sidebar-link.active {
	background-color: #333333;
	color: #ffc107 !important;
}

/* Bảng hiển thị dữ liệu */
.table {
	color: #e0e0e0 !important;
	/* Màu chữ xám trắng nhẹ, không bị gắt như trắng tinh */
	border-collapse: separate;
	border-spacing: 0 10px; /* Tạo khoảng cách giữa các dòng cho thoáng */
}

/* Định dạng các ô dữ liệu */
.table {
	color: #ffffff !important;
	font-weight: 500;
}

/* Làm tiêu đề video nổi bật với màu vàng */
.table td:nth-child(2) {
	color: #ffc107 !important;
	font-weight: 800;
}

/* Hiệu ứng di chuột vào dòng */
.table-hover tbody tr:hover td {
	background-color: #252525 !important;
	cursor: pointer;
}

/* Nút Sửa/Xóa trông tinh tế hơn */
.btn-sm {
	border: 1px solid #fff;
	font-weight: bold;
}

.btn-outline-info {
	color: #0dcaf0;
	border-color: #0dcaf0;
}

.btn-outline-info:hover {
	background-color: #0dcaf0;
	color: #000;
}

.btn-outline-danger {
	color: #ff4d4d;
	border-color: #ff4d4d;
}

.btn-outline-danger:hover {
	background-color: #ff4d4d;
	color: #ffff;
}
</style>
</head>
<body>
	<nav class="navbar navbar-expand-lg navbar-custom py-2">
		<div class="container-fluid px-4">
			<a class="navbar-brand fs-4 logo-text m-0" href="#"> DU TÚP <span
				class="text-white fs-6 fw-light ms-1">| ADMIN </span>
			</a>
			<div class="d-flex align-items-center">
				<span class="text-white me-3">Admin: <b class="text-warning">${sessionScope.currentUser.fullname}</b></span>
				<a class="btn btn-sm btn-outline-light rounded-pill px-3"
					href="${pageContext.request.contextPath}/home">Về trang chủ</a>
			</div>
		</div>
	</nav>

	<div class="container-fluid">
		<div class="row">
			<div class="col-md-2 sidebar p-3 d-none d-md-block">
				<a href="${pageContext.request.contextPath}/admin/video"
					class="sidebar-link active">🎬 Quản lý Video</a> <a
					href="${pageContext.request.contextPath}/admin/user"
					class="sidebar-link">👥 Quản lý Người dùng</a> <a
					href="${pageContext.request.contextPath}/admin/report"
					class="sidebar-link">📊 Thống kê báo cáo</a>
			</div>

			<div class="col-md-10 p-4">
				<div class="d-flex justify-content-between align-items-center mb-4">
					<h3 class="fw-bold mb-0">DANH SÁCH VIDEO</h3>
					<a href="${pageContext.request.contextPath}/admin//video/create"
						class="btn btn-gold px-4"> + Thêm Video Mới </a>
				</div>

				<div class="table-responsive">
					<table
						class="table table-bordered table-hover table-dark-custom text-center">
						<thead>
							<tr>
								<th style="width: 5%">ID</th>
								<th style="width: 25%">Tiêu đề</th>
								<th style="width: 15%">Poster</th>
								<th style="width: 10%">Lượt xem</th>
								<th style="width: 25%">Mô tả ngắn</th>
								<th style="width: 20%">Thao tác</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach var="item" items="${videos}">
								<tr>
									<td class="fw-bold">${item.id}</td>
									<td class="text-start fw-bold">${item.title}</td>
									<td><img
										src="${pageContext.request.contextPath}/images/${item.poster}"
										alt="poster"
										style="height: 50px; width: 80px; object-fit: cover; border-radius: 4px;">
									</td>
									<td>${item.views}</td>
									<td class="text-start text-truncate"
										style="max-width: 200px; font-size: 0.85rem;">
										${item.description}</td>
									<td><a
										href="${pageContext.request.contextPath}/admin/video/edit?id=${item.id}"
										class="btn btn-sm btn-outline-info fw-bold me-2">Sửa</a> <a
										href="${pageContext.request.contextPath}/admin/video/delete?id=${item.id}"
										class="btn btn-sm btn-outline-danger fw-bold"
										onclick="return confirm('Bạn có chắc chắn muốn xóa video này?');">Xóa</a>
									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>

			</div>
		</div>
	</div>

</body>
</html>