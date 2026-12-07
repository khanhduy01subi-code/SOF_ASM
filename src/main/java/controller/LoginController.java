package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import dao.UserDao;
import model.User;
import java.io.IOException;

@WebServlet({"/login", "/register", "/logout"})
public class LoginController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDao userDao = new UserDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String uri = request.getRequestURI();
        
        if (uri.contains("login")) {
            request.getRequestDispatcher("/views/account/login.jsp").forward(request, response);
        } else if (uri.contains("register")) {
            request.getRequestDispatcher("/views/account/register.jsp").forward(request, response);
        } else if (uri.contains("logout")) {
            // Xóa user khỏi session và quay về trang chủ
            request.getSession().removeAttribute("currentUser");
            response.sendRedirect(request.getContextPath() + "/home");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String uri = request.getRequestURI();
        
        // XỬ LÝ ĐĂNG NHẬP
        if (uri.contains("login")) {
            String id = request.getParameter("id");
            String password = request.getParameter("password");
            
            User user = userDao.findById(id);
            if (user != null && user.getPassword().equals(password)) {
                request.getSession().setAttribute("currentUser", user);
                response.sendRedirect(request.getContextPath() + "/home");
            } else {
                request.setAttribute("message", "Sai tài khoản hoặc mật khẩu!");
                request.getRequestDispatcher("/views/account/login.jsp").forward(request, response);
            }
            
        // XỬ LÝ ĐĂNG KÝ
        } else if (uri.contains("register")) {
            String id = request.getParameter("id");
            String password = request.getParameter("password");
            String fullname = request.getParameter("fullname");
            String email = request.getParameter("email");
            
            if (userDao.findById(id) != null) {
                request.setAttribute("message", "Tên đăng nhập này đã có người sử dụng!");
                request.getRequestDispatcher("/views/account/register.jsp").forward(request, response);
            } else {
                User newUser = new User(id, password, email, fullname, false);
                userDao.create(newUser);
                // Đăng ký xong đá về trang đăng nhập mới luôn
                response.sendRedirect(request.getContextPath() + "/login");
            }
        }
    }
}
