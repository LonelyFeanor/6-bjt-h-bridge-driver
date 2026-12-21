const int PIN_FWD = 11; // İleri yön (PWM)
const int PIN_RWD = 10; // Geri yön (PWM)

void setup() {
  pinMode(PIN_FWD, OUTPUT);
  pinMode(PIN_RWD, OUTPUT);
  analogWrite(PIN_FWD, 0);
  analogWrite(PIN_RWD, 0);
}

void rampaSur(int aktifPin, int pasifPin) {
  analogWrite(pasifPin, 0);

  // 0'dan tam hıza yumuşak kalkış (~1 sn)
  for (int pwm = 0; pwm <= 255; pwm += 5) {
    analogWrite(aktifPin, pwm);
    delay(20);
  }

  delay(400); // Tam hızda kısa bekleme

  // Tam hızdan 0'a yumuşak duruş (~0.5 sn)
  for (int pwm = 255; pwm >= 0; pwm -= 5) {
    analogWrite(aktifPin, pwm);
    delay(10);
  }

  analogWrite(aktifPin, 0);
  delay(300); // Yön değişimi öncesi güvenli ölü zaman (dead-time)
}

void loop() {
  rampaSur(PIN_FWD, PIN_RWD); // İleri rampa
  rampaSur(PIN_RWD, PIN_FWD); // Geri rampa
}