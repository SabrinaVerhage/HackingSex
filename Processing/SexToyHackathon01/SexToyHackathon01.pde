import websockets.*;

WebsocketClient socket;

/*
 Communicate to Intiface through websockets.

 This example shows you how to control a sex toy using Intiface.
 by Sabrina Verhage

*/


void setup(){
  //this sets the size of the window
  size(200,200);
  
  //setup the websocket to Intiface
  socket = new WebsocketClient(this, "ws://localhost:12345/"); 
  //need to do this at startup
  RequestServerInfo();

}

void draw(){
  //we are not drawing anything to the window
    
}

void keyPressed() {
  //this is for keyboard presses
  //when you press the following keys... 
  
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
