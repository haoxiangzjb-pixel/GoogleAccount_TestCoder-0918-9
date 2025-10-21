import tensorflow as tf
import numpy as np

# Set random seed for reproducibility
np.random.seed(42)

# Generate simple data for linear regression
X_data = np.array([[1.0], [2.0], [3.0], [4.0], [5.0]], dtype=np.float32)
y_data = np.array([[3.0], [5.0], [7.0], [9.0], [11.0]], dtype=np.float32)  # y = 2*x + 1

# Define variables for weight and bias
W = tf.Variable(np.random.randn(1, 1).astype(np.float32) * 0.1, name='weight')
b = tf.Variable(np.random.randn(1).astype(np.float32) * 0.1, name='bias')

# Define the linear regression model: y = W*x + b
def linear_model(x):
    return tf.matmul(x, W) + b

# Define the loss function (mean squared error)
def loss_fn(y_true, y_pred):
    return tf.reduce_mean(tf.square(y_true - y_pred))

# Define the optimizer
optimizer = tf.optimizers.SGD(learning_rate=0.01)

# Training loop
print("Starting training...")
for i in range(10):  # Train for 10 steps instead of epochs
    with tf.GradientTape() as tape:
        predictions = linear_model(X_data)
        loss = loss_fn(y_data, predictions)
    
    # Compute gradients
    gradients = tape.gradient(loss, [W, b])
    
    # Apply gradients
    optimizer.apply_gradients(zip(gradients, [W, b]))
    
    print(f"Step {i+1}, Loss: {loss.numpy():.6f}")

# Get final parameters
final_W = W.numpy()[0][0]
final_b = b.numpy()[0]

print(f"\nLearned parameters:")
print(f"Weight (W): {final_W:.3f}")
print(f"Bias (b): {final_b:.3f}")
print(f"Expected: W=2.0, b=1.0")

# Test the model
test_input = np.array([[6.0]], dtype=np.float32)
prediction = linear_model(test_input)
print(f"\nTest: Input=6.0, Predicted Output={prediction.numpy()[0][0]:.3f}")
expected_output = 2*6.0 + 1
print(f"Expected Output: {expected_output}")

print("\nBasic linear regression model completed successfully!")