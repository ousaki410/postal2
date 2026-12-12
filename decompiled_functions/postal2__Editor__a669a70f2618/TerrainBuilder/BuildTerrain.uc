Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.TerrainBuilder.BuildTerrain'
function BuildTerrain()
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
	Poly4i(direction, __NFUN_146__(N, 3), __NFUN_146__(N, 1), __NFUN_146__(N, 5), __NFUN_146__(N, 7), 'sky');
	nbottom = GetVertexCount();
	WidthStep = __NFUN_172__(dx, float(WidthSeg));
	DepthStep = __NFUN_172__(dy, float(DepthSeg));
	X = 0;
	J0x125:

	// End:0x1AD [Loop If]
	if(__NFUN_150__(X, __NFUN_146__(WidthSeg, 1)))
	{
		Y = 0;
		J0x13E:

		// End:0x1A3 [Loop If]
		if(__NFUN_150__(Y, __NFUN_146__(DepthSeg, 1)))
		{
			Vertex3f(__NFUN_175__(__NFUN_171__(WidthStep, float(X)), __NFUN_172__(dx, float(2))), __NFUN_175__(__NFUN_171__(DepthStep, float(Y)), __NFUN_172__(dy, float(2))), __NFUN_169__(__NFUN_172__(dz, float(2))));
			__NFUN_165__(Y);
			// [Loop Continue]
			goto J0x13E;
		}
		__NFUN_165__(X);
		// [Loop Continue]
		goto J0x125;
	}
	ntop = GetVertexCount();
	X = 0;
	J0x1C0:

	// End:0x246 [Loop If]
	if(__NFUN_150__(X, __NFUN_146__(WidthSeg, 1)))
	{
		Y = 0;
		J0x1D9:

		// End:0x23C [Loop If]
		if(__NFUN_150__(Y, __NFUN_146__(DepthSeg, 1)))
		{
			Vertex3f(__NFUN_175__(__NFUN_171__(WidthStep, float(X)), __NFUN_172__(dx, float(2))), __NFUN_175__(__NFUN_171__(DepthStep, float(Y)), __NFUN_172__(dy, float(2))), __NFUN_172__(dz, float(2)));
			__NFUN_165__(Y);
			// [Loop Continue]
			goto J0x1D9;
		}
		__NFUN_165__(X);
		// [Loop Continue]
		goto J0x1C0;
	}
	X = 0;
	J0x24D:

	// End:0x36A [Loop If]
	if(__NFUN_150__(X, WidthSeg))
	{
		Y = 0;
		J0x263:

		// End:0x360 [Loop If]
		if(__NFUN_150__(Y, DepthSeg))
		{
			Poly3i(__NFUN_143__(direction), __NFUN_146__(__NFUN_146__(nbottom, Y), __NFUN_144__(__NFUN_146__(DepthSeg, 1), X)), __NFUN_146__(__NFUN_146__(nbottom, Y), __NFUN_144__(__NFUN_146__(DepthSeg, 1), __NFUN_146__(X, 1))), __NFUN_146__(__NFUN_146__(__NFUN_146__(nbottom, 1), Y), __NFUN_144__(__NFUN_146__(DepthSeg, 1), __NFUN_146__(X, 1))), 'ground');
			Poly3i(__NFUN_143__(direction), __NFUN_146__(__NFUN_146__(nbottom, Y), __NFUN_144__(__NFUN_146__(DepthSeg, 1), X)), __NFUN_146__(__NFUN_146__(__NFUN_146__(nbottom, 1), Y), __NFUN_144__(__NFUN_146__(DepthSeg, 1), __NFUN_146__(X, 1))), __NFUN_146__(__NFUN_146__(__NFUN_146__(nbottom, 1), Y), __NFUN_144__(__NFUN_146__(DepthSeg, 1), X)), 'ground');
			__NFUN_165__(Y);
			// [Loop Continue]
			goto J0x263;
		}
		__NFUN_165__(X);
		// [Loop Continue]
		goto J0x24D;
	}
	X = 0;
	J0x371:

	// End:0x486 [Loop If]
	if(__NFUN_150__(X, WidthSeg))
	{
		Poly4i(__NFUN_143__(direction), __NFUN_146__(__NFUN_146__(nbottom, DepthSeg), __NFUN_144__(__NFUN_146__(DepthSeg, 1), X)), __NFUN_146__(__NFUN_146__(nbottom, DepthSeg), __NFUN_144__(__NFUN_146__(DepthSeg, 1), __NFUN_146__(X, 1))), __NFUN_146__(__NFUN_146__(ntop, DepthSeg), __NFUN_144__(__NFUN_146__(DepthSeg, 1), __NFUN_146__(X, 1))), __NFUN_146__(__NFUN_146__(ntop, DepthSeg), __NFUN_144__(__NFUN_146__(DepthSeg, 1), X)), 'sky');
		Poly4i(__NFUN_143__(direction), __NFUN_146__(nbottom, __NFUN_144__(__NFUN_146__(DepthSeg, 1), __NFUN_146__(X, 1))), __NFUN_146__(nbottom, __NFUN_144__(__NFUN_146__(DepthSeg, 1), X)), __NFUN_146__(ntop, __NFUN_144__(__NFUN_146__(DepthSeg, 1), X)), __NFUN_146__(ntop, __NFUN_144__(__NFUN_146__(DepthSeg, 1), __NFUN_146__(X, 1))), 'sky');
		__NFUN_165__(X);
		// [Loop Continue]
		goto J0x371;
	}
	Y = 0;
	J0x48D:

	// End:0x57A [Loop If]
	if(__NFUN_150__(Y, DepthSeg))
	{
		Poly4i(__NFUN_143__(direction), __NFUN_146__(nbottom, Y), __NFUN_146__(nbottom, __NFUN_146__(Y, 1)), __NFUN_146__(ntop, __NFUN_146__(Y, 1)), __NFUN_146__(ntop, Y), 'sky');
		Poly4i(__NFUN_143__(direction), __NFUN_146__(__NFUN_146__(nbottom, __NFUN_144__(__NFUN_146__(DepthSeg, 1), WidthSeg)), __NFUN_146__(Y, 1)), __NFUN_146__(__NFUN_146__(nbottom, __NFUN_144__(__NFUN_146__(DepthSeg, 1), WidthSeg)), Y), __NFUN_146__(__NFUN_146__(ntop, __NFUN_144__(__NFUN_146__(DepthSeg, 1), WidthSeg)), Y), __NFUN_146__(__NFUN_146__(ntop, __NFUN_144__(__NFUN_146__(DepthSeg, 1), WidthSeg)), __NFUN_146__(Y, 1)), 'sky');
		__NFUN_165__(Y);
		// [Loop Continue]
		goto J0x48D;
	}
	return;
}
