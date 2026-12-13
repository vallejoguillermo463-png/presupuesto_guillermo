
import 'package:flutter/material.dart';

void main() {
  runApp(const PresupuestoApp());
}

// Configuración principal de la aplicación
class PresupuestoApp extends StatelessWidget {
  const PresupuestoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Presupuesto de viaje',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF173B63),
        ),
        useMaterial3: true,
      ),
      home: const TripBudgetScreen(),
    );
  }
}

// Pantalla principal con estado
class TripBudgetScreen extends StatefulWidget {
  const TripBudgetScreen({super.key});

  @override
  State<TripBudgetScreen> createState() {
    return _TripBudgetScreenState();
  }
}

class _TripBudgetScreenState extends State<TripBudgetScreen> {
  // Colores principales
  final Color azulOscuro = const Color(0xFF173B63);
  final Color azulClaro = const Color(0xFF3977B5);

  // Controladores de los campos
  final TextEditingController hospedajeController =
      TextEditingController();

  final TextEditingController alimentacionController =
      TextEditingController();

  // Variables de estado
  double? total;
  String resultado = 'Presupuesto estimado';
  String mensajeError = '';

  // Método para realizar los cálculos
  void calcularPresupuesto(int dias) {
    FocusScope.of(context).unfocus();

    String textoHospedaje =
        hospedajeController.text.trim();

    String textoAlimentacion =
        alimentacionController.text.trim();

    // Validar campos vacíos
    if (textoHospedaje.isEmpty ||
        textoAlimentacion.isEmpty) {
      mostrarError('Completa ambos campos para continuar.');
      return;
    }

    // Conversión segura de los valores
    double? hospedaje = double.tryParse(
      textoHospedaje.replaceAll(',', '.'),
    );

    double? alimentacion = double.tryParse(
      textoAlimentacion.replaceAll(',', '.'),
    );

    // Validar datos numéricos
    if (hospedaje == null ||
        alimentacion == null ||
        !hospedaje.isFinite ||
        !alimentacion.isFinite) {
      mostrarError('Ingresa valores numéricos válidos.');
      return;
    }

    // Validar valores negativos
    if (hospedaje < 0 || alimentacion < 0) {
      mostrarError('Los costos no pueden ser negativos.');
      return;
    }

    // Realizar la operación
    double calculo = (hospedaje + alimentacion) * dias;

    // Validar resultados excesivamente grandes
    if (!calculo.isFinite) {
      mostrarError('Los valores ingresados son demasiado grandes.');
      return;
    }

    // Actualizar el estado
    setState(() {
      total = calculo;

      resultado = dias == 1
          ? 'Presupuesto para 1 día'
          : 'Presupuesto para 7 días';

      mensajeError = '';
    });
  }

  // Método para mostrar errores
  void mostrarError(String mensaje) {
    setState(() {
      mensajeError = mensaje;
      total = null;
      resultado = 'Presupuesto estimado';
    });
  }

  // Método para limpiar los datos
  void limpiarCampos() {
    FocusScope.of(context).unfocus();

    hospedajeController.clear();
    alimentacionController.clear();

    setState(() {
      total = null;
      resultado = 'Presupuesto estimado';
      mensajeError = '';
    });
  }

  // Liberar los controladores
  @override
  void dispose() {
    hospedajeController.dispose();
    alimentacionController.dispose();
    super.dispose();
  }

