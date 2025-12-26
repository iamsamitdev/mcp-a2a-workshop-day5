from fastmcp import FastMCP
from pathlib import Path
from src.utils.validation import DATA_DIR

def register_itinerary_resources(mcp: FastMCP):
    
    # ตัวอย่างการสร้าง Resource เพื่อให้ AI "อ่าน" ไฟล์ได้โดยตรง
    @mcp.resource("itinerary://{city}")
    def get_itinerary_content(city: str) -> str:
        """อ่านเนื้อหาไฟล์แผนการเดินทางของเมืองที่ระบุ"""
        file_path = DATA_DIR / f"trip_{city}.csv"
        if file_path.exists():
            return file_path.read_text(encoding="utf-8")
        return "No itinerary found."


    # เพิ่มอันนี้เข้าไปทดสอบ
    @mcp.resource("itinerary://help")
    def get_help() -> str:
        return "ระบบนี้ใช้สำหรับดึงข้อมูลแผนการเดินทางตามชื่อเมือง"

    print("✅ Itinerary Resources Registered")