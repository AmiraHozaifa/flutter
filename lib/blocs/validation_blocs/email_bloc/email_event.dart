abstract class EmailEvent {
 EmailEvent();
}

class ValidateEmail extends EmailEvent {
  final String email;

 ValidateEmail({required this.email});
}