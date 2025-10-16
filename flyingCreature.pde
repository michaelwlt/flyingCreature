class flyingCreature {
  float posX, posY;
  float hue;
  float direction;
  float bodyLength, bodyWidth;
  float speed;
  float eyeSize;
  float yEyeOffset, xEyeOffset;
  float nextBlinkFrame;
  float blinkDuration;
  float blinkEndFrame;
  boolean wiggleWings;



  flyingCreature() {
    posX = random(0, width);
    posY = random(0, height);
    hue = random(0, 360);
    direction = random(0, TWO_PI);
    bodyLength = random(60, 80);
    bodyWidth = random(30, 35);
    speed = bodyLength/bodyWidth;
    eyeSize =  bodyLength/bodyWidth*5;
    yEyeOffset = 0.4;
    xEyeOffset = 0.2;
    nextBlinkFrame = int(random(30, 180));
    blinkDuration = 15; //in frames
    wiggleWings = false;
  }

  void update() {
    //update the x and y pos with random values
    posX += speed * cos(direction);
    posY += speed * sin(direction);
    //make the creature change directions randomly
    if (random(10) < 2) {
      direction += random(-0.2, 0.2);
    }
    //in case the creature moves of the screen spawn it on the opposite side of the canvas
    posX = (posX + width) % width;
    posY = (posY + height) % height;
  }

  void display() {
    float yPupilOffset = 0.42;
    float xPupilOffset = 0.18;
    //make sure the body moves inlign with the the direction the creature moves
    pushMatrix();
    translate(posX, posY);
    rotate(direction);
    fill(hue, 100, 100); //set color for the creature
    //gen Wings
    pushMatrix();
    translate(0.4*bodyLength, 0);
    if (wiggleWings) {
      rotate(0.1*sin(frameCount*0.2));
    }
    triangle(0, 0, -0.7*bodyLength, 1.7*bodyWidth, -0.7*bodyLength, -1.7*bodyWidth);
    popMatrix();
    //genbody
    ellipse(0, 0, bodyLength, bodyWidth);
    //geneyes
    fill(255);
    circle(bodyLength*yEyeOffset, bodyWidth*xEyeOffset, eyeSize); //right eye
    circle(bodyLength*yEyeOffset, bodyWidth*-xEyeOffset, eyeSize); //left eye
    fill(0);
    circle(bodyLength*yPupilOffset, bodyWidth*xPupilOffset, eyeSize/2); //right pupil
    circle(bodyLength*yPupilOffset, bodyWidth*-xPupilOffset, eyeSize/2); //left pupil
    genBlink();
    popMatrix(); //restore origanal coordinate system to 0,0
  }

  void genBlink() {
    if (frameCount >= nextBlinkFrame) {
      //calculate the next Blink
      nextBlinkFrame = frameCount + int(random(30, 180));
      //calculate the frames for which the lid should be drawn
      blinkEndFrame = frameCount + blinkDuration;
    }
    if (frameCount <= blinkEndFrame) {
      //genEyelid
      fill(hue, 100, 100);
      circle(bodyLength*yEyeOffset, bodyWidth*xEyeOffset, eyeSize); //right eye
      circle(bodyLength*yEyeOffset, bodyWidth*-xEyeOffset, eyeSize); //left eye
    }
  }

  //allow individual control over the creature
  void moveForward() {
    this.posX += this.speed * cos(this.direction); //takes the current angle in which the creature is currently looking and
    this.posY += this.speed * sin(this.direction); //calculates the cosine of it, then said value is multipled by the current angle and added to the xPos;
    this.wiggleWings = true;                      // if creature is looking up in an angle of 90°(PI/2) the cos(PI/2) is 0, meaning there is no need to move sideways if 'w' is pressed to move forwards
  }

  void moveBackward() {
    this.posX -= this.speed * cos(this.direction);
    this.posY -= this.speed * sin(this.direction);
    this.wiggleWings = true;
  }

  void turn(float angle) {
    this.direction += angle;
    this.wiggleWings = true; //only wiggle if the creature is moving
  }
}
