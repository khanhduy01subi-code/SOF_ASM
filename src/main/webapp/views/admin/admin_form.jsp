<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Cập nhật Video</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
<style>
body {
	background-color: #121212;
	color: white;
	padding: 50px;
}

.form-container {
	background-color: #1e1e1e;
	padding: 40px;
	border-radius: 15px;
	max-width: 700px;
	margin: auto;
}

.form-label {
	color: #ffc107;
	font-weight: bold;
}

.form-control {
	background-color: #2b2b2b;
	border: 1px solid #444;
	color: white;
}

.form-control:focus {
	background-color: #333;
	color: white;
	border-color: #ffc107;
	box-shadow: none;
}
</style>
</head>
<body>
	<div class="form-container">
		<h3 class="text-center mb-4 text-warning">${empty video ? "THÊM VIDEO MỚI" : "CẬP NHẬT VIDEO"}
		</h3>

		<form
			action="${pageContext.request.contextPath}/admin/video/${empty video ? 'create' : 'edit'}"
			method="POST">
			<div class="mb-3">
				<label class="form-label">Mã Video (ID)</label> <input type="text"
					name="id" value="${video.id}" class="form-control"
					${empty video ? "" : "readonly"} required>
			</div>

			<div class="mb-3">
				<label class="form-label">Tiêu đề Video</label> <input type="text"
					name="title" value="${video.title}" class="form-control" required>
			</div>

			<div class="mb-3">
				<label class="form-label">Đường dẫn Poster (Poster URL)</label> <input
					type="text" name="poster" value="${video.poster}"
					class="form-control">
			</div>

			<div class="mb-3">
				<label class="form-label">Lượt xem</label> <input type="number"
					name="views" value="${empty video ? 0 : video.views}"
					class="form-control">
			</div>

			<div class="mb-3">
				<label class="form-label">Mô tả</label>
				<textarea name="description" class="form-control" rows="4">${video.description}</textarea>
			</div>

			<div class="text-center mt-4">
				<button type="submit" class="btn btn-warning px-5 fw-bold">LƯU
					DỮ LIỆU</button>
				<a href="${pageContext.request.contextPath}/admin/video"
					class="btn btn-secondary px-5 fw-bold">HỦY</a>
			</div>
		</form>
	</div>
</body>
</html>