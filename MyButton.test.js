import { render, screen, fireEvent } from '@testing-library/react';
import MyButton from './MyButton';

describe('MyButton Component', () => {
  it('renders the button with correct text', () => {
    const buttonText = 'Click Me';
    render(<MyButton>{buttonText}</MyButton>);

    const buttonElement = screen.getByText(buttonText);
    expect(buttonElement).toBeInTheDocument();
  });

  it('calls the onClick handler when clicked', () => {
    const mockOnClick = jest.fn();
    render(<MyButton onClick={mockOnClick}>Click Me</MyButton>);

    const buttonElement = screen.getByTestId('my-button');
    fireEvent.click(buttonElement);

    expect(mockOnClick).toHaveBeenCalledTimes(1);
  });

  it('is disabled when the disabled prop is true', () => {
    render(<MyButton disabled={true}>Click Me</MyButton>);

    const buttonElement = screen.getByRole('button', { name: /click me/i });
    expect(buttonElement).toBeDisabled();
  });
});