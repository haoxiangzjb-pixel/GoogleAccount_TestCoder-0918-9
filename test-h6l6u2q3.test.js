import { render, screen, fireEvent } from '@testing-library/react';
import Button from './Button';

describe('Button Component', () => {
  test('renders button with children', () => {
    render(<Button>Click Me</Button>);
    
    const buttonElement = screen.getByText(/click me/i);
    expect(buttonElement).toBeInTheDocument();
  });

  test('applies correct CSS class based on variant', () => {
    render(<Button variant="secondary">Secondary Button</Button>);
    
    const buttonElement = screen.getByText(/secondary button/i);
    expect(buttonElement).toHaveClass('btn-secondary');
  });

  test('uses primary as default variant', () => {
    render(<Button>Default Button</Button>);
    
    const buttonElement = screen.getByText(/default button/i);
    expect(buttonElement).toHaveClass('btn-primary');
  });

  test('calls onClick handler when clicked', () => {
    const mockOnClick = jest.fn();
    render(<Button onClick={mockOnClick}>Clickable Button</Button>);
    
    const buttonElement = screen.getByText(/clickable button/i);
    fireEvent.click(buttonElement);
    
    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });
});