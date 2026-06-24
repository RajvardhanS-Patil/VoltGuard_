# VoltGuard Hardware Node

This directory contains the firmware and documentation for the physical VoltGuard edge node. The node is based on an **ESP32 Microcontroller** and serves as the primary data collection and local intervention unit for the VoltGuard network.

## Objectives
1. Measure both **Supply-Side** (Utility) and **Consumer-Side** (House) current simultaneously.
2. Compute the discrepancy (mismatch) to detect potential Phase Bypass or Hooking at the edge.
3. Compute a raw **Theft Probability** score.
4. Execute local intervention (trigger Relay to cut power, sound Buzzer, light LED) if the mismatch exceeds safety/theft thresholds.
5. Stream real-time JSON telemetry directly to the **Firebase Realtime Database** for consumption by the Flutter Digital Twin.

---

## 1. Hardware Requirements
- **Microcontroller**: ESP32 Development Board (e.g., NodeMCU-32S)
- **Current Sensors**: 2x ACS712 (20A or 30A module recommended)
- **Relay Module**: 5V/3.3V 1-Channel Relay Module (capable of handling 220V/10A+ AC)
- **Alerts**: 1x Active Buzzer, 2x LEDs (Red, Green), 2x 220Ω Resistors
- **Misc**: Breadboard, jumper wires, 5V Power Supply.

---

## 2. Pin Mapping

| Component | ESP32 GPIO Pin | Description |
| :--- | :--- | :--- |
| **ACS712 (Supply)** | `GPIO 34` (ADC1_CH6) | Measures utility supply line current (Analog Input) |
| **ACS712 (Consumer)** | `GPIO 35` (ADC1_CH7) | Measures consumer line current (Analog Input) |
| **Relay Module** | `GPIO 25` | Controls main power feed (Digital Output) |
| **Buzzer** | `GPIO 26` | Sounds local alarm on theft detection (Digital Output) |
| **LED (Red)** | `GPIO 27` | Illuminates on theft detection/fault (Digital Output) |
| **LED (Green)** | `GPIO 14` | Illuminates when system is healthy/normal (Digital Output) |

> [!WARNING]
> Ensure the ACS712 modules you use are 3.3V compatible, or use a voltage divider on the analog output. Connecting 5V analog signals directly to the ESP32 GPIO can damage the ADC pins.

---

## 3. Wiring Diagram Description

1. **Powering Components**: 
   - Connect the `VIN` or `5V` pin of the ESP32 to a stable 5V power source.
   - Connect all `GND` pins of the sensors, relay, and buzzer to the ESP32 `GND`.
2. **Current Sensors (ACS712)**:
   - Connect the `OUT` pin of the Supply Sensor to ESP32 `GPIO 34`.
   - Connect the `OUT` pin of the Consumer Sensor to ESP32 `GPIO 35`.
   - Wire the AC Supply Live wire *in series* through the Supply Sensor terminal blocks.
   - Wire the Consumer Live wire *in series* through the Consumer Sensor terminal blocks.
3. **Relay Module**:
   - Connect the `IN` or `SIG` pin of the relay to ESP32 `GPIO 25`.
   - Wire the Consumer Live wire through the Relay's `COM` and `NO` (Normally Open) terminals so the ESP32 can cut power.
4. **Indicators**:
   - Connect the Buzzer positive terminal to ESP32 `GPIO 26`.
   - Connect the Red LED anode (long leg) to ESP32 `GPIO 27` through a 220Ω resistor.
   - Connect the Green LED anode to ESP32 `GPIO 14` through a 220Ω resistor.

---

## 4. Firebase RTDB Payload Structure

The ESP32 publishes a continuous stream to `/telemetry/{nodeId}`. The Flutter application listens to this path.

```json
{
  "timestamp": 1698765432000,
  "nodeId": "house_e",
  "supplyCurrent": 12.5,
  "consumerCurrent": 4.2,
  "mismatch": 8.3,
  "theftProbability": 92.5,
  "relayState": 1,
  "alertActive": true
}
```

---

## 5. Deployment Instructions

### Software Setup (Arduino IDE)
1. Install the **ESP32 Board Package** in the Arduino IDE Boards Manager.
2. Install the following libraries via the Library Manager:
   - `Firebase ESP32 Client` (by mobizt)
   - `ArduinoJson` (by Benoit Blanchon)
   - `NTPClient` (for epoch timestamps)

### Flashing the Firmware
1. Open `voltguard_node/voltguard_node.ino`.
2. Update the configuration constants at the top of the file:
   - `WIFI_SSID` and `WIFI_PASSWORD`
   - `FIREBASE_HOST` (e.g., `voltguard-demo-default-rtdb.firebaseio.com`)
   - `FIREBASE_AUTH` (Database Secret)
   - `NODE_ID` (e.g., `"house_e"`)
3. Connect your ESP32 via USB.
4. Select your specific ESP32 board and COM port in the IDE.
5. Click **Upload**.

### Future Expansion
The firmware is designed to be easily extensible. 
- **Voltage Sensor**: A ZMPT101B module can be added to an open ADC pin (e.g., `GPIO 32`) to measure real-time voltage and calculate Power (W) and Power Factor.
- **Smart Meter Integration**: Serial communication (RS485/Modbus) can be added to read directly from a utility-grade smart meter instead of relying purely on the ACS712.
