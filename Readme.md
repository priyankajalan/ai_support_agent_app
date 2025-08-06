# Voice Line Technical Support Agent App 

A cross-platform technical support AI assistant built using:
-  **Flutter** for speech-to-text input and UI
- ️ **Gin (Golang)** as the API backend
-  **Google Gemini (LLM)** to triage user queries and generate structured responses

The app allows users to **speak their technical issues**, and the backend **analyzes and responds with a summarized diagnosis**, estimated **priority**, **helpful notes**, and **related skills** using Gemini AI.

## Features
- Real-time voice-to-text transcription (Flutter)
- Google Gemini-based ticket triage
- JSON-based AI responses parsed and styled in UI
- Modular codebase with clean folder structure (services, models, widgets)

## Sample User Flow

1. User holds the mic button and speaks: ***eg: How do I install MongoDB on Ubuntu?***
2. Flutter transcribes the audio using speech_to_text. 
3. Query is sent to Go API → Gemini is prompted with structured instructions. 
4. Gemini responds with structured JSON


## To Run the App

### Flutter App: (ai_support_agent directory)

```flutter pub get
flutter run
```

### Go API Server: (ai_support_assistant_api directory)

```
go run main.go
```

## Note from the Developer
- I’m new to both Flutter and Golang.  
- This was my first attempt building a full-stack AI-powered application using speech-to-text, an LLM API, and mobile UI — all in just a few hours.
- I focused on functionality, integration, and clarity, and did my best to structure the code cleanly despite limited experience in these technologies.