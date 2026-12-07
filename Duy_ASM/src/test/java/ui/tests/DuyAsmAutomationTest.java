package ui.tests;

import io.github.bonigarcia.wdm.WebDriverManager;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.chrome.ChromeDriver;
import org.openqa.selenium.chrome.ChromeOptions;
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

    @BeforeMethod(alwaysRun = true)
    public void setUp() {
        WebDriverManager.chromedriver().setup();
        ChromeOptions options = new ChromeOptions();
        options.addArguments("--headless=new", "--no-sandbox", "--disable-dev-shm-usage");
        driver = new ChromeDriver(options);
        driver.manage().timeouts().implicitlyWait(Duration.ofSeconds(10));
        registerPage = new RegisterPage(driver);
        loginPage = new LoginPage(driver);
        adminVideoPage = new AdminVideoPage(driver);
    }

    @Test(groups = {"smoke"}, priority = 1, description = "TC_01: Kiểm thử tự động Đăng ký tài khoản")
    public void testRegisterAccount() {
        driver.get(BASE_URL + "/account/register");
        registerPage.register("auto_user01", "123456", "Nguyen Auto Test", "auto01@gmail.com");
        Assert.assertTrue(driver.getPageSource().contains("thành công")
                || driver.getCurrentUrl().contains("login"), "Đăng ký phải thành công hoặc chuyển về login");
    }

    @Test(groups = {"smoke"}, priority = 2, description = "TC_03: Kiểm thử tự động Đăng nhập Admin")
    public void testLoginAdmin() {
        driver.get(BASE_URL + "/account/login");
        loginPage.login("admin", "123");
        Assert.assertFalse(driver.getCurrentUrl().contains("/account/login"), "Đăng nhập thành công phải rời trang login");
    }

    @Test(groups = {"smoke"}, priority = 3, description = "TC_05: Kiểm thử tự động CRUD Video trên trang Admin")
    public void testAdminVideoCRUD() {
        driver.get(BASE_URL + "/account/login");
        loginPage.login("admin", "123");
        driver.get(BASE_URL + "/admin/videos");

        // Create
        adminVideoPage.createVideo("VID_AUTO_01", "Selenium Video Test", "10", "Demo CRUD Automation");
        Assert.assertTrue(driver.getPageSource().contains("VID_AUTO_01"));

        // Update
        driver.get(BASE_URL + "/admin/videos/edit?id=VID_AUTO_01");
        adminVideoPage.updateVideoTitle("Selenium Video Updated");
        Assert.assertTrue(driver.getPageSource().contains("Selenium Video Updated"));

        // Delete
        driver.get(BASE_URL + "/admin/videos/edit?id=VID_AUTO_01");
        adminVideoPage.deleteCurrentVideo();
        Assert.assertFalse(driver.getPageSource().contains("Selenium Video Updated"));
    }

    @AfterMethod(alwaysRun = true)
    public void tearDown() {
        if (driver != null) {
            driver.quit();
        }
    }
}