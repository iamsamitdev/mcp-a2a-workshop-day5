import os
from pathlib import Path
from dotenv import load_dotenv

# 1. หาตำแหน่ง Root Project (ถอยกลับ 2 ชั้นจาก src/shared -> src -> root)
BASE_DIR = Path(__file__).resolve().parents[2]

# 2. โหลดไฟล์ .env (ถ้ามี)
load_dotenv(BASE_DIR / ".env")

# --- SHARED CONSTANTS (ค่าคงที่ที่ใช้ร่วมกัน) ---
APP_NAME = "Multi-Agent Trip Planner"
APP_VERSION = "1.0.0"

# ค่าเงินมาตรฐาน (ถ้าแก้ตรงนี้ Planner ก็จะเปลี่ยนตาม)
DEFAULT_CURRENCY = "THB" 

# --- API KEYS (ดึงจาก Environment Variable) ---
# ใช้ .get() เพื่อป้องกัน Error ถ้าลืมใส่ key
WEATHER_API_KEY = os.getenv("WEATHER_API_KEY", "mock-default-key")
OPENAI_API_KEY = os.getenv("OPENAI_API_KEY", "")

# --- PATH CONFIGS ---
# ชี้เป้าไปที่โฟลเดอร์ data กลาง
DATA_DIR = BASE_DIR / "data"
ITINERARIES_DIR = DATA_DIR / "itineraries"

# สร้างโฟลเดอร์รอไว้เลย (ถ้ายังไม่มี)
ITINERARIES_DIR.mkdir(parents=True, exist_ok=True)