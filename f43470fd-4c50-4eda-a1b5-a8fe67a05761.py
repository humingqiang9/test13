import tensorflow as tf

# Create a simple Keras model with one dense layer
model = tf.keras.Sequential([
    tf.keras.layers.Dense(1, input_shape=(1,))
])

# Print model summary
model.summary()