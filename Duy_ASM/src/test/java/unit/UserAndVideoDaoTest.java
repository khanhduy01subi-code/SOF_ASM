package unit;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.*;
import dao.UserDao;
import dao.VideoDao;
import model.User;
import model.Video;
import java.util.List;

@TestMethodOrder(MethodOrderer.OrderAnnotation.class)
public class UserAndVideoDaoTest {
    private static UserDao userDao;

    @BeforeAll
    static void init() {
        userDao = new UserDao();
        // Dọn sẵn dữ liệu cũ nếu lần chạy trước bị kẹt
        try {
            userDao.delete("junit_user01");
        } catch (Exception ignored) {}
    }

    @Test
    @Order(1)
    @DisplayName("TC_01: Tạo mới User hợp lệ trong UserDao")
    void testCreateUser_Success() {
        User u = new User();
        u.setId("junit_user01");
        u.setPassword("123456");
        u.setFullname("Khanh Duy Test");
        u.setEmail("junit01@fpt.edu.vn");
        u.setAdmin(false);

        assertDoesNotThrow(() -> userDao.create(u));
        User found = userDao.findById("junit_user01");
        assertNotNull(found, "User vừa tạo phải tồn tại trong CSDL");
        assertEquals("Khanh Duy Test", found.getFullname());
    }

    @Test
    @Order(2)
    @DisplayName("TC_02: Báo lỗi khi tạo trùng khóa chính Username (id)")
    void testCreateUser_DuplicateId() {
        User duplicate = new User();
        duplicate.setId("junit_user01");
        duplicate.setPassword("123456");
        duplicate.setFullname("Duplicate User");
        duplicate.setEmail("dup@fpt.edu.vn");
        duplicate.setAdmin(false);

        assertThrows(RuntimeException.class, () -> userDao.create(duplicate),
                "Phải ném ngoại lệ khi trùng khóa chính ID");
    }

    @Test
    @Order(3)
    @DisplayName("TC_08: Truy vấn danh sách Video từ VideoDao hoạt động ổn định")
    void testFindAllVideos() {
        List<Video> list = VideoDao.findAll();
        assertNotNull(list, "Danh sách video trả về không được null");
    }

    @AfterAll
    static void cleanUp() {
        try {
            userDao.delete("junit_user01");
        } catch (Exception ignored) {}
    }
}