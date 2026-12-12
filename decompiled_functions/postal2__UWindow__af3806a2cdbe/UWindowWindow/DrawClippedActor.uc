Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.DrawClippedActor'
final function DrawClippedActor()
{
	local @NULL C;

	FOV = __NFUN_172__(__NFUN_171__(GetPlayerOwner().FovAngle, 3.1415927), float(180));
	MeshLoc.X = __NFUN_172__(4.0000000, __NFUN_189__(__NFUN_172__(FOV, float(2))));
	MeshLoc.Y = 0.0000000;
	MeshLoc.Z = 0.0000000;
	A.__NFUN_299__(RotOffset);
	A.__NFUN_267__(__NFUN_215__(MeshLoc, LocOffset));
	return;
}
