program stroke;

{$APPTYPE GUI}

uses gl, glut;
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
 *  stroke.c 
 *  This program demonstrates some characters of a 
 *  stroke (vector) font.  The characters are represented
 *  by display lists, which are given numbers which 
 *  correspond to the ASCII values of the characters.
 *  Use of glCallLists() is demonstrated.
 }

const C_PT     = 1;
const C_STROKE = 2;
const C_END    = 3;

{typedef struct charpoint begin
    GLfloat   x, y;
    int    type;
end; CP;
}

type CP = record
    x, y: GLfloat;
    cptype: integer;
end;
type PCP = ^CP;


var Adata: array [0..8-1] of CP = (
    (x: 0; y:  0; cptype: C_PT),
    (x: 0; y:  9; cptype: C_PT),
    (x: 1; y: 10; cptype: C_PT),
    (x: 4; y: 10; cptype: C_PT),
    (x: 5; y:  9; cptype: C_PT),
    (x: 5; y:  0; cptype: C_STROKE),
    (x: 0; y:  5; cptype: C_PT),
    (x: 5; y:  5; cptype: C_END)
);

 Edata: array [0..6-1] of CP = (
    (x: 5; y:  0; cptype: C_PT),
    (x: 0; y:  0; cptype: C_PT),
    (x: 0; y: 10; cptype: C_PT),
    (x: 5; y: 10; cptype: C_STROKE),
    (x: 0; y:  5; cptype: C_PT),
    (x: 4; y:  5; cptype: C_END)
);

 Pdata: array [0..7-1] of CP = (
    (x: 0; y:  0; cptype: C_PT),
    (x: 0; y: 10; cptype: C_PT),
    (x: 4; y: 10; cptype: C_PT),
    (x: 5; y:  9; cptype: C_PT),
    (x: 5; y:  6; cptype: C_PT), 
    (x: 4; y:  5; cptype: C_PT),
    (x: 0; y:  5; cptype: C_END)
);

 Rdata: array [0..9-1] of CP = (
    (x: 0; y:  0; cptype: C_PT),
    (x: 0; y: 10; cptype: C_PT),
    (x: 4; y: 10; cptype: C_PT),
    (x: 5; y:  9; cptype: C_PT),
    (x: 5; y:  6; cptype: C_PT),  
    (x: 4; y:  5; cptype: C_PT),
    (x: 0; y:  5; cptype: C_STROKE),
    (x: 3; y:  5; cptype: C_PT),
    (x: 5; y:  0; cptype: C_END)
);

 Sdata: array [0..12-1] of CP = (
    (x: 0; y:  1; cptype: C_PT), (x: 1; y:  0; cptype: C_PT),
    (x: 4; y:  0; cptype: C_PT), (x: 5; y:  1; cptype: C_PT),
    (x: 5; y:  4; cptype: C_PT), (x: 4; y:  5; cptype: C_PT),
    (x: 1; y:  5; cptype: C_PT), (x: 0; y:  6; cptype: C_PT),
    (x: 0; y:  9; cptype: C_PT), (x: 1; y: 10; cptype: C_PT),
    (x: 4; y: 10; cptype: C_PT), (x: 5; y:  9; cptype: C_END)
);

{  drawLetter() interprets the instructions from the array
 *  for that letter and renders the letter with line segments.
 }

{ GRE: typecasts for glVertex2fv want PGLfloat }
{ so .... @l^.x or  PGLfloat(l) }

procedure drawLetter(l: PCP);  {(CP *l)}
var
   done: boolean;
begin
    done:=false;
    glBegin(GL_LINE_STRIP);
    while not done do begin
	case (l^.cptype) of
	    C_PT: begin
		glVertex2fv(PGLfloat(l));
		{break;}
		end;
	    C_STROKE: begin
		glVertex2fv(PGLfloat(l));
		glEnd();
		glBegin(GL_LINE_STRIP);
		{break;}
		end;
	    C_END: begin
		glVertex2fv(PGLfloat(l));
		glEnd();
		glTranslatef(8.0, 0.0, 0.0);
		{return;}
		done:=true;
		end;
	otherwise;
	end; {case}
	inc(l);
    end; {while}
end;

{  Create a display list for each of 6 characters	}
procedure myinit ;
var
    base: GLuint;

begin
    glShadeModel (GL_FLAT);

    base := glGenLists (128);
    glListBase(base);
    glNewList(base+ord('A'), GL_COMPILE); drawLetter(Adata); glEndList();
    glNewList(base+ord('E'), GL_COMPILE); drawLetter(Edata); glEndList();
    glNewList(base+ord('P'), GL_COMPILE); drawLetter(Pdata); glEndList();
    glNewList(base+ord('R'), GL_COMPILE); drawLetter(Rdata); glEndList();
    glNewList(base+ord('S'), GL_COMPILE); drawLetter(Sdata); glEndList();
    glNewList(base+ord(' '), GL_COMPILE); glTranslatef(8.0, 0.0, 0.0); glEndList();
end;

var
  test1 : Pchar = 'A SPARE SERAPE APPEARS AS';
  test2 : Pchar = 'APES PREPARE RARE PEPPERS';

procedure printStrokedString(s: Pchar);
var
    len : GLsizei;
begin
    len := strlen(s);
    glCallLists(len, GL_BYTE, {(GLbyte *)s} {PGLbyte(s)} s );
end;

const
  wxsize = 440.0;
  wysize = 120.0+25.0;
  
procedure myReshape(w,h: GLsizei); cdecl;
// almost a dummy resize but without it the window stays black
begin
    glMatrixMode(GL_PROJECTION);
    glLoadIdentity();
    glOrtho(0.0, wxsize, 0.0, wysize, -1.0, 1.0);
    glMatrixMode(GL_MODELVIEW);
end;

procedure display; cdecl;
begin
    glClear(GL_COLOR_BUFFER_BIT);
    glColor3f(1.0, 1.0, 1.0);
    glPushMatrix();
    glScalef(2.0, 2.0, 2.0);
    glTranslatef(10.0, 30.0, 0.0);
    printStrokedString(test1);
    glPopMatrix();
    glPushMatrix();
    glScalef(2.0, 2.0, 2.0);
    glTranslatef(10.0, 13.0, 0.0);
    printStrokedString(test2);
    glPopMatrix();
    glFlush();
end;

{  Main Loop
 *  Open window with initial window size, title bar, 
 *  RGBA display mode, and handle input events.
 }
{int main(int argc, char** argv)}
begin
    glutInit(@argc, argv);
    glutInitWindowSize(round(wxsize), round(wysize));
    glutInitDisplayMode (GLUT_SINGLE or GLUT_RGB);
    glutCreateWindow (argv[0]);
    myinit();
    glutReshapeFunc (@myReshape);
    glutDisplayFunc(@display);
    glutMainLoop;
end.

