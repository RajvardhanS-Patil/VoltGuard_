#include <WiFi.h>
#include <Firebase_ESP_Client.h>
#include <ArduinoJson.h>

// Provide the token generation process info.
#include "addons/TokenHelper.h"
// Provide the RTDB payload printing info and other helper functions.
#include "addons/RTDBHelper.h"

/* 1. WIFI SETTINGS */
#define WIFI_SSID "YOUR_WIFI_SSID"
#define WIFI_PASSWORD "YOUR_WIFI_PASSWORD"

/* 2. FIREBASE SETTINGS */
#define FIREBASE_HOST "YOUR_PROJECT_ID-default-rtdb.firebaseio.com"
#define FIREBASE_AUTH "YOUR_DATABASE_SECRET"

/* 3. HARDWARE PIN CONFIGURATION */
#define BTN1 2
#define BTN2 4
#define BTN3 18
#define BTN4 19

#define LED_RED 12
#define LED_GREEN 13
#define LED_YELLOW 14
#define BUZZER 5

#define ACS_SUPPLY 34
#define ACS_CONSUMER 35

/* 4. FIREBASE GLOBALS */
FirebaseData fbdo;
FirebaseAuth auth;
FirebaseConfig config;
bool signupOK = false;
unsigned long sendDataPrevMillis = 0;

/* 5. TELEMETRY STRUCT */
struct Telemetry {
  float supplyCurrent;
  float consumerCurrent;
  float mismatch;
  int theftProbability;
  int riskScore;
  int revenueLeakage;
};

void setup() {
  Serial.begin(115200);

  // Configure Pins
  pinMode(BTN1, INPUT_PULLUP);
  pinMode(BTN2, INPUT_PULLUP);
  pinMode(BTN3, INPUT_PULLUP);
  pinMode(BTN4, INPUT_PULLUP);

  pinMode(LED_RED, OUTPUT);
  pinMode(LED_GREEN, OUTPUT);
  pinMode(LED_YELLOW, OUTPUT);
  pinMode(BUZZER, OUTPUT);

  // Initialize WiFi
  WiFi.begin(WIFI_SSID, WIFI_PASSWORD);
  Serial.print("Connecting to Wi-Fi");
  while (WiFi.status() != WL_CONNECTED) {
    Serial.print(".");
    delay(300);
  }
  Serial.println("\nConnected to Wi-Fi!");

  // Initialize Firebase
  config.database_url = FIREBASE_HOST;
  config.signer.tokens.legacy_token = FIREBASE_AUTH; // Using DB secret for prototype speed

  Firebase.begin(&config, &auth);
  Firebase.reconnectWiFi(true);
}

