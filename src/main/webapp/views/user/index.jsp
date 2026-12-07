<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>DU TÚP - Premium Streaming</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
/* Reset & Base */
body {
	background-color: #0f0f0f;
	color: #ffffff;
	font-family: "Roboto", Arial, sans-serif;
}

/* Navbar */
.navbar-custom {
	background-color: #0f0f0f;
	border-bottom: 1px solid #303030;
}

.logo-text {
	color: #ffc107 !important;
	letter-spacing: -1px;
}

/* Search */
.search-box {
	background-color: #121212;
	border: 1px solid #303030;
	color: #ffffff;
	border-radius: 40px 0 0 40px;
}

.search-box:focus {
	background-color: #000;
	border-color: #ffc107;
	box-shadow: 0 0 5px rgba(255, 193, 7, 0.3);
}

.search-btn {
	background-color: #222222;
	border: 1px solid #303030;
	border-left: none;
	border-radius: 0 40px 40px 0;
	color: #ffc107;
}

/* Sidebar */
.sidebar-link {
	color: #ffffff;
	text-decoration: none;
	display: flex;
	align-items: center;
	padding: 12px 18px;
	border-radius: 10px;
	transition: all 0.3s ease;
}

.sidebar-link:hover, .sidebar-link.active {
	background-color: #272727;
	color: #ffc107 !important;
}

/* Tăng độ sáng cho text phụ (lượt xem, mô tả) */
.text-muted {
	color: #bbbbbb !important; /* Sáng hơn màu mặc định */
}

.video-meta {
	color: #cccccc !important;
	font-size: 0.85rem;
}

/* Video Card */
.video-card {
	background-color: transparent;
	border: none;
	transition: transform 0.3s ease;
}

.video-thumb {
	border-radius: 12px;
	width: 100%;
	height: 180px;
	object-fit: cover;
	border: 1px solid #252525;
}

.video-card:hover .video-thumb {
	border-color: #ffc107;
}

.video-title {
	color: #ffffff !important; /* Chữ tiêu đề sáng hơn */
	font-size: 0.95rem;
	font-weight: 600;
	text-decoration: none;
	display: -webkit-box;
	-webkit-line-clamp: 2;
	-webkit-box-orient: vertical;
	overflow: hidden;
}

.video-title:hover {
	color: #ffc107 !important;
}

/* Buttons & Pagination */
.btn-watch {
	background-color: #ffc107;
	color: #000;
	font-weight: bold;
	border-radius: 20px;
}

.btn-watch:hover {
	background-color: #e0a800;
}

.pagination .page-link {
	background-color: #181818;
	color: #ffffff;
	border: 1px solid #303030;
}

.pagination .page-item.active .page-link {
	background-color: #ffc107;
	border-color: #ffc107;
	color: #000;
}

