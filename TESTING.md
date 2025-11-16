# Testing Guide

## Manual Testing Procedures

### Setup Verification

1. Verify backend is running:
```bash
curl http://localhost:8000/
```
Expected response: `{"Ping":"Pong"}`

2. Verify frontend is running:
Open browser to `http://localhost:3000`

### Test Cases

#### Test 1: Basic Node Creation
**Steps:**
1. Open the application
2. Drag an Input node onto the canvas
3. Drag an Output node onto the canvas

**Expected Result:**
- Both nodes appear on the canvas
- Nodes are movable
- Nodes display default properties

**Pass Criteria:**
- Nodes render correctly
- No console errors
- Smooth drag and drop experience

#### Test 2: Node Configuration
**Steps:**
1. Create an Input node
2. Click on the name field
3. Type "user_input"
4. Change type from Text to File

**Expected Result:**
- Name updates to "user_input"
- Type dropdown shows "File"
- Changes persist when clicking elsewhere

**Pass Criteria:**
- Input fields are editable
- Changes save correctly
- UI updates immediately

#### Test 3: Node Connection
**Steps:**
1. Create a Text node
2. Create an Output node
3. Drag from Text node's output handle to Output node's input handle

**Expected Result:**
- Connection line appears
- Animated arrow shows direction
- Connection is smooth

**Pass Criteria:**
- Edge renders with animation
- Arrow marker visible
- No console errors

#### Test 4: Valid DAG
**Steps:**
1. Create: Input → Text → Output (linear flow)
2. Click Submit button

**Expected Result:**
- Alert shows:
  - Nodes: 3
  - Edges: 2
  - Is DAG: true

**Pass Criteria:**
- Correct node count
- Correct edge count
- DAG validation passes

#### Test 5: Cycle Detection
**Steps:**
1. Create three nodes: A, B, C
2. Connect A → B
3. Connect B → C
4. Connect C → A (creates cycle)
5. Click Submit

**Expected Result:**
- Alert shows:
  - Nodes: 3
  - Edges: 3
  - Is DAG: false

**Pass Criteria:**
- Cycle detected correctly
- is_dag returns false

#### Test 6: LLM Node Connections
**Steps:**
1. Create two Text nodes
2. Create one LLM node
3. Connect first Text to LLM's System handle
4. Connect second Text to LLM's Prompt handle

**Expected Result:**
- Both connections work
- Handles are clearly distinguishable
- Connections animate correctly

**Pass Criteria:**
- Multiple inputs supported
- Correct handle targeting
- Visual clarity maintained

#### Test 7: Node Deletion
**Steps:**
1. Create several nodes with connections
2. Select a node
3. Press Delete or Backspace

**Expected Result:**
- Node is removed
- Connected edges are removed
- Other nodes remain intact

**Pass Criteria:**
- Clean deletion
- No orphaned edges
- State updates correctly

#### Test 8: Empty Pipeline Submission
**Steps:**
1. Load application with no nodes
2. Click Submit

**Expected Result:**
- Alert shows:
  - Nodes: 0
  - Edges: 0
  - Is DAG: true

**Pass Criteria:**
- Empty pipeline handled gracefully
- No errors thrown
- Correct response

#### Test 9: Complex Pipeline
**Steps:**
1. Create pipeline:
   - 2 Input nodes
   - 2 Text nodes
   - 1 LLM node
   - 2 Output nodes
2. Connect in a valid DAG structure
3. Submit

**Expected Result:**
- Correct count of nodes (7)
- Correct count of edges
- is_dag: true if no cycles

**Pass Criteria:**
- All nodes counted
- All edges counted
- DAG validation accurate

#### Test 10: Backend Error Handling
**Steps:**
1. Stop the backend server
2. Create a simple pipeline
3. Click Submit

**Expected Result:**
- Alert displays error message
- "Make sure backend is running" message shown
- No application crash

**Pass Criteria:**
- Graceful error handling
- User-friendly error message
- Application remains functional

### Browser Compatibility Testing

Test on the following browsers:
- Chrome (latest)
- Firefox (latest)
- Safari (latest)
- Edge (latest)

**Expected Result:**
All functionality works consistently across browsers.

### Responsive Design Testing

Test at the following viewport sizes:
- Desktop: 1920x1080
- Laptop: 1366x768
- Tablet: 768x1024
- Mobile: 375x667

