import random
import string

def create_binary_classifier_model():
    """
    Creates a PyTorch neural network model for binary classification
    and saves it to a randomly named .py file.
    """
    model_code = '''import torch
import torch.nn as nn
import torch.nn.functional as F

class BinaryClassifier(nn.Module):
    """
    A simple neural network for binary classification.
    """
    def __init__(self, input_size, hidden_size1=64, hidden_size2=32, dropout_rate=0.2):
        super(BinaryClassifier, self).__init__()
        
        # Define the layers
        self.fc1 = nn.Linear(input_size, hidden_size1)  # First fully connected layer
        self.fc2 = nn.Linear(hidden_size1, hidden_size2)  # Second fully connected layer
        self.fc3 = nn.Linear(hidden_size2, 1)  # Output layer (1 output for binary classification)
        
        # Dropout for regularization
        self.dropout = nn.Dropout(dropout_rate)
        
        # Batch normalization
        self.bn1 = nn.BatchNorm1d(hidden_size1)
        self.bn2 = nn.BatchNorm1d(hidden_size2)
    
    def forward(self, x):
        # First hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn1(self.fc1(x)))
        x = self.dropout(x)
        
        # Second hidden layer with ReLU activation and batch normalization
        x = F.relu(self.bn2(self.fc2(x)))
        x = self.dropout(x)
        
        # Output layer with sigmoid activation for binary classification
        x = torch.sigmoid(self.fc3(x))
        
        return x

# Example usage:
# model = BinaryClassifier(input_size=10)  # for 10 features
# print(model)
'''
    
    # Generate a random filename
    random_name = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    filename = f"/workspace/{random_name}.py"
    
    # Write the model class definition to the random file
    with open(filename, 'w') as f:
        f.write(model_code)
    
    print(f"Binary classifier model saved to {filename}")
    return filename

if __name__ == "__main__":
    # Generate the randomly named file with the model
    random_filename = create_binary_classifier_model()
    print(f"Successfully created binary classifier model in: {random_filename}")