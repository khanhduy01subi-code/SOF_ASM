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
/* Tái định nghĩa tone màu Đen - Vàng hệ YouTube Dark Mode */
body {
	background-color: #0f0f0f;
	color: #aaaaaa;
	font-family: "Roboto", "Arial", sans-serif;
}

.video-meta {
	color: #cccccc !important;
	font-size: 0.85rem;
}

/* Top Navbar */
.navbar-custom {
	background-color: #161616;
	border-bottom: 1px solid #2a2a2a;
}

.logo-text {
	color: #ffc107 !important; /* Màu vàng Gold */
	letter-spacing: -1px;
}

/* Khung chứa nội dung chính */
.main-card {
	background-color: #161616;
	border: 1px solid #2a2a2a;
	border-radius: 16px;
	overflow: hidden;
}

.video-player-mock {
	width: 100%;
	max-height: 480px;
	object-fit: cover;
	border-radius: 16px;
}

/* Nút dạng viên thuốc (Pill Button) phong cách YouTube mới */
.btn-pill {
	border-radius: 40px;
	padding: 6px 18px;
	font-weight: 600;
	font-size: 0.9rem;
	transition: all 0.2s ease;
}

.btn-like {
	background-color: #272727;
	color: #ff4757;
	border: 1px solid #3f3f3f;
}

.btn-like:hover {
	background-color: #ff4757;
	color: #2a2a2a;
	border-color: #ff4757;
}

.btn-share {
	background-color: #272727;
	color: #ffc107;
	border: 1px solid #3f3f3f;
}

.btn-share:hover {
	background-color: #ffc107;
	color: #000000;
	border-color: #ffc107;
}

/* Sidebar - Danh sách video đã xem */
.sidebar-card {
	background-color: #161616;
	border: 1px solid #2a2a2a;
	border-radius: 12px;
}

.sidebar-header-custom {
	background-color: #222222;
	color: #ffc107;
	font-weight: bold;
	border-bottom: 1px solid #2a2a2a;
	border-top-left-radius: 12px !important;
	border-top-right-radius: 12px !important;
}

.history-item {
	background-color: #161616;
	border-bottom: 1px solid #222222;
	transition: background-color 0.2s;
}

.history-item:hover {
	background-color: #272727;
}

.history-title {
	color: #f1f1f1;
	font-size: 0.9rem;
	font-weight: 600;
	text-decoration: none;
}

.history-title:hover {
	color: #ffc107;
}

/* Tùy chỉnh cửa sổ Modal sang màu tối */
.modal-dark-content {
	background-color: #161616;
	color: #ffffff;
	border: 1px solid #3a3a3a;
	border-radius: 16px;
}

.modal-dark-input {
	background-color: #121212;
	border: 1px solid #303030;
	color: #ffffff;
}

