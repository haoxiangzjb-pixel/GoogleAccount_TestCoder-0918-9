import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.http.ResponseEntity;

@SpringBootApplication
@RestController
public class RandomController83729 {

    public static void main(String[] args) {
        SpringApplication.run(RandomController83729.class, args);
    }

    @GetMapping("/hello")
    public ResponseEntity<String> getHello() {
        return ResponseEntity.ok("Hello from Spring Boot REST controller!");
    }
    
    @GetMapping("/")
    public ResponseEntity<String> getRoot() {
        return ResponseEntity.ok("Welcome to the Spring Boot application!");
    }
}