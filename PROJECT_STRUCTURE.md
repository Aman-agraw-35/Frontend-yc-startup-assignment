# Project Structure

Complete directory structure and file descriptions for the Pipeline Builder application.

---

## Directory Tree

```
frontend_technical_assessment/
│
├── backend/
│   ├── main.py                      # FastAPI application with endpoints
│   ├── requirements.txt             # Python dependencies
│   └── venv/                        # Virtual environment (created on setup)
│
├── frontend/
│   ├── public/
│   │   ├── favicon.ico              # App icon
│   │   ├── index.html               # HTML entry point
│   │   ├── logo192.png              # Logo (small)
│   │   ├── logo512.png              # Logo (large)
│   │   ├── manifest.json            # PWA manifest
│   │   └── robots.txt               # SEO robots file
│   │
│   ├── src/
│   │   ├── nodes/
│   │   │   ├── BaseNode.js          # Base node abstraction component
│   │   │   ├── inputNode.js         # Input node component
│   │   │   ├── llmNode.js           # LLM node component
│   │   │   ├── outputNode.js        # Output node component
│   │   │   └── textNode.js          # Text node component
│   │   │
│   │   ├── App.js                   # Main application component
│   │   ├── draggableNode.js         # Draggable node toolbar component
│   │   ├── index.css                # Global styles
│   │   ├── index.js                 # React entry point
│   │   ├── store.js                 # Zustand state management
│   │   ├── submit.js                # Submit button with API integration
│   │   ├── toolbar.js               # Node toolbar component
│   │   └── ui.js                    # ReactFlow canvas component
│   │
│   ├── node_modules/                # Node dependencies (created on install)
│   ├── package-lock.json            # Locked dependency versions
│   ├── package.json                 # Node dependencies and scripts
│   └── README.md                    # Frontend-specific readme
│
├── .gitignore                       # Git ignore patterns
├── API.md                           # API documentation
├── ARCHITECTURE.md                  # System architecture documentation
├── EXAMPLES.md                      # Pipeline examples and use cases
├── PROJECT_STRUCTURE.md             # This file
├── QUICKSTART.md                    # Quick start guide
├── README.md                        # Main project documentation
├── SUMMARY.md                       # Project summary and completion report
├── TESTING.md                       # Testing procedures and guide
├── TROUBLESHOOTING.md               # Troubleshooting common issues
└── start.sh                         # Automated startup script
```

---

## File Descriptions

### Root Directory

#### Documentation Files

**README.md**
- Main project documentation
- Installation instructions
- Usage guide
- Tech stack overview

**QUICKSTART.md**
- 5-minute getting started guide
- Minimal setup instructions
- Quick test procedures
- Common commands reference

**ARCHITECTURE.md**
- Detailed system architecture
- Component descriptions
- Data flow diagrams
- Algorithm explanations
- Design decisions

**API.md**
- Complete API reference
- Endpoint documentation
- Request/response examples
- Error handling
- Testing instructions

**TESTING.md**
- Comprehensive testing guide
- Manual test procedures
- Automated test setup
- Test cases and scenarios
- Performance testing

**EXAMPLES.md**
- Sample pipelines
- Use case demonstrations
- Step-by-step tutorials
- Variable interpolation examples
- Common patterns

**TROUBLESHOOTING.md**
- Common issues and solutions
- Installation problems
- Runtime errors
- Debugging tips
- Emergency procedures

**SUMMARY.md**
- Project completion report
- Features implemented
- Code metrics
- Assessment requirements checklist
- Future enhancements

**PROJECT_STRUCTURE.md**
- This file
- Directory tree
- File descriptions
- Module purposes

#### Configuration Files

**.gitignore**
```
Purpose: Specify files to exclude from version control
Contents:
  - node_modules/
  - venv/
  - build files
  - IDE configs
  - log files
```

**start.sh**
```bash
Purpose: Automated setup and startup script
Features:
  - Port checking
  - Virtual environment setup
  - Dependency installation
  - Concurrent server startup
  - Graceful shutdown handling
```

---

### Backend Directory

#### Core Files

**main.py**
```python
Purpose: FastAPI application and business logic
Components:
  - FastAPI app initialization
  - CORS middleware
  - Health check endpoint
  - Pipeline parse endpoint
  - Pydantic data models
  - DAG detection algorithm

Key Functions:
  - parse_pipeline(): Analyze pipeline structure
  - check_dag(): Validate DAG and detect cycles

Endpoints:
  - GET /: Health check
  - POST /pipelines/parse: Parse and validate pipeline
```

**requirements.txt**
```
Purpose: Python package dependencies
Packages:
  - fastapi: Web framework
  - uvicorn: ASGI server
  - pydantic: Data validation
```

#### Generated Directories

