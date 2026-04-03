from fastapi import FastAPI, Body
import uvicorn
import json

app = FastAPI()

@app.post("/api/internal/callback")
async def debug_callback(data: dict = Body(...)):
    print(f"\n[DEBUG LISTENER] CAUGHT CALLBACK!")
    print(json.dumps(data, indent=2))
    return {"status": "caught"}

if __name__ == "__main__":
    print("Starting Debug Listener on port 6924...")
    uvicorn.run(app, host="0.0.0.0", port=6924)
