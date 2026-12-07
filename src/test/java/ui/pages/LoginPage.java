package ui.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;

public class LoginPage {
    private WebDriver driver;
    private By txtUsername = By.name("id");
    private By txtPassword = By.name("password");
    private By btnLogin    = By.cssSelector("button[type='submit']");

    public LoginPage(WebDriver driver) {
        this.driver = driver;
    }

    public void login(String username, String password) {
        driver.findElement(txtUsername).clear();
        driver.findElement(txtUsername).sendKeys(username);
        driver.findElement(txtPassword).clear();
        driver.findElement(txtPassword).sendKeys(password);
        driver.findElement(btnLogin).click();
    }
}