package controller;

import jakarta.servlet.ServletException; 
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import dao.VideoDao;
import dao.FavoriteDao;
import dao.ShareDao;
import model.Video;
import model.User;
import model.Favorite;
import model.Share;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@WebServlet({"/video/detail", "/video/like", "/video/unlike", "/video/share", "/video/favorites"})
public class VideoController extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private VideoDao videoDao = new VideoDao();
    private FavoriteDao favoriteDao = new FavoriteDao();
    private ShareDao shareDao = new ShareDao();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String uri = request.getRequestURI();
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        // 1. XEM CHI TIẾT TIỂU PHẨM
        if (uri.contains("detail")) {
            String id = request.getParameter("id");
            Video video = videoDao.findById(id);
            
            if (video != null) {
                video.setViews(video.getViews() + 1);
                videoDao.update(video);
                
                // Lưu lịch sử video đã xem vào Session
                List<Video> watchedList = (List<Video>) session.getAttribute("watchedVideos");
                if (watchedList == null) {
                    watchedList = new ArrayList<>();
                }
                boolean isExisted = false;
                for (Video v : watchedList) {
                    if (v.getId().equals(video.getId())) {
                        isExisted = true;
                        break;
                    }
                }
                if (!isExisted) {
                    watchedList.add(0, video);
                }
                session.setAttribute("watchedVideos", watchedList);
                request.setAttribute("video", video);
            }
            request.getRequestDispatcher("/views/user/detail.jsp").forward(request, response);
            
        // 2. DANH SÁCH YÊU THÍCH
        } else if (uri.contains("favorites")) {
            if (currentUser == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            List<Video> favVideos = favoriteDao.findVideosLikedByUser(currentUser.getId());
            request.setAttribute("favVideos", favVideos);
            request.getRequestDispatcher("/views/user/favorites.jsp").forward(request, response);
            
        // 3. NHẤN NÚT LIKE
        } else if (uri.contains("like")) {
            if (currentUser == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            String videoId = request.getParameter("id");
            Video video = videoDao.findById(videoId);
            if (video != null && favoriteDao.findByUserAndVideo(currentUser.getId(), videoId) == null) {
                Favorite fav = new Favorite(currentUser, video, new Date());
                favoriteDao.create(fav);
            }
            response.sendRedirect(request.getContextPath() + "/video/favorites");
            
        // 4. NHẤN NÚT UNLIKE
        } else if (uri.contains("unlike")) {
            if (currentUser == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            String videoId = request.getParameter("id");
            Favorite fav = favoriteDao.findByUserAndVideo(currentUser.getId(), videoId);
            if (fav != null) {
                favoriteDao.delete(fav.getId());
            }
            response.sendRedirect(request.getContextPath() + "/video/favorites");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String uri = request.getRequestURI();
        HttpSession session = request.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        // 5. CHIA SẺ VIDEO QUA EMAIL
        if (uri.contains("share")) {
            if (currentUser == null) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
            String videoId = request.getParameter("id");
            String emailTo = request.getParameter("email");
            
            Video video = videoDao.findById(videoId);
            if (video != null && emailTo != null && !emailTo.trim().isEmpty()) {
                Share share = new Share(currentUser, video, emailTo, new Date());
                shareDao.create(share);
            }
            response.sendRedirect(request.getContextPath() + "/video/detail?id=" + videoId);
        }
    }
}
