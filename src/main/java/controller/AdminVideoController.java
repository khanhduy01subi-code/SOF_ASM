package controller;

import jakarta.servlet.ServletException; 
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Video;

import java.io.IOException;
import java.util.List;

import dao.VideoDao;

// Khai báo các đường dẫn mà Controller này sẽ "hứng"
@WebServlet({"/admin/video", "/admin/video/create", "/admin/video/edit", "/admin/video/delete"})
public class AdminVideoController extends HttpServlet {
    private VideoDao dao = new VideoDao();

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String uri = request.getRequestURI();
        if (uri.contains("delete")) {
            dao.delete(request.getParameter("id"));
            response.sendRedirect(request.getContextPath() + "/admin/video");
        } else if (uri.contains("edit")) {
            request.setAttribute("video", dao.findById(request.getParameter("id")));
            request.getRequestDispatcher("/views/admin/admin_form.jsp").forward(request, response);
        } else if (uri.contains("create")) {
            request.getRequestDispatcher("/views/admin/admin_form.jsp").forward(request, response);
        } else {
            request.setAttribute("videos", dao.findAll());
            request.getRequestDispatcher("/views/admin/admin_video.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        Video v = new Video(
        	    request.getParameter("id"), 
        	    request.getParameter("title"), 
        	    request.getParameter("poster"), 
        	    Integer.parseInt(request.getParameter("views")), 
        	    request.getParameter("description"),
        	    true // Tham số 'active' mặc định là true khi tạo mới
        	);
        if (request.getRequestURI().contains("create")) dao.create(v); else dao.update(v);
        response.sendRedirect(request.getContextPath() + "/admin/video");
    }
}