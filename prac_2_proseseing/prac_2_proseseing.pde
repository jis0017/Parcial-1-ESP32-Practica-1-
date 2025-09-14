import processing.serial.*;

Serial puerto;
float dato = 0.0, dato1 = 0.0;
String valor = "";
ArrayList<Float> g1 = new ArrayList<Float>();

int max = 100;

// Límites definidos por el usuario
float limiteSuperior = 4000;  // valor máximo permitido
float limiteInferior = 200;   // valor mínimo permitido

void setup() {
  size(600, 300); // tamaño de ventana
  puerto = new Serial(this, "COM6", 115200); // habilitar puerto
  puerto.bufferUntil('\n');
}

void draw() {
  background(255); // fondo blanco

  // Mostrar valor actual
  fill(0);
  textSize(16);
  text("Dato original: " + dato, 10, 20);

  // Línea de tope máximo (rojo)
  stroke(255, 0, 0);
  float yMax = map(limiteSuperior, 1, 4095, height - 10, 100);
  line(0, yMax, width, yMax);
  fill(255, 0, 0);
  text("Tope Máximo", 10, yMax - 5);

  // Línea de tope mínimo (azul)
  stroke(0, 0, 255);
  float yMin = map(limiteInferior, 1, 4095, height - 10, 100);
  line(0, yMin, width, yMin);
  fill(0, 0, 255);
  text("Tope Mínimo", 10, yMin - 5);

  // Dibujar gráfica
  stroke(0, 200, 0); // verde
  noFill();
  beginShape();
  for (int i = 0; i < g1.size(); i++) {
    float y = g1.get(i);
    vertex(i * (width / float(max)), y);
  }
  endShape();
}

void serialEvent(Serial puerto) {
  valor = puerto.readStringUntil('\n');
  if (valor != null) {
    valor = trim(valor); // eliminar espacios o saltos de línea
    if (valor.length() > 0) {
      dato = float(valor);
      dato1 = map(dato, 1, 4095, height - 10, 100);
      g1.add(dato1);

      if (g1.size() > max) {
        g1.remove(0);
      }
    }
  }
}
