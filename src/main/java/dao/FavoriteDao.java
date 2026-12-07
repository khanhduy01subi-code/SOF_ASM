package dao;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;
import model.Favorite;
import model.Video;
import utils.JpaUtils;
import java.util.List;

public class FavoriteDao {

    // Lấy danh sách các video đã thích của 1 người dùng cụ thể
    public List<Video> findVideosLikedByUser(String userId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT f.video FROM Favorite f WHERE f.user.id = :userId";
            TypedQuery<Video> query = em.createQuery(jpql, Video.class);
            query.setParameter("userId", userId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    // Kiểm tra xem người dùng đã thích video đó chưa (để hiện nút Like hoặc Unlike)
    public Favorite findByUserAndVideo(String userId, String videoId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT f FROM Favorite f WHERE f.user.id = :userId AND f.video.id = :videoId";
            TypedQuery<Favorite> query = em.createQuery(jpql, Favorite.class);
            query.setParameter("userId", userId);
            query.setParameter("videoId", videoId);
            List<Favorite> list = query.getResultList();
            return list.isEmpty() ? null : list.get(0);
        } finally {
            em.close();
        }
    }

    public void create(Favorite favorite) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(favorite);
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw new RuntimeException(e);
        } finally {
            em.close();
        }
    }

    public void delete(int id) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            Favorite favorite = em.find(Favorite.class, id);
            if (favorite != null) {
                em.remove(favorite);
            }
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw new RuntimeException(e);
        } finally {
            em.close();
        }
    }

    // THỐNG KÊ 1: Số người yêu thích của từng tiểu phẩm
    // Trả về danh sách gồm: [Tên video, Số lượt thích]
    public List<Object[]> reportFavoriteCountByVideo() {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT v.title, COUNT(f.id) FROM Video v LEFT JOIN Favorite f ON v.id = f.video.id GROUP BY v.title";
            TypedQuery<Object[]> query = em.createQuery(jpql, Object[].class);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    // THỐNG KÊ 2: Lọc danh sách chi tiết những người yêu thích theo mã tiểu phẩm
    public List<Favorite> reportUsersByVideo(String videoId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT f FROM Favorite f WHERE f.video.id = :videoId";
            TypedQuery<Favorite> query = em.createQuery(jpql, Favorite.class);
            query.setParameter("videoId", videoId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
}
