#include <Encoder.h>

// --- Motor Pinleri ---
#define ENA2 11  // Pitch motor PWM kontrol
#define IN3 6    // Pitch motor yön kontrolü
#define IN4 7    // Pitch motor yön kontrolü

#define ENA1 10  // Yaw motor PWM kontrol
#define IN1 8    // Yaw motor yön kontrolü
#define IN2 9    // Yaw motor yön kontrolü

// --- Encoder Pinleri ---
#define pitchEncoderPinA 3
#define pitchEncoderPinB 2
#define yawEncoderPinA 19
#define yawEncoderPinB 18

// Encoder nesneleri oluştur
Encoder pitchEncoder(pitchEncoderPinA, pitchEncoderPinB);
Encoder yawEncoder(yawEncoderPinA, yawEncoderPinB);

void setup() {
  Serial.begin(115200);
  
  // Motor pinlerini çıkış olarak ayarla
  pinMode(ENA1, OUTPUT);
  pinMode(IN1, OUTPUT);
  pinMode(IN2, OUTPUT);

  pinMode(ENA2, OUTPUT);
  pinMode(IN3, OUTPUT);
  pinMode(IN4, OUTPUT);

  // Encoder pinlerini giriş olarak ayarla
  pinMode(pitchEncoderPinA, INPUT);
  pinMode(pitchEncoderPinB, INPUT);
  pinMode(yawEncoderPinA, INPUT);
  pinMode(yawEncoderPinB, INPUT);
}

void loop() {
  // --- Encoder Okuma ---
  int pitchReading = pitchEncoder.read();
  int yawReading = yawEncoder.read();

  // Encoder verilerini seri port üzerinden MATLAB Simulink'e gönder
  Serial.print(" Pitch_Angle=");
  Serial.print(pitchReading);
  Serial.print(",");
  Serial.print(" Yaw_Angle=");
  Serial.println(yawReading);

  // --- Simulink'ten Veri Alma ---
  if (Serial.available()) {
    int pitchData = Serial.parseInt(); // Pitch PWM değeri
    int yawData = Serial.parseInt();   // Yaw PWM değeri

    // --- Motor Kontrolü ---
    controlMotor(ENA1, IN1, IN2, pitchData); // Pitch motor kontrolü
    controlMotor(ENA2, IN3, IN4, yawData);   // Yaw motor kontrolü
  }

  delay(20);  // Gerekirse gecikmeyi ayarla
}

// --- Motor Kontrol Fonksiyonu ---
void controlMotor(int pwmPin, int in1, int in2, int speed) {
  speed = constrain(speed, -255, 255); // PWM değerlerini sınırla

  if (speed > 0) {
    digitalWrite(in1, LOW);
    digitalWrite(in2, HIGH);
    analogWrite(pwmPin, speed);
  } else {
    digitalWrite(in1, HIGH);
    digitalWrite(in2, LOW);
    analogWrite(pwmPin, -speed); // Mutlak değer al
  }
}
