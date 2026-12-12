Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.CylinderBuilder.BuildCylinder'
function BuildCylinder()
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

	// End:0xF0 [Loop If]
	if(__NFUN_150__(i, Sides))
	{
		j = -1;
		J0x54:

		// End:0xE6 [Loop If]
		if(__NFUN_150__(j, 2))
		{
			Vertex3f(__NFUN_171__(Radius, __NFUN_187__(__NFUN_172__(__NFUN_171__(__NFUN_174__(__NFUN_171__(2.0000000, float(i)), float(Ofs)), 3.1415927), float(Sides)))), __NFUN_171__(Radius, __NFUN_188__(__NFUN_172__(__NFUN_171__(__NFUN_174__(__NFUN_171__(2.0000000, float(i)), float(Ofs)), 3.1415927), float(Sides)))), __NFUN_172__(__NFUN_171__(float(j), Height), float(2)));
			__NFUN_161__(j, 2);
			// [Loop Continue]
			goto J0x54;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3A;
	}
	i = 0;
	J0xF7:

	// End:0x191 [Loop If]
	if(__NFUN_150__(i, Sides))
	{
		Poly4i(direction, __NFUN_146__(N, __NFUN_144__(i, 2)), __NFUN_146__(__NFUN_146__(N, __NFUN_144__(i, 2)), 1), int(__NFUN_174__(float(N), __NFUN_173__(float(__NFUN_146__(__NFUN_144__(i, 2), 3)), float(__NFUN_144__(2, Sides))))), int(__NFUN_174__(float(N), __NFUN_173__(float(__NFUN_146__(__NFUN_144__(i, 2), 2)), float(__NFUN_144__(2, Sides))))), 'Wall');
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xF7;
	}
	return;
}
