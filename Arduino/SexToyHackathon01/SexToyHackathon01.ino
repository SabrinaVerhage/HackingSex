/*
 Motor Control with a Transistor

 This example shows you how to control a motor using a transistor.
 The Arduino will control a transistor via PWM.

 The circuit :
 * BC547 NPN transistor, with the Base connected to digital pin 11, the Emitter to GND,
   and the Collector to one lead from the motor (with the other motor lead to 5V)
 * a diode across the motor's leads, with the striped side connected to the 5V

 The Arduino can only provide 40mA at 5V on its pins. Most motors require
 more current to overcome inertia and run. A transistor
 can act as a digital switch, enabling the Arduino to control loads with
 higher electrical requirements.

 Based on 'Motor Control with a Transistor' by Scott Fitzgerald
 edited by Sabrina Verhage

 */

// the transistor which controls the motor will be attached to pin 11
const int motorControl = 11;

// the setup routine runs once when you press reset:
void setup() {

  // make the transistor's pin an output:
  pinMode(motorControl, OUTPUT);  
}

// the loop routine runs over and over again forever:
void loop() {

  analogWrite(motorControl, 255);
  delay(1000);

  analogWrite(motorControl, 0);
  delay(1000);  

}
