Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.ConeBuilder.BuildCone'
function BuildCone()
{
	local int direction;

	N = GetVertexCount();
	// End:0x33
	if(AlignToSide)
	{
		__NFUN_183__(Radius, __NFUN_188__(__NFUN_172__(3.1415927, float(Sides))));
		Ofs = 1;
	}
	i = 0;
	J0x3A:

	// End:0xBE [Loop If]
	if(__NFUN_150__(i, Sides))
	{
		Vertex3f(__NFUN_171__(Radius, __NFUN_187__(__NFUN_172__(__NFUN_171__(__NFUN_174__(__NFUN_171__(2.0000000, float(i)), float(Ofs)), 3.1415927), float(Sides)))), __NFUN_171__(Radius, __NFUN_188__(__NFUN_172__(__NFUN_171__(__NFUN_174__(__NFUN_171__(2.0000000, float(i)), float(Ofs)), 3.1415927), float(Sides)))), 0.0000000);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3A;
	}
	Vertex3f(0.0000000, 0.0000000, Height);
	i = 0;
	J0xDA:

	// End:0x139 [Loop If]
	if(__NFUN_150__(i, Sides))
	{
		Poly3i(direction, __NFUN_146__(N, i), __NFUN_146__(N, Sides), int(__NFUN_174__(float(N), __NFUN_173__(float(__NFUN_146__(i, 1)), float(Sides)))), item);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xDA;
	}
	return;
}
