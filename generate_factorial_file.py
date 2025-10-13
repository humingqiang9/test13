import random
import string

def generate_random_filename(ext="py"):
    """Generates a random filename with the given extension."""
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
    return f"{random_name}.{ext}"

def factorial(n):
    """
    Calculates the factorial of a non-negative integer n.

    Args:
        n: A non-negative integer.

    Returns:
        The factorial of n (n!).

    Raises:
        ValueError: If n is negative.
        TypeError: If n is not an integer.
    """
    if not isinstance(n, int):
        raise TypeError("Input must be an integer.")
    if n < 0:
        raise ValueError("Factorial is not defined for negative numbers.")

    result = 1
    for i in range(2, n + 1):
        result *= i
    return result

if __name__ == "__main__":
    # Example usage
    try:
        num = 5
        print(f"The factorial of {num} is {factorial(num)}")
    except (ValueError, TypeError) as e:
        print(f"Error: {e}")

    # Generate a random filename and save the function to it
    random_filename = generate_random_filename()
    print(f"Saving function to {random_filename}...")

    # Get the source code of the 'factorial' function and the necessary imports
    import inspect
    func_source_lines = inspect.getsource(factorial).splitlines()
    # Prepend the import statement for the new file
    func_source_lines.insert(0, "# This file was generated automatically.\n")
    func_source = "\n".join(func_source_lines)

    with open(random_filename, 'w') as f:
        f.write(func_source)

    print(f"Function saved successfully to {random_filename}.")
