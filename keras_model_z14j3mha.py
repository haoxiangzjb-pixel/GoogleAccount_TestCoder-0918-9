import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(20,)),  # Example: 10 neurons, ReLU activation, input shape of 20
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Display model summary
model.summary()

# Example: Create dummy data to test the model
x_train = np.random.random((100, 20))
y_train = np.random.randint(10, size=(100,))

# Train the model for a few epochs
model.fit(x_train, y_train, epochs=5, batch_size=32)

print("Model created and trained successfully!")