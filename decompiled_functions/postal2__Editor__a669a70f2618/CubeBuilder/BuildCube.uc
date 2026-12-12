Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.CubeBuilder.BuildCube'
function BuildCube()
{
	local int direction;

	N = GetVertexCount();
	i = -1;
	J0x17:

	// End:0xB7 [Loop If]
	if(__NFUN_150__(i, 2))
	{
		j = -1;
		J0x2E:

		// End:0xAB [Loop If]
		if(__NFUN_150__(j, 2))
		{
			k = -1;
			J0x45:

			// End:0x9F [Loop If]
			if(__NFUN_150__(k, 2))
			{
				Vertex3f(__NFUN_172__(__NFUN_171__(float(i), dx), float(2)), __NFUN_172__(__NFUN_171__(float(j), dy), float(2)), __NFUN_172__(__NFUN_171__(float(k), dz), float(2)));
				__NFUN_161__(k, 2);
				// [Loop Continue]
				goto J0x45;
			}
			__NFUN_161__(j, 2);
			// [Loop Continue]
			goto J0x2E;
		}
		__NFUN_161__(i, 2);
		// [Loop Continue]
		goto J0x17;
	}
	// End:0x282
	if(_tessellated)
	{
		Poly3i(direction, __NFUN_146__(N, 0), __NFUN_146__(N, 1), __NFUN_146__(N, 3));
		Poly3i(direction, __NFUN_146__(N, 0), __NFUN_146__(N, 3), __NFUN_146__(N, 2));
		Poly3i(direction, __NFUN_146__(N, 2), __NFUN_146__(N, 3), __NFUN_146__(N, 7));
		Poly3i(direction, __NFUN_146__(N, 2), __NFUN_146__(N, 7), __NFUN_146__(N, 6));
		Poly3i(direction, __NFUN_146__(N, 6), __NFUN_146__(N, 7), __NFUN_146__(N, 5));
		Poly3i(direction, __NFUN_146__(N, 6), __NFUN_146__(N, 5), __NFUN_146__(N, 4));
		Poly3i(direction, __NFUN_146__(N, 4), __NFUN_146__(N, 5), __NFUN_146__(N, 1));
		Poly3i(direction, __NFUN_146__(N, 4), __NFUN_146__(N, 1), __NFUN_146__(N, 0));
		Poly3i(direction, __NFUN_146__(N, 3), __NFUN_146__(N, 1), __NFUN_146__(N, 5));
		Poly3i(direction, __NFUN_146__(N, 3), __NFUN_146__(N, 5), __NFUN_146__(N, 7));
		Poly3i(direction, __NFUN_146__(N, 0), __NFUN_146__(N, 2), __NFUN_146__(N, 6));
		Poly3i(direction, __NFUN_146__(N, 0), __NFUN_146__(N, 6), __NFUN_146__(N, 4));		
	}
	else
	{
		Poly4i(direction, __NFUN_146__(N, 0), __NFUN_146__(N, 1), __NFUN_146__(N, 3), __NFUN_146__(N, 2));
		Poly4i(direction, __NFUN_146__(N, 2), __NFUN_146__(N, 3), __NFUN_146__(N, 7), __NFUN_146__(N, 6));
		Poly4i(direction, __NFUN_146__(N, 6), __NFUN_146__(N, 7), __NFUN_146__(N, 5), __NFUN_146__(N, 4));
		Poly4i(direction, __NFUN_146__(N, 4), __NFUN_146__(N, 5), __NFUN_146__(N, 1), __NFUN_146__(N, 0));
		Poly4i(direction, __NFUN_146__(N, 3), __NFUN_146__(N, 1), __NFUN_146__(N, 5), __NFUN_146__(N, 7));
		Poly4i(direction, __NFUN_146__(N, 0), __NFUN_146__(N, 2), __NFUN_146__(N, 6), __NFUN_146__(N, 4));
	}
	return;
}
