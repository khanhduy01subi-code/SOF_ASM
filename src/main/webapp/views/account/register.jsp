<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Đăng Ký Thành Viên - DU TÚP</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
/* Nền Đen chủ đạo */
body {
	background-color: #0f0f0f;
	color: #ffffff;
	font-family: "Roboto", "Arial", sans-serif;
}

/* Card Đăng ký */
.register-card {
	background-color: #161616;
	border: 1px solid #303030;
	border-radius: 16px;
}

.form-label {
	color: #bbbbbb !important;
	font-size: 0.9rem;
	font-weight: 600;
}

/* Ô nhập liệu phong cách Dark */
.form-control-dark {
	background-color: #121212;
	border: 1px solid #303030;
	color: #ffffff;
	border-radius: 8px;
	padding: 10px 12px;
}

.form-control-dark:focus {
	background-color: #000;
	border-color: #ffc107;
	box-shadow: 0 0 5px rgba(255, 193, 7, 0.3);
	color: #cccccc !important;
}

/* Nút đăng ký màu Vàng */
.btn-yellow {
	background-color: #ffc107;
	color: #000000;
	font-weight: bold;
	border: none;
	border-radius: 40px;
	padding: 11px;
	transition: all 0.2s ease;
}

.btn-yellow:hover {
	background-color: #e0a800;
}

/* Đường dẫn quay lại */
.back-link {
	color: #ffc107;
}

.back-link:hover {
	color: #ffffff;
}
</style>
</head>
<body class="d-flex flex-column" style="min-height: 100vh;">

	<div class="container my-auto py-5">
		<div class="row justify-content-center">
			<div class="col-md-5 col-lg-4">
				<div class="card register-card shadow p-4">

					<div class="text-center mb-2">
						<a href="${pageContext.request.contextPath}/home"
							class="text-decoration-none fs-3 fw-black"
							style="color: #ffc107; letter-spacing: -1px;"> <b>DU TÚP</b>
						</a>
					</div>

					<h4 class="text-center text-white fw-bold mb-4">TẠO TÀI KHOẢN</h4>

					<c:if test="${not empty message}">
						<div
							class="alert alert-danger border-0 bg-danger bg-opacity-25 text-danger p-2 small text-center mb-3"
							style="border-radius: 8px;">⚠️ ${message}</div>
					</c:if>

					<form action="${pageContext.request.contextPath}/register"
						method="POST">
						<div class="mb-3">
							<label class="form-label">Tên đăng nhập :</label> <input
								type="text" name="id" class="form-control form-control-dark"
								placeholder="Nhập ID tài khoản..." required>
						</div>
						<div class="mb-3">
							<label class="form-label">Mật khẩu:</label> <input
								type="password" name="password"
								class="form-control form-control-dark" placeholder="••••••••"
								required>
						</div>
						<div class="mb-3">
							<label class="form-label">Họ và tên:</label> <input type="text"
								name="fullname" class="form-control form-control-dark"
								placeholder="Nhập đầy đủ họ tên..." required>
						</div>
						<div class="mb-3">
							<label class="form-label">Địa chỉ Email:</label> <input
								type="email" name="email" class="form-control form-control-dark"
								placeholder="name@example.com" required>
						</div>

						<button type="submit"
							class="btn btn-yellow w-100 fw-bold mt-2 mb-3">ĐĂNG KÝ
							NGAY</button>

						<div class="text-center mt-2">
							<a href="${pageContext.request.contextPath}/login"
								class="text-decoration-none small fw-bold back-link">← Quay
								lại Đăng nhập</a>
						</div>
					</form>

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