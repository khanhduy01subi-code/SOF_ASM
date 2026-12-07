package ui.pages;

import org.openqa.selenium.Alert;
import org.openqa.selenium.By;
import org.openqa.selenium.JavascriptExecutor;
import org.openqa.selenium.WebDriver;
import org.openqa.selenium.WebElement;

public class AdminVideoPage {
    private WebDriver driver;
    private By txtVideoId     = By.name("id");
    private By txtTitle       = By.name("title");
    private By txtPoster      = By.name("poster");
    private By txtViews       = By.name("views");
    private By txtDescription = By.name("description");
    private By btnSave        = By.cssSelector("button[type='submit']");

    public AdminVideoPage(WebDriver driver) {
        this.driver = driver;
    }

    public void createVideo(String id, String title, String poster, String views, String desc) {
        driver.findElement(txtVideoId).clear();
        driver.findElement(txtVideoId).sendKeys(id);
        driver.findElement(txtTitle).clear();
        driver.findElement(txtTitle).sendKeys(title);
        driver.findElement(txtPoster).clear();
        driver.findElement(txtPoster).sendKeys(poster);
        driver.findElement(txtViews).clear();
        driver.findElement(txtViews).sendKeys(views);
        driver.findElement(txtDescription).clear();
        driver.findElement(txtDescription).sendKeys(desc);
        driver.findElement(btnSave).click();
    }

    public void updateVideoTitle(String newTitle) {
        driver.findElement(txtTitle).clear();
        driver.findElement(txtTitle).sendKeys(newTitle);
        driver.findElement(btnSave).click();
    }

    public void deleteVideoById(String videoId) {
        WebElement btnDel = driver.findElement(
                By.cssSelector("a[href*='/admin/video/delete?id=" + videoId + "']"));
        ((JavascriptExecutor) driver).executeScript("arguments[0].click();", btnDel);
        Alert alert = driver.switchTo().alert();
        alert.accept();
    }
}