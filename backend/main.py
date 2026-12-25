
import os

from dotenv import load_dotenv
from fastapi import FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel, Field
from google import genai

# Load the API key from the .env file
load_dotenv()

API_KEY = os.getenv("GEMINI_API_KEY")

if not API_KEY:
    raise RuntimeError(
        "GEMINI_API_KEY not found. Check your .env file."
    )

# Connect to Gemini
client = genai.Client(api_key=API_KEY)

app = FastAPI(
    title="AgriSmart AI Backend",
    description="AI-powered farming assistant",
    version="1.0.0"
)

# Development configuration
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=False,
    allow_methods=["*"],
    allow_headers=["*"],
)


class ChatRequest(BaseModel):
    question: str = Field(min_length=2, max_length=2000)
    language: str = "English"


class ChatResponse(BaseModel):
    answer: str


@app.get("/")
def home():
    return {
        "message": "AgriSmart AI Backend is running!"
    }


@app.get("/health")
def health():
    return {
        "status": "healthy",
        "service": "AgriSmart AI"
    }


@app.post("/chat", response_model=ChatResponse)
def chat(request: ChatRequest):

    question = request.question.strip()

    if not question:
        raise HTTPException(
            status_code=400,
            detail="Please enter a farming question."
        )

    prompt = f"""
You are AgriSmart AI, a helpful agricultural assistant
designed for Indian farmers.

Answer the farmer's question in {request.language}.

Your responsibilities:
1. Give practical farming guidance.
2. Explain crop diseases and possible prevention methods.
3. Give irrigation and soil management suggestions.
4. Use simple language that farmers can understand.
5. Do not invent weather conditions or live market prices.
6. If information is uncertain, clearly say so.
7. For serious crop disease or pesticide decisions,
   recommend consulting a local agricultural expert.
8. Keep answers clear and reasonably concise.

Farmer's question:
{question}
"""

    try:
        response = client.models.generate_content(
            model="gemini-3.6-flash",
            contents=prompt
        )

        answer = response.text

        if not answer:
            raise HTTPException(
                status_code=502,
                detail="Gemini returned an empty response."
            )

        return ChatResponse(answer=answer.strip())

    except HTTPException:
        raise

    except Exception as error:
        print("Gemini API error:", str(error))

        raise HTTPException(
            status_code=502,
            detail="Unable to get an AI response. Check the API key, model access and internet connection."
        )
