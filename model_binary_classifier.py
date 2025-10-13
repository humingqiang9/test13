import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple feedforward neural network for binary classification.
    """
    def __init__(self, input_size: int, hidden_size: int = 64):
        """
        Initializes the BinaryClassifier model.

        Args:
            input_size (int): The number of input features.
            hidden_size (int): The number of neurons in the hidden layer. Defaults to 64.
        """
        super(BinaryClassifier, self).__init__()
        self.fc1 = nn.Linear(input_size, hidden_size)
        self.fc2 = nn.Linear(hidden_size, hidden_size // 2)
        self.fc3 = nn.Linear(hidden_size // 2, 1)
        self.dropout = nn.Dropout(0.2)
        self.sigmoid = nn.Sigmoid()

    def forward(self, x: torch.Tensor) -> torch.Tensor:
        """
        Defines the forward pass of the model.

        Args:
            x (torch.Tensor): Input tensor of shape (batch_size, input_size).

        Returns:
            torch.Tensor: Output probabilities for the positive class, shape (batch_size, 1).
        """
        x = F.relu(self.fc1(x))
        x = self.dropout(x)
        x = F.relu(self.fc2(x))
        x = self.dropout(x)
        x = self.fc3(x)
        x = self.sigmoid(x)
        return x

if __name__ == "__main__":
    # Example usage
    input_features = 10
    model = BinaryClassifier(input_size=input_features)
    print(model)

    # Example forward pass with a batch of 5 samples
    example_input = torch.randn(5, input_features)
    output = model(example_input)
    print(f"Input shape: {example_input.shape}")
    print(f"Output shape: {output.shape}")
    print(f"Output (probabilities): {output.squeeze()}")