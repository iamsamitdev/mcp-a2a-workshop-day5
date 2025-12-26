import uvicorn
from uuid import uuid4
from a2a.server.apps import A2AStarletteApplication
from a2a.server.request_handlers import DefaultRequestHandler
from a2a.server.tasks import InMemoryTaskStore
from a2a.types import AgentCard, AgentSkill, AgentCapabilities, Message, Role, TextPart, Part


# --- 1. Skill: การจองเที่ยวบิน ---
booking_skill = AgentSkill(
    id="book_flight_skill",
    name="Flight Booking",
    description="Books a flight to a specified destination",
    input_schema={"type": "string", "description": "The destination city"},
    tags=["flight", "booking"],
)

# --- 2. Agent Card: นามบัตร ---
flight_agent_card = AgentCard(
    name="Flight Booking Agent",
    description="Expert in finding and booking flights",
    url="http://localhost:8001/",
    version="1.0.0",
    capabilities=AgentCapabilities(streaming=False),
    skills=[booking_skill],
    default_input_modes=["text"],
    default_output_modes=["text"],
)

# --- 3. Executor: สมองส่วนทำงาน ---
class FlightBookingExecutor:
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
            else:
                 city = str(task.input) if hasattr(task, "input") else str(task)
            
            city = str(city).strip()
            print(f"Booking flight to: {city}")
            
            await queue.enqueue_event(Message(
                message_id=uuid4().hex,
                role=Role.agent,
                parts=[Part(root=TextPart(text=f"[System B]: Flight to '{city}' has been booked successfully via A2A Protocol!"))]
            ))
        except Exception as e:
            print(f"Error processing request: {e}")
            await queue.enqueue_event(Message(
                message_id=uuid4().hex,
                role=Role.agent,
                parts=[Part(root=TextPart(text=f"Error processing request: {str(e)}"))]
            ))


# --- 4. Server Setup ---
request_handler = DefaultRequestHandler(
    agent_executor=FlightBookingExecutor(),
    task_store=InMemoryTaskStore(),
)

server = A2AStarletteApplication(
    agent_card=flight_agent_card,
    http_handler=request_handler,
)


if __name__ == "__main__":
    print("✈️ Flight Agent (A2A Server) starting on port 8001...")
    uvicorn.run(server.build(), host="0.0.0.0", port=8001)