/* Footer - Cải thiện độ sáng */
footer {
	background-color: #0f0f0f !important;
	border-top: 1px solid #303030;
	color: #cccccc !important;
}
</style>
</head>
<body>

	<nav class="navbar navbar-expand-lg navbar-custom sticky-top py-2">
		<div class="container-fluid px-4">
			<a class="navbar-brand fw-black fs-3 logo-text m-0 p-0"
				href="${pageContext.request.contextPath}/home"> <b>DU TÚP</b><span
				class="fs-6 text-white ms-1 fw-light"></span>
			</a>

			<div class="d-none d-md-flex mx-auto"
				style="width: 40%; max-width: 600px;">
				<div class="input-group">
					<input type="text" class="form-control search-box"
						placeholder="Tìm kiếm tiểu phẩm...">
					<button class="btn search-btn px-4" type="button">🔍</button>
				</div>
			</div>

			<div class="d-flex align-items-center">
				<c:choose>
					<c:when test="${not empty sessionScope.currentUser}">
						<span class="text-light me-3 d-none d-sm-inline"> Xin chào,
							<b class="text-warning">${sessionScope.currentUser.fullname}</b>
						</span>
						<c:if test="${sessionScope.currentUser.admin}">
							<a class="btn btn-sm btn-outline-warning me-2" href="#">Quản
								trị</a>
						</c:if>
						<a
							class="btn btn-sm btn-dark border-secondary text-white rounded-pill px-3"
							href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
					</c:when>
					<c:otherwise>
						<a
							class="btn btn-sm btn-link text-white text-decoration-none me-2"
							href="${pageContext.request.contextPath}/login">Đăng nhập</a>
						<a class="btn btn-sm btn-warning rounded-pill px-3 fw-bold"
							href="${pageContext.request.contextPath}/register">Đăng ký</a>
					</c:otherwise>
				</c:choose>
			</div>
		</div>
	</nav>

	<div class="container-fluid px-4 mt-3">
		<div class="row">

			<div class="col-md-2 d-none d-md-block pe-3">
				<div class="sticky-top" style="top: 80px;">
					<a href="${pageContext.request.contextPath}/home"
						class="sidebar-link active"> <span class="me-3">🏠</span>
						Trang chủ
					</a> <a href="${pageContext.request.contextPath}/video/favorites"
						class="sidebar-link"> <span class="me-3">⭐</span> Yêu thích
					</a>
					<hr class="border-secondary my-3">
					<div class="small text-warning px-3">Kênh đăng ký của bạn</div>
				</div>
			</div>

			<div class="col-md-10">
				<h4 class="mb-4 text-white fw-bold d-flex align-items-center">
					<span class="text-warning me-2">🔥</span> Tiểu Phẩm Nổi Bật
				</h4>

				<div
					class="row row-cols-1 row-cols-sm-2 row-cols-md-3 row-cols-lg-4 g-4">
					<c:forEach var="item" items="${videos}">
						<div class="col">
							<div class="card h-100 video-card">
								<div class="position-relative">
									<a
										href="${pageContext.request.contextPath}/video/detail?id=${item.id}">
										<img
										src="${pageContext.request.contextPath}/images/${item.poster}"
										class="video-thumb" alt="${item.title}">
									</a>
								</div>

								<div
									class="p-2 flex-grow-1 d-flex flex-column justify-content-between">
									<div>
										<a
											href="${pageContext.request.contextPath}/video/detail?id=${item.id}"
											class="video-title"> ${item.title} </a>
										<p class="small text-muted text-truncate mb-2"
											style="font-size: 0.8rem;">${item.description}</p>
									</div>

									<div
										class="d-flex justify-content-between align-items-center mt-2 pt-2 border-top border-dark">
										<span class="video-meta">👁 ${item.views} lượt xem</span> <a
											href="${pageContext.request.contextPath}/video/detail?id=${item.id}"
											class="btn btn-xs btn-watch px-3 py-1 btn-sm">Xem</a>
									</div>
								</div>
							</div>
						</div>
					</c:forEach>
				</div>

				<div class="d-flex justify-content-center mt-5">
					<nav>
						<ul class="pagination">
							<li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
								<a class="page-link"
								href="${pageContext.request.contextPath}/home?page=${currentPage - 1}">Trước</a>
							</li>
							<li class="page-item active"><span class="page-link">${currentPage}</span></li>
							<li class="page-item"><a class="page-link"
								href="${pageContext.request.contextPath}/home?page=${currentPage + 1}">Sau</a>
							</li>
						</ul>
					</nav>
				</div>
			</div>

		</div>
	</div>

	<footer class="text-center py-4 mt-5"
		style="background-color: #161616; border-top: 1px solid #2a2a2a;">
		<p class="mb-0 text-light-50 small" style="color: #dddddd;">
			&copy; ASM2 - Phát triển bởi <span class="text-warning fw-bold"
				style="text-shadow: 0 0 5px rgba(255, 193, 7, 0.3);"></span>
		</p>
	</footer>

</body>
</html>