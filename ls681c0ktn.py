import tensorflow as tf
import numpy as np
import os
from datetime import datetime

def create_linear_regression_model():
    """
    Creates and trains a simple linear regression model using TensorFlow
    """
    print("Creating a simple linear regression model...")
    
    # Generate sample data
    # y = 2x + 1 + noise
    np.random.seed(42)
    X = np.random.randn(1000, 1).astype(np.float32)
    y = 2 * X + 1 + 0.1 * np.random.randn(1000, 1).astype(np.float32)
    
    # Create a simple linear model
    model = tf.keras.Sequential([
        tf.keras.layers.Dense(1, input_shape=(1,))
    ])
    
    # Compile the model
    model.compile(
        optimizer='adam',
        loss='mean_squared_error',
        metrics=['mae']
    )
    
    print("Model architecture:")
    print(model.summary())
    
    # Train the model
    print("\nTraining the model...")
    history = model.fit(X, y, epochs=50, verbose=0)
    
    # Evaluate the model
    loss, mae = model.evaluate(X, y, verbose=0)
    print(f"\nModel evaluation:")
    print(f"Loss (MSE): {loss:.4f}")
    print(f"Mean Absolute Error: {mae:.4f}")
    
    # Get the learned parameters
    weights, bias = model.layers[0].get_weights()
    print(f"Learned weight: {weights[0][0]:.4f}")
    print(f"Learned bias: {bias[0]:.4f}")
    print(f"True weight: 2.0, True bias: 1.0")
    
    # Make a prediction with the model
    test_x = np.array([[1.0], [2.0], [3.0]], dtype=np.float32)
    predictions = model.predict(test_x, verbose=0)
    print(f"\nTest predictions for inputs [1.0, 2.0, 3.0]:")
    for i, (x_val, pred) in enumerate(zip(test_x.flatten(), predictions.flatten())):
        print(f"  x={x_val}, predicted y={pred:.4f}, true y={2*x_val + 1:.4f}")
    
    return model

def save_model_traditional_format(model, filepath):
    """
    Save the trained model in TensorFlow's SavedModel format
    """
    model.save(filepath)
    print(f"\nModel saved in SavedModel format at: {filepath}")

def save_model_h5_format(model, filepath):
    """
    Save the trained model in HDF5 format
    """
    model.save(filepath, save_format='h5')
    print(f"Model saved in HDF5 format at: {filepath}")

if __name__ == "__main__":
    # Create and train the model
    model = create_linear_regression_model()
    
    # Create a unique filename based on timestamp
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    saved_model_path = f"linear_regression_trained_{timestamp}"
    h5_model_path = f"linear_regression_trained_{timestamp}.h5"
    
    # Save the model in both formats
    save_model_traditional_format(model, saved_model_path)
    save_model_h5_format(model, h5_model_path)
    
    print(f"\nTraining completed! Model saved with timestamp {timestamp}")