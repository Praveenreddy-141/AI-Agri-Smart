
import json
import io
import numpy as np
import tensorflow as tf

from pathlib import Path
from PIL import Image
from fastapi import FastAPI, UploadFile, File, HTTPException
from tensorflow.keras.applications.mobilenet_v2 import preprocess_input

from google import genai
from dotenv import load_dotenv
import os

# Load environment variables
BASE_DIR = Path(__file__).resolve().parent
load_dotenv(BASE_DIR / ".env")

GEMINI_API_KEY = os.getenv("GEMINI_API_KEY")

if not GEMINI_API_KEY:
    raise RuntimeError("GEMINI_API_KEY not found in .env")

client = genai.Client(api_key=GEMINI_API_KEY)

app = FastAPI(title="AgriSmart AI Plant Disease API")

MODEL_PATH = BASE_DIR / "best_model.keras"
CLASS_PATH = BASE_DIR / "class_names.json"
ADVICE_PATH = BASE_DIR / "disease_advice.json"

# Load disease model
model = tf.keras.models.load_model(MODEL_PATH)

# Load class names
with open(CLASS_PATH, "r", encoding="utf-8") as file:
    class_names = json.load(file)

# Load treatment advice
with open(ADVICE_PATH, "r", encoding="utf-8") as file:
    disease_advice = json.load(file)


@app.get("/")
def home():
    return {
        "message": "AgriSmart AI Plant Disease API is running",
        "classes": len(class_names),
        "image_validation": "Gemini AI enabled"
    }


def validate_leaf_image(image_bytes, mime_type):
    try:
        prompt = """
        Examine this image carefully.

        Decide whether the image clearly contains a real plant leaf
        suitable for crop leaf disease analysis.

        Return exactly ONE of these labels:

        LEAF
        NOT_LEAF
        UNCERTAIN

        Rules:
        - LEAF: A visible real plant leaf is clearly present.
        - NOT_LEAF: The image shows a person, animal, vehicle,
          building, object, food, or anything without a plant leaf.
        - UNCERTAIN: The image is blurry, unclear, or does not
          provide enough visual information.

        Return only the label. Do not explain.
        """

        response = client.models.generate_content(
            model="gemini-3.6-flash",
            contents=[
                prompt,
                {
                    "inline_data": {
                        "mime_type": mime_type,
                        "data": image_bytes
                    }
                }
            ]
        )

        result = response.text.strip().upper()

        if "NOT_LEAF" in result:
            return "NOT_LEAF"

        if "UNCERTAIN" in result:
            return "UNCERTAIN"

        if "LEAF" in result:
            return "LEAF"

        return "UNCERTAIN"

    except Exception as error:
        raise HTTPException(
            status_code=503,
            detail=f"Image validation service unavailable: {error}"
        )


@app.post("/predict")
async def predict_disease(file: UploadFile = File(...)):

    allowed_extensions = (".jpg", ".jpeg", ".png")

    if not file.filename or not file.filename.lower().endswith(
        allowed_extensions
    ):
        raise HTTPException(
            status_code=400,
            detail="Please upload a JPG or PNG image."
        )

    try:
        image_bytes = await file.read()

        if len(image_bytes) > 10 * 1024 * 1024:
            raise HTTPException(
                status_code=413,
                detail="Image must be smaller than 10 MB."
            )

        # Check whether the uploaded file is a valid image
        try:
            img = Image.open(io.BytesIO(image_bytes)).convert("RGB")
        except Exception:
            raise HTTPException(
                status_code=400,
                detail="Invalid image file."
            )

        # Gemini image validation
        mime_type = "image/png" if file.filename.lower().endswith(".png") else "image/jpeg"

        validation = validate_leaf_image(image_bytes, mime_type)

        if validation == "NOT_LEAF":
            return {
                "success": False,
                "message": "This is not a plant leaf. Please upload a clear crop leaf image."
            }

        if validation == "UNCERTAIN":
            return {
                "success": False,
                "message": "Unable to identify a clear plant leaf. Please upload another image."
            }

        # Prepare image for disease model
        img = img.resize((224, 224))

        img_array = np.array(img, dtype=np.float32)
        img_array = np.expand_dims(img_array, axis=0)
        img_array = preprocess_input(img_array)

        # Predict disease
        predictions = model.predict(img_array, verbose=0)[0]

        index = int(np.argmax(predictions))
        confidence = float(predictions[index])
        predicted_class = class_names[index]

        # Retrieve advice
        advice = disease_advice.get(predicted_class)

        if advice is None:
            raise HTTPException(
                status_code=500,
                detail="Treatment information not found for this class."
            )

        return {
            "success": True,
            "predicted_class": predicted_class,
            "disease_name": advice.get("disease_name"),
            "confidence": round(confidence * 100, 2),
            "advice": advice,
            "warning": (
                "Prediction is not a confirmed diagnosis. "
                "Consult an agricultural expert before treatment."
            )
        }

    except HTTPException:
        raise

    except Exception as error:
        raise HTTPException(
            status_code=500,
            detail=str(error)
        )