// Map the 4-bit button state (0 to 15) to realistic telemetry
Telemetry generateTelemetry(int stateMatrix) {
  Telemetry t;
  
  // Base healthy consumption (e.g., 2.0A)
  float baseCurrent = 2.0; 

  switch(stateMatrix) {
    case 0: // 0000: Normal Standby
      t.supplyCurrent = 0.5;
      t.consumerCurrent = 0.5;
      t.mismatch = 0.0;
      t.theftProbability = 0;
      t.riskScore = 5;
      t.revenueLeakage = 0;
      break;

    case 1: // 0001: Low Risk (High load, but matching)
      t.supplyCurrent = 8.4;
      t.consumerCurrent = 8.3;
      t.mismatch = 0.1;
      t.theftProbability = 5;
      t.riskScore = 15;
      t.revenueLeakage = 0;
      break;

    case 2: // 0010: Suspicious Leakage (Small discrepancy)
      t.supplyCurrent = 5.0;
      t.consumerCurrent = 4.5;
      t.mismatch = 0.5;
      t.theftProbability = 35;
      t.riskScore = 40;
      t.revenueLeakage = 250;
      break;

    case 4: // 0100: Meter Tampering (Partial bypass)
      t.supplyCurrent = 9.2;
      t.consumerCurrent = 5.1;
      t.mismatch = 4.1;
      t.theftProbability = 65;
      t.riskScore = 75;
      t.revenueLeakage = 1800;
      break;

    case 8: // 1000: Illegal Hooking (Direct line tap)
      t.supplyCurrent = 12.5;
      t.consumerCurrent = 0.2;
      t.mismatch = 12.3;
      t.theftProbability = 95;
      t.riskScore = 98;
      t.revenueLeakage = 5600;
      break;

    case 15: // 1111: Confirmed Massive Theft + Tamper
      t.supplyCurrent = 18.0;
      t.consumerCurrent = 0.0;
      t.mismatch = 18.0;
      t.theftProbability = 100;
      t.riskScore = 100;
      t.revenueLeakage = 8500;
      break;

    default: // Dynamic handling of any other button combination
      // Calculate dynamic load based on active buttons
      float factor = stateMatrix * 0.8;
      
      // If higher bits are set, it's more likely theft
      if (stateMatrix > 7) { 
        t.supplyCurrent = 10.0 + factor;
        t.consumerCurrent = 2.0;
        t.mismatch = t.supplyCurrent - t.consumerCurrent;
        t.theftProbability = 70 + (stateMatrix * 1.5);
        t.riskScore = 80 + stateMatrix;
        t.revenueLeakage = (t.mismatch * 220.0 * 24.0) / 1000.0 * 10.0; // Rough cost calc
      } else {
        t.supplyCurrent = 4.0 + factor;
        t.consumerCurrent = t.supplyCurrent - (stateMatrix * 0.1);
        t.mismatch = t.supplyCurrent - t.consumerCurrent;
        t.theftProbability = stateMatrix * 5;
        t.riskScore = stateMatrix * 6;
        t.revenueLeakage = 0;
      }
      
      // Cap values
      if(t.theftProbability > 100) t.theftProbability = 100;
      if(t.riskScore > 100) t.riskScore = 100;
      break;
  }

  // Add micro-fluctuations for realism
  float noise = (random(-5, 5) / 100.0);
  t.supplyCurrent += noise;
  if(t.supplyCurrent < 0) t.supplyCurrent = 0;

  return t;
}

void loop() {
  if (Firebase.ready() && (millis() - sendDataPrevMillis > 2000 || sendDataPrevMillis == 0)) {
    sendDataPrevMillis = millis();

    // 1. Read Button Matrix (Active LOW due to INPUT_PULLUP)
    int b1 = !digitalRead(BTN1);
    int b2 = !digitalRead(BTN2);
    int b3 = !digitalRead(BTN3);
    int b4 = !digitalRead(BTN4);

    // Convert to 4-bit integer
    int stateMatrix = (b4 << 3) | (b3 << 2) | (b2 << 1) | b1;

    // 2. Generate Dynamic Telemetry
    Telemetry data = generateTelemetry(stateMatrix);

    // 3. Hardware Interventions & LED logic
    digitalWrite(LED_GREEN, LOW);
    digitalWrite(LED_YELLOW, LOW);
    digitalWrite(LED_RED, LOW);
    digitalWrite(BUZZER, LOW);

    if (data.theftProbability <= 20) {
      digitalWrite(LED_GREEN, HIGH);
    } else if (data.theftProbability <= 50) {
      digitalWrite(LED_YELLOW, HIGH);
    } else if (data.theftProbability <= 80) {
      digitalWrite(LED_YELLOW, HIGH);
      digitalWrite(LED_RED, HIGH);
    } else {
      digitalWrite(LED_RED, HIGH);
      // Pulse buzzer for severe theft
      if (millis() % 1000 < 500) {
        digitalWrite(BUZZER, HIGH);
      }
    }

    // 4. Construct JSON Payload
    FirebaseJson json;
    json.set("node_id", "house_e");
    json.set("supply_current", data.supplyCurrent);
    json.set("consumer_current", data.consumerCurrent);
    json.set("mismatch", data.mismatch);
    json.set("theft_probability", data.theftProbability);
    json.set("ai_risk_score", data.riskScore);
    json.set("revenue_leakage", data.revenueLeakage);
    
    // Add fake voltage and power factor for completeness
    json.set("voltage", 220.0 + (random(-20, 20) / 10.0));
    json.set("power_factor", 0.95);

    // 5. Publish to Firebase RTDB
    String path = "/grid_telemetry/sector_7g/house_e";
    Serial.printf("Publishing state matrix: %d -> TheftProb: %d%%\n", stateMatrix, data.theftProbability);
    
    if (Firebase.RTDB.setJSON(&fbdo, path.c_str(), &json)) {
      Serial.println("PASSED");
    } else {
      Serial.println("FAILED");
      Serial.println(fbdo.errorReason());
    }
  }
}
