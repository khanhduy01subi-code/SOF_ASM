package ui.tests;

import dao.UserDao;
import dao.VideoDao;
import model.User;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
import org.openqa.selenium.edge.EdgeDriver;
import org.testng.Assert;
import org.testng.annotations.*;
import ui.pages.AdminVideoPage;
import ui.pages.LoginPage;
import ui.pages.RegisterPage;
import java.time.Duration;

public class DuyAsmAutomationTest {
    private WebDriver driver;
    private RegisterPage registerPage;
    private LoginPage loginPage;
    private AdminVideoPage adminVideoPage;
    private final String BASE_URL = "http://localhost:8080/Duy_ASM";

    @BeforeClass(alwaysRun = true)
    public void setUpClass() {
        UserDao userDao = new UserDao();
        VideoDao videoDao = new VideoDao();
        try {
            userDao.delete("auto_user01");
        } catch (Exception ignored) {}
        try {
            videoDao.delete("VID_AUTO_01");
        } catch (Exception ignored) {}

        if (userDao.findById("admin") == null) {
            userDao.create(new User("admin", "123", "admin@fpt.edu.vn", "Admin Duy", true));
        }

        try {
            ChromeOptions options = new ChromeOptions();
            options.addArguments("--no-sandbox", "--disable-dev-shm-usage");
            driver = new ChromeDriver(options);
        } catch (Exception e) {
            driver = new EdgeDriver();
        }

        driver.manage().window().maximize();
        driver.manage().timeouts().implicitlyWait(Duration.ofSeconds(10));
        registerPage = new RegisterPage(driver);
        loginPage = new LoginPage(driver);
        adminVideoPage = new AdminVideoPage(driver);
    }

    @Test(groups = {"smoke"}, priority = 1, description = "TC_01: Kiểm thử tự động Đăng ký tài khoản")
    public void testRegisterAccount() {
        driver.get(BASE_URL + "/register");
        registerPage.register("auto_user01", "123456", "Nguyen Auto Test", "auto01@gmail.com");
        Assert.assertTrue(driver.getCurrentUrl().contains("/login"),
                "Đăng ký thành công phải chuyển hướng về trang /login");
    }

    @Test(groups = {"smoke"}, priority = 2, description = "TC_03: Kiểm thử tự động Đăng nhập Admin")
    public void testLoginAdmin() {
        driver.get(BASE_URL + "/login");
        loginPage.login("admin", "123");
        Assert.assertTrue(driver.getCurrentUrl().contains("/home"),
                "Đăng nhập thành công phải chuyển hướng về /home");
    }

    @Test(groups = {"smoke"}, priority = 3, description = "TC_05: Kiểm thử tự động CRUD Video trên trang Admin")
    public void testAdminVideoCRUD() {
        // 1. Create
        driver.get(BASE_URL + "/admin/video/create");
        adminVideoPage.createVideo("VID_AUTO_01", "Selenium Video Test", "poster1.jpg", "10", "Demo CRUD Automation");
        driver.get(BASE_URL + "/admin/video");
        Assert.assertTrue(driver.getPageSource().contains("VID_AUTO_01"), "Video mới phải hiển thị trong danh sách");

        // 2. Update
        driver.get(BASE_URL + "/admin/video/edit?id=VID_AUTO_01");
        adminVideoPage.updateVideoTitle("Selenium Video Updated");
        driver.get(BASE_URL + "/admin/video");
        Assert.assertTrue(driver.getPageSource().contains("Selenium Video Updated"), "Tiêu đề video phải được cập nhật");

        // 3. Delete
        adminVideoPage.deleteVideoById("VID_AUTO_01");
        driver.get(BASE_URL + "/admin/video");
        Assert.assertFalse(driver.getPageSource().contains("Selenium Video Updated"), "Video sau khi xóa không còn trong danh sách");
    }

    @AfterClass(alwaysRun = true)
    public void tearDownClass() {
        if (driver != null) {
            driver.quit();
        }
    }

    public static void main(String[] args) {
        org.testng.TestNG testng = new org.testng.TestNG();
        testng.setTestClasses(new Class[] { DuyAsmAutomationTest.class });
        testng.run();
    }
}