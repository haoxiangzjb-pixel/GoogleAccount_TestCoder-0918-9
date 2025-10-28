import tensorflow as tf
from tensorflow import keras
from tensorflow.keras import layers
import numpy as np

# Create a simple model with one dense layer
model = keras.Sequential([
    layers.Input(shape=(5,)),  # Define input shape using Input layer
    layers.Dense(10, activation='relu')  # 10 neurons in the dense layer
])

# Display model architecture
model.summary()

# Compile the model
model.compile(optimizer='adam',
              loss='mean_squared_error',
              metrics=['accuracy'])

print("Keras model with one dense layer created successfully!")