void main(){
final phone=Phone();
phone.disableWifi();
print(phone.enabled);
phone.enableWiFi();
print(phone.enabled);

}

mixin WiFi{
 bool enabled=false;
  void enableWiFi(){
    enabled=true;
  }
  void disableWifi(){
  enabled=false;
  }
}

class Phone with WiFi{

}