.modal-dark-input:focus {
	background-color: #121212;
	border-color: #ffc107;
	color: #ffffff;
	box-shadow: none;
}
</style>
</head>
<body>

	<nav class="navbar navbar-expand-lg navbar-custom sticky-top py-2 mb-4">
		<div class="container">
			<a class="navbar-brand fw-black fs-3 logo-text m-0 p-0"
				href="${pageContext.request.contextPath}/home"> <b>DU TÚP</b><span
				class="fs-6 text-white ms-1 fw-light"></span>
			</a>
			<div class="collapse navbar-collapse">
				<ul class="navbar-nav me-auto ms-3">
					<li class="nav-item"><a class="nav-link text-white-50"
						href="${pageContext.request.contextPath}/home">Trang chủ</a></li>
					<li class="nav-item"><a class="nav-link text-white-50"
						href="${pageContext.request.contextPath}/video/favorites">Yêu
							thích</a></li>
				</ul>

				<div class="navbar-nav">
					<c:choose>
						<c:when test="${not empty sessionScope.currentUser}">
							<span class="nav-link text-white-50">Xin chào, <b
								class="text-warning">${sessionScope.currentUser.fullname}</b></span>
							<c:if test="${sessionScope.currentUser.admin}">
								<a class="nav-link text-warning fw-bold" href="#">[Quản trị]</a>
							</c:if>
							<a
								class="btn btn-sm btn-dark border-secondary text-white rounded-pill px-3 ms-2"
								href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
						</c:when>
						<c:otherwise>
							<a class="nav-link text-white-50"
								href="${pageContext.request.contextPath}/login">Đăng nhập</a>
							<a class="btn btn-sm btn-warning rounded-pill px-3 fw-bold ms-2"
								href="${pageContext.request.contextPath}/register">Đăng ký</a>
						</c:otherwise>
					</c:choose>
				</div>
			</div>
		</div>
	</nav>

	<div class="container">
		<div class="row g-4">

			<div class="col-lg-8">
				<div class="card main-card p-3 shadow-sm mb-4">
					<img
						src="${pageContext.request.contextPath}/images/${video.poster}"
						class="img-fluid video-player-mock" alt="${video.title}">

					<div class="card-body px-1 pt-4">
						<h3 class="fw-bold text-white mb-2">${video.title}</h3>

						<div
							class="d-flex justify-content-between align-items-center my-3 pb-3"
							style="border-bottom: 1px solid #2a2a2a;">
							<span class="video-meta">👁 ${video.views} Lượt xem</span>
							<div class="d-flex gap-2">
								<a
									href="${pageContext.request.contextPath}/video/like?id=${video.id}"
									class="btn btn-pill btn-like">❤ Thích</a>
								<button class="btn btn-pill btn-share" data-bs-toggle="modal"
									data-bs-target="#shareModal">✈ Chia sẻ</button>
								<c:if
									test="${not empty sessionScope.currentUser and sessionScope.currentUser.admin}">
									<div class="vr mx-1" style="color: #555;"></div>

									<a
										href="${pageContext.request.contextPath}/admin/video/edit?id=${video.id}"
										class="btn btn-pill btn-outline-info"> ✏️ Sửa </a>
									<a
										href="${pageContext.request.contextPath}/admin/video/delete?id=${video.id}"
										class="btn btn-pill btn-outline-danger"
										onclick="return confirm('Bạn có chắc chắn muốn xóa tiểu phẩm này?');">
										🗑️ Xóa </a>
								</c:if>
							</div>
						</div>

						<h5
							class="text-white fw-bold mb-2 fs-6 text-uppercase text-warning">Mô
							tả tiểu phẩm:</h5>
						<p
							style="color: #cccccc !important; line-height: 1.6; font-size: 0.95rem;">${video.description}</p>
					</div>
				</div>
			</div>

			<div class="col-lg-4">
				<div class="card sidebar-card shadow-sm">
					<div class="card-header sidebar-header-custom py-3">⏱ Tiểu
						phẩm bạn vừa xem</div>
					<ul class="list-group list-group-flush"
						style="border-bottom-left-radius: 12px; border-bottom-right-radius: 12px; overflow: hidden;">

						<c:choose>
							<c:when test="${empty sessionScope.watchedVideos}">
								<li
									class="list-group-item history-item text-muted text-center py-4 small">
									Bạn chưa xem tiểu phẩm nào khác.</li>
							</c:when>
							<c:otherwise>
								<c:forEach var="v" items="${sessionScope.watchedVideos}">
									<li
										class="list-group-item history-item d-flex align-items-center p-2">
										<img
										src="${pageContext.request.contextPath}/images/${v.poster}"
										style="width: 80px; height: 50px; object-fit: cover;"
										class="rounded me-2">
										<div class="text-truncate flex-grow-1">
											<a
												href="${pageContext.request.contextPath}/video/detail?id=${v.id}"
												class="history-title d-block text-truncate">${v.title}</a> <small
												class="video-meta" style="font-size: 0.75rem;">👁
												${v.views} lượt xem</small>
										</div>
									</li>
								</c:forEach>
							</c:otherwise>
						</c:choose>

					</ul>
				</div>
			</div>
		</div>
	</div>

	<div class="modal fade" id="shareModal" tabindex="-1">
		<div class="modal-dialog modal-dialog-centered">
			<form
				action="${pageContext.request.contextPath}/video/share?id=${video.id}"
				method="POST" style="width: 100%;">
				<div class="modal-content modal-dark-content">
					<div class="modal-header border-secondary">
						<h5 class="modal-title fw-bold text-warning">✈ Chia sẻ tiểu
							phẩm này</h5>
						<button type="button" class="btn-close btn-close-white"
							data-bs-dismiss="modal"></button>
					</div>
					<div class="modal-body">
						<div class="mb-3">
							<label class="form-label text-white-50">Nhập Email người
								nhận:</label> <input type="email" name="email"
								class="form-control modal-dark-input"
								placeholder="example@gmail.com" required>
						</div>
					</div>
					<div class="modal-footer border-secondary">
						<button type="button"
							class="btn btn-sm btn-dark border-secondary rounded-pill text-white px-3"
							data-bs-dismiss="modal">Đóng</button>
						<button type="submit"
							class="btn btn-sm btn-warning rounded-pill fw-bold px-4">Gửi
							đi</button>
					</div>
				</div>
			</form>
		</div>
	</div>

	<footer class="text-center py-4 mt-5"
		style="background-color: #161616; border-top: 1px solid #2a2a2a;">
		<p class="mb-0 text-light-50 small" style="color: #dddddd;">
			&copy; ASM2 - Phát triển bởi <span class="text-warning fw-bold"
				style="text-shadow: 0 0 5px rgba(255, 193, 7, 0.3);"></span>
		</p>
	</footer>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>