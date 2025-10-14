import React from 'react';
import { render, screen } from '@testing-library/react';
import userEvent from '@testing-library/user-event';
import MyComponent from './MyComponent'; // Adjust the import path as needed

describe('MyComponent', () => {
  test('renders a greeting message', () => {
    const greeting = 'Hello, World!';
    render(<MyComponent greeting={greeting} />);

    expect(screen.getByText(greeting)).toBeInTheDocument();
  });

  test('handles button click', async () => {
    const user = userEvent.setup();
    const mockOnClick = jest.fn();
    const buttonText = 'Click me';

    render(<MyComponent buttonText={buttonText} onClick={mockOnClick} />);

    const button = screen.getByText(buttonText);
    await user.click(button);

    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });
});