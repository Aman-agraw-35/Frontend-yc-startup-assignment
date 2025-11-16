# Troubleshooting Guide

## Installation Issues

### Backend Issues

#### Problem: pip install fails
**Symptoms:**
- Error messages during `pip install -r requirements.txt`
- Packages not installing correctly

**Solutions:**
1. Ensure Python 3.8+ is installed:
```bash
python --version
```

2. Upgrade pip:
```bash
pip install --upgrade pip
```

3. Try installing packages individually:
```bash
pip install fastapi
pip install uvicorn
pip install pydantic
```

4. Check if you're in the virtual environment:
```bash
which python
```
Should show path to venv/bin/python

---

#### Problem: Virtual environment not activating
**Symptoms:**
- `source venv/bin/activate` doesn't work
- Commands run against system Python

**Solutions:**
1. Ensure venv module is installed:
```bash
python -m venv --help
```

2. Delete and recreate venv:
```bash
rm -rf venv
python3 -m venv venv
source venv/bin/activate
```

3. On Windows, use:
```bash
venv\Scripts\activate
```

---

#### Problem: Port 8000 already in use
**Symptoms:**
- Error: "Address already in use"
- Backend won't start

**Solutions:**
1. Find and kill the process:
```bash
lsof -ti:8000 | xargs kill -9
```

2. Or use a different port:
```bash
uvicorn main:app --reload --port 8001
```

Then update frontend submit.js to use port 8001.

---

### Frontend Issues

#### Problem: npm install fails
**Symptoms:**
- Errors during package installation
- Missing dependencies

**Solutions:**
1. Clear npm cache:
```bash
npm cache clean --force
```

2. Delete node_modules and package-lock.json:
```bash
rm -rf node_modules package-lock.json
npm install
```

3. Try with different registry:
```bash
npm install --registry https://registry.npmjs.org/
```

4. Check Node.js version:
```bash
node --version
```
Should be 14+

---

#### Problem: Port 3000 already in use
**Symptoms:**
- Error: "Port 3000 is already in use"
- Frontend won't start

**Solutions:**
1. Kill process on port 3000:
```bash
lsof -ti:3000 | xargs kill -9
```

2. Or set a different port:
```bash
PORT=3001 npm start
```

---

## Runtime Issues

### Backend Runtime Issues

#### Problem: CORS errors in browser console
**Symptoms:**
- "Access-Control-Allow-Origin" errors
- Requests blocked by browser

**Solutions:**
1. Verify CORS middleware in backend:
```python
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)
```

2. Restart backend server

3. Clear browser cache

---

#### Problem: 422 Unprocessable Entity errors
**Symptoms:**
- POST requests fail
- Validation errors in response

**Solutions:**
1. Check request payload format
2. Ensure all required fields are present
3. Verify data types match Pydantic models
4. Check backend logs for detailed error

---

#### Problem: Backend crashes on submit
**Symptoms:**
- Server stops responding
- Connection refused errors

**Solutions:**
1. Check backend terminal for error messages
2. Verify Python dependencies are installed
3. Test endpoint with curl:
```bash
curl -X POST http://localhost:8000/pipelines/parse \
  -H "Content-Type: application/json" \
  -d '{"nodes": [], "edges": []}'
```

4. Restart backend with verbose logging:
```bash
uvicorn main:app --reload --log-level debug
```

---

### Frontend Runtime Issues

#### Problem: Nodes not appearing
**Symptoms:**
- Drag and drop doesn't work
- Canvas remains empty

**Solutions:**
1. Check browser console for errors
2. Verify ReactFlow is loaded:
```javascript
import ReactFlow from 'reactflow';
```

3. Clear browser cache
4. Check if store is updating:
   - Open React DevTools
   - Inspect Zustand store state

---

#### Problem: Can't connect nodes
**Symptoms:**
- Handles don't respond
- Connections don't appear

**Solutions:**
1. Verify handles have correct IDs
2. Check if onConnect is defined
3. Look for console errors
4. Ensure handles are visible:
```css
.react-flow__handle {
  width: 10px;
  height: 10px;
}
```

---

#### Problem: Submit button does nothing
**Symptoms:**
- Click has no effect
- No network request

**Solutions:**
1. Check browser console for errors
2. Verify backend is running:
```bash
curl http://localhost:8000/
```

3. Check if fetch is blocked by browser
4. Verify onClick handler is attached
5. Test with simple alert:
```javascript
onClick={() => alert('Button clicked')}
```

---

#### Problem: Infinite re-renders
**Symptoms:**
- Browser freezes
- Console floods with errors
- Memory usage spikes

**Solutions:**
1. Check useEffect dependencies
2. Ensure updateNodeField isn't causing loops
3. Add dependency arrays to all useEffect calls
4. Verify Zustand store updates don't trigger infinite loops

---

#### Problem: Node data not saving
**Symptoms:**
- Input changes don't persist
- Submit shows old data

**Solutions:**
1. Verify updateNodeField is called:
```javascript
useEffect(() => {
  updateNodeField(id, 'fieldName', value);
}, [value, id, updateNodeField]);
```

2. Check if store is updating:
   - Use React DevTools
   - Log store state before submit

3. Ensure node IDs are unique

---

