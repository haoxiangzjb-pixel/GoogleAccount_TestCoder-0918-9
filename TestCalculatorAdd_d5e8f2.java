import org.junit.Test;
import static org.junit.Assert.*;

public class TestCalculatorAdd_d5e8f2 {
    
    @Test
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(2, 3);
        assertEquals(5, result);
    }
    
    @Test
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-2, -3);
        assertEquals(-5, result);
    }
    
    @Test
    public void testAddZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, 5);
        assertEquals(5, result);
    }
    
    @Test
    public void testAddWithZeroResult() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-5, 5);
        assertEquals(0, result);
    }
}