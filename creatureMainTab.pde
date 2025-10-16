/* Copyright Michael Wolters 2025
 ---- Controls ---
 W, A, S, D to move the creature on the canvas
 
 M to spawn multiple creatures on the canvas; maixmum of 15 creatures; error will be shown in the console log once reached
 
 Scrollwheel to change the color of the creature(s)
 */

int maxSwarmSize = 15;
flyingCreature swarm[] = new flyingCreature[maxSwarmSize];
int currentCreatures = 1;
boolean maxCreaturesReached = false;
boolean manualCtrl = true;
boolean wIsPressed, aIsPressed, sIsPressed, dIsPressed = false;


void setup() {
  size(800, 800);
  colorMode(HSB, 360, 100, 100, 100); //set color mode to HSB for easier color manipulation
  swarm[0] = new flyingCreature();
}


void draw() {
  background(203, 40, 100);
  spawnCreature();
  for (int i = 0; i < currentCreatures; i++) {
    if (!manualCtrl) {
      swarm[i].wiggleWings = true;
      swarm[i].update();
    } else {
      ctrlCreature();
    }
    swarm[i].display();
  }
}

//alow the user to spawn multiple creatures using the 'm' key
void spawnCreature() {
  if (keyPressed) {
    if (key == 'm' || key == 'M') {
      manualCtrl = false;
      if (currentCreatures < maxSwarmSize) {
        swarm[currentCreatures] = new flyingCreature();
        currentCreatures++;
      } else {
        if (!maxCreaturesReached) { //display error message in the console and set flag to true so the console won't get spammed
          println("MAXIMUM REACHED (" + maxSwarmSize + " Creatures)!");
          maxCreaturesReached = true;
        }
      }
    }
  }
}

//use the scroll wheel to change the color of the creature(s)
void mouseWheel(MouseEvent event) {
  float scrollAmount = event.getCount();
  for (int i = 0; i < currentCreatures; i++) {
    swarm[i].hue += scrollAmount;
    //make sure that scrollAmount always stays within hue range
    if (swarm[i].hue > 360) {
      swarm[i].hue -= 360;
    } else if (swarm[i].hue < 0) {
      swarm[i].hue += 360;
    }
  }
}

//control creature #0 with the WASD keys using defined methods from the flyingCreature class
void ctrlCreature() {
  if (wIsPressed) {
    swarm[0].moveForward();
  }
  if (sIsPressed) {
    swarm[0].moveBackward();
  }
  if (aIsPressed) {
    swarm[0].turn(-0.1);
  }
  if (dIsPressed) {
    swarm[0].turn(0.1);
  }

  //stop wiggling if the creature is not moving
  if (!wIsPressed && !sIsPressed && !aIsPressed && !dIsPressed) {
    swarm[0].wiggleWings = false;
  }
}

//set keyPressed flags to allow turns and movement at the same time
void keyPressed() {
  if (key == 'w' || key == 'W') {
    wIsPressed = true;
  }
  if (key == 'a' || key == 'A') {
    aIsPressed = true;
  }
  if (key == 's' || key == 'S') {
    sIsPressed = true;
  }
  if (key == 'd' || key == 'D') {
    dIsPressed = true;
  }
}

void keyReleased() {
  if (key == 'w' || key == 'W') {
    wIsPressed = false;
  }
  if (key == 'a' || key == 'A') {
    aIsPressed = false;
  }
  if (key == 's' || key == 'S') {
    sIsPressed = false;
  }
  if (key == 'd' || key == 'D') {
    dIsPressed = false;
  }
}
