import uvicorn
from uuid import uuid4
from a2a.server.apps import A2AStarletteApplication
from a2a.server.request_handlers import DefaultRequestHandler
from a2a.server.tasks import InMemoryTaskStore
from a2a.types import AgentCard, AgentSkill, AgentCapabilities, Message, Role, TextPart, Part

# --- 1. Skill: พยากรณ์อากาศ ---
weather_skill = AgentSkill(
    id="check_weather_skill",
    name="Weather Checking",
    description="Check weather forecast for a city",
    input_schema={"type": "string", "description": "City name"},
    tags=["weather", "forecast"],
)

# --- 2. Agent Card: นามบัตร ---
weather_agent_card = AgentCard(
    name="Weather Agent",
    description="Provides weather forecasts",
    url="http://localhost:8002/",
    version="1.0.0",
    capabilities=AgentCapabilities(streaming=False),
    skills=[weather_skill],
    default_input_modes=["text"],
    default_output_modes=["text"],
)

# --- 3. Executor: สมองส่วนทำงาน ---
class WeatherExecutor:
    async def execute(self, task, queue):
        try:
            city = "Unknown City"
            
            # แยกข้อมูลเมืองจากข้อความที่ได้รับ
            if hasattr(task, 'message') and task.message:
                msg = task.message
                if hasattr(msg, 'parts') and msg.parts and len(msg.parts) > 0:
                    first_part = msg.parts[0]
                    if hasattr(first_part, 'root'):
                        root_obj = first_part.root
                        if hasattr(root_obj, 'text'):
                            city = root_obj.text
                        else:
                            city = str(root_obj)
                    elif hasattr(first_part, 'text'):
                        city = first_part.text
                    else:
                        city = str(first_part)
            
            city = str(city).strip()
            print(f"Checking weather for: {city}")

            await queue.enqueue_event(Message(
                message_id=uuid4().hex,
                role=Role.agent,
                parts=[Part(root=TextPart(text=f"[System C]: The weather in '{city}' is currently Sunny, 25°C."))]
            ))

        except Exception as e:
            print(f"Error extracting city: {e}")
            await queue.enqueue_event(Message(
                message_id=uuid4().hex,
                role=Role.agent,
                parts=[Part(root=TextPart(text=f"Error processing request: {str(e)}"))]
            ))

# --- 4. Server Setup ---
request_handler = DefaultRequestHandler(
    agent_executor=WeatherExecutor(),
    task_store=InMemoryTaskStore(),
)

server = A2AStarletteApplication(
    agent_card=weather_agent_card,
    http_handler=request_handler,
)

if __name__ == "__main__":
    print("☀️ Weather Agent (A2A Server) starting on port 8002...")
    uvicorn.run(server.build(), host="0.0.0.0", port=8002)