import React from 'react';
import { render, screen, fireEvent } from '@testing-library/react';
import ButtonComponent from './ButtonComponent';

describe('ButtonComponent', () => {
  test('renders button with correct text', () => {
    render(<ButtonComponent text="Click me" />);
    expect(screen.getByText('Click me')).toBeInTheDocument();
  });

  test('calls onClick handler when clicked', () => {
    const handleClick = jest.fn();
    render(<ButtonComponent text="Click me" onClick={handleClick} />);
    
    fireEvent.click(screen.getByText('Click me'));
    expect(handleClick).toHaveBeenCalledTimes(1);
  });

  test('is disabled when disabled prop is true', () => {
    render(<ButtonComponent text="Click me" disabled={true} />);
    expect(screen.getByText('Click me')).toBeDisabled();
  });

  test('is enabled when disabled prop is false', () => {
    render(<ButtonComponent text="Click me" disabled={false} />);
    expect(screen.getByText('Click me')).not.toBeDisabled();
  });
});