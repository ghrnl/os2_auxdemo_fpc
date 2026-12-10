unit LIBAUX;

{ 20220127 big lesson: all procs/funs must have index }
{          unused ones without index will case a RTE  }
{ auxMouseFunc "needs"  a glint                       }
{ 20220128 fix auxKeyFunc                             }

interface

{
  Automatically converted by H2Pas 1.0.0 from LIBAUX.H
  The following command line parameters were used:
    LIBAUX.H
}

{$MACRO ON}
{$MODE OBJFPC}
{$IFDEF Windows}
  {$DEFINE extdecl := cdecl} {stdcall}
{$ELSE}
  {$DEFINE extdecl := cdecl}
{$ENDIF}

{$IFDEF FPC}
{$PACKRECORDS C}
{$ENDIF}

uses {os2def,pmwin, }  {Os2Def, pmwin,} gl;


  { @(#)52      1.2  R2/OPENGL/test/aux/aux.h, gltest, r5gos325, 9334325c 8/25/93 22:37:34  }
  {
   *   COMPONENT_NAME: GLTEST
   *
   *   FUNCTIONS: AUX_SETCOLOR
   *            AUX_WIND_HAS_ACCUM
   *            AUX_WIND_HAS_ALPHA
   *            AUX_WIND_HAS_DEPTH
   *            AUX_WIND_HAS_STENCIL
   *            AUX_WIND_IS_DIRECT
   *            AUX_WIND_IS_DOUBLE
   *            AUX_WIND_IS_INDEX
   *            AUX_WIND_IS_INDIRECT
   *            AUX_WIND_IS_RGB
   *            AUX_WIND_IS_SINGLE
   *            auxExposeFunc
   *            auxIdleFunc
   *            auxKeyFunc
   *            auxMainLoop
   *            auxMouseFunc
   *            auxReshapeFunc
   *
   *
   *   ORIGINS: 21,27
   *
   *
   *   (C) COPYRIGHT International Business Machines Corp. 1993
   *   All Rights Reserved
   *   Licensed Materials - Property of IBM
   *   US Government Users Restricted Rights - Use, duplication or
   *   disclosure restricted by GSA ADP Schedule Contract with IBM Corp.
    }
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
{ ifndef __aux_h__}
{ define __aux_h__}
{ include <pgl.h>}
{ include <gl.h>}
{ include <glu.h>}
  {
  ** ToolKit Window Types
  ** In the future, AUX_RGBA may be a combination of both RGB and ALPHA
   }

  const
    AUX_RGB = 0;
    AUX_RGBA = AUX_RGB;
    AUX_INDEX = 1;
    AUX_SINGLE = 0;
    AUX_DOUBLE = 2;
    AUX_DIRECT = 0;
    AUX_INDIRECT = 4;
    AUX_ACCUM = 8;
    AUX_ALPHA = 16;
    AUX_DEPTH = 32;
    AUX_STENCIL = 64;
    AUX_AUX = 128;

  {
  ** ToolKit Event Structure
   }

  type
    AUX_EVENTREC = record
        event : GLint;
        data : array[0..3] of GLint;
      end;
    PAUX_EVENTREC = ^AUX_EVENTREC;
    
  {
  ** ToolKit Event Types
   }

  const
    AUX_EXPOSE = 1;
    AUX_CONFIG = 2;
    AUX_DRAW = 4;
    AUX_KEYEVENT = 8;
    AUX_MOUSEDOWN = 16;
    AUX_MOUSEUP = 32;
    AUX_MOUSELOC = 64;
  {
  ** Toolkit Event Data Indices
   }
    AUX_WINDOWX = 0;
    AUX_WINDOWY = 1;
    AUX_MOUSEX = 0;
    AUX_MOUSEY = 1;
    AUX_MOUSESTATUS = 3;
    AUX_KEY = 0;
    AUX_KEYSTATUS = 1;
  {
  ** ToolKit Event Status Messages
   }
    AUX_LEFTBUTTON = 1;
    AUX_RIGHTBUTTON = 2;
    AUX_MIDDLEBUTTON = 4;
    AUX_SHIFT = 1;
    AUX_CONTROL = 2;
  {
  ** ToolKit Key Codes
   }
    AUX_RETURN = $0D;
    AUX_ESCAPE = $1B;
    AUX_SPACE = $20;
    AUX_LEFT = $25;
    AUX_UP = $26;
    AUX_RIGHT = $27;
    AUX_DOWN = $28;
    AUX_A = 'A';
    AUX_B = 'B';
    AUX_C = 'C';
    AUX_D = 'D';
    AUX_E = 'E';
    AUX_F = 'F';
    AUX_G = 'G';
    AUX_H = 'H';
    AUX_I = 'I';
    AUX_J = 'J';
    AUX_K = 'K';
    AUX_L = 'L';
    AUX_M = 'M';
    AUX_N = 'N';
    AUX_O = 'O';
    AUX_P = 'P';
    AUX_Q = 'Q';
    AUX_R = 'R';
    AUX_S = 'S';
    AUX_T = 'T';
    AUX_U = 'U';
    AUX_V = 'V';
    AUX_W = 'W';
    AUX_X = 'X';
    AUX_Y = 'Y';
    AUX_Z = 'Z';
  
    AUX_0 = '0';
    AUX_1 = '1';
    AUX_2 = '2';
    AUX_3 = '3';
    AUX_4 = '4';
    AUX_5 = '5';
    AUX_6 = '6';
    AUX_7 = '7';
    AUX_8 = '8';
    AUX_9 = '9';
  {
  ** ToolKit Gets and Sets
   }
  { return fd (long)  }
    AUX_FD = 1;
  { pass buf of r, g and b (unsigned char)  }
    AUX_COLORMAP = 3;
    AUX_GREYSCALEMAP = 4;
  { pass fog and color bits (long)  }
    AUX_FOGMAP = 5;
  { pass index, r, g, and b (long)  }
    AUX_ONECOLOR = 6;
  {
  ** Color Macros
   }
    AUX_BLACK = 0;
    AUX_RED = 1;
    AUX_GREEN = 2;
    AUX_YELLOW = 3;
    AUX_BLUE = 4;
    AUX_MAGENTA = 5;
    AUX_CYAN = 6;
    AUX_WHITE = 7;

  {
  ** RGB Image Structure
   }

  {
  ** Prototypes
   }
  { No Way in PM maybe auxPMhab() and auxPMWindow
  extern Display *auxXDisplay(GLvoid);
  extern Window APIENTRY auxXWindow(GLvoid);
   }

  const
    AUX_USE_ID = 1;
    AUX_EXACT_MATCH = 2;
    AUX_MINIMUM_CRITERIA = 3;
{ endif}
  { __aux_h__  }


{ need these  initially }
{   auxInitDisplayMode (AUX_SINGLE or AUX_RGB);
    auxInitPosition (0, 0, 500, 500);
    auxInitWindow (argv[0]);
    myinit;
    auxReshapeFunc (myReshape);
    auxMainLoop(display);
}
{
extern void APIENTRY auxInitDisplayMode(GLenum);
extern void APIENTRY auxInitPosition(int, int, int, int);
extern GLenum APIENTRY auxInitWindow(char *);
extern void APIENTRY auxCloseWindow(void);
extern void APIENTRY auxQuit(void);
extern void APIENTRY auxClipBoard(void);
extern void APIENTRY auxSwapBuffers(void);
extern void APIENTRY auxMainLoop(void (* APIENTRY)());
extern void APIENTRY auxReshapeFunc(void (* APIENTRY)(GLsizei, GLsizei));

}
{
extern void APIENTRY auxIdleFunc(void (* APIENTRY)());
extern void APIENTRY auxMouseFunc(int, int, void (* APIENTRY)(AUX_EVENTREC *));
}


procedure auxInitDisplayMode(arg1: GLenum); extdecl;
procedure auxInitPosition(arg1,arg2,arg3,arg4: TGLuint); extdecl;
function auxInitWindow(arg1: Pchar): GLenum; extdecl;
procedure auxCloseWindow; extdecl;
procedure auxQuit; extdecl;
procedure auxClipBoard; extdecl;
procedure auxSwapBuffers; extdecl;
procedure auxMainLoop(WndProc: pointer); extdecl;
procedure auxReshapeFunc(WndProc: pointer); extdecl;

procedure auxIdleFunc(arg1: pointer); extdecl;
procedure auxMouseFunc(arg1, arg2: GLint; arg3: pointer); extdecl;

procedure  auxExposeFunc(anyfunc: pointer); extdecl;

{procedure  auxReshapeFunc(anyfunc: pointer); extdecl;}
{procedure  auxIdleFunc(arg1: pointer); extdecl;}

procedure  auxKeyFunc(arg1: integer; arg2: pointer); extdecl;

{procedure  auxKeyDownFunc(anyfunc: pointer); extdecl;} {not in LXDUMP }
{procedure  auxMouseFunc(anyfunc: pointer); extdecl;}

{ from libaux_3 }

{procedure  auxMouseDownFunc(anyfunc: pointer); extdecl;
procedure  auxMouseUpFunc(anyfunc: pointer); extdecl;
procedure  auxMouseMoveFunc(anyfunc: pointer); extdecl;}

function   auxGetColorMapSize: GLint;  extdecl;
procedure  auxGetMouseLoc(arg1,arg2: longint); extdecl;
procedure  auxSetOneColor(arg1: GLint; arg2,arg3,arg4: GLfloat); extdecl;
procedure  auxSetFogRamp(arg1,arg2: longint); extdecl;
procedure  auxSetGreyRamp; extdecl;
procedure  auxSetRGBMap(arg1: integer; arg2: TGLfloat); extdecl;
{function   auxRGBImageLoad(arg1: Pchar ): AUX_RGBImageRec; extdecl;}
procedure  auxCreateFont; extdecl;
procedure  auxDrawStr(arg1: Pchar); extdecl;
procedure  auxWireSphere(arg1: GLdouble); extdecl;
procedure  auxSolidSphere(arg1: GLdouble); extdecl;

{}
procedure  auxWireCube(arg1: GLdouble); extdecl;
procedure  auxSolidCube(arg1: GLdouble); extdecl;
procedure  auxWireBox(arg1,arg2,arg3: GLdouble); extdecl;
procedure  auxSolidBox(arg1,arg2,arg3: GLdouble); extdecl;
procedure  auxWireTorus(arg1,arg2: GLdouble); extdecl;
procedure  auxSolidTorus(arg1,arg2: GLdouble); extdecl;
procedure  auxWireCylinder(arg1,arg2: GLdouble); extdecl;
procedure  auxSolidCylinder(arg1,arg2: GLdouble); extdecl;
procedure  auxWireIcosahedron(arg1: GLdouble); extdecl;
procedure  auxSolidIcosahedron(arg1: GLdouble); extdecl;

procedure  auxWireOctahedron(arg1: GLdouble); extdecl;
procedure  auxSolidOctahedron(arg1: GLdouble); extdecl;
procedure  auxWireTetrahedron(arg1: GLdouble); extdecl;
procedure  auxSolidTetrahedron(arg1: GLdouble); extdecl;
procedure  auxWireDodecahedron(arg1: GLdouble); extdecl;
procedure  auxSolidDodecahedron(arg1: GLdouble); extdecl;
procedure  auxWireCone(arg1,arg2: GLdouble); extdecl;
procedure  auxSolidCone(arg1,arg2: GLdouble); extdecl;
procedure  auxWireTeapot(arg1: GLdouble); extdecl;
procedure  auxSolidTeapot(arg1: GLdouble); extdecl;
{}

implementation

{procedure auxInitDisplayMode(arg1: GLenum); external 'libaux.dll' index 42;} {???}
{external 'libaux.dll' name '_auxInitDisplayMode';}

procedure auxInitDisplayMode(arg1: GLenum); extdecl;  external 'libaux.dll' index 42;
procedure auxInitPosition(arg1,arg2,arg3,arg4: TGLuint); extdecl;  external 'libaux.dll' index 35;
function auxInitWindow(arg1: Pchar): GLenum; extdecl; external 'libaux.dll' index 19;
procedure auxCloseWindow; extdecl; external 'libaux.dll' index 30;
procedure auxQuit; extdecl;  external 'libaux.dll' index 44;
procedure auxClipBoard; extdecl;  external 'libaux.dll' index 12;
procedure auxSwapBuffers; extdecl;  external 'libaux.dll' index 26;
procedure auxMainLoop(WndProc: pointer ); extdecl;  external 'libaux.dll' index 8;
procedure auxReshapeFunc(WndProc: pointer ); extdecl;  external 'libaux.dll' index 22;

procedure auxIdleFunc(arg1: pointer); extdecl; external 'libaux.dll' index 3;
procedure auxMouseFunc(arg1, arg2: GLint; arg3: pointer); extdecl; external 'libaux.dll' index 15;

procedure auxExposeFunc(anyfunc: pointer); extdecl; external 'libaux.dll' index 21;


procedure  auxKeyFunc(arg1: integer; arg2: pointer); extdecl; external 'libaux.dll' index 50;

{ from libaux_3 }

{procedure  auxMouseDownFunc(anyfunc: pointer); extdecl; external 'libaux.dll'; }{index xx}
{procedure  auxMouseUpFunc(anyfunc: pointer); extdecl; external 'libaux.dll'; } {index xx}
{procedure  auxMouseMoveFunc(anyfunc: pointer); extdecl; external 'libaux.dll' } {index xx}

function   auxGetColorMapSize: GLint; extdecl; external 'libaux.dll' index 41;
procedure  auxGetMouseLoc(arg1,arg2: longint); extdecl; external 'libaux.dll' index 25;
procedure  auxSetOneColor(arg1: GLint; arg2,arg3,arg4: GLfloat); extdecl; external 'libaux.dll' index 27;
procedure  auxSetFogRamp(arg1,arg2: longint); extdecl; external 'libaux.dll' index 17;
procedure  auxSetGreyRamp; extdecl; external 'libaux.dll' index 28;
procedure  auxSetRGBMap(arg1: integer; arg2: TGLfloat); extdecl; external 'libaux.dll' index 10;
{function   auxRGBImageLoad(arg1: Pchar): AUX_RGBImageRec; extdecl; external 'libaux.dll' index 32; }
procedure  auxCreateFont; extdecl; external 'libaux.dll' index 14;
procedure  auxDrawStr(arg1: Pchar); extdecl; external 'libaux.dll' index 1;
procedure  auxWireSphere(arg1: GLdouble); extdecl; external 'libaux.dll' index 16;
procedure  auxSolidSphere(arg1: GLdouble); extdecl; external 'libaux.dll' index 24;
{}
procedure  auxWireCube(arg1: GLdouble); extdecl; external 'libaux.dll' index 4;
procedure  auxSolidCube(arg1: GLdouble); extdecl; external 'libaux.dll' index 7;
procedure  auxWireBox(arg1,arg2,arg3: GLdouble); extdecl; external 'libaux.dll' index 52;
procedure  auxSolidBox(arg1,arg2,arg3: GLdouble); extdecl; external 'libaux.dll' index 9;
procedure  auxWireTorus(arg1,arg2: GLdouble); extdecl; external 'libaux.dll' index 13;
procedure  auxSolidTorus(arg1,arg2: GLdouble); extdecl; external 'libaux.dll' index 20;
procedure  auxWireCylinder(arg1,arg2: GLdouble); extdecl; external 'libaux.dll' index 33;
procedure  auxSolidCylinder(arg1,arg2: GLdouble); extdecl; external 'libaux.dll' index 34;
procedure  auxWireIcosahedron(arg1: GLdouble); extdecl; external 'libaux.dll' index 39;
procedure  auxSolidIcosahedron(arg1: GLdouble); extdecl; external 'libaux.dll' index 47;

procedure  auxWireOctahedron(arg1: GLdouble); extdecl; external 'libaux.dll' index 36;
procedure  auxSolidOctahedron(arg1: GLdouble); extdecl; external 'libaux.dll' index 38;
procedure  auxWireTetrahedron(arg1: GLdouble); extdecl; external 'libaux.dll' index 40;
procedure  auxSolidTetrahedron(arg1: GLdouble); extdecl; external 'libaux.dll' index 51;
procedure  auxWireDodecahedron(arg1: GLdouble); extdecl; external 'libaux.dll' index 45;
procedure  auxSolidDodecahedron(arg1: GLdouble); extdecl; external 'libaux.dll' index 49;
procedure  auxWireCone(arg1,arg2: GLdouble); extdecl; external 'libaux.dll' index 5;
procedure  auxSolidCone(arg1,arg2: GLdouble); extdecl; external 'libaux.dll' index 11;
procedure  auxWireTeapot(arg1: GLdouble); extdecl; external 'libaux.dll' index 18;
procedure  auxSolidTeapot(arg1: GLdouble); extdecl; external 'libaux.dll' index 23;
{}
end.

