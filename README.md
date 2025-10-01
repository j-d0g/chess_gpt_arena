# Chess GPT Arena 🎯♟️

A comprehensive chess AI platform for testing and comparing different language models playing chess. Battle GPT-4 against Claude, pit Mistral against DeepSeek, or watch your custom-trained models compete!

## 🌟 Overview

Chess GPT Arena combines a powerful FastAPI backend with a modern React frontend to create an interactive playground for chess-playing AI models. Whether you're doing ML research, comparing model capabilities, or just curious how different LLMs play chess, this is your arena.

## 🏗️ Architecture

This is a monorepo using **git submodules** to manage two independent repositories:

```
chess_gpt_arena/
├── api/          → chesstral-api (Backend)
├── web/          → chesstral-web (Frontend)
├── start.sh      → Unified startup script
└── README.md     → You are here
```

### Backend (`api/`)
- **FastAPI** framework with async support
- **Multiple engine support**: OpenAI, Anthropic, Gemini, DeepSeek, Stockfish, custom NanoGPT models
- **Engine abstraction layer** for easy addition of new models
- **Detailed logging** for ML research and debugging
- **Auto-generated API docs** at `/docs`

### Frontend (`web/`)
- **React + TypeScript** with Vite
- **react-chessboard** for drag-and-drop chess UI
- **Zustand** for lightweight state management
- **Real-time engine communication**
- **Move history, analysis, and commentary**

## 🚀 Quick Start

### Prerequisites
- Python 3.11+
- Node.js 16+
- Git with SSH keys configured for GitHub

### Clone with Submodules
```bash
# Clone the repository with all submodules
git clone --recursive git@github.com:j-d0g/chess_gpt_arena.git

# Or if you already cloned without --recursive:
git clone git@github.com:j-d0g/chess_gpt_arena.git
cd chess_gpt_arena
git submodule update --init --recursive
```

### Setup & Run

1. **Set up API keys** (optional, depending on which engines you want):
```bash
cd api
echo "OPENAI_API_KEY=your_key_here" >> .env
echo "ANTHROPIC_API_KEY=your_key_here" >> .env
echo "GOOGLE_API_KEY=your_key_here" >> .env
echo "DEEPSEEK_API_KEY=your_key_here" >> .env
```

2. **Install dependencies**:
```bash
# Backend
cd api
pip install -r requirements.txt
cd ..

# Frontend
cd web
npm install
cd ..
```

3. **Start both servers**:
```bash
./start.sh
```

The arena will be available at:
- 🎮 **Chess Game**: http://localhost:3000
- 📚 **API Docs**: http://localhost:8000/docs
- 🔍 **Health Check**: http://localhost:8000/api/health

## 🎮 Available Engines

- 🧠 **NanoGPT** - Custom-trained chess models (included)
- 🤖 **OpenAI** - GPT-3.5, GPT-4, GPT-4o
- 🎭 **Anthropic** - Claude 3 (Opus, Sonnet, Haiku)
- 🔷 **Google** - Gemini Pro, Gemini Ultra
- 🦙 **DeepSeek** - DeepSeek models
- 🐟 **Stockfish** - Traditional chess engine for baseline comparison

## 🔧 Development

### Working with Submodules

```bash
# Update all submodules to latest
git submodule update --remote

# Make changes in a submodule
cd api  # or web
# ... make your changes ...
git add .
git commit -m "Your changes"
git push origin main

# Update parent repo to reference new submodule commit
cd ..
git add api
git commit -m "Update api submodule"
git push
```

### Adding a New Engine

1. Create engine class in `api/src/engines/my_engine.py`:
```python
from .base import ChessEngine
from core.types import MoveRequest, MoveResponse

class MyEngine(ChessEngine):
    async def get_move(self, request: MoveRequest) -> MoveResponse:
        # Your implementation
        pass
```

2. Register in `api/src/engines/engine_factory.py`
3. Add to frontend in `web/src/components/EngineSelector.tsx`

## 📝 Repository Structure

```
chess_gpt_arena/
├── api/                     [Submodule: chesstral-api]
│   ├── src/
│   │   ├── main.py         # FastAPI app
│   │   ├── engines/        # AI engine implementations
│   │   ├── models/         # NanoGPT checkpoints
│   │   └── core/           # Types and shared logic
│   ├── requirements.txt
│   └── start.sh
│
├── web/                     [Submodule: chesstral-web]
│   ├── src/
│   │   ├── App.tsx         # Main React component
│   │   ├── components/     # UI components
│   │   ├── store/          # Zustand state management
│   │   └── services/       # API client
│   ├── package.json
│   └── vite.config.ts
│
├── start.sh                 # Unified startup script
├── .gitmodules              # Submodule configuration
└── README.md
```

## 🤝 Contributing

Each submodule (`api/` and `web/`) can be developed independently:

- **API Repository**: https://github.com/j-d0g/chesstral-api
- **Web Repository**: https://github.com/j-d0g/chesstral-web

See individual repos for detailed contribution guidelines.

## 📚 Documentation

- **API Documentation**: Visit http://localhost:8000/docs when running
- **Backend README**: See `api/README.md`
- **Frontend README**: See `web/README.md`

## 🎯 Use Cases

- **ML Research**: Study how different models understand chess
- **Model Comparison**: Benchmark various LLMs on chess tasks
- **Training Validation**: Test your custom-trained chess models
- **Education**: Learn about chess AI and LLM capabilities
- **Fun**: Watch AI models battle it out!

## 📄 License

See individual submodules for their respective licenses.

---

**Ready to battle? Start the arena and let the games begin! ♟️**

