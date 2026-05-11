from tensorflow import keras
from tensorflow.keras import layers

# Create a Keras model with one dense layer
model = keras.Sequential([
    layers.Dense(units=10, activation='relu', input_shape=(5,))
])

# Compile the model
model.compile(optimizer='adam', loss='mse')

# Print model summary
model.summary()