## Browser-Specific Issues

### Chrome
**Problem:** DevTools shows CORS errors
**Solution:** Use --disable-web-security flag (development only)

### Firefox
**Problem:** Drag and drop feels laggy
**Solution:** Disable smooth scrolling in preferences

### Safari
**Problem:** Handle positioning off
**Solution:** Add explicit positioning styles

---

## Performance Issues

#### Problem: Slow rendering with many nodes
**Symptoms:**
- Lag when dragging
- Slow screen updates

**Solutions:**
1. Reduce node count for testing
2. Use ReactFlow's virtualization
3. Simplify node rendering
4. Disable animations temporarily

---

#### Problem: Memory leaks
**Symptoms:**
- Browser slows over time
- High memory usage

**Solutions:**
1. Check for proper cleanup in useEffect
2. Verify event listeners are removed
3. Use React Profiler to identify issues
4. Restart browser periodically

---

## Network Issues

#### Problem: Request timeout
**Symptoms:**
- Submit takes too long
- Eventually fails

**Solutions:**
1. Check network connection
2. Verify backend is responding:
```bash
curl -w "@curl-format.txt" http://localhost:8000/
```

3. Reduce pipeline complexity
4. Add timeout to fetch:
```javascript
const controller = new AbortController();
const timeout = setTimeout(() => controller.abort(), 5000);
fetch(url, { signal: controller.signal })
```

---

#### Problem: 502 Bad Gateway
**Symptoms:**
- Backend returns 502
- Proxy errors

**Solutions:**
1. Restart backend
2. Check if uvicorn is running
3. Verify port configuration
4. Check for proxy configuration issues

---

## Data Issues

#### Problem: DAG detection incorrect
**Symptoms:**
- Valid DAG shows as false
- Cycle not detected

**Solutions:**
1. Verify edge data is correct
2. Check source and target IDs match node IDs
3. Test with simple pipeline first
4. Add logging to check_dag function

---

#### Problem: Wrong node/edge count
**Symptoms:**
- Count doesn't match visible nodes
- Numbers seem off

**Solutions:**
1. Check if deleted nodes are still in store
2. Verify edge cleanup on node deletion
3. Log store state before submit:
```javascript
console.log('Nodes:', nodes.length);
console.log('Edges:', edges.length);
```

---

## Development Issues

#### Problem: Hot reload not working
**Symptoms:**
- Changes don't appear
- Must restart manually

**Solutions:**
1. Verify --reload flag is set
2. Check if file is being watched
3. Restart development server
4. Check for syntax errors

---

#### Problem: Import errors
**Symptoms:**
- Module not found errors
- Failed to compile

**Solutions:**
1. Verify import paths are correct
2. Check file extensions (.js vs .jsx)
3. Ensure files exist in specified paths
4. Clear build cache:
```bash
rm -rf build
rm -rf node_modules/.cache
```

---

## Debugging Tips

### Enable Detailed Logging

**Frontend:**
```javascript
console.log('Store state:', useStore.getState());
```

**Backend:**
```python
import logging
logging.basicConfig(level=logging.DEBUG)
```

### Use Browser DevTools
1. Network tab: Check API requests
2. Console: Look for errors
3. React DevTools: Inspect component state
4. Performance: Profile rendering

### Backend Debugging
```python
@app.post('/pipelines/parse')
def parse_pipeline(pipeline: Pipeline):
    print(f"Received {len(pipeline.nodes)} nodes")
    print(f"Received {len(pipeline.edges)} edges")
    # ... rest of code
```

### Test Isolation
1. Test backend separately with curl
2. Test frontend with mock data
3. Verify each component individually

---

## Getting Help

If issues persist:

1. Check GitHub Issues (if applicable)
2. Review documentation thoroughly
3. Search for similar problems online
4. Create minimal reproduction example
5. Collect:
   - Error messages
   - Browser console output
   - Backend logs
   - Steps to reproduce
   - Environment details

### Environment Information

Collect this information when reporting issues:
```bash
node --version
npm --version
python --version
pip list  # Python packages
npm list  # Node packages
```

Browser information:
- Name and version
- Operating system
- Screen resolution

---

## Common Error Messages

### "Cannot read property 'map' of undefined"
**Cause:** State not initialized
**Solution:** Initialize state with empty arrays

### "Module not found: Can't resolve 'zustand/shallow'"
**Cause:** zustand version issue
**Solution:** Update import to not use shallow

### "SyntaxError: Unexpected token"
**Cause:** JSON parsing error
**Solution:** Verify request body is valid JSON

### "NetworkError when attempting to fetch"
**Cause:** Backend not running or CORS issue
**Solution:** Verify backend is running, check CORS config

---

## Prevention Tips

1. Always activate virtual environment before running backend
2. Keep dependencies up to date
3. Use version control
4. Test changes incrementally
5. Monitor browser console
6. Keep detailed error logs
7. Use linting tools
8. Document custom modifications

## Still Having Issues?

Make sure you've:
- [ ] Read the README
- [ ] Followed installation steps exactly
- [ ] Checked all error messages
- [ ] Verified environment setup
- [ ] Tested with examples
- [ ] Cleared caches
- [ ] Restarted servers
- [ ] Checked network connectivity

