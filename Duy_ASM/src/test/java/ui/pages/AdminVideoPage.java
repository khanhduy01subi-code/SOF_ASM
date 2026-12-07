package ui.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;

public class AdminVideoPage {
    private WebDriver driver;
    private By txtVideoId     = By.name("id");
    private By txtTitle       = By.name("title");
    private By txtViews       = By.name("views");
    private By txtDescription = By.name("description");
    private By rdoActiveTrue  = By.cssSelector("input[name='active'][value='true']");
    private By btnCreate      = By.xpath("//button[contains(text(),'Create')]");
    private By btnUpdate      = By.xpath("//button[contains(text(),'Update')]");
    private By btnDelete      = By.xpath("//button[contains(text(),'Delete')]");

    public AdminVideoPage(WebDriver driver) {
        this.driver = driver;
    }

    public void createVideo(String id, String title, String views, String desc) {
        driver.findElement(txtVideoId).clear();
        driver.findElement(txtVideoId).sendKeys(id);
        driver.findElement(txtTitle).clear();
        driver.findElement(txtTitle).sendKeys(title);
        driver.findElement(txtViews).clear();
        driver.findElement(txtViews).sendKeys(views);
        driver.findElement(txtDescription).clear();
        driver.findElement(txtDescription).sendKeys(desc);
        if (!driver.findElement(rdoActiveTrue).isSelected()) {
            driver.findElement(rdoActiveTrue).click();
        }
        driver.findElement(btnCreate).click();
    }

    public void updateVideoTitle(String newTitle) {
        driver.findElement(txtTitle).clear();
        driver.findElement(txtTitle).sendKeys(newTitle);
        driver.findElement(btnUpdate).click();
    }

    public void deleteCurrentVideo() {
        driver.findElement(btnDelete).click();
    }
}