import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;

@RestController
@SpringBootApplication
public class SpringController_12345 {

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello from Spring Boot REST controller!";
    }
    
    @GetMapping("/api/data")
    public String getData() {
        return "Sample data from Spring Boot API";
    }

    public static void main(String[] args) {
        SpringApplication.run(SpringController_12345.class, args);
    }
}