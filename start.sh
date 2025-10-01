#!/bin/bash

# Chess GPT Arena - Start Both Servers

echo "♟️  Starting Chess GPT Arena"
echo "======================================"

# Function to check if port is in use
check_port() {
    lsof -i :$1 >/dev/null 2>&1
}

# Kill existing processes
echo "🧹 Cleaning up existing processes..."
pkill -f "uvicorn main:app" 2>/dev/null || true
pkill -f "vite" 2>/dev/null || true
sleep 2

# Check if submodules are initialized
if [ ! -f "api/src/main.py" ] || [ ! -f "web/src/App.tsx" ]; then
    echo "⚠️  Submodules not initialized!"
    echo "📥 Initializing submodules..."
    git submodule update --init --recursive
fi

# Start Backend
echo "🔧 Starting Backend (FastAPI)..."
cd api
if [ -d ".venv" ]; then
    source .venv/bin/activate
fi
cd src
uvicorn main:app --host 0.0.0.0 --port 8000 --reload &
BACKEND_PID=$!
cd ../..

# Wait for backend to start
echo "⏳ Waiting for backend to start..."
for i in {1..10}; do
    if check_port 8000; then
        echo "✅ Backend started successfully on port 8000"
        break
    fi
    if [ $i -eq 10 ]; then
        echo "❌ Backend failed to start"
        exit 1
    fi
    sleep 1
done

# Start Frontend
echo "🎨 Starting Frontend (React + Vite)..."
cd web
npm run dev &
FRONTEND_PID=$!
cd ..

# Wait for frontend to start
echo "⏳ Waiting for frontend to start..."
for i in {1..15}; do
    if check_port 3000; then
        echo "✅ Frontend started successfully on port 3000"
        break
    fi
    if [ $i -eq 15 ]; then
        echo "❌ Frontend failed to start"
        kill $BACKEND_PID 2>/dev/null
        exit 1
    fi
    sleep 1
done

echo ""
echo "🎉 Chess GPT Arena is now running!"
echo "======================================"
echo "🎮 Chess Arena:   http://localhost:3000"
echo "📚 API Docs:      http://localhost:8000/docs"
echo "🔍 Health Check:  http://localhost:8000/api/health"
echo ""
echo "🤖 Available Engines:"
echo "   🧠 NanoGPT (custom-trained models)"
echo "   🤖 OpenAI GPT (requires API key)"
echo "   🎭 Claude (requires API key)"
echo "   🔷 Gemini (requires API key)"
echo "   🦙 DeepSeek (requires API key)"
echo "   🐟 Stockfish (requires installation)"
echo ""
echo "🔑 To configure API keys:"
echo "   cd api && echo 'OPENAI_API_KEY=your_key' >> .env"
echo ""
echo "🛑 Press Ctrl+C to stop both servers"
echo ""

# Wait for user interrupt
trap "echo ''; echo '🛑 Stopping servers...'; kill $BACKEND_PID $FRONTEND_PID 2>/dev/null; exit 0" INT

# Keep script running
wait

