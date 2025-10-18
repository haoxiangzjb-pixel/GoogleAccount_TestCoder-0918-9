import React from 'react';
import { render, screen } from '@testing-library/react';
import MyComponent from './MyComponent';

describe('MyComponent', () => {
  test('renders the name prop correctly', () => {
    render(<MyComponent name="John" />);
    
    expect(screen.getByText(/Hello, John!/i)).toBeInTheDocument();
  });

  test('renders children when provided', () => {
    render(
      <MyComponent name="Jane">
        <span>Child content</span>
      </MyComponent>
    );
    
    expect(screen.getByText(/Hello, Jane!/i)).toBeInTheDocument();
    expect(screen.getByText(/Child content/i)).toBeInTheDocument();
  });

  test('does not render children container when no children provided', () => {
    render(<MyComponent name="Bob" />);
    
    expect(screen.getByText(/Hello, Bob!/i)).toBeInTheDocument();
    const childContainer = screen.queryByText(/Child content/i);
    expect(childContainer).not.toBeInTheDocument();
  });
});