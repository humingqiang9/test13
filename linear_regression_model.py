import tensorflow as tf
import numpy as np

# Generate some random data for demonstration
X_train = np.random.rand(100, 1).astype(np.float32)
y_train = 3.5 * X_train + 2.0 + np.random.randn(100, 1).astype(np.float32)  # y = 3.5x + 2 + noise

# Define the model
model = tf.keras.Sequential([
    tf.keras.layers.Dense(units=1, input_shape=[1])
])

# Compile the model
model.compile(optimizer='sgd', loss='mean_squared_error')

# Train the model
print("Training the model...")
model.fit(X_train, y_train, epochs=100, verbose=0)

print("Model training completed.")
print("Model weights (slope):", model.layers[0].get_weights()[0])
print("Model bias:", model.layers[0].get_weights()[1])

# Save the model
model.save('/workspace/trained_linear_model.h5')
print("Model saved to /workspace/trained_linear_model.h5")