  // Diseño de la pantalla principal
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE9F1FA),

      // Barra superior
      appBar: AppBar(
        backgroundColor: azulOscuro,
        foregroundColor: Colors.white,
        centerTitle: true,
        leading: const Icon(Icons.flight),
        title: const Text(
          'Presupuesto de viaje',
          style: TextStyle(fontSize: 19),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Center(
            child: Container(
              constraints: const BoxConstraints(
                maxWidth: 420,
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Encabezado de la aplicación
                  Container(
                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: azulOscuro,
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: const Column(
                      children: [
                        Icon(
                          Icons.luggage,
                          size: 48,
                          color: Colors.white,
                        ),

                        SizedBox(height: 10),

                        Text(
                          'Planifica tu próximo viaje',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                        SizedBox(height: 8),

                        Text(
                          'Calcula tus gastos diarios y organiza '
                          'tu presupuesto.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Tarjeta de ingreso de datos
                  Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Gastos diarios',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.bold,
                            color: azulOscuro,
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Campo de hospedaje
                        crearCampo(
                          hospedajeController,
                          'Costo diario de hospedaje',
                          'Ej. 25.50',
                          Icons.hotel,
                        ),

                        const SizedBox(height: 16),

                        // Campo de alimentación
                        crearCampo(
                          alimentacionController,
                          'Costo diario de alimentación',
                          'Ej. 15.00',
                          Icons.restaurant,
                        ),

                        const SizedBox(height: 18),

                        // Botón para calcular un día
                        ElevatedButton.icon(
                          onPressed: () {
                            calcularPresupuesto(1);
                          },
                          icon: const Icon(Icons.today),
                          label: const Text('Calcular 1 día'),

                          style: ElevatedButton.styleFrom(
                            backgroundColor: azulOscuro,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(14),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(10),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Botón para calcular una semana
                        ElevatedButton.icon(
                          onPressed: () {
                            calcularPresupuesto(7);
                          },
                          icon: const Icon(Icons.calendar_month),
                          label: const Text(
                            'Calcular semana (7 días)',
                            textAlign: TextAlign.center,
                          ),

                          style: ElevatedButton.styleFrom(
                            backgroundColor: azulClaro,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(14),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(10),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Botón para limpiar
                        OutlinedButton.icon(
                          onPressed: limpiarCampos,
                          icon: const Icon(Icons.cleaning_services),
                          label: const Text('Limpiar'),

                          style: OutlinedButton.styleFrom(
                            foregroundColor: azulOscuro,
                            padding: const EdgeInsets.all(14),
                            side: BorderSide(color: azulOscuro),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Mensaje de validación
                  if (mensajeError.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(top: 14),
                      padding: const EdgeInsets.all(12),

                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE8E8),
                        borderRadius: BorderRadius.circular(10),
                      ),

                      child: Row(
                        children: [
                          const Icon(
                            Icons.error_outline,
                            color: Colors.red,
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              mensajeError,
                              style: const TextStyle(
                                color: Colors.red,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 18),

                  // Tarjeta del resultado
                  Container(
                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFFB9D0E8),
                      ),
                    ),

                    child: Column(
                      children: [
                        Icon(
                          Icons.account_balance_wallet,
                          size: 38,
                          color: azulOscuro,
                        ),

                        const SizedBox(height: 8),

                        Text(
                          resultado,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black54,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          total == null
                              ? '—'
                              : '\$${total!.toStringAsFixed(2)}',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.bold,
                            color: azulOscuro,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          total == null
                              ? 'Ingresa tus gastos y realiza un cálculo.'
                              : 'Total de hospedaje y alimentación',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Información del estudiante
                  Text(
                    'Segundo Guillermo Vallejo Yepez',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: azulOscuro,
                    ),
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    'Desarrollo de Software | Práctica S5.01',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.black54,
                    ),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Método reutilizable para los campos de texto
  Widget crearCampo(
    TextEditingController controlador,
    String etiqueta,
    String ejemplo,
    IconData icono,
  ) {
    return TextField(
      controller: controlador,

      keyboardType: const TextInputType.numberWithOptions(
        decimal: true,
      ),

      decoration: InputDecoration(
        labelText: etiqueta,
        hintText: ejemplo,
        prefixIcon: Icon(icono, color: azulOscuro),
        prefixText: '\$ ',
        filled: true,
        fillColor: const Color(0xFFF4F7FB),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(
            color: azulClaro,
            width: 2,
          ),
        ),
      ),
    );
  }
}
