program curve;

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
 *  curve.c
 *  This program uses the Utility Library NURBS routines to
 *  draw a one-dimensional NURBS curve.
 }

{GLUnurbsObj *theNurb;}
var 
     theNurb: ^GLUnurbsObj;

procedure myinit;
begin
    glShadeModel (GL_FLAT);
    theNurb := gluNewNurbsRenderer();
    gluNurbsProperty (theNurb, GLU_SAMPLING_TOLERANCE, 10.0);
end;

{  This routine draws a B-spline curve.  Try a different 
 *  knot sequence for a Bezier curve.  For example,
    GLfloat knots[8] = begin0.0, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0, 7.0);
 }

procedure display; cdecl;
var
    ctlpoints: array [0..4-1,0..3-1] of GLfloat = (( -0.75, -0.75, 0.0), 
	(-0.5, 0.75, 0.0), (0.5, 0.75, 0.0), (0.75, -0.75, 0.0));
    knots: array [0..8-1] of GLfloat = (0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 1.0, 1.0); 
begin
    glClear(GL_COLOR_BUFFER_BIT);
    glColor3f (1.0, 1.0, 1.0);
    gluBeginCurve(theNurb);
    gluNurbsCurve(theNurb, 
	    8, knots,
	    3,
	    @ctlpoints[0][0], 
	    4,
	    GL_MAP1_VERTEX_3);
    gluEndCurve(theNurb);
    glFlush();
end;

procedure myReshape(w,h: GLsizei); cdecl;
begin
    glViewport(0, 0, w, h);
    glMatrixMode(GL_PROJECTION);
    glLoadIdentity();
    if (w <= h) then
	gluOrtho2D (-1.0, 1.0, -1.0 *  h/ w, 
	    1.0 *  h/ w)
    else
	gluOrtho2D (-1.0 *  w/ h,
	    1.0 *  w/ h, -1.0, 1.0);
    glMatrixMode(GL_MODELVIEW);
    glLoadIdentity();
end;

{  Main Loop 
 }
{int main(int argc, char** argv)}
begin
    glutInit(@argc, argv);
    glutInitDisplayMode (GLUT_SINGLE or GLUT_RGB);
    glutInitWindowSize(500, 500);
    glutCreateWindow (argv[0]);
    myinit();
    glutReshapeFunc (@myReshape);
    glutDisplayFunc(@display);
    glutMainLoop;
end.

