Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.ZombieHead.Dissolving.Tick'
function Tick()
{
	local float DeltaTime;

	newd = DrawScale3D;
	usef = __NFUN_171__(DeltaTime, DissolveRate);
	__NFUN_185__(newd.X, usef);
	__NFUN_185__(newd.Y, usef);
	__NFUN_185__(newd.Z, usef);
	// End:0x94
	if(__NFUN_176__(newd.X, MinDissolveSize))
	{
		newd.X = MinDissolveSize;
		newd.Y = MinDissolveSize;
		newd.Z = MinDissolveSize;
	}
	SetDrawScale3D(newd);
	return;
}
