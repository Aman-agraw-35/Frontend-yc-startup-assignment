# API Documentation

Complete documentation for the Pipeline Builder REST API.

## Base URL

```
http://localhost:8000
```

## Authentication

No authentication required for this version.

## Content Type

All requests and responses use `application/json`.

---

## Endpoints

### Health Check

#### GET /

Check if the API is running.

**Request:**
```bash
GET /
```

**Response:**
```json
{
  "Ping": "Pong"
}
```

**Status Codes:**
- `200 OK`: Service is healthy

**Example:**
```bash
curl http://localhost:8000/
```

---

### Parse Pipeline

#### POST /pipelines/parse

Analyze a pipeline structure to count nodes, edges, and validate if it forms a DAG.

**Request:**

**Headers:**
```
Content-Type: application/json
```

**Body:**
```json
{
  "nodes": [
    {
      "id": "string",
      "type": "string",
      "position": {
        "x": 0,
        "y": 0
      },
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

**Response:**
```json
{
  "num_nodes": 0,
  "num_edges": 0,
  "is_dag": true
}
```

**Status Codes:**
- `200 OK`: Pipeline analyzed successfully
- `422 Unprocessable Entity`: Invalid request body

---

## Data Models

### Pipeline

The complete pipeline structure.

**Properties:**
- `nodes` (array): List of Node objects
- `edges` (array): List of Edge objects

**Example:**
```json
{
  "nodes": [...],
  "edges": [...]
}
```

---

### Node

Represents a single node in the pipeline.

**Properties:**
- `id` (string, required): Unique identifier for the node
- `type` (string, required): Type of node (customInput, llm, customOutput, text)
- `position` (object, required): Node position on canvas
  - `x` (number): X coordinate
  - `y` (number): Y coordinate
- `data` (object, required): Node-specific data

**Example:**
```json
{
  "id": "customInput-1",
  "type": "customInput",
  "position": {
    "x": 100,
    "y": 100
  },
  "data": {
    "inputName": "user_input",
    "inputType": "Text"
  }
}
```

**Node Types:**

1. **customInput**
   - `data.inputName`: Name of the input
   - `data.inputType`: Type (Text or File)

2. **customOutput**
   - `data.outputName`: Name of the output
   - `data.outputType`: Type (Text or Image)

3. **text**
   - `data.text`: Text content with optional variables

4. **llm**
   - No specific data fields

---

### Edge

Represents a connection between two nodes.

**Properties:**
- `id` (string, required): Unique identifier for the edge
- `source` (string, required): ID of the source node
- `target` (string, required): ID of the target node
- `sourceHandle` (string, optional): Specific handle on source node
- `targetHandle` (string, optional): Specific handle on target node

**Example:**
```json
{
  "id": "reactflow__edge-customInput-1-customOutput-2",
  "source": "customInput-1",
  "target": "customOutput-2",
  "sourceHandle": "customInput-1-value",
  "targetHandle": "customOutput-2-value"
}
```

---

### PipelineAnalysis

Response from the parse endpoint.

**Properties:**
- `num_nodes` (integer): Total number of nodes
- `num_edges` (integer): Total number of edges
- `is_dag` (boolean): Whether the pipeline is a valid DAG

**Example:**
```json
{
  "num_nodes": 3,
  "num_edges": 2,
  "is_dag": true
}
```

---

## Examples

### Example 1: Simple Pipeline

**Request:**
```bash
curl -X POST http://localhost:8000/pipelines/parse \
  -H "Content-Type: application/json" \
  -d '{
    "nodes": [
      {
        "id": "input-1",
        "type": "customInput",
        "position": {"x": 0, "y": 0},
        "data": {"inputName": "query", "inputType": "Text"}
      },
      {
        "id": "output-1",
        "type": "customOutput",
        "position": {"x": 300, "y": 0},
        "data": {"outputName": "result", "outputType": "Text"}
      }
    ],
    "edges": [
      {
        "id": "e1",
        "source": "input-1",
        "target": "output-1"
      }
    ]
  }'
```

**Response:**
```json
{
  "num_nodes": 2,
  "num_edges": 1,
  "is_dag": true
}
```

---

### Example 2: Pipeline with Cycle

**Request:**
```bash
curl -X POST http://localhost:8000/pipelines/parse \
  -H "Content-Type: application/json" \
  -d '{
    "nodes": [
      {"id": "A", "type": "text", "position": {"x": 0, "y": 0}, "data": {}},
      {"id": "B", "type": "text", "position": {"x": 200, "y": 0}, "data": {}},
      {"id": "C", "type": "text", "position": {"x": 400, "y": 0}, "data": {}}
    ],
    "edges": [
      {"id": "e1", "source": "A", "target": "B"},
      {"id": "e2", "source": "B", "target": "C"},
      {"id": "e3", "source": "C", "target": "A"}
    ]
  }'
```

**Response:**
```json
{
  "num_nodes": 3,
  "num_edges": 3,
  "is_dag": false
}
```

---

### Example 3: Empty Pipeline

**Request:**
```bash
curl -X POST http://localhost:8000/pipelines/parse \
  -H "Content-Type: application/json" \
  -d '{
    "nodes": [],
    "edges": []
  }'
