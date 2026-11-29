
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/usuario.dart';

class RegisterService {
  // Dirección de la API en la computadora.
  static const String baseUrl = 'http://192.168.1.149:5152';

  // Registrar un usuario mediante la API REST.
  Future<bool> registrarUsuario(Usuario usuario) async {
    final url = Uri.parse('$baseUrl/api/Usuarios');

    try {
      final respuesta = await http
          .post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode(usuario.toApiJson()),
      )
          .timeout(const Duration(seconds: 15));

      // Registro exitoso.
      if (respuesta.statusCode == 201 ||
          respuesta.statusCode == 200) {
        return true;
      }

      // Número de control duplicado.
      if (respuesta.statusCode == 409) {
        return false;
      }

      throw Exception(
        'Error del servidor (${respuesta.statusCode}): '
            '${respuesta.body}',
      );
    } catch (e) {
      throw Exception('No fue posible registrar el usuario: $e');
    }
  }
}
