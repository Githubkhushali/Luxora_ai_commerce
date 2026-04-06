#!/bin/bash

# Luxora Project Setup and Execution Script for macOS (Apple Silicon Compatible)

echo "=================================="
echo " Starting Luxora setup script..."
echo "=================================="

# Stop any dangling services on ports 8080, 5175, 8000
echo "Cleaning up ports..."
lsof -ti:8080 | xargs kill -9 2>/dev/null
lsof -ti:5175 | xargs kill -9 2>/dev/null
lsof -ti:8000 | xargs kill -9 2>/dev/null

# 1. Start the Java Backend (Spring Boot)
echo -e "\n---> Preparing Backend (Spring Boot)..."
cd backend/luxora-backend
chmod +x mvnw
echo "Starting Spring Boot on port 8080..."
./mvnw spring-boot:run &
BACKEND_PID=$!
cd ../../

# 2. Start the Python AI Service / Login Server
echo -e "\n---> Preparing AI Service (FastAPI)..."
cd ai-service
# Activate the virtual environment
source venv/bin/activate
echo "Starting FastAPI on port 8000..."
python3 main.py &
AI_PID=$!
cd ..

# 3. Start the Frontend (React)
echo -e "\n---> Preparing Frontend (React/Vite)..."
cd frontend/luxora-dashboard
echo "Installing NPM dependencies..."
npm install
echo "Starting Vite dashboard on port 5175..."
npm run dev &
FRONTEND_PID=$!
cd ../..

echo -e "\n=================================="
echo "✅ All 3 services are starting up!"
echo "Backend API:    http://localhost:8080"
echo "AI Service API: http://localhost:8000"
echo "Website (UI):   http://localhost:5175"
echo "=================================="
echo "IMPORTANT: Go to http://localhost:5175 in your browser to see the website!"
echo "Do NOT go to localhost:8080 in your browser (that is the API and will show a Whitelabel error)"
echo "Press [CTRL+C] to stop everything."

wait $FRONTEND_PID $BACKEND_PID $AI_PID
