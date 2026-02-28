import websockets.*;

WebsocketClient socket;

/*
 Communicate to Intiface through websockets.

 This example shows you how to control a sex toy using Intiface,
 with a simple Processing app. 
 by Sabrina Verhage

*/

boolean deviceon = false;

void setup(){
  //this sets the size of the window
  size(500,500);
  
  //setup the websocket to Intiface
  socket = new WebsocketClient(this, "ws://localhost:12345/");
  //need to do this at startup
  RequestServerInfo();

}

void draw(){
  if(deviceon) background(0, 255, 0);
  else background(255, 0, 0);

  fill(0);
  text("click to turn on and off", 10, 40);
  text("move mouse left and right to control the intensity", 10, 60);
  
}

void mouseMoved() {
  //here we are keeping track when the mouse is moved
  
  if(deviceon) {
    float mapWidth = map(mouseX, 0, width, 0, 1);
    VibrateCmd(0, mapWidth);
    //VibrateCmd(1, mapWidth);
  }
  
}

void mouseDragged() {
  //also update intensity when dragging (mouse moved with button held)
  
  if(deviceon) {
    float mapWidth = map(mouseX, 0, width, 0, 1);
    VibrateCmd(0, mapWidth);
    //VibrateCmd(1, mapWidth);
  }
  
}

void mousePressed() {
  //here we check when the mouse button is pressed
  
  deviceon = !deviceon;
  if(!deviceon) {
    StopDeviceCmd(0);
    //StopDeviceCmd(1);
  }
}

void keyPressed() {

  if(key == 'l') {
    RequestDeviceList();
    //this prints a list of all the available devices to the console
    //find your device and its DeviceIndex
  }

  if(key == 'v') {
    VibrateCmd(0, random(1));
    //this is the Vibrate command
    //the first value it expects is the DeviceIndex
    //the second value is the vibrator speed between 0 and 1
  }
  
  if(key == 'b') {
    StopDeviceCmd(0);
    //this is the stop device command
    //the value it expects is the DeviceIndex
  }
}
