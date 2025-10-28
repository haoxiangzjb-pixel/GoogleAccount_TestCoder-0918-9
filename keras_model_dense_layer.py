import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Dense(10, activation='relu', input_shape=(5,))  # Input shape of 5, 10 neurons in the dense layer
])

# Compile the model
model.compile(optimizer='adam',
              loss='sparse_categorical_crossentropy',
              metrics=['accuracy'])

# Print model summary
model.summary()

# Example of using the model
# Generate some dummy data for testing
x_test = np.random.random((1, 5))
predictions = model.predict(x_test)
print("Sample prediction:", predictions)

# Save the model in Keras format
model.save('my_keras_model.h5')

print("Model created and saved successfully!")