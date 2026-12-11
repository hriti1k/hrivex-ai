
# HRIVEX AI

### An Intelligent AI-Powered Workspace

HRIVEX AI is a responsive, full-stack AI assistant designed for intelligent conversations, coding assistance, document analysis and productivity.

**Developed by Hritik Kumar**

[![Live Demo](https://img.shields.io/badge/Live-Demo-blue?style=for-the-badge)](https://hrivex-ai.vercel.app)
![Version](https://img.shields.io/badge/Version-3.6-blueviolet?style=for-the-badge)
![Tests](https://img.shields.io/badge/Tests-15%2F15_Passed-success?style=for-the-badge)

## Live Demo

https://hrivex-ai.vercel.app

## Overview

HRIVEX AI combines Google's Gemini API with an optional OpenRouter free-model fallback to provide an accessible AI-powered workspace with secure authentication and a modern user interface.

This project demonstrates full-stack development, API integration, authentication, responsive UI design, automated testing and cloud deployment.

## Key Features

### Artificial Intelligence

- AI-powered conversations
- Gemini API integration
- OpenRouter free-model fallback
- Automatic model switching
- Coding assistance
- Thinking and instant response modes
- Knowledge-based research mode
- Conversation context

### Multimodal Capabilities

- Image analysis
- PDF document analysis
- Text and code file analysis
- Multiple file attachments
- Automatic image compression
- Voice input
- Text-to-speech responses

### Chat Experience

- Edit and regenerate messages
- Copy responses and code
- Like and dislike responses
- Share conversations
- Search chat history
- Pin conversations
- Syntax highlighting
- Markdown rendering
- Chat export
- Thinking animation

### User Interface

- Animated Quantum Core login interface
- Responsive desktop and mobile design
- Seven customizable themes
  - Original HRIVEX
  - Aurora
  - Midnight
  - Luxury
  - Neon
  - Classic Dark
  - Light
- Persistent theme preferences

### Authentication and Security

- Google OAuth authentication with PKCE
- Email and password authentication
- Supabase authentication
- Persistent login sessions
- Account-scoped local chat history
- Server-side API key management
- Daily request quota
- Privacy Policy and Terms of Service

## Technology Stack

| Technology | Purpose |
|---|---|
| HTML5 | Frontend structure |
| CSS3 | Styling and animations |
| JavaScript | Interactive functionality |
| Node.js | Backend development |
| Gemini API | Primary AI provider |
| OpenRouter | Free AI fallback |
| Supabase | Authentication and database |
| PostgreSQL | Persistent quota management |
| Google OAuth | Google authentication |
| Vercel | Cloud deployment |
| Git & GitHub | Version control |
| Node.js Test Runner | Automated testing |

## System Architecture

```mermaid
flowchart TD
    A[User] --> B[HRIVEX AI Interface]
    B --> C[Node.js Serverless API]
    C --> D[Supabase Authentication]
    D --> E[PostgreSQL Quota Management]
    E --> F[Gemini API]
    F -->|Eligible provider failure| G[OpenRouter Free Models]
    F --> H[AI Response]
    G --> H
    H --> B
    B --> I[Browser Local Chat History]
```

## Project Structure

```text
hrivex/
├── api/
│   ├── auth.js
│   ├── chat.js
│   └── config.js
├── public/
│   ├── index.html
│   ├── privacy.html
│   └── terms.html
├── test/
│   └── server.test.js
├── server.js
├── schema.sql
├── package.json
├── package-lock.json
├── vercel.json
├── .env.example
├── .gitignore
└── README.md
```

## Local Installation

### Prerequisites

- Node.js 22 LTS or compatible newer version
- Git
- Gemini API key
- Supabase project
- OpenRouter API key (optional)

### Clone the Repository

```bash
git clone https://github.com/hriti1k/hrivex-ai.git
cd hrivex-ai
npm install
```

### Environment Configuration

Create a `.env` file using `.env.example`.

```dotenv
GEMINI_API_KEY=your_gemini_key
GEMINI_MODEL=auto
OPENROUTER_API_KEY=your_optional_key
SUPABASE_URL=your_supabase_url
SUPABASE_ANON_KEY=your_anon_key
SUPABASE_SERVICE_KEY=your_service_key
GOOGLE_LOGIN=false
DAILY_LIMIT=50
PORT=3000
```

Never commit actual API keys or the `.env` file.

### Supabase Configuration

1. Create a Supabase project.
2. Run `schema.sql` in the SQL Editor.
3. Enable email authentication.
4. Keep email confirmation enabled for public signups.
5. Configure SMTP if required for public email delivery.
6. Configure the Site URL and allowed redirect URLs.
7. Optionally configure Google OAuth.

### Google OAuth Configuration

Create an OAuth web application in Google Cloud Console.

Use the following authorized redirect URI:

```text
https://YOUR_PROJECT_REF.supabase.co/auth/v1/callback
```

Configure the Google client ID and client secret in Supabase.

Set `GOOGLE_LOGIN=true` after configuring the provider.

Keep OAuth secrets private.

### Run the Application

```bash
npm start
```

Open:

http://localhost:3000

If PowerShell blocks npm, use `npm.cmd install` and `npm.cmd start`.

## Automated Testing

```bash
npm test
```

Latest local test results:

| Metric | Result |
|---|---|
| Total tests | 13 |
| Passed | 13 |
| Failed | 0 |
| Pass rate | 100% |

Test coverage includes:

- Authentication handling
- Request validation
- Daily quota enforcement
- Gemini response handling
- Automatic model fallback
- OpenRouter zero-price model filtering
- Attachment validation
- API error handling
- Content refusal handling

Tests use mocked external services and do not guarantee live provider availability or complete security coverage.

## Deployment

HRIVEX AI is deployed on Vercel.

To deploy your own instance:

1. Import the repository into Vercel.
2. Select the Other framework preset.
3. Configure Node.js 22.x.
4. Use `public` as the output directory.
5. Add the required environment variables.
6. Deploy the application.
7. Update Supabase authentication redirect URLs.
8. Test authentication and AI responses.

Redeploy after changing environment variables.

## AI Fallback System

Gemini is the primary AI provider.

When eligible availability, quota or connection failures occur, HRIVEX AI can switch to explicitly zero-priced OpenRouter free models.

- Paid model routing is disabled.
- Zero-price provider caps are applied.
- Content refusals are not retried.
- Gemini authentication failures stop fallback.
- PDF analysis requires Gemini.
- Image fallback requires a compatible vision model.

Provider availability and free-tier policies may change.

## Usage Limits

- Default per-account daily quota: 50 AI requests.
- Quota resets according to UTC.
- Each submitted AI request counts once toward the account quota, including failed requests.
- Maximum five attachments per message.
- Maximum combined attachment size: 3 MiB after compression.
- Supported attachments include images, PDFs, text and code files.
- Chat history is stored locally in the browser.
- Chat history is not synchronized across devices.

The daily quota is not a billing guarantee. Configure provider limits separately and avoid enabling paid billing if zero-cost operation is required.

## Privacy and Responsible AI

HRIVEX AI may process submitted content through Gemini or OpenRouter and its selected model providers.

Users should avoid submitting sensitive personal or confidential information.

AI-generated responses may contain inaccuracies. Thinking mode is prompt-based, and research mode does not perform live web searches or verified citation retrieval.

Image generation and autonomous agents are not currently implemented.

- [Privacy Policy](https://hrivex-ai.vercel.app/privacy.html)
- [Terms of Service](https://hrivex-ai.vercel.app/terms.html)

## Future Enhancements

- LaTeX rendering
- Cloud-synchronized chat history
- Live web research
- Verified source citations
- Image generation

## Developer

**Hritik Kumar**

B.Tech — Computer Science and Engineering

Interested in Software Engineering, Full-Stack Development and Artificial Intelligence.

- GitHub: https://github.com/hriti1k
- Project: https://hrivex-ai.vercel.app
- Project Support: h09806787@gmail.com

---

Designed and developed by Hritik Kumar.
## What's New in v3.4

- Real-time AI Response Streaming
- Stop Generation Control
- Markdown Table Rendering
- PDF Export via Browser Print
- Word-compatible Export (.doc)
- Code File Download
- Expanded Code View
- Clear Input Control
- Keyboard Shortcuts

### Testing and Deployment

- 14/14 Automated Backend Tests Passed (Mocked APIs)
- Local Feature Testing Completed
- Production Deployment Successful
- Live Streaming Verified

No additional paid API is required.
Existing free-tier limits apply.


## v3.5 update

- Fixed permanent Hrivex AI Auto header and public response metadata.
- Added local identity and confidentiality responses for common direct questions, without consuming AI quota. Pattern matching and system instructions are not a complete prompt-injection defense.
- Added desktop sidebar toggle, welcome suggestions, TXT export and clearer copy labels.
- 15 backend tests passed with mocked services; frontend syntax checked. Live authentication, browser interaction and production deployment not tested for this update.
- Existing environment variables and account-scoped storage keys remain unchanged.
- Replace project files in their original directories; keep your existing .env and Vercel environment variables.

## v3.6 workspace upgrade (preview)
Run the updated schema.sql in your existing Supabase SQL editor before testing cloud snapshots or quota display. No new API keys. Cloud sync is manual upload/download of a whole snapshot, not automatic merging. Memory is opt-in editable local preferences; temporary chats are excluded from local history and cloud snapshots, but providers still receive messages. Canvas runs HTML/CSS/JS in a sandbox; never run untrusted code. Chart tool supports manually entered nonnegative bar data. Math rendering is basic inline notation, not full LaTeX. Follow-up buttons use preset prompts; continuation uses another AI request. PWA installation depends on browser support and requires network for AI. Drafts are local text only. Undo restores the last individually deleted chat in the current session. Browser, real Supabase and live AI integration still require testing. Cloud snapshots can overwrite local or remote history after confirmation. No additional paid service is introduced.

## Account quota update
Run schema.sql in Supabase before deploying. Set DAILY_LIMIT=50 in local .env and Vercel environment variables, then redeploy. Existing shared usage is not migrated. UTC reset is 05:30 IST. Voice typing requires browser speech service and OS permission; keyboard dictation is the fallback.
