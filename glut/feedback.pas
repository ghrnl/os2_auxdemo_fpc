program feedback;

{ status: ??? }

{$APPTYPE GUI}

uses gl, glut, sysutils;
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
 *  feedback.c
 *  This program demonstrates use of OpenGL feedback.  First,
 *  a lighting environment is set up and a few lines are drawn.
 *  Then feedback mode is entered, and the same lines are 
 *  drawn.  The results in the feedback buffer are printed.
 }

{  Initialize lighting.
 }
procedure myinit;
begin
    glEnable(GL_LIGHTING);
    glEnable(GL_LIGHT0);
end;

{  Draw a few lines and two points, one of which will 
 *  be clipped.  If in feedback mode, a passthrough token 
 *  is issued between the each primitive.
 }
procedure drawGeometry (mode: GLenum);
begin
    glBegin (GL_LINE_STRIP);
    glNormal3f (0.0, 0.0, 1.0);
    glVertex3f (30.0, 30.0, 0.0);
    glVertex3f (50.0, 60.0, 0.0);
    glVertex3f (70.0, 40.0, 0.0);
    glEnd ();
    if (mode = GL_FEEDBACK) then
	glPassThrough (1.0);
    glBegin (GL_POINTS);
    glVertex3f (-100.0, -100.0, -100.0);    {  will be clipped  }
    glEnd ();
    if (mode = GL_FEEDBACK) then
	glPassThrough (2.0);
    glBegin (GL_POINTS);
    glNormal3f (0.0, 0.0, 1.0);
    glVertex3f (50.0, 50.0, 0.0);
    glEnd ();
end;

{  Write contents of one vertex to stdout.	}
procedure print3DcolorVertex (size: GLint; 
	var count: GLint; var buffer: array of GLfloat);
var
    i: integer;
begin
    for i := 0 to 7-1 do begin
	write('  ',buffer[size-count]:4:2);
	count := count - 1;
    end;
    writeln;
end;

{  Write contents of entire buffer.  (Parse tokens!)	}
procedure printBuffer(size: GLint; buffer: PGLfloat);
var
    count: GLint;
    token: GLfloat;

begin

    count := size;
    while (count>0) do begin
	token := buffer[size-count];
	dec(count);
	if (token = GL_PASS_THROUGH_TOKEN) then begin
	    writeln ('GL_PASS_THROUGH_TOKEN');
	    writeln (' ',buffer[size-count]:4:2);
	    dec(count);
	end
	else if (token = GL_POINT_TOKEN) then begin
	    writeln ('GL_POINT_TOKEN');
	    print3DcolorVertex (size, count, buffer[0]);
	end
	else if (token = GL_LINE_TOKEN) then begin
	    writeln ('GL_LINE_TOKEN');
	    print3DcolorVertex (size, count, buffer[0]);
	    print3DcolorVertex (size, count, buffer[0]);
	end
	else if (token = GL_LINE_RESET_TOKEN) then begin
	    writeln ('GL_LINE_RESET_TOKEN');
	    print3DcolorVertex (size, count, buffer[0]);
	    print3DcolorVertex (size, count, buffer[0]);
	end;
    end;
end;

procedure display; cdecl;
var
    feedBuffer: array [0..1024-1] of GLfloat;
    size: GLint;

begin

    glMatrixMode (GL_PROJECTION);
    glLoadIdentity ();
    glOrtho (0.0, 100.0, 0.0, 100.0, 0.0, 1.0);

    glClearColor (0.0, 0.0, 0.0, 0.0);
    glClear(GL_COLOR_BUFFER_BIT);
    drawGeometry (GL_RENDER);

    glFeedbackBuffer (1024, GL_3D_COLOR, feedBuffer);
    glRenderMode (GL_FEEDBACK);
    drawGeometry (GL_FEEDBACK);

    size := glRenderMode (GL_RENDER);
    printBuffer (size, feedBuffer);
    glFlush();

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
    glutDisplayFunc(@display);
    glutMainLoop;
end.

