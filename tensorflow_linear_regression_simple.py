import tensorflow as tf
import numpy as np

print("TensorFlow version:", tf.__version__)

# Simple linear regression: y = W*x + b
# We'll use TensorFlow's core operations directly

# Generate simple training data
X = np.array([1.0, 2.0, 3.0, 4.0, 5.0], dtype=np.float32)
y = np.array([3.0, 5.0, 7.0, 9.0, 11.0], dtype=np.float32)  # y = 2*x + 1

# Initialize weight and bias
W = tf.Variable(0.0)
b = tf.Variable(0.0)

# Define the linear model
def linear_model(x):
    return W * x + b

# Define the loss function
def loss_fn(y_true, y_pred):
    return tf.reduce_mean(tf.square(y_true - y_pred))

# Define the training step
def train_step(x, y):
    with tf.GradientTape() as tape:
        predictions = linear_model(x)
        loss = loss_fn(y, predictions)
    
    # Calculate gradients
    gradients = tape.gradient(loss, [W, b])
    
    # Update variables (simple gradient descent)
    learning_rate = 0.01
    W.assign_sub(learning_rate * gradients[0])
    b.assign_sub(learning_rate * gradients[1])
    
    return loss

# Training loop
print("Training the model...")
for i in range(50):
    loss = train_step(X, y)
    if i % 10 == 0:
        print(f"Step {i}, Loss: {loss:.6f}")

# Final parameters
print(f"\nFinal parameters:")
print(f"W (weight): {W.numpy():.3f}")
print(f"b (bias): {b.numpy():.3f}")
print(f"Expected: W=2.0, b=1.0")

# Test the model
test_x = 6.0
predicted_y = linear_model(test_x)
print(f"\nTest: x={test_x}, predicted y={predicted_y.numpy():.3f}")
print(f"Expected: y={2*test_x + 1}")

print("\nTensorFlow linear regression completed successfully!")