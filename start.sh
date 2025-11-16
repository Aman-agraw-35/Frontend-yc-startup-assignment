#!/bin/bash

echo "Starting VectorShift Pipeline Builder..."
echo ""

check_port() {
    if lsof -Pi :$1 -sTCP:LISTEN -t >/dev/null ; then
        echo "Port $1 is already in use. Please free the port and try again."
        return 1
    fi
    return 0
}

check_port 8000 || exit 1
check_port 3000 || exit 1

echo "Step 1: Setting up Backend..."
cd backend

if [ ! -d "venv" ]; then
    echo "Creating virtual environment..."
    python3 -m venv venv
fi

source venv/bin/activate

echo "Installing backend dependencies..."
pip install -q -r requirements.txt

echo "Starting backend server on http://localhost:8000"
uvicorn main:app --reload &
BACKEND_PID=$!

cd ..

echo ""

echo "Step 2: Setting up Frontend..."
cd frontend

if [ ! -d "node_modules" ]; then
    echo "Installing frontend dependencies..."
    npm install
fi

echo "Starting frontend server on http://localhost:3000"
npm start &
FRONTEND_PID=$!

echo ""
echo "=========================================="
echo "Backend running on: http://localhost:8000"
echo "Frontend running on: http://localhost:3000"
echo "=========================================="
echo ""
echo "Press Ctrl+C to stop both servers"

trap "kill $BACKEND_PID $FRONTEND_PID; exit" INT

wait

