import keras

# Create a Keras model with one dense layer
model = keras.Sequential([
    keras.layers.Dense(units=10, activation='relu', input_shape=(5,))
])

# Compile the model (optional but typical)
model.compile(optimizer='adam', loss='mse')

# Print model summary
model.summary()
