import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

@SpringBootApplication
@RestController
public class YwWGRQ0Pr8HX {

    public static void main(String[] args) {
        SpringApplication.run(YwWGRQ0Pr8HX.class, args);
    }

    @GetMapping("/hello")
    public String sayHello() {
        return "Hello from Spring Boot REST controller!";
    }
    
    @GetMapping("/status")
    public String getStatus() {
        return "Service is running!";
    }
}