program double;

{ status: OS/2 OK with AUX_DOUBLE  !!!!!!!!!  }
{ status: eCS fails = flashes with AUX_DOUBLE }

{$APPTYPE GUI}

uses gl, libaux;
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
    auxSwapBuffers();
end;

procedure spinDisplay ; cdecl;
begin
    spin := spin + 2.0;
    if (spin > 360.0) then
	spin := spin - 360.0;
    display();
{    glFinish();  }
end;

procedure startIdleFunc (event: PAUX_EVENTREC); cdecl;
begin
    auxIdleFunc(@spinDisplay);
end;

procedure stopIdleFunc (event: PAUX_EVENTREC); cdecl;
begin
    auxIdleFunc(nil);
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
    auxInitDisplayMode (AUX_DOUBLE {AUX_SINGLE} or AUX_RGB);
    auxInitPosition (0, 0, 500, 500);
    auxInitWindow (argv[0]);
    myinit ();
    auxReshapeFunc (@myReshape);
    auxIdleFunc (@spinDisplay);
    auxMouseFunc (AUX_LEFTBUTTON, AUX_MOUSEDOWN, @startIdleFunc);
    auxMouseFunc (AUX_MIDDLEBUTTON, AUX_MOUSEDOWN, @stopIdleFunc);
    auxMainLoop(@display);
end.

