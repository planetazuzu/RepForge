/// A safe explanation of an AI failure, without exposing provider diagnostics.
class AiFailure {
  final String message;
  final bool canRetry;
  const AiFailure(this.message, {this.canRetry = true});

  static AiFailure from(Object error, {int? statusCode}) {
    final text = error.toString().toLowerCase();
    if (statusCode == 403 ||
        statusCode == 401 ||
        (statusCode == null &&
            (text.contains('permission_denied') ||
                text.contains('unauthenticated') ||
                text.contains('api key not valid') ||
                text.contains('api key not configured')))) {
      return const AiFailure(
        'Gemini no puede acceder a tu cuenta. Comprueba tu clave de API y el acceso al modelo en Ajustes.',
        canRetry: false,
      );
    }
    if (statusCode == 404 ||
        (statusCode == null &&
            (text.contains('model not found') ||
                text.contains('model is unavailable')))) {
      return const AiFailure(
        'Este modelo de Gemini ya no está disponible. Elige otro modelo en Ajustes.',
        canRetry: false,
      );
    }
    if (statusCode == 429 ||
        text.contains('quota') ||
        text.contains('resource_exhausted')) {
      return const AiFailure(
        'Has alcanzado el límite de uso de Gemini. Espera un poco antes de volver a intentarlo o consulta tu plan de Google AI.',
      );
    }
    if (statusCode == 503 ||
        text.contains('high demand') ||
        text.contains('overloaded')) {
      return const AiFailure(
        'Gemini está ocupado ahora mismo. Vuelve a intentarlo dentro de un momento.',
      );
    }
    if (text.contains('socket') ||
        text.contains('connection') ||
        text.contains('network') ||
        text.contains('clientexception')) {
      return const AiFailure(
        'Se ha perdido la conexión con Gemini. Comprueba tu conexión a Internet e inténtalo de nuevo.',
      );
    }
    if (text.contains('timeout') || text.contains('timed out')) {
      return const AiFailure(
        'Gemini ha tardado demasiado en responder. Vuelve a intentarlo.',
      );
    }
    return const AiFailure(
      'Gemini no ha podido completar la respuesta. Vuelve a intentarlo.',
    );
  }

  @override
  String toString() => message;
}
