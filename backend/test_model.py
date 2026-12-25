
import json
import numpy as np
import tensorflow as tf
from tkinter import Tk, filedialog
from tensorflow.keras.preprocessing import image
from tensorflow.keras.applications.mobilenet_v2 import preprocess_input

print("====================================")
print(" AGriSmart AI - PLANT DISEASE TEST ")
print("====================================")

# Load trained model
print("\nLoading trained model...")

model = tf.keras.models.load_model("best_model.keras")

# Load class names
with open("class_names.json", "r", encoding="utf-8") as file:
    class_names = json.load(file)

print("Model loaded successfully!")
print("Total classes:", len(class_names))

# Select leaf photograph
root = Tk()
root.withdraw()

image_path = filedialog.askopenfilename(
    title="Select a plant leaf photograph",
    filetypes=[
        ("Image files", "*.jpg *.jpeg *.png *.bmp")
    ]
)

root.destroy()

if not image_path:
    print("No image selected.")
    raise SystemExit

# Prepare image
img = image.load_img(
    image_path,
    target_size=(224, 224)
)

img_array = image.img_to_array(img)
img_array = np.expand_dims(img_array, axis=0)
img_array = preprocess_input(img_array)

# Predict
print("\nAnalyzing leaf photograph...")

predictions = model.predict(img_array, verbose=0)[0]

# Display top 5 predictions
top_indices = np.argsort(predictions)[-5:][::-1]

print("\n========== PREDICTION RESULTS ==========")

for index in top_indices:
    print(
        f"{class_names[index]} : "
        f"{predictions[index] * 100:.2f}%"
    )

print("\nTesting completed!")
