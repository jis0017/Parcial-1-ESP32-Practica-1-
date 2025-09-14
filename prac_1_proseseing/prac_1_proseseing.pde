
import processing.serial.*;

Serial puerto;
float dato = 0.0 , dato1= 0.0 , dato2 = 0.0;
String valor = "";
ArrayList<Float> g1 = new ArrayList<Float>();
ArrayList<Float> g2 = new ArrayList<Float>();
ArrayList<Float> g3 = new ArrayList<Float>();
int max = 100;

void setup(){

size(600,300); //tamaño de ventana
puerto = new Serial(this, "COM6",115200); // hablitar puerto 
puerto.bufferUntil('\n');

}
void draw(){

  background(255); //color 
  stroke(0);
  fill(0,122,0);
  textSize(24);
  text("dato original " +dato,10,20);
  stroke(0);
  fill(0,0,230);
  textSize(24);
  text("dato map 1 y 50 " +dato1,10,50);
  stroke(0);
  fill(0,270,0);
  textSize(24);
  text("dato map 50 y 100 " +dato2,10,80);
  stroke(123,0,0);
  beginShape();
  noFill();
  for(int i = 0; i<g1.size(); i++){
    float y = g1.get(i);
    vertex(i * (width / float(100)),y);
  }
  endShape();
  stroke(123,0,234);
   beginShape();
  noFill();
  for(int i = 0; i<g1.size(); i++){
    float y = g2.get(i);
    vertex(i * (width / float(200)),y);
  }
  endShape();

 stroke(123,200,234);
   beginShape();
  noFill();
  for(int i = 0; i<g1.size(); i++){
    float y = g3.get(i);
    vertex(i * (width / float(200)),y);
  }
  endShape();
}

void serialEvent(Serial puerto){
  
  valor = puerto.readStringUntil('\n');
  if(valor != null){
  dato = float(valor);
  dato1 = map(dato,1,500,1,50);
  dato2 = map(dato,1,500,50,100);
  g1.add(dato1);
  g2.add(dato2);
  g3.add(dato);
  
  if(g1.size()> max){
    g1.remove(0);
  }
  if(g2.size()> max){
    g2.remove(0);
  }
  if(g3.size()> max){
    g3.remove(0);
  }
}
}
