import tensorflow as tf

# Define a simple linear regression model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Print model summary
print("Model Summary:")
model.summary()

# Save the model
model.save('linear_regression_model.h5')
print("Model saved as 'linear_regression_model.h5'")

# Print a message to confirm completion
print("TensorFlow linear regression model created and saved successfully!")