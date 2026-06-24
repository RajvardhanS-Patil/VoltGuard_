#include <WiFi.h>
#include <Firebase_ESP_Client.h>

// Provide the token generation process info.
#include "addons/TokenHelper.h"
// Provide the RTDB payload printing info and other helper functions.
#include "addons/RTDBHelper.h"

// -------------------------------------------------------------------------
// SECRETS & CONFIGURATION
// -------------------------------------------------------------------------
#define WIFI_SSID "LIGHT"
#define WIFI_PASSWORD "aaaaAA1."

#define API_KEY "AIzaSyAwFbd7HPlDb3hx3-bpC939lgrVFdEh0Qw"
#define DATABASE_URL "https://voltguard-5d05c-default-rtdb.asia-southeast1.firebasedatabase.app"

// -------------------------------------------------------------------------
// HARDWARE PINS
// -------------------------------------------------------------------------
#define LED_GREEN 13
#define LED_YELLOW 14
#define LED_RED 12
#define BUZZER 5

// -------------------------------------------------------------------------
// FIREBASE OBJECTS
// -------------------------------------------------------------------------
FirebaseData fbdo;
FirebaseAuth auth;
FirebaseConfig config;
bool signupOK = false;

// -------------------------------------------------------------------------
// TIMERS
// -------------------------------------------------------------------------
unsigned long lastUpdateMillis = 0;
const unsigned long POLLING_INTERVAL = 2000;

// -------------------------------------------------------------------------
// SETUP
// -------------------------------------------------------------------------
void setup() {
  Serial.begin(115200);

  // Initialize Pins
  pinMode(LED_GREEN, OUTPUT);
  pinMode(LED_YELLOW, OUTPUT);
  pinMode(LED_RED, OUTPUT);
  pinMode(BUZZER, OUTPUT);

  // Default hardware state
  digitalWrite(LED_GREEN, LOW);
  digitalWrite(LED_YELLOW, LOW);
  digitalWrite(LED_RED, LOW);
  digitalWrite(BUZZER, LOW);

  // Connect WiFi
  WiFi.begin(WIFI_SSID, WIFI_PASSWORD);
  Serial.print("Connecting to Wi-Fi");
  while (WiFi.status() != WL_CONNECTED) {
    Serial.print(".");
    delay(300);
  }
  Serial.println("\nConnected to Wi-Fi");

  // Configure Firebase
  config.api_key = API_KEY;
  config.database_url = DATABASE_URL;

  // Sign up anonymously
  if (Firebase.signUp(&config, &auth, "", "")) {
    Serial.println("Firebase Auth Successful");
    signupOK = true;
  } else {
    Serial.printf("Firebase Auth Error: %s\n", config.signer.signupError.message.c_str());
  }

  // Assign callback function for long running token generation task
  config.token_status_callback = tokenStatusCallback; 
  
  Firebase.begin(&config, &auth);
  Firebase.reconnectWiFi(true);
}

// -------------------------------------------------------------------------
// MAIN LOOP
// -------------------------------------------------------------------------
void loop() {
  // Watchdog: Reconnect WiFi if dropped
  if (WiFi.status() != WL_CONNECTED) {
    Serial.println("WiFi dropped. Reconnecting...");
    WiFi.disconnect();
    WiFi.begin(WIFI_SSID, WIFI_PASSWORD);
    unsigned long startAttempt = millis();
    while (WiFi.status() != WL_CONNECTED && millis() - startAttempt < 10000) {
      delay(500);
      Serial.print(".");
    }
    if (WiFi.status() == WL_CONNECTED) Serial.println("\nReconnected!");
  }

  // Polling loop
  if (millis() - lastUpdateMillis >= POLLING_INTERVAL) {
    lastUpdateMillis = millis();

    if (Firebase.ready() && signupOK) {
      readFirebaseAndActuate();
    }
  }
}

// -------------------------------------------------------------------------
// FIREBASE READING & ACTUATION
// -------------------------------------------------------------------------
void readFirebaseAndActuate() {
  String path = "/grid_telemetry/sector_7g/house_e/theft_probability";
  
  Serial.println("------ FIREBASE READ ------");
  
  if (Firebase.RTDB.getInt(&fbdo, path.c_str())) {
    int theft_probability = fbdo.intData();
    Serial.println("Firebase Read Success");
    Serial.print("Current theft_probability: ");
    Serial.println(theft_probability);

    bool greenOn = false;
    bool yellowOn = false;
    bool redOn = false;
    bool buzzerOn = false;
    String alertLevel = "";

    if (theft_probability < 30) {
      greenOn = true;
      alertLevel = "NORMAL (Green)";
    } 
    else if (theft_probability >= 30 && theft_probability < 70) {
      yellowOn = true;
      alertLevel = "WARNING (Yellow)";
    } 
    else if (theft_probability >= 70 && theft_probability < 90) {
      redOn = true;
      alertLevel = "CRITICAL (Red)";
    } 
    else if (theft_probability >= 90) {
      redOn = true;
      buzzerOn = true;
      alertLevel = "ALARM (Red + Buzzer)";
    }

    // Actuate Hardware UI
    digitalWrite(LED_GREEN, greenOn ? HIGH : LOW);
    digitalWrite(LED_YELLOW, yellowOn ? HIGH : LOW);
    digitalWrite(LED_RED, redOn ? HIGH : LOW);
    digitalWrite(BUZZER, buzzerOn ? HIGH : LOW);

    Serial.print("Current alert level: ");
    Serial.println(alertLevel);
    Serial.println("---------------------------");

  } else {
    Serial.print("Firebase Read Failure: ");
    Serial.println(fbdo.errorReason());
    Serial.println("---------------------------");
  }
}