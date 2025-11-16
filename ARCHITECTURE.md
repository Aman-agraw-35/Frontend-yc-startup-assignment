# Architecture Documentation

## System Overview

This application is a visual pipeline builder that allows users to create node-based workflows using drag-and-drop functionality. The system validates pipelines to ensure they form valid Directed Acyclic Graphs.

## Architecture Components

### Frontend Architecture

#### Technology Stack
- React 18.2.0
- ReactFlow 11.8.3 (Visual graph editor)
- Zustand 4.4.1 (State management)

#### Component Structure

```
src/
├── App.js                 # Main application component
├── store.js               # Zustand store for global state
├── ui.js                  # ReactFlow canvas component
├── toolbar.js             # Node toolbar component
├── submit.js              # Submit button with API integration
├── draggableNode.js       # Draggable node component
└── nodes/
    ├── BaseNode.js        # Base node abstraction
    ├── inputNode.js       # Input node component
    ├── outputNode.js      # Output node component
    ├── textNode.js        # Text node component
    └── llmNode.js         # LLM node component
```

#### State Management

The application uses Zustand for state management with the following state structure:

```javascript
{
  nodes: [],           // Array of all nodes in the pipeline
  edges: [],           // Array of all edges connecting nodes
  nodeIDs: {},         // Counter for generating unique node IDs
  getNodeID: fn,       // Function to generate new node IDs
  addNode: fn,         // Function to add a new node
  onNodesChange: fn,   // Handler for node changes
  onEdgesChange: fn,   // Handler for edge changes
  onConnect: fn,       // Handler for new connections
  updateNodeField: fn  // Function to update node properties
}
```

#### Data Flow

1. User drags a node from the toolbar onto the canvas
2. `onDrop` event triggers in `ui.js`
3. New node is created with a unique ID via `getNodeID`
4. Node is added to the store via `addNode`
5. ReactFlow automatically re-renders with the new node
6. User configures node properties via input fields
7. Changes are synced to store via `updateNodeField`
8. User connects nodes by dragging between handles
9. Connections are validated and added via `onConnect`

### Backend Architecture

#### Technology Stack
- FastAPI (Web framework)
- Pydantic (Data validation)
- Python 3.8+

#### API Structure

```
backend/
├── main.py              # FastAPI application
└── requirements.txt     # Python dependencies
```

#### API Endpoints

**GET /**
- Health check endpoint
- Returns: `{"Ping": "Pong"}`

**POST /pipelines/parse**
- Analyzes pipeline structure
- Request Body:
  ```json
  {
    "nodes": [
      {
        "id": "string",
        "type": "string",
        "position": {"x": 0, "y": 0},
        "data": {}
      }
    ],
    "edges": [
      {
        "id": "string",
        "source": "string",
        "target": "string",
        "sourceHandle": "string",
        "targetHandle": "string"
      }
    ]
  }
  ```
- Response:
  ```json
  {
    "num_nodes": 0,
    "num_edges": 0,
    "is_dag": true
  }
  ```

#### DAG Detection Algorithm

The backend uses depth-first search with recursion stack tracking to detect cycles:

1. Build an adjacency list representation of the graph
2. Maintain two sets: `visited` and `rec_stack`
3. For each unvisited node, perform DFS
4. If a node is encountered that's in the recursion stack, a cycle exists
5. Return false if cycle found, true otherwise

Time Complexity: O(V + E) where V is vertices and E is edges
Space Complexity: O(V) for the recursion stack

## Node Types

### Input Node
- Purpose: Define pipeline inputs
- Properties:
  - Name (string)
  - Type (Text/File)
- Handles: 1 output (right side)

### Output Node
- Purpose: Define pipeline outputs
- Properties:
  - Name (string)
  - Type (Text/Image)
- Handles: 1 input (left side)

### Text Node
- Purpose: Store static text with variable interpolation
- Properties:
  - Text (string, supports {{variable}} syntax)
- Handles: 1 output (right side)

### LLM Node
- Purpose: Represent an LLM operation
- Properties: None (fixed structure)
- Handles:
  - 2 inputs (left side): System, Prompt
  - 1 output (right side): Response

## Communication Protocol

### Request Flow
1. User clicks Submit button
2. Frontend collects all nodes and edges from Zustand store
3. Data is serialized to JSON
4. POST request sent to `/pipelines/parse`
5. Backend validates request using Pydantic models
6. Backend analyzes graph structure
7. Response sent back with analysis results
8. Frontend displays results in an alert

### CORS Configuration
The backend allows all origins for development purposes. In production, this should be restricted to specific domains.

## Styling System

The application uses inline styles for simplicity with a consistent design system:

- Primary Color: #1C2536
- Border Color: #555
- Background: #f5f5f5
- Node Background: white
- Border Radius: 8px
- Font: System default sans-serif

## Error Handling

### Frontend
- Network errors are caught and displayed via alert
- Invalid connections are prevented by ReactFlow
- Node validation happens on the backend

### Backend
- Pydantic validates all incoming requests
- Invalid data returns 422 Unprocessable Entity
- Server errors return 500 Internal Server Error

## Performance Considerations

1. Zustand provides efficient state updates with minimal re-renders
2. ReactFlow handles virtualization for large graphs
3. Node updates use targeted state mutations
4. Backend DAG check is O(V+E) which scales well

## Security Considerations

1. CORS should be restricted in production
2. Input validation via Pydantic
3. No authentication required for this demo
4. Rate limiting should be added for production use

## Future Enhancements

1. Persistence layer (database)
2. User authentication
3. Pipeline execution engine
4. More node types (conditional, loop, etc.)
5. Export/import functionality
6. Collaborative editing
7. Version control for pipelines
8. Real-time validation feedback

