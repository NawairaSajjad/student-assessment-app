# Smart Student Assessment – AI Learning Assistant

An AI-powered student productivity and learning application designed to help students organize their academic activities, manage study time, track grades, and understand their learning materials through an intelligent AI assistant.

Smart Student Assessment combines everyday academic tools with Retrieval-Augmented Generation (RAG) to provide students with a more interactive and personalized learning experience.

## ✨ Key Features

### 📚 AI Study Assistant
- Upload study notes and documents.
- Ask questions directly from uploaded learning materials.
- Get context-aware explanations using Retrieval-Augmented Generation (RAG).
- Retrieve relevant information through semantic similarity search.
- Generate helpful responses based on the provided study content.

### 📝 Notes Management
- Create and organize study notes.
- Keep important academic information accessible.
- Manage learning materials in one place.

### ⏱️ Study Timer
- Manage study sessions using a built-in timer.
- Improve time management and study consistency.

### 📊 Grade Calculator
- Calculate academic grades and percentages.
- Monitor academic performance.
- Make it easier to track educational progress.

### ✅ Task Manager
- Organize academic tasks.
- Keep track of study-related activities.
- Manage daily learning goals.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform mobile application |
| Dart | Application development |
| Firebase | Cloud storage and application data |
| Python | AI backend development |
| FastAPI | AI service and document upload API |
| Ollama | Local AI model execution |
| BGE-M3 | Text embeddings |
| RAG | Context-aware question answering |
| Cosine Similarity | Semantic retrieval |

## 🤖 AI Implementation

The AI Study Assistant uses a Retrieval-Augmented Generation (RAG) pipeline to answer questions based on uploaded study materials.

### How It Works

1. **Document Upload:** Students upload their study notes or documents.
2. **Text Processing:** The backend extracts and divides the content into smaller chunks.
3. **Embedding Generation:** BGE-M3 generates vector embeddings for the text chunks.
4. **Semantic Retrieval:** Cosine similarity identifies the most relevant chunks based on the student's question.
5. **AI Response:** The retrieved context is provided to the language model through Ollama to generate a relevant explanation.

### RAG Workflow

```text
Student Uploads Document
          |
          v
    Text Extraction
          |
          v
      Text Chunking
          |
          v
   BGE-M3 Embeddings
          |
          v
    Student Question
          |
          v
   Semantic Retrieval
          |
          v
   Relevant Context
          |
          v
   Ollama LLM
          |
          v
   AI-Generated Answer
```

## 📱 Application Modules

- Dashboard
- AI Study Assistant
- Notes Management
- Study Timer
- Grade Calculator
- Task Manager

## 📂 Project Structure

```text
Smart-Student-Assessment/
│
├── lib/
│   ├── screens/
│   ├── widgets/
│   ├── services/
│   └── main.dart
│
├── assets/
├── android/
├── ios/
├── pubspec.yaml
└── README.md
```

*Note: Update this structure to match the actual repository folders.*

## 🚀 Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Firebase project configuration

### Installation

1. Clone the repository:

```bash
git clone https://github.com/NawairaSajjad/student-assessment-app.git
```

2. Navigate to the project directory:

```bash
cd Smart-Student-Assessment
```

3. Install dependencies:

```bash
flutter pub get
```

4. Configure Firebase credentials and your AI backend connection.

5. Run the application:

```bash
flutter run
```

## 🎯 Project Objective

The goal of Smart Student Assessment is to bring essential academic productivity tools and AI-assisted learning into a single mobile application.

Instead of switching between multiple applications for notes, task management, grade calculations, study timers, and learning assistance, students can access these functionalities through one integrated platform.

## 👩‍💻 Developer

**Nawaira Sajjad**

Aspiring Data Scientist & Flutter Developer

- GitHub: [NawairaSajjad](https://github.com/NawairaSajjad)
- LinkedIn: [Nawaira Sajjad](https://www.linkedin.com/in/nawaira-sajjad-369798287/)

---

*Building practical mobile applications by combining Flutter development with AI-powered solutions.*
