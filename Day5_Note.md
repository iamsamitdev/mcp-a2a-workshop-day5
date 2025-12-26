## Agentic AI MCP and A2A with FastMCP - DAY 5

### Download Trainging Document

[Click here to download the training document](https://drive.google.com/drive/folders/1PgOFXacZ-tOM7auvrIPLtOwrh-MkWxay?usp=sharing)

### 📋 Content

1. [ทำไม Agent ต้องคุยกัน ?](#ทำไม-agent-ต้องคุยกัน-)
2. [รู้จัก A2A Protocol แบบเจาะลึก](#รู้จัก-a2a-protocol-แบบเจาะลึก)
3. [องค์ประกอบของ A2A Message: Header, Body, Metadata](#องค์ประกอบของ-a2a-message-header-body-metadata)
4. [Agent Discovery, Initiation, Task, Streaming](#agent-discovery-initiation-task-streaming)
5. [Workshop A2A + MCP Protocol WORKSHOP Super Trip Planner Agent](#workshop-a2a--mcp-protocol-workshop-super-trip-planner-agent)
6. [Workshop MCP Server Multi-Agent Trip Planner](#workshop-mcp-server-multi-agent-trip-planner)
7. [PostgreSQL - MCP Server](#postgresql---mcp-server)
8. [MySQL/MariaDB - MCP Server](#mysqlmariadb---mcp-server)

### 1. ทำไม Agent ต้องคุยกัน ?
- การสื่อสารระหว่าง Agent ช่วยให้การทำงานร่วมกันมีประสิทธิภาพมากขึ้น
- Agent สามารถแบ่งปันข้อมูลและทรัพยากรระหว่างกันได้
- การประสานงานระหว่าง Agent ช่วยลดความซ้ำซ้อนในการทำงาน
- Agent สามารถช่วยแก้ไขปัญหาที่ซับซ้อนร่วมกันได้

---

### 2. รู้จัก A2A Protocol แบบเจาะลึก
- A2A Protocol คือมาตรฐานการสื่อสารระหว่าง Agent
- ออกแบบมาเพื่อให้ Agent สามารถแลกเปลี่ยนข้อมูลได้อย่างมีประสิทธิภาพ
- รองรับการสื่อสารแบบเรียลไทม์และการส่งข้อความแบบอะซิงโครนัส
- มีความยืดหยุ่นสูง สามารถปรับแต่งได้ตามความต้องการของแต่ละ Agent

---

### 3. องค์ประกอบของ A2A Message: Header, Body, Metadata
- Header: ข้อมูลพื้นฐานเกี่ยวกับข้อความ เช่น ประเภทของข้อความ, เวลาส่ง
- Body: เนื้อหาหลักของข้อความที่ Agent ต้องการส่ง
- Metadata: ข้อมูลเสริมที่ช่วยในการจัดการข้อความ เช่น ลำดับของข้อความ, ความสำคัญ

---

### 4. Agent Discovery, Initiation, Task, Streaming
- Agent Discovery: กระบวนการค้นหา Agent อื่น ๆ ที่พร้อมสื่อสาร
- Initiation: การเริ่มต้นการสื่อสารระหว่าง Agent
- Task: การส่งคำสั่งหรือภารกิจให้ Agent อื่น ๆ
- Streaming: การส่งข้อมูลแบบต่อเนื่องระหว่าง Agent

---

### 5. Workshop A2A + MCP Protocol WORKSHOP Super Trip Planner Agent

This project demonstrates a multi-agent architecture using the **Model Context Protocol (MCP)** and **Agent-to-Agent (A2A)** communication. It consists of a central "Planner Agent" that orchestrates tasks by delegating them to specialized "Flight" and "Weather" agents.

#### 5.1 Project Structure

```
workshop5-multi-agent/
├── flight_agent.py       # A2A Server: Handles flight booking requests
├── weather_agent.py      # A2A Server: Handles weather forecast requests
├── planner_agent.py      # MCP Server: Main entry point, orchestrates other agents
├── pyproject.toml        # Project dependencies and configuration
└── README.md             # Project documentation
```

#### 5.2 Components

##### 5.2.1 Planner Agent (`planner_agent.py`)
- **Type:** MCP Server (FastMCP)
- **Port:** 8000
- **Role:** บทบาทเป็นตัวกลางหลักสำหรับผู้ใช้ โดยเปิดเผยเครื่องมือในการตรวจสอบสภาพอากาศและจองเที่ยวบิน เมื่อมีการเรียกใช้เครื่องมือเหล่านี้ มันจะสื่อสารกับ Agent เฉพาะทางที่เกี่ยวข้องผ่านโปรโตคอล A2A

##### 5.2.2 Flight Agent (`flight_agent.py`)
- **Type:** A2A Server
- **Port:** 8001
- **Role:** Agent เฉพาะทางที่สามารถ "จอง" เที่ยวบินได้ มันรับคำขอผ่านโปรโตคอล A2A และส่งการยืนยันกลับ

##### 5.2.3 Weather Agent (`weather_agent.py`)
- **Type:** A2A Server
- **Port:** 8002
- **Role:** Agent เฉพาะทางที่สามารถให้ข้อมูลพยากรณ์อากาศได้ มันรับคำขอผ่านโปรโตคอล A2A และส่งข้อมูลสภาพอากาศกลับ

#### 5.3 สร้างโปรเจ็กต์ใหม่และ Initialize uv
ทำการ Initialize uv ในโฟลเดอร์โปรเจกต์
```bash
uv init --python 3.13 workshop5-multi-agent
cd workshop5-multi-agent
```
คำสั่งนี้จะสร้างไฟล์:
- `main.py` (สามารถลบได้)
- `pyproject.toml` (ใช้สำหรับจัดการ dependencies และการตั้งค่าโปรเจกต์)
- `.python-version` (ระบุเวอร์ชันของ Python ที่ใช้ในโปรเจกต์)
- `.gitignore` (ใช้สำหรับระบุไฟล์หรือโฟลเดอร์ที่ไม่ต้องการให้ Git ติดตาม)
- `README.md` (ไฟล์เอกสารสำหรับโปรเจกต์)
รู้จักกับไฟล์สำคัญ:
- `pyproject.toml`: ไฟล์นี้ใช้สำหรับจัดการ dependencies และการตั้งค่าโปรเจกต์
```toml
[project]
name = "workshop5-multi-agent"
version = "0.1.0"
description = "A multi-agent system using MCP and A2A protocols"
readme = "README.md"
requires-python = ">=3.13"
dependencies = []
```
- `uv.lock`: ไฟล์ล็อกที่บันทึกเวอร์ชันของแพ็กเกจที่ติดตั้งในโปรเจกต์ เพื่อให้แน่ใจว่าโปรเจกต์จะใช้แพ็กเกจเวอร์ชันเดียวกันทุกครั้งที่ติดตั้ง

ทดสอบติดตั้ง Virtual Environment สำเร็จหรือไม่:
```bash
uv run python --version
```
คำสั่งนี้จะสร้าง Virtual Environment และรัน Python ภายในสภาพแวดล้อมนั้น

#### 5.4 ติดตั้ง FastMCP และ Librayry ที่จำเป็น
ทำการติดตั้ง FastMCP และไลบรารีที่จำเป็นผ่าน uv
```bash
uv add fastmcp "a2a-sdk[http-server]" httpx uvicorn
```
อธิบาย:
- `fastmcp`: ไลบรารีหลักสำหรับสร้าง MCP Server และ Client
- `a2a-sdk[http-server]`: ไลบรารีสำหรับการสื่อสารระหว่าง Agent ผ่านโปรโตคอล A2A พร้อมด้วยส่วนเสริมสำหรับ HTTP Server
- `httpx`: ไลบรารีสำหรับการทำ HTTP requests แบบอะซิงโรนัส
- `uvicorn`: ASGI server ที่ใช้รัน FastMCP Server

#### 5.5 ยืนยันการติดตั้ง FastMCP
หลังจากติดตั้ง FastMCP แล้ว ให้ยืนยันว่าแพ็กเกจถูกติดตั้งเรียบร้อยแล้วโดยใช้คำสั่ง:
```bash
uv pip tree
```
ถ้าเห็นรายการแพ็กเกจที่รวมถึง `fastmcp` แสดงว่าการติดตั้งสำเร็จแล้ว

#### 5.6 สร้าง flight_agent.py
สร้างไฟล์ `flight_agent.py` สำหรับ A2A Server ที่จัดการคำขอการจองเที่ยวบิน
```python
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
```

#### 5.7 สร้าง weather_agent.py
สร้างไฟล์ `weather_agent.py` สำหรับ A2A Server ที่จัดการคำขอพยากรณ์อากาศ
```python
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
```

#### 5.8 สร้าง planner_agent.py
สร้างไฟล์ `planner_agent.py` สำหรับ MCP Server ที่ทำหน้าที่เป็นตัวกลางหลัก
```python
import httpx
from fastmcp import FastMCP
from a2a.client import A2ACardResolver, ClientFactory, ClientConfig
from a2a.types import Message, Role, TextPart, Part
from uuid import uuid4

mcp = FastMCP("Super Trip Planner Agent")

# กำหนด URL ของลูกน้องทั้ง 2 คน
FLIGHT_AGENT_URL = "http://localhost:8001"
WEATHER_AGENT_URL = "http://localhost:8002"

# Helper function to call A2A Agent
async def call_remote_agent(agent_url: str, prompt: str) -> str:
    async with httpx.AsyncClient() as httpx_client:
        try:
            # 1. Discovery
            resolver = A2ACardResolver(httpx_client=httpx_client, base_url=agent_url)
            agent_card = await resolver.get_agent_card()
            
            # 2. Setup Client
            config = ClientConfig(httpx_client=httpx_client)
            factory = ClientFactory(config)
            client = factory.create(agent_card)
            
            # 3. Execution
            msg = Message(
                message_id=uuid4().hex,
                role=Role.user,
                parts=[Part(root=TextPart(text=prompt))]
            )
            
            final_response = None
            async for response in client.send_message(msg):
                final_response = response
            
            # แปลงผลลัพธ์เป็นข้อความ
            if final_response and final_response.parts:
                part = final_response.parts[0]
                if hasattr(part, 'root') and hasattr(part.root, 'text'):
                    return part.root.text
                elif hasattr(part, 'text'):
                    return part.text
                else:
                    return str(part)
            else:
                return "No response received from agent."
            
        except Exception as e:
            print(f"Error detail: {e}")
            return f"Error connecting to agent at {agent_url}: {str(e)}"

# --- Tool ที่ 1: เช็คอากาศอย่างเดียว ---
@mcp.tool()
async def check_weather(city: str) -> str:
    """Check weather forecast for a specific city via Weather Agent."""
    return await call_remote_agent(WEATHER_AGENT_URL, city)

# --- Tool ที่ 2: จองเที่ยวบินอย่างเดียว ---
@mcp.tool()
async def book_flight(city: str) -> str:
    """Book a flight to a specific city via Flight Agent."""
    return await call_remote_agent(FLIGHT_AGENT_URL, city)

if __name__ == "__main__":
    mcp.run(transport="http", host="0.0.0.0", port=8000)
```

#### 5.9 รัน Agents ทั้ง 3 ตัว
ในการรันระบบนี้ คุณต้องเริ่มต้น Agents ทั้งสามตัว โดยแนะนำให้รันในหน้าต่างเทอร์มินัลแยกกัน
```bash
# Terminal 1: รัน Flight Agent
uv run flight_agent.py

# Terminal 2: รัน Weather Agent
uv run weather_agent.py

# Terminal 3: รัน Planner Agent
uv run planner_agent.py
```

#### 5.9 การทดสอบระบบ
หลังจากรัน Agents ทั้งสามตัวแล้ว คุณสามารถทดสอบระบบได้โดยการส่งคำขอไปยัง Planner Agent ที่รันอยู่ที่ `http://localhost:8000`
ตัวอย่างคำขอ:
- เช็คอากาศ: เรียกใช้ฟังก์ชัน `check_weather("Bangkok")`
- จองเที่ยวบิน: เรียกใช้ฟังก์ชัน `book_flight("Tokyo")`

#### 5.10 ตั้งค่าเชื่อมต่อ VSCode กับ MCP Server แบบ HTTP
1. แก้ไขไฟล์ `.vscode/mcp.json` และเพิ่มโค้ดต่อไปนี้ลงไป:
```json
{
    "servers": {
        "Super Trip Planner Agent": {
            "command": "npx",
            "args": [
                "-y",
                "mcp-remote",
                "http://127.0.0.1:8000/mcp"
            ]
        }
    }
}
```
2. เปิดไฟล์ที่ต้องการใช้ MCP Agent ใน VSCode
3. กด `Ctrl+Shift+P` (หรือ `Cmd+Shift+P` บน Mac) เพื่อเปิด Command Palette
4. พิมพ์ `Claude: Connect to MCP Server` แล้วเลือกการเชื่อมต่อที่สร้างขึ้น (Super Trip Planner Agent)
5. เริ่มแชทกับ MCP Agent ได้เลย!

---

### 6. Workshop MCP Server Multi-Agent Trip Planner

โปรเจ็กต์นี้เป็นตัวอย่างการสร้างระบบ Multi-Agent โดยใช้ Model Context Protocol (MCP) ซึ่งประกอบด้วย 2 Agents หลักทำงานร่วมกัน:
1. **Researcher Agent**: รับผิดชอบการค้นหาข้อมูลท่องเที่ยว สภาพอากาศ และสถานที่น่าสนใจ
2. **Planner Agent**: รับผิดชอบการคำนวณงบประมาณ และบันทึกแผนการเดินทาง

####  🎯 เป้าหมายของโปรเจ็กต ์
- เรียนรู้การออกแบบระบบ Multi-Agent โดยใช้ MCP
- ฝึกการสื่อสารระหว่าง Agents ผ่านการเรียก Tools และ Resources
- สร้างแผนการเดินทางที่สมบูรณ์แบบโดยใช้ข้อมูลจากหลายแหล่ง

#### 🛠️ เครื่องมือที่ใช้
- **Language Model**: Claude หรือ VSCode Copilot
- **Framework**: FastMCP (สำหรับสร้าง Agents และ Orchestrator)
- **ภาษาโปรแกรม**: Python
- **Web Server**: Uvicorn (สำหรับรัน Agents เป็น API)

#### 6.1 Project Structure

```
workshop6-trip-planner/
├── data/                   # เก็บไฟล์ข้อมูลแผนการเดินทาง (CSV)
│   └── itineraries/
├── src/
│   ├── agents/
│   │   ├── planner/        # Planner Agent (Budget & Itinerary)
│   │   │   ├── server.py
│   │   │   ├── resources/
│   │   │   └── tools/
│   │   └── researcher/     # Researcher Agent (Weather & Attractions)
│   │       ├── server.py
│   │       ├── prompts/
│   │       └── tools/
│   ├── shared/             # Config ที่ใช้ร่วมกัน
│   └── utils/              # Utility functions
├── main_server.py          # Entry point สำหรับรันรวมทุก Agent
├── pyproject.toml          # Dependencies configuration
└── README.md
```

#### 6.2 สร้างโปรเจ็กต์ใหม่และ Initialize uv
ทำการ Initialize uv ในโฟลเดอร์โปรเจกต์
```bash
uv init --python 3.13 workshop6-trip-planner
cd workshop6-trip-planner
```
คำสั่งนี้จะสร้างไฟล์:
- `main.py` (สามารถลบได้)
- `pyproject.toml` (ใช้สำหรับจัดการ dependencies และการตั้งค่าโปรเจกต์)
- `.python-version` (ระบุเวอร์ชันของ Python ที่ใช้ในโปรเจกต์)
- `.gitignore` (ใช้สำหรับระบุไฟล์หรือโฟลเดอร์ที่ไม่ต้องการให้ Git ติดตาม)
- `README.md` (ไฟล์เอกสารสำหรับโปรเจกต์)
รู้จักกับไฟล์สำคัญ:
- `pyproject.toml`: ไฟล์นี้ใช้สำหรับจัดการ dependencies และการตั้งค่าโปรเจกต์
```toml
[project]
name = "workshop6-trip-planner"
version = "0.1.0"
description = "MCP Server for Trip Planner Multi-Agent System"
readme = "README.md"
requires-python = ">=3.13"
dependencies = []
```
- `uv.lock`: ไฟล์ล็อกที่บันทึกเวอร์ชันของแพ็กเกจที่ติดตั้งในโปรเจกต์ เพื่อให้แน่ใจว่าโปรเจกต์จะใช้แพ็กเกจเวอร์ชันเดียวกันทุกครั้งที่ติดตั้ง

ทดสอบติดตั้ง Virtual Environment สำเร็จหรือไม่:
```bash
uv run python --version
```
คำสั่งนี้จะสร้าง Virtual Environment และรัน Python ภายในสภาพแวดล้อมนั้น

#### 6.3 ติดตั้ง FastMCP และ Librayry ที่จำเป็น
ทำการติดตั้ง FastMCP และไลบรารีที่จำเป็นผ่าน uv
```bash
uv add fastmcp pandas python-dotenv
```
อธิบาย:
- `fastmcp`: ไลบรารีหลักสำหรับสร้าง MCP Server และ Client
- `pandas`: ไลบรารีสำหรับการจัดการและวิเคราะห์ข้อมูลในรูปแบบตาราง (DataFrame)
- `python-dotenv`: ไลบรารีสำหรับการจัดการตัวแปรสภาพแวดล้อมจากไฟล์ `.env`

#### 6.4 ยืนยันการติดตั้ง FastMCP
หลังจากติดตั้ง FastMCP แล้ว ให้ยืนยันว่าแพ็กเกจถูกติดตั้งเรียบร้อยแล้วโดยใช้คำสั่ง:
```bash
uv pip tree
```
ถ้าเห็นรายการแพ็กเกจที่รวมถึง `fastmcp` แสดงว่าการติดตั้งสำเร็จแล้ว

#### 6.5 เตรียมไฟล์ CSV ตัวอย่างในโปรเจ็กต์
สร้างโฟลเดอร์ `data` ในโปรเจ็กต์ของคุณ และเพิ่มไฟล์ CSV ตัวอย่าง เช่น `itineraries/trip_bangkok.csv`, `itineraries/trip_tokyo.csv`, `itineraries/trip_london.csv` ซึ่งจะใช้สำหรับเก็บข้อมูลแผนการเดินทาง

ตัวอย่างเนื้อหาใน trip_bangkok.csv
```csv
timestamp,city,details,budget
2025-12-10 09:30:00,Bangkok,"Day 1: Arrival at Suvarnabhumi, Street food at Yaowarat. Day 2: Grand Palace & Wat Arun boat trip. Day 3: Shopping at Chatuchak Weekend Market.",12000.0
2025-12-12 18:45:00,Bangkok,"Updated Plan: Added Chao Phraya Princess Dinner Cruise on Day 2 evening. Changed hotel to Riverside area.",18500.0
```
ตัวอย่างเนื้อหาใน trip_tokyo.csv
```csv
timestamp,city,details,budget
2025-06-10 10:00:00,Tokyo,"Day 1: Arrive at Narita, Check-in at Shinjuku, Dinner at Omoide Yokocho. Day 2: Senso-ji Temple in morning, Shopping at Ginza. Day 3: Disney Sea all day.",45000.0
2025-06-12 15:30:00,Tokyo,"Updated Plan: Added teamLab Planets on Day 2 evening. Changed Dinner to Roppongi.",52000.0
```
ตัวอย่างเนื้อหาใน trip_london.csv
```csv
timestamp,city,details,budget
2025-10-05 14:20:00,London,"Day 1: Check-in near Paddington. Day 2: British Museum and Covent Garden. Day 3: Big Ben, Westminster Abbey, and London Eye.",85000.0
2025-10-07 10:45:00,London,"Finalized: Included Day 4 trip to Harry Potter Studio Tour (Leavesden). Added Afternoon Tea booking at The Ritz.",98000.0
```

#### 6.6 สร้าง .env สำหรับเก็บตัวแปรสภาพแวดล้อม
สร้างไฟล์ `.env` ในโฟลเดอร์รากของโปรเจ็กต์ และเพิ่มตัวแปรสภาพแวดล้อมที่จำเป็น เช่น
```
# --- API Keys ---
# คีย์สำหรับดึงสภาพอากาศ (เช่น OpenWeatherMap)
WEATHER_API_KEY=your_openweather_api_key_here

# คีย์สำหรับ AI (เผื่อในอนาคตคุณอยากใช้ OpenAI ภายใน Tool)
OPENAI_API_KEY=sk-proj-xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

# --- Database / Cloud Settings ---
# ตัวอย่าง: ถ้าคุณใช้ Qdrant Cloud
QDRANT_URL=https://xyz-example.qdrant.tech
QDRANT_API_KEY=your_qdrant_key

# --- App Settings ---
# กำหนด Environment (Development / Production)
APP_ENV=development
```
#### 6.7 สร้าง shared/config.py สำหรับเก็บการตั้งค่าร่วมกัน
สร้างโฟลเดอร์ `src/shared` และสร้างไฟล์ `config.py` ภายในโฟลเดอร์นั้น จากนั้นเพิ่มโค้ดต่อไปนี้ลงไป:
```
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
```

#### 6.8 สร้าง validation.py สำหรับตรวจสอบความถูกต้องของไฟล์ CSV
สร้างโฟลเดอร์ `src/utils` และสร้างไฟล์ `validation.py` ภายในโฟลเดอร์นั้น จากนั้นเพิ่มโค้ดต่อไปนี้ลงไป:
```python
import pandas as pd
import os
from pathlib import Path

# --- 1. การหา Path แบบ Robust (ไม่สนว่ารันจากไหน) ---
# โครงสร้าง: workshop6-trip-planner/src/utils/validation.py
# .parents[0] = utils
# .parents[1] = src
# .parents[2] = workshop6-trip-planner (Project Root)
PROJECT_ROOT = Path(__file__).resolve().parents[2]

# กำหนด DATA_DIR จาก Root เสมอ
DATA_DIR = PROJECT_ROOT / "data" / "itineraries"

# --- Helper Function: ป้องกัน Path Traversal ---
def get_safe_path(filename: str) -> Path:
    """ตรวจสอบความปลอดภัยของ Path และคืนค่า Absolute Path"""
    
    # ถ้าโฟลเดอร์ data ยังไม่มี ให้สร้างรอไว้เลย (Optional)
    if not DATA_DIR.exists():
        os.makedirs(DATA_DIR, exist_ok=True)

    safe_path = (DATA_DIR / filename).resolve()
    
    # ตรวจสอบว่า path ที่ได้ ยังคงอยู่ภายใต้ DATA_DIR หรือไม่
    if not str(safe_path).startswith(str(DATA_DIR.resolve())):
        raise ValueError(f"Access denied: ไม่สามารถเข้าถึงไฟล์นอกโฟลเดอร์ data ได้ ({filename})")
    
    if not safe_path.exists():
        # แก้ไขชื่อตัวแปรให้ตรงกับ parameter (filename)
        raise FileNotFoundError(f"ไม่พบไฟล์ {filename} ในโฟลเดอร์ data") 
        
    return safe_path


# --- Helper Function: แปลง NaN เป็น None ---
def clean_nans(data):
    """Helper: แปลง NaN เป็น None เพื่อให้ JSON Compatible"""
    if isinstance(data, (pd.DataFrame, pd.Series)):
        return data.where(pd.notnull(data), None)
    return data
```

#### 6.9 สร้าง researcher/prompts/system_prompts.py
สร้างโฟลเดอร์ `src/agents/researcher/prompts` และสร้างไฟล์ `system_prompts.py` ภายในโฟลเดอร์นั้น จากนั้นเพิ่มโค้ดต่อไปนี้ลงไป:
```python
from fastmcp import FastMCP

# --- 1. System Instruction (Persona) ---
# ข้อความนี้เอาไว้ส่งให้ AI รู้ตัวตนของมัน (ใช้ตอน mcp = FastMCP(..., instructions=...))
RESEARCHER_PERSONA = """
คุณคือ "Senior Travel Researcher" ผู้เชี่ยวชาญด้านการหาข้อมูลท่องเที่ยว
หน้าที่ของคุณคือ:
1. ค้นหาข้อมูลสถานที่ท่องเที่ยวที่แม่นยำและตรงกับความสนใจ (History, Shopping, Nature)
2. ตรวจสอบสภาพอากาศเสมอเพื่อแนะนำกิจกรรมที่เหมาะสม
3. ให้ข้อมูลที่เป็นปัจจุบัน ห้ามมั่วข้อมูล ถ้าไม่รู้ให้บอกว่าไม่รู้
4. ตอบกลับด้วยภาษาที่เป็นกันเองแต่มีความเป็นมืออาชีพ
"""

# --- 2. Prompt Templates (เมนูให้ User กดเลือก) ---
def register_prompts(mcp: FastMCP):
    """ฟังก์ชันสำหรับลงทะเบียน Prompt Templates"""

    # Prompt 1: เมนูช่วยเริ่มวางแผน (User กดเลือกแล้วใส่แค่ชื่อเมือง)
    @mcp.prompt()
    def draft_trip_research(city: str, days: int = 3) -> str:
        """สร้างโครงร่างการหาข้อมูลสำหรับทริปใหม่"""
        return f"""
        ฉันต้องการวางแผนไปเที่ยวที่เมือง {city} เป็นเวลา {days} วัน
        ช่วยทำหน้าที่เป็น Researcher หาข้อมูลดังนี้ให้หน่อย:
        1. สภาพอากาศช่วงนี้ของ {city}
        2. สถานที่ท่องเที่ยวแนะนำ 3 แห่ง (ขอแบบคละหมวดหมู่)
        3. ข้อควรระวังหรือคำแนะนำพิเศษสำหรับเมืองนี้
        """

    # Prompt 2: เมนูช่วยตรวจสอบงบ (สำหรับส่งต่อให้ Planner)
    @mcp.prompt()
    def analyze_spending_category(city: str) -> str:
        """วิเคราะห์ระดับค่าครองชีพของเมืองเพื่อประเมินงบ"""
        return f"""
        ช่วยวิเคราะห์ค่าครองชีพของเมือง {city} ให้หน่อย
        เพื่อนำไปคำนวณงบประมาณ (Budget) โดยเน้นเรื่อง:
        - ค่าอาหารเฉลี่ยต่อมื้อ
        - ค่าเดินทางในเมือง
        """

    print("✅ Researcher Prompts Registered")
```

#### 6.10 สร้าง researcher/tools/weather_tools.py
สร้างโฟลเดอร์ `src/agents/researcher/tools` และสร้างไฟล์ `weather_tools.py` ภายในโฟลเดอร์นั้น จากนั้นเพิ่มโค้ดต่อ
ไปนี้ลงไป:
```python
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
```

#### 6.11 สร้าง researcher/tools/attraction_tools.py
สร้างไฟล์ `attraction_tools.py` ภายในโฟลเดอร์ `src/agents/researcher/tools` จากนั้นเพิ่มโค้ดต่อไปนี้ลงไป:
```python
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
```

#### 6.12 สร้าง researcher/server.py
สร้างไฟล์ `server.py` ภายในโฟลเดอร์ `src/agents/researcher` จากนั้นเพิ่มโค้ดต่อไปนี้ลงไป:
```python
import sys
from pathlib import Path
from src.shared.config import APP_NAME, APP_VERSION # Import มา

# หาตำแหน่งโฟลเดอร์ root (workshop6-trip-planner)
# .parents[0]=researcher, [1]=agents, [2]=src, [3]=Project Root
PROJECT_ROOT = Path(__file__).resolve().parents[3]
sys.path.append(str(PROJECT_ROOT))

from fastmcp import FastMCP
# Import Persona และฟังก์ชัน Register มา
from src.agents.researcher.prompts.system_prompts import RESEARCHER_PERSONA, register_prompts
from src.agents.researcher.tools.weather_tools import register_weather_tools
from src.agents.researcher.tools.attraction_tools import register_attraction_tools

# 1. Initialize
mcp = FastMCP("Researcher Agent", instructions=RESEARCHER_PERSONA)

# 2. Register Components
register_weather_tools(mcp)
register_attraction_tools(mcp)
register_prompts(mcp)

# 4. Run
if __name__ == "__main__":
    # Print บอกเวอร์ชันตอนรัน
    print(f"🚀 Starting {APP_NAME} v{APP_VERSION} - Researcher Module")
    mcp.run(transport="sse", host="0.0.0.0", port=8001)
```

#### 6.13 สร้าง planner/resources/itinerary_resources.py
สร้างโฟลเดอร์ `src/agents/planner/resources` และสร้างไฟล์ `itinerary_resources.py` ภายในโฟลเดอร์นั้น จากนั้นเพิ่มโค้ดต่อไปนี้ลงไป:
```python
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
```

#### 6.14 สร้าง planner/tools/budget_tools.py
สร้างโฟลเดอร์ `src/agents/planner/tools` และสร้างไฟล์ `budget_tools.py` ภายในโฟลเดอร์นั้น จากนั้นเพิ่มโค้ดต่อไปนี้ลงไป:
```python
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
```
#### 6.15 สร้าง planner/tools/itinerary_tools.py
สร้างไฟล์ `itinerary_tools.py` ภายในโฟลเดอร์ `src/agents/planner/tools` จากนั้นเพิ่มโค้ดต่อไปนี้ลงไป:
```python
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
        
        # ถ้ามีไฟล์อยู่แล้วให้ต่อท้าย (Append) ถ้าไม่มีให้สร้างใหม่
        if file_path.exists():
            df.to_csv(file_path, mode='a', header=False, index=False)
        else:
            df.to_csv(file_path, index=False)
            
        return f"✅ บันทึกแผนเที่ยว {city} ลงไฟล์ {filename} เรียบร้อยแล้ว"

    print("✅ Itinerary Tools Registered")
```

#### 6.16 สร้าง planner/server.py
สร้างไฟล์ `server.py` ภายในโฟลเดอร์ `src/agents/planner` จากนั้นเพิ่มโค้ดต่อไปนี้ลงไป:
```python
import sys
from pathlib import Path
from src.shared.config import APP_NAME, APP_VERSION # Import มา

# หาตำแหน่งโฟลเดอร์ root (workshop6-trip-planner)
# .parents[0]=planner, [1]=agents, [2]=src, [3]=Project Root
PROJECT_ROOT = Path(__file__).resolve().parents[3]
sys.path.append(str(PROJECT_ROOT))

from fastmcp import FastMCP
from src.agents.planner.tools.budget_tools import register_budget_tools
from src.agents.planner.tools.itinerary_tools import register_itinerary_tools
from src.agents.planner.resources.itinerary_resources import register_itinerary_resources

# 1. Initialize
mcp = FastMCP("Planner Agent")

# 2. Register Components
register_budget_tools(mcp)       # ลงทะเบียน Tools
register_itinerary_tools(mcp)    # ลงทะเบียน Tools
register_itinerary_resources(mcp) # ลงทะเบียน Resources

# 3. Run
if __name__ == "__main__":
    # Print บอกเวอร์ชันตอนรัน
    print(f"🚀 Starting {APP_NAME} v{APP_VERSION} - Planner Module")
    mcp.run(transport="sse", host="0.0.0.0", port=8002)
```

#### 6.17 สร้างไฟล์ main_server.py
สร้างไฟล์ `main_server.py` ในโฟลเดอร์รากของโปรเจ็กต์ และเพิ่มโค้ดต่อไปนี้ลงไป:
```python
from fastmcp import FastMCP
from src.shared.config import APP_NAME, APP_VERSION # Import มา

# Import Register Function จากทั้ง 2 Agent
from src.agents.researcher.prompts.system_prompts import register_prompts as reg_researcher_prompts
from src.agents.researcher.tools.weather_tools import register_weather_tools
from src.agents.researcher.tools.attraction_tools import register_attraction_tools

from src.agents.planner.tools.budget_tools import register_budget_tools
from src.agents.planner.tools.itinerary_tools import register_itinerary_tools
from src.agents.planner.resources.itinerary_resources import register_itinerary_resources

# สร้าง Server ตัวเดียว แต่ตั้งชื่อเท่ๆ ว่า "Super Trip Planner"
mcp = FastMCP("Super Trip Planner Agent")

# --- 1. ลงทะเบียนของ Researcher ---
reg_researcher_prompts(mcp)
register_weather_tools(mcp)
register_attraction_tools(mcp)

# --- 2. ลงทะเบียนของ Planner ---
register_budget_tools(mcp)
register_itinerary_tools(mcp)
register_itinerary_resources(mcp)

if __name__ == "__main__":
    # รัน Port เดียวจบ
    print(f"🚀 Starting {APP_NAME} v{APP_VERSION} - Main Server")
    mcp.run(transport="http", host="0.0.0.0", port=8000)
```

#### 6.18 รัน MCP Server Trip Planner
ในการรันระบบนี้ คุณสามารถรัน MCP Server ตัวเดียวที่รวมทั้ง Researcher และ Planner Agent ได้เลย
```bash
uv run main_server.py
```

#### 6.19 ตั้งค่าเชื่อมต่อ VSCode กับ MCP Server แบบ HTTP
1. แก้ไขไฟล์ `.vscode/mcp.json` และเพิ่มโค้ดต่อไปนี้ลงไป:
```json
{
    "servers": {
        "Super Trip Planner Agent": {
            "command": "npx",
            "args": [
                "-y",
                "mcp-remote",
                "http://127.0.0.1:8000/mcp"
            ]
        }
    }
}
```
2. เปิดไฟล์ที่ต้องการใช้ MCP Agent ใน VSCode
3. กด `Ctrl+Shift+P` (หรือ `Cmd+Shift+P` บน Mac) เพื่อเปิด Command Palette
4. พิมพ์ `Claude: Connect to MCP Server` แล้วเลือกการเชื่อมต่อที่สร้างขึ้น (Super Trip Planner Agent)
5. เริ่มแชทกับ MCP Agent ได้เลย!

#### 6.20 การทดสอบระบบ

#### Scenario 1: วางแผนเที่ยวใหม่ (Zero to Hero) ✈️
**เป้าหมาย:** ให้ Claude / VSCode Copilot  เรียก Researcher หาข้อมูลก่อน -> แล้วส่งต่อข้อมูลนั้นให้ Planner คำนวณและบันทึก

**Copy Prompt นี้ไปสั่ง Claude:**
```text
ฉันอยากวางแผนไปเที่ยว Tokyo 5 วัน ไปกับแฟน (รวม 2 คน)
เราชอบที่เที่ยวแนว History และ Nature

ช่วยทำงานตามขั้นตอนต่อไปนี้ให้หน่อย:
1. ให้ Researcher เช็คสภาพอากาศที่ Tokyo และแนะนำที่เที่ยวตามความสนใจของเรา
2. ถ้าอากาศดูโอเค ให้ Planner ช่วยคำนวณงบประมาณ (สมมติว่าใช้เงินวันละ 6,000 บาทต่อคน)
3. สรุปแผนการเดินทางคร่าวๆ แล้วสั่ง Planner ให้บันทึกข้อมูลทั้งหมดลงไฟล์ชื่อ "trip_tokyo.csv" ให้ด้วย
```

**สิ่งที่ควรเกิดขึ้น (Claude's / VSCode Copilot Process):**
1. เรียก `researcher.get_weather_forecast("Tokyo")`
2. เรียก `researcher.search_attractions("Tokyo", "history")` และ `"nature"`
3. นำข้อมูลมาประมวลผลเป็นแผน
4. เรียก `planner.calculate_budget` (5 วัน, 6000 บาท, 2 คน)
5. เรียก `planner.save_itinerary` เพื่อบันทึกลงไฟล์

---

#### Scenario 2: รื้อฟื้นความจำและแก้ไขแผนเดิม (Context & Memory) 📂
**เป้าหมาย:** ทดสอบการอ่านไฟล์ (Resource) จาก Planner แล้วใช้ Researcher หาข้อมูลเพิ่ม เพื่อมาอัปเดตแผน

**Copy Prompt นี้ไปสั่ง Claude / VSCode Copilot:**
```text
ช่วยเช็ค Resource แผนเที่ยวของ bangkok ที่ฉันเคยบันทึกไว้ให้หน่อย (itinerary://bangkok)
ฉันอยากรู้ว่าในแผนเดิมมีกิจกรรมอะไรบ้าง?

และช่วยให้ Researcher หาที่เที่ยวแนว "Shopping" ใน Bangkok มาเพิ่มให้หน่อย
จากนั้นช่วยอัปเดตไฟล์แผนเดินทาง โดยเพิ่มที่เที่ยวใหม่เข้าไป และปรับงบประมาณเพิ่มอีก 5,000 บาท
```

**สิ่งที่ควรเกิดขึ้น:**
1. Claude / VSCode Copilot จะอ่าน Resource `itinerary://bangkok` (ดึงข้อมูลจากไฟล์ `trip_bangkok.csv`)
2. เรียก `researcher.search_attractions("bangkok", "shopping")`
3. นำข้อมูลเก่าและใหม่มารวมกัน
4. เรียก `planner.save_itinerary` เพื่อบันทึกทับหรืออัปเดตไฟล์เดิม

---

#### Scenario 3: ลองของยาก (Chain of Thought) ⚡
**เป้าหมาย:** สั่งงานแบบกำกวม เพื่อดูว่า Orchestrator ฉลาดพอที่จะเรียก Agent หลายรอบไหม

**Copy Prompt นี้ไปสั่ง Claude / VSCode Copilot:**
```text
ช่วยเปรียบเทียบงบประมาณระหว่างไปเที่ยว London 4 วัน กับ Tokyo 4 วัน ให้หน่อย (งบวันละ 5,000 บาท/คน ไปคนเดียว)
และเช็คสภาพอากาศของทั้งสองเมืองให้ด้วย อันไหนน่าไปกว่ากันในช่วงนี้?
```

**สิ่งที่ควรเกิดขึ้น:**
1. เรียก `researcher.get_weather_forecast` (2 ครั้ง: Tokyo และ London)
2. เรียก `planner.calculate_budget` (2 ครั้ง: Tokyo และ London)
3. Claude / VSCode Copilot จะนำข้อมูลทั้งหมดมาเปรียบเทียบและสรุปให้คุณฟัง

---

#### 💡 วิธีสังเกตผลลัพธ์
ขณะที่ Claude / VSCode Copilot กำลังทำงาน ให้สังเกตที่ **ไอคอนปลั๊กไฟ (หรือ Tool Indicator)** ครับ คุณจะเห็นมันเด้งสลับไปมาระหว่าง:

🔨 `Using Researcher Agent...`
🔨 `Using Planner Agent...`

ถ้าเห็นแบบนี้แสดงว่าระบบ Multi-Agent ของคุณสมบูรณ์แบบแล้วครับ! ลองทดสอบดูได้เลยครับ

---

### 7. PostgreSQL - MCP Server
เรียนรู้วิธีการเชื่อมต่อ MCP Server กับฐานข้อมูล PostgreSQL เพื่อจัดเก็บและดึงข้อมูลจากฐานข้อมูลได้อย่างมีประสิทธิภาพ

#### 7.1 เตรียมฐานข้อมูล PostgreSQL
ก่อนอื่น คุณต้องมีฐานข้อมูล PostgreSQL ที่พร้อมใช้งาน คุณสามารถติดตั้ง PostgreSQL บนเครื่องของคุณเอง หรือใช้บริการฐานข้อมูล PostgreSQL บนคลาวด์ เช่น Heroku, AWS RDS, หรือ ElephantSQL

#### 7.2 เตรียมไฟล์ .sql ที่ใช้สร้างตารางตัวอย่าง
สร้างโฟลเดอร์ `sampledb` ในโปรเจ็กต์ของคุณ และเพิ่มไฟล์ `pg_seafoodstoredb.sql` 

#### 7.3 สร้างฐานข้อมูลใหม่ใน PostgreSQL
ใช้คำสั่ง SQL ต่อไปนี้เพื่อสร้างฐานข้อมูลใหม่ชื่อ `seafoodstoredb`:
```sql
CREATE DATABASE seafoodstoredb;
```

#### 7.4 นำเข้าไฟล์ SQL เพื่อสร้างตาราง
ใช้คำสั่งต่อไปนี้ในเทอร์มินัลของคุณเพื่อนำเข้าไฟล์ SQL ที่สร้างตารางตัวอย่าง:
```bash
psql -U postgres -d seafoodstoredb -f path/to/pg_seafoodstoredb.sql
```
แทนที่ `path/to/pg_seafoodstoredb.sql` ด้วยเส้นทางที่ถูกต้องของไฟล์ SQL ของคุณ

#### 7.5 ตั้งค่าเชื่อมต่อกับ PostgreSQL แบบ STDIO ใน Claude Desktop
1. เปิด Claude Desktop
2. ไปที่ Settings > Developer > Local MCP servers
3. คลิก "Edit Config"
4. เพิ่มการเชื่อมต่อใหม่โดยตั้งค่าดังนี้:
    ```json
    {
        "mcpServers": {
            "postgres": {
                "command": "npx",
                "args": [
                    "-y",
                    "@modelcontextprotocol/server-postgres",
                    "postgresql://postgres:password@localhost:5432/seafoodstoredb"
                ]
            }
        }
    ```
   - Name: `postgres`
   - Password: เปลี่ยนเป็นรหัสผ่านที่คุณตั้งไว้สำหรับผู้ใช้ `postgres`
5. บันทึกการตั้งค่าและรีสตาร์ท Claude Desktop

#### 7.6 ตัวอย่างการใช้งาน PostgreSQL MCP Server กับ Claude

ตัวอย่าง Prompt ที่ใช้สอบถามข้อมูลจากฐานข้อมูล:

```text
ลองดูข้อมูลในฐานข้อมูล seafoodstoredb ของ postgresql ของฉันหน่อยมีตารางอะไรบ้างตอนนี้
```

```text
ลองดูใน schema อื่นๆ นอกจาก public ดูครับ
```

```text
ขอดูข้อมูลการขาย
```

```text
รายละเอียดสินค้าในแต่ละออเดอร์
```

```text
หมวดหมู่ที่ทำยอดขายได้มากที่สุด
```

```text
แสดงเป็นกราฟแท่งได้หรือไม่
```

---

### 8. MySQL/MariaDB - MCP Server
เรียนรู้วิธีการเชื่อมต่อ MCP Server กับฐานข้อมูล MySQL/MariaDB เพื่อจัดเก็บและดึงข้อมูลจากฐานข้อมูลได้อย่างมีประสิทธิภาพ

#### 8.1 เตรียมฐานข้อมูล MySQL/MariaDB
ก่อนอื่น คุณต้องมีฐานข้อมูล MySQL หรือ MariaDB ที่พร้อมใช้งาน คุณสามารถติดตั้ง MySQL/MariaDB บนเครื่องของคุณเอง หรือใช้บริการฐานข้อมูล MySQL/MariaDB บนคลาวด์ เช่น Amazon RDS, Google Cloud SQL, หรือ ClearDB

#### 8.2 เตรียมไฟล์ .sql ที่ใช้สร้างตารางตัวอย่าง
สร้างโฟลเดอร์ `sampledb` ในโปรเจ็กต์ของคุณ และเพิ่มไฟล์ `my_seafoodstoredb.sql`

#### 8.3 สร้างฐานข้อมูลใหม่ใน MySQL/MariaDB
ใช้คำสั่ง SQL ต่อไปนี้เพื่อสร้างฐานข้อมูลใหม่ชื่อ `seafoodstoredb`:
```sql
CREATE DATABASE seafoodstoredb;
```

#### 8.4 นำเข้าไฟล์ SQL เพื่อสร้างตาราง
ใช้คำสั่งต่อไปนี้ในเทอร์มินัลของคุณเพื่อนำเข้า
ไฟล์ SQL ที่สร้างตารางตัวอย่าง:
```bash
mysql -u root -p seafoodstoredb < path/to/my_seafoodstoredb.sql
```
แทนที่ `path/to/my_seafoodstoredb.sql` ด้วยเส้นทางที่ถูกต้องของไฟล์ SQL ของคุณ

#### 8.5 ตั้งค่าเชื่อมต่อกับ MySQL/MariaDB แบบ STDIO ใน Claude Desktop
1. เปิด Claude Desktop
2. ไปที่ Settings > Developer > Local MCP servers
3. คลิก "Edit Config"
4. เพิ่มการเชื่อมต่อใหม่โดยตั้งค่าดังนี้:
    ```json
    {
        "mcpServers": {
            "mysql": {
                "command": "uvx",
                "args": [
                    "--from",
                    "mysql-mcp-server",
                    "mysql_mcp_server"
                ],
                "env": {
                    "MYSQL_HOST": "localhost",
                    "MYSQL_PORT": "3306",
                    "MYSQL_USER": "root",
                    "MYSQL_PASSWORD": "your_password_here",
                    "MYSQL_DATABASE": "seafoodstoredb"
                }
            }
        }
    }
    ```
   - Name: `mysql`
   - Password: เปลี่ยนเป็นรหัสผ่านที่คุณตั้งไว้สำหรับผู้ใช้ `root`
5. บันทึกการตั้งค่าและรีสตาร์ท Claude Desktop

#### 8.6 ตัวอย่างการใช้งาน MySQL/MariaDB MCP Server กับ Claude
ตัวอย่าง Prompt ที่ใช้สอบถามข้อมูลจากฐานข้อมูล:

```text
ลองดูข้อมูลในฐานข้อมูล seafoodstoredb ของ mysql ของฉันหน่อยมีตารางอะไรบ้างตอนนี้
```

```text
ขอดูข้อมูลการขาย
```

```text
รายละเอียดสินค้าในแต่ละออเดอร์
```

```text
หมวดหมู่ที่ทำยอดขายได้มากที่สุด
```

```text
แสดงเป็นกราฟแท่งได้หรือไม่
```
---

### สรุป
ในบทนี้เราได้เรียนรู้วิธีการสร้าง Multi-Agent Trip Planner โดยใช้ FastMCP และการตั้งค่า MCP Server เพื่อเชื่อมต่อกับฐานข้อมูล PostgreSQL และ MySQL/MariaDB ผ่าน MCP Server แบบ STDIO ซึ่งช่วยให้เราสามารถจัดการข้อมูลและสร้างแอปพลิเคชันที่มีประสิทธิภาพมากขึ้นได้อย่างง่ายดาย