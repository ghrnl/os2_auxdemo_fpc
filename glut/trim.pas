program trim;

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
 *  trim.c
 *  This program draws a NURBS surface in the shape of a 
 *  symmetrical hill, using both a NURBS curve and pwl
 *  (piecewise linear) curve to trim part of the surface.
 }


var
     ctlpoints: array [0..4-1,0..4-1,0..3-1] of GLfloat;

     theNurb: ^GLUnurbsObj;

{
 *  Initializes the control points of the surface to a small hill.
 *  The control points range from -3 to +3 in x, y, and z
 }
procedure init_surface;
var
    u, v: integer;

begin
    for u := 0 to 4-1 do begin
	for v := 0 to 4-1 do begin
	    ctlpoints[u][v][0] := 2.0*(u - 1.5);
	    ctlpoints[u][v][1] := 2.0*(v - 1.5);

	    if ( (u = 1 ) or ( u = 2) ) and ( (v = 1 ) or ( v = 2)) then
		ctlpoints[u][v][2] := 3.0
	    else
		ctlpoints[u][v][2] := -3.0;
	end;
    end;				
end;				
			
{  Initialize material property and depth buffer.
 }
procedure myinit;
var
    mat_diffuse: array [0..4-1] of GLfloat = ( 0.6, 0.6, 0.6, 1.0 );
    mat_specular: array [0..4-1] of GLfloat = ( 0.9, 0.9, 0.9, 1.0 );
    mat_shininess: array [0..1-1] of GLfloat = ( 128.0 );

begin

    glClearColor (0.0, 0.0, 0.0, 1.0);
    glMaterialfv(GL_FRONT, GL_DIFFUSE, mat_diffuse);
    glMaterialfv(GL_FRONT, GL_SPECULAR, mat_specular);
    glMaterialfv(GL_FRONT, GL_SHININESS, mat_shininess);

    glEnable(GL_LIGHTING);
    glEnable(GL_LIGHT0);
    glDepthFunc(GL_LESS);
    glEnable(GL_DEPTH_TEST);
    glEnable(GL_AUTO_NORMAL);
    glEnable(GL_NORMALIZE);

    init_surface();

    theNurb := gluNewNurbsRenderer();
    gluNurbsProperty(theNurb, GLU_SAMPLING_TOLERANCE, 50.0);
    gluNurbsProperty(theNurb, GLU_DISPLAY_MODE, GLU_FILL);
end;

procedure display; cdecl;
var
    knots: array [0..8-1] of GLfloat = (0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 1.0, 1.0);
    edgePt: array [0..5-1,0..2-1] of GLfloat = { counter clockwise }
    ((0.0, 0.0), (1.0, 0.0), (1.0, 1.0), (0.0, 1.0), (0.0, 0.0));
    curvePt: array [0..4-1,0..2-1] of GLfloat = { clockwise } 
    ((0.25, 0.5), (0.25, 0.75), (0.75, 0.75), (0.75, 0.5));
    curveKnots: array [0..8-1] of GLfloat = 
	(0.0, 0.0, 0.0, 0.0, 1.0, 1.0, 1.0, 1.0);
    pwlPt: array [0..3-1,0..2-1] of GLfloat = { clockwise } 
	((0.75, 0.5), (0.5, 0.25), (0.25, 0.5) {, (0,0)});

// trim.c has: 
//     GLfloat pwlPt[4][2] = /* clockwise */ 
//	{{0.75, 0.5}, {0.5, 0.25}, {0.25, 0.5}};
// so points given (3) is one below points dimensioned [4] )

begin

    glClear(GL_COLOR_BUFFER_BIT or GL_DEPTH_BUFFER_BIT);
    glPushMatrix();
    glRotatef(330.0, 1.0,0.0,0.0);
    glScalef (0.5, 0.5, 0.5);

    gluBeginSurface(theNurb);
    gluNurbsSurface(theNurb, 
	    8, knots,
	    8, knots,
	    4 * 3,
	    3,
	    @ctlpoints[0][0][0], 
	    4, 4,
	    GL_MAP2_VERTEX_3);
    gluBeginTrim (theNurb);
	gluPwlCurve (theNurb, 5, @edgePt[0][0], 2, GLU_MAP1_TRIM_2);
    gluEndTrim (theNurb);
    gluBeginTrim (theNurb);
	gluNurbsCurve (theNurb, 8, curveKnots, 2, 
		@curvePt[0][0], 4, GLU_MAP1_TRIM_2);
	gluPwlCurve (theNurb, 3, @pwlPt[0][0], 2, GLU_MAP1_TRIM_2);
    gluEndTrim (theNurb);
    gluEndSurface(theNurb);
        
    glPopMatrix();
    glFlush();
end;

procedure myReshape(w,h: GLsizei); cdecl;
begin
    glViewport(0, 0, w, h);
    glMatrixMode(GL_PROJECTION);
    glLoadIdentity();
    gluPerspective (45.0, w/h, 3.0, 8.0);

    glMatrixMode(GL_MODELVIEW);
    glLoadIdentity();
    glTranslatef (0.0, 0.0, -5.0);
end;

{  Main Loop 
 }
{int main(int argc, char** argv)}
begin
    glutInit(@argc, argv);
    glutInitWindowSize(500, 500);
    glutInitDisplayMode (GLUT_SINGLE or GLUT_RGB or GLUT_DEPTH);
    glutCreateWindow (argv[0]);
    myinit();
    glutReshapeFunc (@myReshape);
    glutDisplayFunc(@display);
    glutMainLoop;
end.

