from fastapi import FastAPI, Request
import uvicorn
import httpx
import json
import asyncio

app = FastAPI()

@app.post("/message")
async def receive_message(request: Request):
    data = await request.json()
    message_json = json.loads(data["message"])
    request_id = message_json["request_id"]
    
    print(f"\n[MOCK BRAIN] Received request {request_id}")
    
    # Simulate a tiny delay then push the callback
    await asyncio.sleep(1)
    
    callback_url = "http://127.0.0.1:6924/api/internal/callback"
    payload = {
        "request_id": request_id,
        "content": "MOCK SUCCESS: The communication chain is 100% working!"
    }
    
    print(f"[MOCK BRAIN] Pushing callback to {callback_url}...")
    async with httpx.AsyncClient() as client:
        res = await client.post(callback_url, json=payload)
        print(f"[MOCK BRAIN] Callback result: {res.status_code}")
        
    return {"status": "mock_sent"}

if __name__ == "__main__":
    uvicorn.run(app, host="0.0.0.0", port=5112)
