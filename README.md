# Port of OS/2 opengl auxdemos to fpc


## Requirements
- fpc 3.2.2 (full install)
- OS/2 Warp 4.5 or later
- OpenGL 1.1.0 ("Gold"; 1.0.0 might also do)
- libaux.dll (57184 okt 21 1997) (in lib)
- OS2TK45 (Toolkit) samples/demos

## Source code
Source code is provided in two directories:
- prog (based on libaux.dll)
- glut  

## How to compile
- see script prog\MALL.CMD resp. glut\MALL.CMD  

## How to run
- see script prog\XALL.CMD resp. glut\XALL.CMD  

Four programs don't run:
- antiindx.exe
- antipidx.exe
- fogindex.exe
- maplight.exe  

Note that the originals of these don't run either.

Typically changing AUX_INDEX into AUX_RGB will remedy this but windows will show up in greyscales. Porting these to GLUT (i.e. bypassing the LIBAUX DLL) gives this error under linux:  
> freeglut (./fi):  ERROR:  Internal error <FBConfig with necessary capabilities not found> in function fgOpenWindow  

Several programs need redirection of stdout (after I updated output statements): see XALL.CMD.

## Port from aux to glut
Most of the port is trivial (replace aux by glut) but a few items deserve mentioning:
- several primitives have more parameters in OpenGL (e.g. glutSolidTorus, glutSolidCone, glutSolidSphere)
- some have less (glutSolidOctahedron, glutWireIcosahedron)
- I did not find a replacement for libaux auxWireBox (in robot)
- four programs did not paint: linelist, lines, polys, stroke.  
These have been fixed, either by a reshape function or by adding similar code to the display function.  

The real advantage is that these examples will now run wherever fpc and opengl are available.

## Motivation for this project
Write a Pascal interface for libaux.dll
