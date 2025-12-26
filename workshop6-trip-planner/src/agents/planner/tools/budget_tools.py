from fastmcp import FastMCP
# Import ค่า Config มาใช้
from src.shared.config import DEFAULT_CURRENCY

def register_budget_tools(mcp: FastMCP):
    """ฟังก์ชันสำหรับลงทะเบียน Tools เกี่ยวกับงบประมาณการเดินทาง"""
    
    @mcp.tool()
    def calculate_budget(days: int, daily_budget: float, travelers: int) -> dict:
        """
        คำนวณงบประมาณการท่องเที่ยวเบื้องต้น
        """
        total = days * daily_budget * travelers
        
        # ใช้ตัวแปร DEFAULT_CURRENCY จาก config
        return {
            "total_budget": total,
            "currency": DEFAULT_CURRENCY,
            "breakdown": f"{days} วัน x {daily_budget} {DEFAULT_CURRENCY} x {travelers} คน",
            "note": "ยังไม่รวมค่าตั๋วเครื่องบินและที่พัก"
        }

    print("✅ Budget Tools Registered")