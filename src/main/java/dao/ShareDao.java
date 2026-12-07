package dao;

import jakarta.persistence.EntityManager; 
import jakarta.persistence.TypedQuery;
import model.Share;
import utils.JpaUtils;
import java.util.List;

public class ShareDao {

    public void create(Share share) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            em.getTransaction().begin();
            em.persist(share);
            em.getTransaction().commit();
        } catch (Exception e) {
            em.getTransaction().rollback();
            throw new RuntimeException(e);
        } finally {
            em.close();
        }
    }

    // THỐNG KÊ 3: Lọc thông tin người nhận theo tiểu phẩm đã gửi
    public List<Share> reportSharesByVideo(String videoId) {
        EntityManager em = JpaUtils.getEntityManager();
        try {
            String jpql = "SELECT s FROM Share s WHERE s.video.id = :videoId";
            TypedQuery<Share> query = em.createQuery(jpql, Share.class);
            query.setParameter("videoId", videoId);
            return query.getResultList();
        } finally {
            em.close();
        }
    }
}