```

**Response:**
```json
{
  "num_nodes": 0,
  "num_edges": 0,
  "is_dag": true
}
```

---

### Example 4: Complex LLM Pipeline

**Request:**
```bash
curl -X POST http://localhost:8000/pipelines/parse \
  -H "Content-Type: application/json" \
  -d '{
    "nodes": [
      {
        "id": "input-1",
        "type": "customInput",
        "position": {"x": 0, "y": 100},
        "data": {"inputName": "question"}
      },
      {
        "id": "text-1",
        "type": "text",
        "position": {"x": 200, "y": 0},
        "data": {"text": "System prompt"}
      },
      {
        "id": "text-2",
        "type": "text",
        "position": {"x": 200, "y": 100},
        "data": {"text": "{{question}}"}
      },
      {
        "id": "llm-1",
        "type": "llm",
        "position": {"x": 400, "y": 50},
        "data": {}
      },
      {
        "id": "output-1",
        "type": "customOutput",
        "position": {"x": 600, "y": 50},
        "data": {"outputName": "answer"}
      }
    ],
    "edges": [
      {"id": "e1", "source": "input-1", "target": "text-2"},
      {"id": "e2", "source": "text-1", "target": "llm-1", "targetHandle": "llm-1-system"},
      {"id": "e3", "source": "text-2", "target": "llm-1", "targetHandle": "llm-1-prompt"},
      {"id": "e4", "source": "llm-1", "target": "output-1", "sourceHandle": "llm-1-response"}
    ]
  }'
```

**Response:**
```json
{
  "num_nodes": 5,
  "num_edges": 4,
  "is_dag": true
}
```

---

## Error Responses

### 422 Unprocessable Entity

Returned when request validation fails.

**Example Response:**
```json
{
  "detail": [
    {
      "loc": ["body", "nodes"],
      "msg": "field required",
      "type": "value_error.missing"
    }
  ]
}
```

**Common Causes:**
- Missing required fields
- Invalid data types
- Malformed JSON

---

### 500 Internal Server Error

Returned when server encounters an unexpected error.

**Example Response:**
```json
{
  "detail": "Internal server error"
}
```

**Common Causes:**
- Backend crash
- Unhandled exception
- Database connection issues (if applicable)

---

## Rate Limiting

Currently no rate limiting is implemented. In production, consider:
- Requests per minute: 60
- Concurrent requests: 10
- Burst allowance: 20

---

## CORS Configuration

Current configuration allows all origins:
```python
allow_origins=["*"]
```

In production, restrict to specific domains:
```python
allow_origins=["https://yourdomain.com"]
```

---

## Algorithm Details

### DAG Detection

The API uses depth-first search with recursion stack tracking:

1. Build adjacency list from edges
2. Initialize visited and recursion stack sets
3. For each unvisited node:
   - Mark as visited and add to recursion stack
   - Recursively visit neighbors
   - If neighbor is in recursion stack, cycle detected
   - Remove from recursion stack after processing
4. Return true if no cycles found

**Time Complexity:** O(V + E)
- V = number of vertices (nodes)
- E = number of edges

**Space Complexity:** O(V)
- Recursion stack depth
- Visited set storage

---

## Best Practices

### Request Optimization
1. Minimize node data size
2. Only send necessary fields
3. Batch requests when possible
4. Cache results when appropriate

### Error Handling
1. Always check status codes
2. Handle 422 errors gracefully
3. Implement retry logic for 500 errors
4. Validate data before sending

### Security
1. Sanitize user input
2. Validate node/edge IDs
3. Limit request size
4. Implement rate limiting in production
5. Use HTTPS in production

---

## Testing the API

### Using curl

```bash
curl -X POST http://localhost:8000/pipelines/parse \
  -H "Content-Type: application/json" \
  -d @pipeline.json
```

### Using Python

```python
import requests

pipeline = {
    "nodes": [...],
    "edges": [...]
}

response = requests.post(
    "http://localhost:8000/pipelines/parse",
    json=pipeline
)

print(response.json())
```

### Using JavaScript

```javascript
const pipeline = {
  nodes: [...],
  edges: [...]
};

fetch('http://localhost:8000/pipelines/parse', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
  },
  body: JSON.stringify(pipeline),
})
  .then(response => response.json())
  .then(data => console.log(data));
```

---

## API Versioning

Current version: 1.0

Future versions will be accessible via:
```
/v2/pipelines/parse
```

---

## Support

For API issues:
1. Check API documentation
2. Verify request format
3. Test with curl examples
4. Check backend logs
5. Review TROUBLESHOOTING.md

---

## Changelog

### Version 1.0 (Current)
- Initial release
- Health check endpoint
- Pipeline parse endpoint
- DAG validation
- Node and edge counting

---

## Future Enhancements

Planned features:
1. Pipeline execution
2. Real-time validation
3. Pipeline storage
4. User authentication
5. Pipeline versioning
6. Analytics endpoints
7. Webhook support
8. GraphQL API option

