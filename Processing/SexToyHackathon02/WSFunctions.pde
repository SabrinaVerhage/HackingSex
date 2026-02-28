
void webSocketEvent(String msg){
  print("this is what we receive back: ");
  println(msg);
  
  JSONArray json = parseJSONArray(msg);
  JSONObject received = json.getJSONObject(0);
  
  
  if(received.hasKey("DeviceAdded")) {
    println("DeviceAdded: ");
    JSONObject DeviceAdded = received.getJSONObject("DeviceAdded");
    JSONObject DeviceMessages = DeviceAdded.getJSONObject("DeviceMessages");
    
    int DeviceIndex = DeviceAdded.getInt("DeviceIndex");
    String DeviceName = DeviceAdded.getString("DeviceName");
    
    println("device messages: " + DeviceMessages);
    println("name: " + DeviceName);
    println("index: " + DeviceIndex);
    
  }
  
  
  if(received.hasKey("DeviceList")) {
    println("DeviceList: ");
    JSONObject DeviceList = received.getJSONObject("DeviceList");
    JSONArray Devices = DeviceList.getJSONArray("Devices");
    
    if(Devices.size() > 0) {
      for(int i = 0; i < Devices.size(); i++) {
        JSONObject Device = Devices.getJSONObject(i);
        
        int DeviceIndex = Device.getInt("DeviceIndex");
        String DeviceName = Device.getString("DeviceName");
        
        println("Device " + i + ": " + DeviceName + " (index: " + DeviceIndex + ")");
        
        JSONObject DeviceMessages = Device.getJSONObject("DeviceMessages");
        println("  supported messages: " + DeviceMessages);
      }
    } else {
      println("No devices found. Make sure your device is connected in Intiface.");
    }

  }

}

void RequestServerInfo() {
  
  JSONArray values = new JSONArray();
  JSONObject message = new JSONObject();
  
  JSONObject info = new JSONObject();
  info.setInt("Id", 1);
  info.setString("ClientName", "Test Client");
  info.setInt("MessageVersion", 1);
  
  message.setJSONObject("RequestServerInfo", info);
  values.setJSONObject(0, message);
  socket.sendMessage(values.toString());
  
}

void RequestDeviceList() {
  
  JSONArray values = new JSONArray();
  JSONObject message = new JSONObject();
  
  JSONObject info = new JSONObject();
  info.setInt("Id", 1);
  
  message.setJSONObject("RequestDeviceList", info);
  values.setJSONObject(0, message);
  socket.sendMessage(values.toString());
  
}

void StartScanning() {
  
  JSONArray values = new JSONArray();
  JSONObject message = new JSONObject();
  
  JSONObject info = new JSONObject();
  info.setInt("Id", 1);
  
  message.setJSONObject("StartScanning", info);
  values.setJSONObject(0, message);
  socket.sendMessage(values.toString());
  
}

void StopScanning() {
  
  JSONArray values = new JSONArray();
  JSONObject message = new JSONObject();
  
  JSONObject info = new JSONObject();
  info.setInt("Id", 1);
  
  message.setJSONObject("StopScanning", info);
  values.setJSONObject(0, message);
  socket.sendMessage(values.toString());
  
}

void SingleMotorVibrateCmd(int devicenum, float speed) {
  
  JSONArray values = new JSONArray();
  JSONObject message = new JSONObject();
  
  JSONObject info = new JSONObject();
  info.setInt("Id", 1);
  info.setInt("DeviceIndex", devicenum);
  info.setFloat("Speed", speed);
  
  message.setJSONObject("SingleMotorVibrateCmd", info);
  values.setJSONObject(0, message);
  socket.sendMessage(values.toString());

}

void ScalarCmd(int devicenum, float scalar, String actuatorType) {
  
  JSONArray values = new JSONArray();
  JSONObject message = new JSONObject();
  
  JSONArray scalars = new JSONArray();
  JSONObject scalarinfo = new JSONObject();
  scalarinfo.setInt("Index", 0);
  scalarinfo.setFloat("Scalar", scalar);
  scalarinfo.setString("ActuatorType", actuatorType);
  
  scalars.setJSONObject(0, scalarinfo);
  
  JSONObject info = new JSONObject();
  info.setInt("Id", 1);
  info.setInt("DeviceIndex", devicenum);
  info.setJSONArray("Scalars", scalars);
  
  message.setJSONObject("ScalarCmd", info);
  values.setJSONObject(0, message);
  socket.sendMessage(values.toString());
  
}

void VibrateCmd(int devicenum, float speed) {
  
  JSONArray values = new JSONArray();
  JSONObject message = new JSONObject();
  
  JSONArray speeds = new JSONArray();
  JSONObject speedinfo = new JSONObject();
  speedinfo.setInt("Index", 0);
  speedinfo.setFloat("Speed", speed);
  
  speeds.setJSONObject(0, speedinfo);
  
  JSONObject info = new JSONObject();
  info.setInt("Id", 1);
  info.setInt("DeviceIndex", devicenum);
  info.setJSONArray("Speeds", speeds);
  
  message.setJSONObject("VibrateCmd", info);
  values.setJSONObject(0, message);
  socket.sendMessage(values.toString());
}

void StopDeviceCmd(int devicenum) {
  
  JSONArray values = new JSONArray();
  JSONObject message = new JSONObject();
  
  JSONObject info = new JSONObject();
  info.setInt("Id", 1);
  info.setInt("DeviceIndex", devicenum);
  
  message.setJSONObject("StopDeviceCmd", info);
  values.setJSONObject(0, message);
  socket.sendMessage(values.toString());
}
