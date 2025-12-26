from fastmcp import FastMCP
from src.utils.validation import DATA_DIR
import datetime
import pandas as pd

def register_itinerary_tools(mcp: FastMCP):
    """ฟังก์ชันสำหรับลงทะเบียน Tools เกี่ยวกับแผนการเดินทาง"""
    
    @mcp.tool()
    def save_itinerary(city: str, plan_details: str, budget: float) -> str:
        """
        บันทึกแผนการเดินทางฉบับร่างลงไฟล์ CSV
        Args:
            city: เมืองที่จะไป
            plan_details: รายละเอียดแผนแบบสรุป
            budget: งบประมาณรวมที่คำนวณแล้ว
        """
        clean_city = city.strip().title()
        filename = f"trip_{clean_city}.csv"
        file_path = DATA_DIR / filename
        
        new_data = {
            "timestamp": [datetime.datetime.now()],
            "city": [city],
            "details": [plan_details],
            "budget": [budget]
        }
        
        df = pd.DataFrame(new_data)
        
        # ถ้ามีไฟล์อยู่แล้วให้ต่อท้าย (Append) และขึ้นบรรทัดใหม่ ถ้าไม่มีให้สร้างใหม่
        if file_path.exists():
            df.to_csv(file_path, mode='a', header=False, index=False, lineterminator='\n')
        else:
            df.to_csv(file_path, index=False)
            
        return f"✅ บันทึกแผนเที่ยว {city} ลงไฟล์ {filename} เรียบร้อยแล้ว"

    print("✅ Itinerary Tools Registered")