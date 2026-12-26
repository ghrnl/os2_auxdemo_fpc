program picksqr;

{$APPTYPE GUI}

uses gl, glu, glut;
{
 * (c) Copyright 1993, Silicon Graphics, Inc.
 * ALL RIGHTS RESERVED 
 * Permission to use, copy, modify, and distribute this software for 
 * any purpose and without fee is hereby granted, provided that the above
 * copyright notice appear in all copies and that both the copyright notice
 * and this permission notice appear in supporting documentation, and that 
 * the name of Silicon Graphics, Inc. not be used in advertising
 * or publicity pertaining to distribution of the software without specific,
 * written prior permission. 
 *
 * THE MATERIAL EMBODIED ON THIS SOFTWARE IS PROVIDED TO YOU "AS-IS"
 * AND WITHOUT WARRANTY OF ANY KIND, EXPRESS, IMPLIED OR OTHERWISE,
 * INCLUDING WITHOUT LIMITATION, ANY WARRANTY OF MERCHANTABILITY OR
 * FITNESS FOR A PARTICULAR PURPOSE.  IN NO EVENT SHALL SILICON
 * GRAPHICS, INC.  BE LIABLE TO YOU OR ANYONE ELSE FOR ANY DIRECT,
 * SPECIAL, INCIDENTAL, INDIRECT OR CONSEQUENTIAL DAMAGES OF ANY
 * KIND, OR ANY DAMAGES WHATSOEVER, INCLUDING WITHOUT LIMITATION,
 * LOSS OF PROFIT, LOSS OF USE, SAVINGS OR REVENUE, OR THE CLAIMS OF
 * THIRD PARTIES, WHETHER OR NOT SILICON GRAPHICS, INC.  HAS BEEN
 * ADVISED OF THE POSSIBILITY OF SUCH LOSS, HOWEVER CAUSED AND ON
 * ANY THEORY OF LIABILITY, ARISING OUT OF OR IN CONNECTION WITH THE
 * POSSESSION, USE OR PERFORMANCE OF THIS SOFTWARE.
 * 
 * US Government Users Restricted Rights 
 * Use, duplication, or disclosure by the Government is subject to
 * restrictions set forth in FAR 52.227.19(c)(2) or subparagraph
 * (c)(1)(ii) of the Rights in Technical Data and Computer Software
 * clause at DFARS 252.227-7013 and/or in similar or successor
 * clauses in the FAR or the DOD or NASA FAR Supplement.
 * Unpublished-- rights reserved under the copyright laws of the
 * United States.  Contractor/manufacturer is Silicon Graphics,
 * Inc., 2011 N.  Shoreline Blvd., Mountain View, CA 94039-7311.
 *
 * OpenGL(TM) is a trademark of Silicon Graphics, Inc.
 }
{
 *  picksquare.c
 *  Use of multiple names and picking are demonstrated.  
 *  A 3x3 grid of squares is drawn.  When the left mouse 
 *  button is pressed, all squares under the cursor position 
 *  have their color changed.
 }

var 
   board: array [0..3-1,0..3-1] of integer; {  amount of color for each square	}

{	Clear color value for every square on the board	    }
procedure myinit;
var
    i, j: integer;
begin

    for i := 0 to 3-1 do 
	for j := 0 to 3-1 do
	    board[i][j] := 0;
    glClearColor (0.0, 0.0, 0.0, 0.0);
end;

{  The nine squares are drawn.  In selection mode, each 
 *  square is given two names:  one for the row and the 
 *  other for the column on the grid.  The color of each 
 *  square is determined by its position on the grid, and 
 *  the value in the board[][] array.
 }
procedure drawSquares(mode: GLenum);
var
    i, j: GLuint;

begin
    for i := 0 to 3-1 do begin
	if (mode = GL_SELECT) then
	    glLoadName (i);
	for j := 0 to 3-1 do begin
	    if (mode = GL_SELECT) then
		glPushName (j);
	    glColor3f ( i/3.0,  j/3.0, 
		     board[i][j]/3.0);
	    glRecti (i, j, i+1, j+1);
	    if (mode = GL_SELECT) then
		glPopName ();
	end;
    end;
end;

{  processHits() prints out the contents of the 
 *  selection array.
 }
procedure processHits (hits: GLint; buffer: array of GLuint);
var
    i, j: word;
    ii, jj, names: GLuint;
    ptr: ^GLuint;

begin

    writeln('hits = ', hits);
    ptr := @buffer;
    for i := 0 to hits-1 do begin	{  for each hit  }
	names := ptr^;
	writeln (' number of names for this hit = ', names);
	ptr:=ptr+1;
	write   ('  z1 is ', ptr^);
	ptr:=ptr+1;
	writeln ('; z2 is ', ptr^);
	ptr:=ptr+1;
	write   ('   names are ');
	for j := 0 to names-1 do begin	{  for each name }
	    write (' ', ptr^);
	    if (j = 0) then	{  set row and column  }
		ii := ptr^
	    else if (j = 1) then
		jj := ptr^;
	    ptr:=ptr+1;
	end;
	writeln;
	board[ii][jj] := (board[ii][jj] + 1) mod 3;
    end;
end;

{  pickSquares() sets up selection mode, name stack, 
 *  and projection matrix for picking.  Then the 
 *  objects are drawn.
 }
const BUFSIZE = 512;

procedure display; cdecl;
begin
    glClear(GL_COLOR_BUFFER_BIT);
    drawSquares (GL_RENDER);
    glFlush();
end;

procedure pickSquares(button, state, x, y: longint); cdecl;
var
    selectBuf: array [0..BUFSIZE-1] of GLuint;
    hits: GLint;
    viewport: array [0..4-1] of GLint;

begin
    { if button is left and state = down }
    if (button = GLUT_LEFT_BUTTON) and (state=GLUT_DOWN) then begin

    glGetIntegerv (GL_VIEWPORT, viewport);

    glSelectBuffer (BUFSIZE, selectBuf);
    glRenderMode (GL_SELECT);

    glInitNames();
    glPushName(cardinal(-1));

    glMatrixMode (GL_PROJECTION);
    glPushMatrix ();
    glLoadIdentity ();
{  create 5x5 pixel picking region near cursor location	}
    gluPickMatrix ( x, (viewport[3] - y), 
	5.0, 5.0, viewport);
    gluOrtho2D (0.0, 3.0, 0.0, 3.0);
    drawSquares (GL_SELECT);

    glMatrixMode (GL_PROJECTION);
    glPopMatrix ();
    glFlush ();

    hits := glRenderMode (GL_RENDER);
    processHits (hits, selectBuf);
    display(); // !!!
    end;

end; 

procedure myReshape(w,h: GLsizei); cdecl;
begin
    glViewport(0, 0, w, h);
    glMatrixMode(GL_PROJECTION);
    glLoadIdentity();
    gluOrtho2D (0.0, 3.0, 0.0, 3.0);
    glMatrixMode(GL_MODELVIEW);
    glLoadIdentity();
end;

{  Main Loop
 *  Open window with initial window size, title bar, 
 *  RGBA display mode, and handle input events.
 }
{int main(int argc, char** argv)}
begin
    glutInit(@argc, argv);
    glutInitWindowSize(100, 100);
    glutInitDisplayMode (GLUT_SINGLE or GLUT_RGB);
    glutCreateWindow (argv[0]);
    myinit();
    glutMouseFunc (@pickSquares);
    glutDisplayFunc(@display);
    glutReshapeFunc (@myReshape);
    glutMainLoop;
end.

