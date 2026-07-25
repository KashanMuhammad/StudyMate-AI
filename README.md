# StudyMate AI

An AI-powered Flutter application that helps students organize their academic life with smart note management, study planning, subject organization, and an AI learning assistant.

[![Flutter](https://img.shields.io/badge/Flutter-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Firebase-FFCA28?logo=firebase&logoColor=black)](https://firebase.google.com)
[![Groq API](https://img.shields.io/badge/Groq-AI-orange)](https://groq.com)
[![License](https://img.shields.io/badge/License-Educational-lightgrey)](#license)

**Live Demo:** [https://studymate-ai-4bcab.web.app/](https://studymate-ai-4bcab.web.app/)

---

## Table of Contents

- [Screenshots](#screenshots)
- [Problem Statement](#problem-statement)
- [Solution](#solution)
- [Features](#features)
- [AI Features](#ai-features)
- [Architecture](#architecture)
- [Data Flow](#data-flow)
- [Database Schema](#database-schema)
- [Project Structure](#project-structure)
- [Technologies Used](#technologies-used)
- [Packages Used](#packages-used)
- [Firebase Services](#firebase-services)
- [Getting Started](#getting-started)
- [Deployment](#deployment)
- [Future Improvements](#future-improvements)
- [Developer](#developer)
- [License](#license)
- [Support](#support)

---

## Screenshots

<table>
  <tr>
    <td align="center">
      <img width="350" alt="Dashboard" src="https://github.com/user-attachments/assets/68b7b36d-9912-4b6e-8dd6-23813fbb0513" /><br/>
      <b>Dashboard</b>
    </td>
    <td align="center">
      <img width="350" alt="Study Planner" src="https://github.com/user-attachments/assets/dcbc2634-e6e4-4e93-a320-4f70977b7606" /><br/>
      <b>Study Planner</b>
    </td>
  </tr>
  <tr>
    <td align="center">
      <img width="350" alt="AI Assistant" src="https://github.com/user-attachments/assets/ec90b6e1-c73a-4d76-8ca8-d0289d24c46d" /><br/>
      <b>AI Assistant</b>
    </td>
    <td align="center">
      <img width="350" alt="Study Notes" src="https://github.com/user-attachments/assets/8eca9dc9-d8b2-4b57-a4ec-5eba42de61f5" /><br/>
      <b>Study Notes</b>
    </td>
  </tr>
</table>

---

## Problem Statement

Students frequently struggle with:

- Managing multiple subjects
- Organizing study notes
- Planning assignments and exams
- Receiving instant academic assistance
- Keeping track of study progress

Most applications solve only one of these problems, forcing students to switch between multiple apps.

**StudyMate AI** provides an all-in-one intelligent study companion.

## Solution

StudyMate AI combines productivity tools with artificial intelligence to deliver a modern learning experience. Students can manage subjects, save study notes, plan assignments, chat with an AI assistant, track study progress, and view analytics — all from a single, unified dashboard.

---

## Features

### Authentication
- Firebase Authentication (email & password)
- User registration
- Password reset

### Subject Management
- Create and delete subjects
- Real-time Firestore updates

### Smart Notes
- Create, edit, and delete notes
- Organize notes by subject

### Study Planner
- Add tasks with priority levels and due dates
- Mark tasks as completed
- Delete tasks

### AI Assistant
- AI-powered chat
- Academic question answering
- Instant learning support
- AI usage tracking

### AI Quiz Generator
- Automatically generate quizzes from study material
- Test understanding of key concepts

### Flashcards
- Create and review flashcards for quick revision
- Organize flashcards by subject

### Dashboard
Real-time statistics, including:
- Total subjects
- Total notes
- AI usage count
- Study streak

### Profile
- View user information
- Logout

---

## AI Features

StudyMate AI integrates the Groq API to provide:

- Question answering
- Topic explanation
- Learning assistance
- Instant academic help
- Quiz generation
- Flashcard generation

**Capabilities:** explaining concepts, generating summaries, answering study questions, generating quizzes and flashcards, and assisting with difficult topics.

---

## Architecture

```
                +----------------------+
                |      Flutter App     |
                +----------+-----------+
                           |
             -----------------------------
             |             |             |
      Firebase Auth   Firestore DB    Groq AI
             |             |             |
       User Login     Real-time Data   AI Responses
             \             |            /
              \            |           /
               +-----------+----------+
                           |
                    Dashboard UI
```

## Data Flow

```
                        User
                         |
                         v
               Flutter Application
                         |
        -------------------------------------
        |                |                  |
        v                v                  v
  Firebase Auth      Firestore DB          Groq AI
        |                |                  |
        v                v                  v
  Authentication   Notes / Planner      AI Response
         \               |                 /
          \              |                /
                 Dashboard Updates
```

---

## Database Schema

### `users`
| Field | Description |
|---|---|
| `uid` | Unique user identifier |
| `name` | User's display name |
| `email` | User's email address |
| `aiUses` | Count of AI assistant interactions |
| `streak` | Current study streak |
| `createdAt` | Account creation timestamp |

### `subjects`
| Field | Description |
|---|---|
| `documentId` | Unique document identifier |
| `userId` | Owning user's ID |
| `subjectName` | Name of the subject |
| `instructor` | Subject instructor |
| `createdAt` | Creation timestamp |

### `notes`
| Field | Description |
|---|---|
| `documentId` | Unique document identifier |
| `userId` | Owning user's ID |
| `subjectId` | Associated subject ID |
| `subjectName` | Associated subject name |
| `title` | Note title |
| `note` | Note content |
| `createdAt` | Creation timestamp |

### `planner`
| Field | Description |
|---|---|
| `documentId` | Unique document identifier |
| `userId` | Owning user's ID |
| `title` | Task title |
| `description` | Task description |
| `subject` | Related subject |
| `priority` | Task priority level |
| `dueDate` | Task due date |
| `isCompleted` | Completion status |
| `createdAt` | Creation timestamp |

---

## Project Structure

```
lib/
├── authentication/
├── dashboard/
├── planner/
├── notes/
├── subjects/
├── ai/
├── profile/
├── services/
├── widgets/
├── theme/
└── main.dart
```

---

## Technologies Used

**Frontend**
- Flutter
- Dart
- Material Design 3

**Backend**
- Firebase Authentication
- Cloud Firestore
- Firebase Hosting

**AI**
- Groq API

**State Management**
- Stateful widgets
- `StreamBuilder`

**Database**
- Cloud Firestore

**Version Control**
- Git & GitHub

---

## Packages Used

```
firebase_core
firebase_auth
cloud_firestore
google_fonts
intl
flutter
```

---

## Firebase Services

- ✅ Firebase Authentication
- ✅ Cloud Firestore
- ✅ Firebase Hosting

---

## Getting Started

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) installed
- A Firebase project set up

### 1. Clone the repository
```bash
git clone https://https://github.com/KashanMuhammad/StudyMate-AI
cd studymate_ai
```

### 2. Install dependencies
```bash
flutter pub get
```

### 3. Configure Firebase
Run:
```bash
flutterfire configure
```
Alternatively, manually copy your `google-services.json` into `android/app/`.

### 4. Run the project

Android:
```bash
flutter run
```

Web (Chrome):
```bash
flutter run -d chrome
```

---

## Deployment

Build the web release:
```bash
flutter build web --release
```

Deploy to Firebase Hosting:
```bash
firebase deploy
```

---

## Future Improvements

- [ ] OCR note scanner
- [ ] PDF summarizer
- [ ] Voice assistant
- [ ] Calendar sync
- [ ] Notifications
- [ ] File uploads
- [ ] AI-generated study roadmaps
- [ ] Dark mode customization

---

## Developer

**Muhammad Kashan**
BS Computer Science — Flutter Developer | AI Enthusiast

---

## License

This project was developed for educational purposes as a Final Project.

---

## Support

If you find this project useful, please consider giving it a ⭐ on GitHub.
