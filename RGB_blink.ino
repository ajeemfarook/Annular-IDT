#include <Adafruit_NeoPixel.h>

// Pins
#define BIG_RING_PIN 6
#define SMALL_RING_PIN 5

// LED counts
#define BIG_RING_SIZE 24
#define SMALL_RING_SIZE 8

Adafruit_NeoPixel bigRing(BIG_RING_SIZE, BIG_RING_PIN, NEO_GRB + NEO_KHZ800);
Adafruit_NeoPixel smallRing(SMALL_RING_SIZE, SMALL_RING_PIN, NEO_GRB + NEO_KHZ800);

// Timing
#define BLINK_DELAY 2000

void setup() {
  bigRing.begin();
  smallRing.begin();

  bigRing.show();
  smallRing.show();

  Serial.begin(115200);
  Serial.println("Sequential small -> big ring rotation starting...");
}

void loop() {

  uint32_t colors[3] = {
    bigRing.Color(128, 0, 0),   // Red
    bigRing.Color(0, 128, 0),   // Green
    bigRing.Color(0, 0, 128)    // Blue
  };

  const char* colorNames[3] = {"RED", "GREEN", "BLUE"};

  for (int c = 0; c < 3; c++) {

    Serial.print("Color cycle: ");
    Serial.println(colorNames[c]);

    // =========================
    // 1. SMALL RING FIRST
    // =========================
    Serial.println("Small ring scan start");

    for (int i = 0; i < SMALL_RING_SIZE; i++) {

      bigRing.clear();
      smallRing.clear();

      smallRing.setPixelColor(i, colors[c]);

      smallRing.show();
      bigRing.show();

      delay(BLINK_DELAY);

      Serial.print("C:");
      Serial.print(colorNames[c]);
      Serial.print(",RING:SMALL,LED:");
      Serial.print(i);
      Serial.print(",T:");
      Serial.println(millis());
    }

    Serial.println("Small ring scan done");

    delay(500);

    // =========================
    // 2. BIG RING AFTER
    // =========================
    Serial.println("Big ring scan start");

    for (int i = 0; i < BIG_RING_SIZE; i++) {

      bigRing.clear();
      smallRing.clear();

      bigRing.setPixelColor(i, colors[c]);

      bigRing.show();
      smallRing.show();

      delay(BLINK_DELAY);

      Serial.print("C:");
      Serial.print(colorNames[c]);
      Serial.print(",RING:BIG,LED:");
      Serial.print(i);
      Serial.print(",T:");
      Serial.println(millis());
    }

    Serial.println("Big ring scan done");

    delay(1000);
  }

  Serial.println("Full RGB cycle completed");
  delay(2000);
}
