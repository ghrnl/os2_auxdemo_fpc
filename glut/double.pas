program double;

{ status: OS/2 OK with AUX_DOUBLE  !!!!!!!!!  }
{ status: eCS fails = flashes with AUX_DOUBLE }

{$APPTYPE GUI}

uses gl, glut;
{
 *  double.c
 *  This program demonstrates double buffering for 
 *  flicker-free animation.  The left and middle mouse
 *  buttons start and stop the spinning motion of the square.
 }

var  spin: GLfloat = 0.0;

procedure display; cdecl;
begin
    glClear (GL_COLOR_BUFFER_BIT);

    glPushMatrix ();
    glRotatef (spin, 0.0, 0.0, 1.0);
    glRectf (-25.0, -25.0, 25.0, 25.0);
    glPopMatrix ();
    glutSwapBuffers();
end;

procedure spinDisplay ; cdecl;
begin
    spin := spin + 2.0;
    if (spin > 360.0) then
	spin := spin - 360.0;
    display();
{    glFinish();  }
end;

procedure startIdleFunc; cdecl;
begin
    glutIdleFunc(@spinDisplay);
end;

procedure stopIdleFunc; cdecl;
begin
    glutIdleFunc(nil);
end;

procedure startstopIdleFunc(button, state, x, y: longint); cdecl;
begin
  if (button=GLUT_LEFT_BUTTON) and (state=GLUT_DOWN) then
    startIdleFunc
  else if (button=GLUT_RIGHT_BUTTON) and (state=GLUT_DOWN) then // was GLUT_MIDDLE_BUTTON
    stopIdleFunc
end;

procedure myinit ;
begin
    glClearColor (0.0, 0.0, 0.0, 1.0);
    glColor3f (1.0, 1.0, 1.0);
    glShadeModel (GL_FLAT);
end;

procedure myReshape(w, h: GLsizei); cdecl;
begin
    glViewport(0, 0, w, h);
    glMatrixMode(GL_PROJECTION);
    glLoadIdentity();
    if (w <= h) then
	glOrtho (-50.0, 50.0, -50.0*h/w, 
	    50.0*h/w, -1.0, 1.0)
    else 
	glOrtho (-50.0*w/h, 
	    50.0*w/h, -50.0, 50.0, -1.0, 1.0);
    glMatrixMode(GL_MODELVIEW);
    glLoadIdentity ();
end;

{  Main Loop
 *  Open window with initial window size, title bar, 
 *  RGBA display mode, and handle input events.
 }
{int main(int argc, char** argv)}
begin
    glutInit(@argc, argv);
    glutInitDisplayMode (GLUT_DOUBLE {GLUT_SINGLE} or GLUT_RGB);
    glutInitWindowSize(500, 500);
    glutCreateWindow (argv[0]);
    myinit();
    glutMouseFunc (@startstopIdleFunc);
    glutIdleFunc (@spinDisplay);
    glutReshapeFunc (@myReshape);
    glutDisplayFunc(@display);
    glutMainLoop;
end.

