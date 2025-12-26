from fastmcp import FastMCP

def register_attraction_tools(mcp: FastMCP):
    """ฟังก์ชันสำหรับลงทะเบียน Tools เกี่ยวกับสถานที่ท่องเที่ยว"""
    
    @mcp.tool()
    def search_attractions(city: str, interest: str) -> str:
        """
        แนะนำสถานที่ท่องเที่ยวตามความสนใจ
        Args:
            city: เมืองที่ต้องการไป
            interest: ความสนใจ เช่น 'history', 'shopping', 'nature'
        """
        # จำลอง Database สถานที่ท่องเที่ยว
        db = {
            "tokyo": {
                "history": ["Senso-ji Temple", "Imperial Palace"],
                "shopping": ["Shinjuku", "Ginza", "Akihabara"],
                "nature": ["Ueno Park", "Mount Takao"]
            },
            "bangkok": {
                "history": ["Wat Arun", "Grand Palace"],
                "shopping": ["Icon Siam", "Chatuchak Market"],
                "nature": ["Lumpini Park"]
            },
            "london": {
                "history": ["Tower of London", "British Museum"],
                "shopping": ["Oxford Street", "Camden Market"],
                "nature": ["Hyde Park", "Kew Gardens"]
            }
        }
        
        city_data = db.get(city.lower(), {})
        places = city_data.get(interest.lower(), ["City Center Walking Tour"])
        return ", ".join(places)

    print("✅ Attraction Tools Registered")