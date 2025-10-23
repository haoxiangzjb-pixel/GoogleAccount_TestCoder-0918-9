import { render, screen } from '@testing-library/react';
import RandomComponent from './RandomComponent'; // Adjust the import path as needed

describe('RandomComponent', () => {
  test('renders without crashing', () => {
    render(<RandomComponent />);
    // Add your test assertions here
    expect(screen.getByText(/your component content/i)).toBeInTheDocument();
  });

  test('matches snapshot', () => {
    const { asFragment } = render(<RandomComponent />);
    expect(asFragment()).toMatchSnapshot();
  });
});