abstract class ConfirmPinEvent {
 ConfirmPinEvent();
}

class ValidatePINConfirm extends ConfirmPinEvent {
  final String pinConfirm;
  final String pinToConfirm;

 ValidatePINConfirm({required this.pinConfirm, required this.pinToConfirm});
}