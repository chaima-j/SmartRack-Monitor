#include <WiFi.h>
#include <WebServer.h>
#include <WebSocketsServer.h>
#include <Adafruit_Sensor.h>
#include <DHT.h>

// -------------------------------
// CONFIGURATION DES CAPTEURS
// -------------------------------
#define DHTPIN 4     
#define DHTTYPE DHT11
DHT dht(DHTPIN, DHTTYPE);

// HC-SR04
#define TRIG 12
#define ECHO 14

// LEDs
#define LED_VERT 25   
#define LED_JAUNE 26  
#define LED_ROUGE 27  

// -------------------------------
// WIFI
// -------------------------------
const char* ssid = "flutter 3";
const char* password = "123456789";

// -------------------------------
// WebSocket
// -------------------------------
WebSocketsServer webSocket = WebSocketsServer(81);

// -------------------------------
void setup() {
  Serial.begin(74880);

  // Capteurs
  dht.begin();

  pinMode(TRIG, OUTPUT);
  pinMode(ECHO, INPUT);

  pinMode(LED_VERT, OUTPUT);
  pinMode(LED_JAUNE, OUTPUT);
  pinMode(LED_ROUGE, OUTPUT);

  // WiFi
  WiFi.begin(ssid, password);
  Serial.print("Connexion WiFi...");
  while (WiFi.status() != WL_CONNECTED) { 
    delay(500); 
    Serial.print("."); 
  }
  Serial.println("\nConnecté ! IP: " + WiFi.localIP().toString());

  // WebSocket
  webSocket.begin();
  webSocket.onEvent(webSocketEvent);
}

// -------------------------------
float getDistance() {
  digitalWrite(TRIG, LOW); 
  delayMicroseconds(2);
  digitalWrite(TRIG, HIGH); 
  delayMicroseconds(10);
  digitalWrite(TRIG, LOW);

  long duration = pulseIn(ECHO, HIGH);
  float distance = duration * 0.034 / 2.0;
  return distance;
}

// -------------------------------
void updateLED(float temperature) {
  bool danger = false;
  bool warning = false;

  // Exemple : seuils de température pour LEDs
  if (temperature > 35.0) {
    danger = true;
  }
  else if (temperature > 30.0) {
    warning = true;
  }

  digitalWrite(LED_VERT, !(danger || warning));
  digitalWrite(LED_JAUNE, warning);
  digitalWrite(LED_ROUGE, danger);
}

// -------------------------------
void loop() {
  webSocket.loop();

  float temperature = dht.readTemperature();
  float humidity = dht.readHumidity();
  float distance = getDistance();

  updateLED(temperature);

  // Envoi des données via WebSocket
  String data = "{\"temperature\":" + String(temperature) +
                ",\"humidity\":" + String(humidity) +
                ",\"distance\":" + String(distance) +
                "}";
  webSocket.broadcastTXT(data);

  // Affichage Serial
  Serial.println("==== DATA SENSORS ====");
  Serial.println("Temp: " + String(temperature));
  Serial.println("Humidité: " + String(humidity));
  Serial.println("Distance: " + String(distance));
  Serial.println("=======================");

  delay(2000); // 2 secondes
}

// -------------------------------
void webSocketEvent(uint8_t num, WStype_t type, uint8_t * payload, size_t length) {
  // Fonction vide pour l'instant
}