**Expected Result:**
- Layout adjusts appropriately
- Nodes remain draggable
- UI elements remain accessible

### Performance Testing

#### Test 1: Many Nodes
**Steps:**
1. Create 50+ nodes
2. Connect them in various ways
3. Test drag performance
4. Submit pipeline

**Expected Result:**
- Smooth performance
- No lag in interactions
- Submit processes quickly

#### Test 2: Rapid Node Creation
**Steps:**
1. Quickly drag 10 nodes onto canvas
2. Verify all render correctly

**Expected Result:**
- All nodes appear
- No duplicate IDs
- State updates correctly

### Edge Cases

#### Empty Node Data
- Create nodes without configuring
- Submit should still work

#### Duplicate Connections
- Try connecting same nodes multiple times
- ReactFlow should prevent duplicates

#### Self-Connection
- Try connecting a node to itself
- Should be prevented or handled

#### Disconnected Subgraphs
- Create two separate groups of connected nodes
- Submit should count all nodes and edges
- Should still be a valid DAG

### Regression Testing Checklist

After any code changes, verify:
- [ ] Nodes can be created
- [ ] Nodes can be connected
- [ ] Nodes can be configured
- [ ] Submit button works
- [ ] DAG detection works
- [ ] Error handling works
- [ ] UI renders correctly
- [ ] No console errors

## API Testing

### Using curl

Test the parse endpoint:
```bash
curl -X POST http://localhost:8000/pipelines/parse \
  -H "Content-Type: application/json" \
  -d '{
    "nodes": [
      {"id": "1", "type": "input", "position": {"x": 0, "y": 0}, "data": {}},
      {"id": "2", "type": "output", "position": {"x": 200, "y": 0}, "data": {}}
    ],
    "edges": [
      {"id": "e1-2", "source": "1", "target": "2"}
    ]
  }'
```

Expected response:
```json
{
  "num_nodes": 2,
  "num_edges": 1,
  "is_dag": true
}
```

### Test Invalid Input
```bash
curl -X POST http://localhost:8000/pipelines/parse \
  -H "Content-Type: application/json" \
  -d '{}'
```

Expected: 422 Unprocessable Entity

## Automated Testing Setup

### Frontend Unit Tests
```bash
cd frontend
npm test
```

### Backend Tests
Create `backend/test_main.py`:
```python
from fastapi.testclient import TestClient
from main import app

client = TestClient(app)

def test_health_check():
    response = client.get("/")
    assert response.status_code == 200
    assert response.json() == {"Ping": "Pong"}

def test_valid_dag():
    pipeline = {
        "nodes": [
            {"id": "1", "type": "input", "position": {"x": 0, "y": 0}, "data": {}},
            {"id": "2", "type": "output", "position": {"x": 200, "y": 0}, "data": {}}
        ],
        "edges": [
            {"id": "e1", "source": "1", "target": "2"}
        ]
    }
    response = client.post("/pipelines/parse", json=pipeline)
    assert response.status_code == 200
    data = response.json()
    assert data["num_nodes"] == 2
    assert data["num_edges"] == 1
    assert data["is_dag"] == True

def test_cycle_detection():
    pipeline = {
        "nodes": [
            {"id": "1", "type": "input", "position": {"x": 0, "y": 0}, "data": {}},
            {"id": "2", "type": "output", "position": {"x": 200, "y": 0}, "data": {}}
        ],
        "edges": [
            {"id": "e1", "source": "1", "target": "2"},
            {"id": "e2", "source": "2", "target": "1"}
        ]
    }
    response = client.post("/pipelines/parse", json=pipeline)
    assert response.status_code == 200
    data = response.json()
    assert data["is_dag"] == False
```

Run tests:
```bash
cd backend
source venv/bin/activate
pip install pytest
pytest test_main.py
```

## Bug Reporting

When reporting bugs, include:
1. Steps to reproduce
2. Expected behavior
3. Actual behavior
4. Browser and version
5. Console errors (if any)
6. Screenshots (if applicable)

## Known Issues

1. None at this time

## Testing Metrics

Target metrics:
- All manual tests pass: 100%
- Code coverage: > 80%
- Performance: < 100ms for pipeline submission
- Browser compatibility: All major browsers
- Zero critical bugs

