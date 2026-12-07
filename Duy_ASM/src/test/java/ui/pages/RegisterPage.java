package ui.pages;

import org.openqa.selenium.By;
import org.openqa.selenium.WebDriver;

public class RegisterPage {
    private WebDriver driver;
    private By txtId       = By.name("id");
    private By txtPassword = By.name("password");
    private By txtFullname = By.name("fullname");
    private By txtEmail    = By.name("email");
    private By btnSubmit   = By.cssSelector("button[type='submit']");

    public RegisterPage(WebDriver driver) {
        this.driver = driver;
    }

    public void register(String id, String password, String fullname, String email) {
        driver.findElement(txtId).clear();
        driver.findElement(txtId).sendKeys(id);
        driver.findElement(txtPassword).clear();
        driver.findElement(txtPassword).sendKeys(password);
        driver.findElement(txtFullname).clear();
        driver.findElement(txtFullname).sendKeys(fullname);
        driver.findElement(txtEmail).clear();
        driver.findElement(txtEmail).sendKeys(email);
        driver.findElement(btnSubmit).click();
    }
}