**venv/** (created on setup)
```
Purpose: Python virtual environment
Contents: Python interpreter and installed packages
```

**__pycache__/** (created at runtime)
```
Purpose: Python bytecode cache
Ignored in .gitignore
```

---

### Frontend Directory

#### Public Directory

**index.html**
```html
Purpose: HTML entry point
Features:
  - Root div for React
  - Meta tags
  - Title
  - Icon references
```

**favicon.ico, logo192.png, logo512.png**
```
Purpose: Application icons
Usage: Browser tabs, PWA, bookmarks
```

**manifest.json**
```json
Purpose: Progressive Web App configuration
Contents: App metadata, icons, theme
```

**robots.txt**
```
Purpose: Search engine crawling instructions
```

#### Source Directory (src/)

##### Main Components

**index.js**
```javascript
Purpose: React application entry point
Responsibilities:
  - Render root component
  - Initialize React
  - Import global styles
```

**App.js**
```javascript
Purpose: Main application container
Components:
  - PipelineToolbar
  - PipelineUI
  - SubmitButton

Structure: Simple composition of main features
```

**index.css**
```css
Purpose: Global styles
Contents:
  - Body styles
  - Font definitions
  - Background colors
  - Box-sizing reset
```

##### State Management

**store.js**
```javascript
Purpose: Zustand global state store

State:
  - nodes: Array of all pipeline nodes
  - edges: Array of all connections
  - nodeIDs: Counter for unique IDs

Actions:
  - getNodeID: Generate unique node ID
  - addNode: Add new node to pipeline
  - onNodesChange: Handle node updates
  - onEdgesChange: Handle edge updates
  - onConnect: Create new connection
  - updateNodeField: Update node properties

Integration: Used by all components needing state
```

##### UI Components

**ui.js**
```javascript
Purpose: ReactFlow canvas wrapper

Features:
  - Drag and drop handling
  - Node positioning
  - Edge creation
  - Canvas controls
  - MiniMap
  - Grid background

Hooks:
  - useState: ReactFlow instance
  - useRef: Canvas wrapper
  - useCallback: Event handlers
  - useStore: Global state access
```

**toolbar.js**
```javascript
Purpose: Node selection toolbar

Features:
  - Displays available nodes
  - Styled header
  - Draggable node components

Nodes Available:
  - Input
  - LLM
  - Output
  - Text
```

**draggableNode.js**
```javascript
Purpose: Individual draggable node button

Features:
  - Drag start handler
  - Drag end handler
  - Visual feedback
  - Data transfer setup

Props:
  - type: Node type identifier
  - label: Display text
```

**submit.js**
```javascript
Purpose: Pipeline submission button

Features:
  - Collects pipeline data
  - Sends to backend API
  - Displays results
  - Error handling

API Integration:
  - POST to /pipelines/parse
  - JSON serialization
  - Result display via alert
```

##### Node Components

**nodes/BaseNode.js**
```javascript
Purpose: Reusable base node component

Features:
  - Common node structure
  - Handle placement
  - Consistent styling
  - Title rendering
  - Children support

Props:
  - id: Unique identifier
  - title: Node title
  - children: Custom content
  - handles: Array of handle configs
```

**nodes/inputNode.js**
```javascript
Purpose: Input node component

Features:
  - Name configuration
  - Type selection (Text/File)
  - Single output handle
  - Store integration

Props:
  - id: Node ID
  - data: Node data

State:
  - currName: Input name
  - inputType: Input type
```

**nodes/outputNode.js**
```javascript
Purpose: Output node component

Features:
  - Name configuration
  - Type selection (Text/Image)
  - Single input handle
  - Store integration

Props:
  - id: Node ID
  - data: Node data

State:
  - currName: Output name
  - outputType: Output type
```

**nodes/textNode.js**
```javascript
Purpose: Text node component

Features:
  - Text input (textarea)
  - Variable interpolation support
  - Single output handle
  - Store integration

Props:
  - id: Node ID
  - data: Node data

State:
  - currText: Text content
```

**nodes/llmNode.js**
```javascript
Purpose: LLM node component

Features:
  - Two input handles (System, Prompt)
  - One output handle (Response)
  - Fixed structure
  - Visual labels

Props:
  - id: Node ID
  - data: Node data (unused)
```

#### Configuration Files

**package.json**
```json
Purpose: Node.js project configuration

Contents:
  - Project metadata
  - Dependencies
  - Scripts
  - Build configuration

Key Dependencies:
  - react: UI framework
  - reactflow: Graph editor
  - zustand: State management

Scripts:
  - start: Development server
  - build: Production build
  - test: Run tests
```

**package-lock.json**
```json
Purpose: Locked dependency versions
Generated: Automatically by npm
```

**README.md**
```
Purpose: Frontend-specific documentation
Contents: Create React App default readme
```

#### Generated Directories

**node_modules/** (created on install)
```
Purpose: Node.js package dependencies
Size: Large (100+ MB)
Ignored: In .gitignore
```

**build/** (created on build)
```
Purpose: Production build output
Contents: Optimized static files
Ignored: In .gitignore
```

---

## Module Dependencies

### Frontend Dependencies

```
App.js
  ├── toolbar.js
  │     └── draggableNode.js
  ├── ui.js
  │     ├── store.js
  │     └── nodes/
  │           ├── inputNode.js → store.js
  │           ├── outputNode.js → store.js
  │           ├── textNode.js → store.js
  │           └── llmNode.js
  └── submit.js
        └── store.js

index.js
  ├── App.js
  └── index.css
```

### Backend Dependencies

```
main.py
  ├── fastapi
  ├── pydantic
  └── uvicorn (runtime)
```

---

## Data Flow

### Node Creation Flow
```
1. toolbar.js renders draggableNode.js
2. User drags node onto canvas
3. ui.js handles onDrop event
4. store.js.getNodeID() generates unique ID
5. store.js.addNode() adds to state
6. ReactFlow re-renders with new node
7. Node component (e.g., inputNode.js) renders
```

### Node Configuration Flow
```
1. User types in node input field
2. Node's useState updates local state
3. useEffect triggers with new value
4. store.js.updateNodeField() called
5. Store updates node data
6. React re-renders if needed
```

### Connection Flow
```
1. User drags from output handle
2. User drops on input handle
3. ReactFlow validates connection
4. ui.js.onConnect() called
5. store.js adds edge with addEdge()
6. Edge renders with animation
```

### Submission Flow
```
1. User clicks Submit button
2. submit.js.handleSubmit() executes
3. store.js provides nodes and edges
4. Data serialized to JSON
5. fetch() POSTs to backend
6. Backend processes in main.py
7. Response sent back
8. Alert displays results
```

---

## Build Artifacts

### Development
- Backend: Python bytecode (__pycache__)
- Frontend: Hot reload cache (.cache)

### Production
- Frontend: Optimized bundle (build/)
- Backend: No build needed (interpreted)

---

## External Dependencies

### Frontend (npm)
```
Production:
  - react
  - react-dom
  - reactflow
  - zustand
  - web-vitals

Development:
  - react-scripts
  - testing-library packages
```

### Backend (pip)
```
Production:
  - fastapi
  - uvicorn
  - pydantic

Development:
  - pytest (optional)
```

---

## File Size Estimates

```
backend/
  main.py              ~3 KB
  requirements.txt     ~100 B

frontend/src/
  App.js               ~500 B
  store.js             ~2 KB
  ui.js                ~4 KB
  toolbar.js           ~800 B
  submit.js            ~2 KB
  draggableNode.js     ~1 KB
  nodes/
    inputNode.js       ~2 KB
    outputNode.js      ~2 KB
    textNode.js        ~2 KB
    llmNode.js         ~1.5 KB
    BaseNode.js        ~1 KB

Documentation/
  Total                ~50 KB

Dependencies/
  node_modules/        ~200 MB
  venv/               ~50 MB
```

---

## Port Usage

```
Frontend:  3000 (development)
Backend:   8000 (development)
```

---

## Environment Variables

Currently no environment variables required.

For production, consider:
```
BACKEND_URL=https://api.yourdomain.com
FRONTEND_URL=https://yourdomain.com
DATABASE_URL=postgresql://...
SECRET_KEY=...
```

---

## Deployment Structure

### Development
```
Local machine:
  - Backend on localhost:8000
  - Frontend on localhost:3000
  - Hot reload enabled
```

### Production (Recommended)
```
Frontend:
  - Build: npm run build
  - Serve: Static hosting (Netlify, Vercel)
  - CDN: Cloudflare, AWS CloudFront

Backend:
  - Server: Docker container
  - Platform: AWS, Heroku, DigitalOcean
  - Database: PostgreSQL
  - Reverse Proxy: Nginx
```

---

## Version Control

### Tracked Files
- All source code
- Documentation
- Configuration files
- Scripts

### Ignored Files (see .gitignore)
- node_modules/
- venv/
- build/
- __pycache__/
- .DS_Store
- *.log

---

## Key Interfaces

### Frontend → Backend
```
POST /pipelines/parse
Request: {nodes: [], edges: []}
Response: {num_nodes, num_edges, is_dag}
```

### Component → Store
```
useStore((state) => state.nodes)
useStore((state) => state.addNode)
```

### Node → Store
```
updateNodeField(id, field, value)
```

---

## Summary

This project follows a clean, modular structure with:
- Clear separation of concerns
- Logical file organization
- Comprehensive documentation
- Easy navigation and maintenance
- Standard conventions
- Scalable architecture

