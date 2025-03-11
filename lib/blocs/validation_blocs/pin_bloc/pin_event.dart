abstract class PinEvent {
 PinEvent();
}

class ValidatePIN extends PinEvent {
  final String pin;

 ValidatePIN({required this.pin});
}
