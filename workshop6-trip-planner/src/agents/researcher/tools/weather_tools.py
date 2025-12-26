from fastmcp import FastMCP

def register_weather_tools(mcp: FastMCP):
    """ฟังก์ชันสำหรับลงทะเบียน Tools เกี่ยวกับสภาพอากาศ"""
    
    @mcp.tool()
    def get_weather_forecast(city: str) -> str:
        """
        ค้นหาสภาพอากาศล่วงหน้าของเมืองที่ระบุ
        Args:
            city: ชื่อเมือง (ภาษาอังกฤษ) เช่น 'Tokyo', 'Bangkok'
        """
        # ใน Workshop จริง ให้ใช้ Weather API ฟรี เช่น OpenWeatherMap
        # อันนี้จำลอง Mock Data เพื่อความรวดเร็วในการสอน
        mock_weather = {
            "tokyo": "15°C, มีเมฆบางส่วน",
            "bangkok": "32°C, แดดจัด",
            "london": "10°C, ฝนตกปรอยๆ"
        }
        
        result = mock_weather.get(city.lower())
        if result:
            return f"พยากรณ์อากาศสำหรับ {city}: {result}"
        else:
            return f"ไม่พบข้อมูลสภาพอากาศของ {city} (ลองเมืองหลักๆ ดูนะครับ)"

    print("✅ Weather Tools Registered")