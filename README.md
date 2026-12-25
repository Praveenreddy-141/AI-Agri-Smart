# 🌱 AI Agri Smart

### An AI-Based Smart Agriculture Application

## About the Project

AI Agri Smart is a project that I developed with the idea of making agricultural information and technology more accessible to farmers.

Farmers often need information about plant diseases, crop management and other agricultural activities. Through this project, I wanted to bring some of these useful features together in one mobile application with the help of Artificial Intelligence.

The application is developed using Flutter for the frontend and Python with FastAPI for the backend. I also integrated AI services to provide plant disease identification and an interactive voice assistant.

## What Does the Application Do?

**1. AI Plant Doctor**

This feature allows users to select or capture a picture of a plant leaf and check for possible diseases. I worked with a MobileNetV2-based image classification approach to identify plant diseases and provide related information.

**2. AI Voice Assistant**

I added a voice assistant to make interaction easier. Users can ask questions through voice, and the application uses Google's Gemini API through the backend to generate responses. Speech-to-text and text-to-speech features are also integrated to support voice interaction.

**3. Crop-Related Information**

The application includes sections for different agricultural needs, such as crop planning, soil health, smart irrigation, weather information and market prices. These sections are intended to bring useful farming information into one place.

## Technologies I Used

- **Frontend:** Flutter and Dart
- **Backend:** Python and FastAPI
- **AI Image Classification:** MobileNetV2
- **Generative AI:** Google Gemini API
- **Speech Recognition:** Speech-to-Text
- **Voice Response:** Flutter TTS
- **IDE:** Visual Studio Code

## How It Works

The user interacts with the application through the Flutter interface. Whenever an AI-related feature is used, the application sends the required information to the Python FastAPI backend.

The backend processes the request using the appropriate AI model or external AI service and sends the result back to the application. Finally, the user can view the response or listen to it through the voice assistant.

## What I Learned From This Project

While developing AI Agri Smart, I gained practical experience in:

- Building a mobile application using Flutter.
- Developing backend APIs using Python and FastAPI.
- Connecting a mobile frontend with a backend.
- Integrating AI services into an application.
- Working with image-based classification.
- Implementing voice input and voice output features.
- Understanding how different technologies work together in a single application.

## Future Improvements

I would like to improve this application further by adding more crop varieties, improving disease identification, providing reliable real-time agricultural information and making more features available offline.

## Developer

**Praveen Reddy**

GitHub: [Praveenreddy-141](https://github.com/Praveenreddy-141)

---

*This project represents my practical learning and interest in combining mobile development, backend programming and Artificial Intelligence to solve real-world problems in agriculture.*

## Application Screenshots

### Home Screen
![Home Screen](screenshots/home-screen.png)

### AI Plant Doctor
![AI Plant Doctor](screenshots/plant-doctor.png)

### Plant Disease Analysis
![Plant Disease Analysis](screenshots/plant-doctor1.png)

### AI Plant Assistant
![AI Plant Assistant](screenshots/plant-ai-assistant.png)

## Backend Setup

The backend uses Python and FastAPI.

### 1. Install Dependencies

Open PowerShell in the project folder and run:

```bash
cd backend
pip install -r requirements.txt
```

### 2. Run the Backend

```bash
uvicorn main:app --reload
```

### 3. API Documentation

Once the server is running, open:

http://127.0.0.1:8000/docs
