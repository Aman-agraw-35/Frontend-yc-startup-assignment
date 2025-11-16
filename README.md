# VectorShift Frontend Technical Assessment

A visual pipeline builder using React Flow and FastAPI for creating and validating node-based workflows.

## Tech Stack

### Frontend
- React 18.2.0
- ReactFlow 11.8.3
- Zustand (State Management)

### Backend
- FastAPI
- Python 3.8+
- Pydantic

## Features

- Drag and drop interface for building pipelines
- Multiple node types: Input, Output, Text, and LLM nodes
- Real-time connection validation
- DAG (Directed Acyclic Graph) detection
- Node and edge counting
- Clean and intuitive UI

## Installation and Setup

### Backend Setup

1. Navigate to the backend directory:
```bash
cd backend
```

2. Create a virtual environment:
```bash
python -m venv venv
```

3. Activate the virtual environment:
```bash
source venv/bin/activate
```

4. Install dependencies:
```bash
pip install -r requirements.txt
```

5. Run the backend server:
```bash
uvicorn main:app --reload
```

The backend will be available at `http://localhost:8000`

### Frontend Setup

1. Navigate to the frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

3. Start the development server:
```bash
npm start
```

The frontend will be available at `http://localhost:3000`

## Usage

1. Start both the backend and frontend servers
2. Drag nodes from the toolbar onto the canvas
3. Connect nodes by dragging from output handles to input handles
4. Configure node properties using the input fields
5. Click Submit to analyze the pipeline

The Submit button will display:
- Number of nodes
- Number of edges
- Whether the pipeline forms a valid DAG

## Node Types

### Input Node
- Configurable name and type (Text/File)
- Single output handle

### Output Node
- Configurable name and type (Text/Image)
- Single input handle

### Text Node
- Text input with variable support
- Single output handle

### LLM Node
- Two input handles (System and Prompt)
- Single output handle (Response)

## API Endpoints

### GET /
Health check endpoint

### POST /pipelines/parse
Analyzes the pipeline structure
- Request body: Pipeline JSON with nodes and edges
- Response: Number of nodes, edges, and DAG validation result

