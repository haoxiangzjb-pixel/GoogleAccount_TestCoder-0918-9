import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class TestCalculatorAdd_12345 {
    
    @Test
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(5, 3);
        assertEquals("Adding 5 and 3 should equal 8", 8, result);
    }
    
    @Test
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-5, -3);
        assertEquals("Adding -5 and -3 should equal -8", -8, result);
    }
    
    @Test
    public void testAddPositiveAndNegativeNumber() {
        Calculator calculator = new Calculator();
        int result = calculator.add(10, -3);
        assertEquals("Adding 10 and -3 should equal 7", 7, result);
    }
    
    @Test
    public void testAddWithZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, 5);
        assertEquals("Adding 0 and 5 should equal 5", 5, result);
    }
    
    @Test
    public void testAddTwoZeros() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, 0);
        assertEquals("Adding 0 and 0 should equal 0", 0, result);
    }
}