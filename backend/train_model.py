
from pathlib import Path
import json
import tensorflow as tf
from tensorflow.keras import layers, models
from tensorflow.keras.applications import MobileNetV2
from tensorflow.keras.applications.mobilenet_v2 import preprocess_input

# Dataset location
DATASET_DIR = Path(
    r"D:\15 Crop and 45 Disease and Healthy dataset\15 Crop and 45 Disease and Healthy dataset\15 Crop 45 Disease and Healthy Leaf dataset\15 Crop 45 Disease and Healthy Leaf dataset"
)

# Model settings
IMAGE_SIZE = (224, 224)
BATCH_SIZE = 32
EPOCHS = 10
SEED = 123

print("AgriSmart AI - Plant Disease Model Training")
print("TensorFlow version:", tf.__version__)

if not DATASET_DIR.exists():
    raise FileNotFoundError(f"Dataset not found: {DATASET_DIR}")

# Load training dataset
train_dataset = tf.keras.utils.image_dataset_from_directory(
    DATASET_DIR,
    validation_split=0.2,
    subset="training",
    seed=SEED,
    image_size=IMAGE_SIZE,
    batch_size=BATCH_SIZE,
    label_mode="int"
)

# Load validation dataset
validation_dataset = tf.keras.utils.image_dataset_from_directory(
    DATASET_DIR,
    validation_split=0.2,
    subset="validation",
    seed=SEED,
    image_size=IMAGE_SIZE,
    batch_size=BATCH_SIZE,
    label_mode="int"
)

class_names = train_dataset.class_names
number_of_classes = len(class_names)

print("\nNumber of classes:", number_of_classes)
print("Classes:", class_names)

# Save class names
with open("class_names.json", "w", encoding="utf-8") as file:
    json.dump(class_names, file, indent=4)

# Optimize dataset loading
AUTOTUNE = tf.data.AUTOTUNE

train_dataset = train_dataset.map(
    lambda images, labels: (preprocess_input(images), labels),
    num_parallel_calls=AUTOTUNE
).prefetch(AUTOTUNE)

validation_dataset = validation_dataset.map(
    lambda images, labels: (preprocess_input(images), labels),
    num_parallel_calls=AUTOTUNE
).prefetch(AUTOTUNE)

# Load MobileNetV2 pretrained model
base_model = MobileNetV2(
    input_shape=(224, 224, 3),
    include_top=False,
    weights="imagenet"
)

# Freeze pretrained layers
base_model.trainable = False

# Build classification model
model = models.Sequential([
    layers.Input(shape=(224, 224, 3)),
    base_model,
    layers.GlobalAveragePooling2D(),
    layers.Dropout(0.3),
    layers.Dense(number_of_classes, activation="softmax")
])

# Compile model
model.compile(
    optimizer=tf.keras.optimizers.Adam(learning_rate=0.001),
    loss="sparse_categorical_crossentropy",
    metrics=["accuracy"]
)

model.summary()

# Training callbacks
callbacks = [
    tf.keras.callbacks.ModelCheckpoint(
        "best_model.keras",
        monitor="val_accuracy",
        save_best_only=True,
        mode="max"
    ),
    tf.keras.callbacks.EarlyStopping(
        monitor="val_loss",
        patience=3,
        restore_best_weights=True
    )
]

# Train model
print("\nStarting model training...")

history = model.fit(
    train_dataset,
    validation_data=validation_dataset,
    epochs=EPOCHS,
    callbacks=callbacks
)

# Save final model
model.save("agrismart_plant_disease_model.keras")

print("\nTraining completed!")
print("Best model: best_model.keras")
print("Final model: agrismart_plant_disease_model.keras")
print("Class names: class_names.json")
