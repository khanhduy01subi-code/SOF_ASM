package dao;

import jakarta.persistence.EntityManager; 
import jakarta.persistence.TypedQuery;
import model.Video;
import utils.JpaUtils;
import java.util.List;

public class VideoDao {

    public Video findById(String id) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            return em.find(Video.class, id);
        } finally {
            em.close();
        }
    }

    public static List<Video> findAll() {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT v FROM Video v";
            TypedQuery<Video> query = em.createQuery(jpql, Video.class);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    // YÊU CẦU: Hiển thị 6 tiểu phẩm sắp xếp giảm dần theo lượt xem (Có phân trang)
    public List<Video> findTop6ByViews(int pageNumber) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT v FROM Video v WHERE v.active = true ORDER BY v.views DESC";
            TypedQuery<Video> query = em.createQuery(jpql, Video.class);
            query.setFirstResult((pageNumber - 1) * 6);
            query.setMaxResults(6);
            return query.getResultList();
        } finally {
            em.close();
        }
    }

    public void create(Video video) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(video);
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw new RuntimeException(e);
        } finally {
            em.close();
        }
    }

    public void update(Video video) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            em.merge(video);
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw new RuntimeException(e);
        } finally {
            em.close();
        }
    }

    public void delete(String id) {
    	EntityManager em = JpaUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            
            // 1. Tìm video cần xóa
            Video video = em.find(Video.class, id);
            
            if (video != null) {
                // 2. Xóa các dữ liệu liên quan trong bảng Favorites trước
                // Thay "Favorite" bằng tên Entity tương ứng của bạn
                em.createQuery("DELETE FROM Favorite f WHERE f.video.id = :vid")
                  .setParameter("vid", id)
                  .executeUpdate();
                
                // 3. Xóa các bảng liên quan khác (nếu có, ví dụ: Shares)
                em.createQuery("DELETE FROM Share s WHERE s.video.id = :vid")
                  .setParameter("vid", id)
                  .executeUpdate();

                // 4. Cuối cùng mới xóa chính Video
                em.remove(video);
            }
            
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw e;
        } finally {
            em.close();
        }
   }
}
