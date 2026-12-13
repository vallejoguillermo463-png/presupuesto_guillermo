# Calculadora de Presupuesto de Viaje

## Datos del estudiante

- **Estudiante:** Segundo Guillermo Vallejo Yepez
- **Carrera:** Desarrollo de Software
- **Asignatura:** Programación de Aplicaciones Móviles
- **Actividad:** S5.01 - Práctica de Presupuesto

## Descripción del proyecto

Aplicación desarrollada en Flutter que permite calcular el presupuesto estimado de un viaje mediante el ingreso de los costos diarios de hospedaje y alimentación.

La aplicación presenta una interfaz en tonalidades azules, con campos de entrada, botones de cálculo y un espacio destinado a mostrar los resultados.

## Objetivo

Aplicar los conocimientos adquiridos en clase sobre el manejo de estados, controladores de texto, operaciones matemáticas y validación de datos en aplicaciones móviles.

## Funcionalidades

- Ingresar el costo diario de hospedaje.
- Ingresar el costo diario de alimentación.
- Calcular el presupuesto para un día.
- Calcular el presupuesto para siete días.
- Limpiar los campos y el resultado.
- Validar campos vacíos, texto incorrecto y números negativos.
- Admitir valores decimales.
- Permitir desplazamiento vertical en pantallas pequeñas.

## Herramientas utilizadas

- Flutter
- Dart
- Visual Studio Code
- Google Chrome
- Git
- GitHub

## Elementos implementados

- StatefulWidget
- TripBudgetScreen
- Scaffold
- SafeArea
- SingleChildScrollView
- TextField
- TextEditingController
- ElevatedButton
- OutlinedButton
- double.tryParse()
- setState()
- dispose()

## Lógica de cálculo

Presupuesto diario:

`Total = Hospedaje + Alimentación`

Presupuesto semanal:

`Total = (Hospedaje + Alimentación) * 7`

## Pruebas de funcionamiento

| Prueba | Resultado obtenido |
|---|---|
| Hospedaje 25.50 y alimentación 15.00, cálculo diario | $40.50 |
| Hospedaje 25.50 y alimentación 15.00, cálculo semanal | $283.50 |
| Botón Limpiar | Campos y resultado restablecidos |
| Campos vacíos | Mensaje de validación |
| Texto no numérico | Mensaje de validación |
| Valores negativos | Mensaje de validación |
| Valores en cero | $0.00 |
| Pantalla de 320 x 568 | Sin overflow visible |

## Ejecución del proyecto

Para ejecutar la aplicación, utilizar los siguientes comandos desde la terminal:

```bash
flutter pub get
flutter run -d chrome
```

## Conclusión

Mediante esta práctica pude fortalecer mis conocimientos sobre el desarrollo de aplicaciones móviles en Flutter, utilizando StatefulWidget para actualizar los resultados, controladores para gestionar las entradas y métodos de validación para prevenir errores durante la ejecución.