import static org.junit.jupiter.api.Assertions.assertEquals;
import org.junit.jupiter.api.Test;

public class TestCalculatorAddJUnit {
    
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3), "2 + 3 should equal 5");
        
        // Test with zero
        assertEquals(7, calculator.add(7, 0), "7 + 0 should equal 7");
        assertEquals(4, calculator.add(0, 4), "0 + 4 should equal 4");
        
        // Test negative numbers
        assertEquals(-1, calculator.add(-3, 2), "-3 + 2 should equal -1");
        assertEquals(-5, calculator.add(-2, -3), "-2 + -3 should equal -5");
        
        // Test with negative and positive
        assertEquals(0, calculator.add(-5, 5), "-5 + 5 should equal 0");
    }
}