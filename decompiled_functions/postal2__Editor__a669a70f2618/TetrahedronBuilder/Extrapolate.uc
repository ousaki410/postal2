Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.TetrahedronBuilder.Extrapolate'
function Extrapolate()
{
	local int A;

	// End:0x11D
	if(__NFUN_151__(Count, 1))
	{
		ab = Vertexv(__NFUN_213__(Radius, __NFUN_226__(__NFUN_215__(GetVertex(A), GetVertex(B)))));
		bc = Vertexv(__NFUN_213__(Radius, __NFUN_226__(__NFUN_215__(GetVertex(B), GetVertex(C)))));
		ca = Vertexv(__NFUN_213__(Radius, __NFUN_226__(__NFUN_215__(GetVertex(C), GetVertex(A)))));
		Extrapolate(A, ab, ca, __NFUN_147__(Count, 1), Radius);
		Extrapolate(B, bc, ab, __NFUN_147__(Count, 1), Radius);
		Extrapolate(C, ca, bc, __NFUN_147__(Count, 1), Radius);
		Extrapolate(ab, bc, ca, __NFUN_147__(Count, 1), Radius);		
	}
	else
	{
		Poly3i(1, A, B, C);
	}
	return;
}
