Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:300 Names Offset:64 Exports Count:391 Exports Offset:581290 Imports Count:43 Imports Offset:580906
GUID:47ACC35840BF50665B227C9B5872924A
Generations Count:1
Performing command: 'obj decompile Editor.VolumetricBuilder.BuildVolumetric'
function BuildVolumetric()
{
	local int direction;

	N = GetVertexCount();
	RotStep.Yaw = __NFUN_145__(65536, __NFUN_144__(NumSheets, 2));
	vtx.X = Radius;
	vtx.Z = __NFUN_172__(Height, float(2));
	X = 0;
	J0x54:

	// End:0xDD [Loop If]
	if(__NFUN_150__(X, __NFUN_144__(NumSheets, 2)))
	{
		NewVtx = __NFUN_276__(vtx, __NFUN_287__(RotStep, float(X)));
		Vertex3f(NewVtx.X, NewVtx.Y, NewVtx.Z);
		Vertex3f(NewVtx.X, NewVtx.Y, __NFUN_175__(NewVtx.Z, Height));
		__NFUN_165__(X);
		// [Loop Continue]
		goto J0x54;
	}
	X = 0;
	J0xE4:

	// End:0x195 [Loop If]
	if(__NFUN_150__(X, NumSheets))
	{
		Y = __NFUN_146__(__NFUN_144__(X, 2), 1);
		// End:0x128
		if(__NFUN_153__(Y, __NFUN_144__(NumSheets, 2)))
		{
			__NFUN_162__(Y, __NFUN_144__(NumSheets, 2));
		}
		Poly4i(direction, __NFUN_146__(N, __NFUN_144__(X, 2)), __NFUN_146__(N, Y), __NFUN_146__(__NFUN_146__(N, Y), __NFUN_144__(NumSheets, 2)), __NFUN_146__(__NFUN_146__(N, __NFUN_144__(X, 2)), __NFUN_144__(NumSheets, 2)), 'Sheets', 264);
		__NFUN_165__(X);
		// [Loop Continue]
		goto J0xE4;
	}
	return;
}
