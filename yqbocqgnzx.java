import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;

public class yqbocqgnzx {
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        int result = calculator.add(2, 3);
        assertEquals(5, result, "2 + 3 should equal 5");
        
        result = calculator.add(-1, 1);
        assertEquals(0, result, "-1 + 1 should equal 0");
        
        result = calculator.add(-5, -3);
        assertEquals(-8, result, "-5 + -3 should equal -8");
    }
}