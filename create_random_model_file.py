import torch
import torch.nn as nn
import torch.nn.functional as F
import random
import string
import os

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model has an input layer, two hidden layers, and an output layer.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)

    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))  # Apply ReLU activation after first layer
        x = self.bn1(x)  # Apply batch normalization
        x = self.dropout(x)  # Apply dropout
        
        x = F.relu(self.fc2(x))  # Apply ReLU activation after second layer
        x = self.bn2(x)  # Apply batch normalization
        x = self.dropout(x)  # Apply dropout
        
        x = torch.sigmoid(self.fc3(x))  # Sigmoid activation for binary classification output
        return x

def save_model_to_random_file():
    """Save the model code to a randomly named Python file."""
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=12)) + '.py'
    
    # Model code as a string
    model_code = '''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    This model has an input layer, two hidden layers, and an output layer.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First hidden layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second hidden layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)

    def forward(self, x):
        # Forward pass through the network
        x = F.relu(self.fc1(x))  # Apply ReLU activation after first layer
        x = self.bn1(x)  # Apply batch normalization
        x = self.dropout(x)  # Apply dropout
        
        x = F.relu(self.fc2(x))  # Apply ReLU activation after second layer
        x = self.bn2(x)  # Apply batch normalization
        x = self.dropout(x)  # Apply dropout
        
        x = torch.sigmoid(self.fc3(x))  # Sigmoid activation for binary classification output
        return x

# Example usage:
if __name__ == "__main__":
    # Example: Create a model instance
    # model = BinaryClassifier(input_size=10)  # For 10 features
    # print(model)
    
    # Example of how to use the model:
    # input_tensor = torch.randn(32, 10)  # Batch of 32 samples with 10 features each
    # output = model(input_tensor)  # Forward pass
    # print(f"Output shape: {output.shape}")  # Should be [32, 1]
    # print(f"Output values range: [{output.min():.4f}, {output.max():.4f}])  # Should be between 0 and 1
'''
    
    # Write the model code to the randomly named file
    with open(random_name, 'w') as f:
        f.write(model_code)
    
    print(f"Binary classification model saved to: {random_name}")
    return random_name

if __name__ == "__main__":
    save_model_to_random_file()