from fastapi import FastAPI
from pydantic import BaseModel
from fastapi.middleware.cors import CORSMiddleware
from services.fatigue_service import calculate_fatigue

app = FastAPI()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

class HealthInput(BaseModel):
    steps: int
    sleep_hours: float
    heart_rate: int


@app.post("/predict-fatigue")
def predict(data: HealthInput):

    score = calculate_fatigue(
        data.steps,
        data.sleep_hours,
        data.heart_rate
    )

    return {"fatigue_score": score}