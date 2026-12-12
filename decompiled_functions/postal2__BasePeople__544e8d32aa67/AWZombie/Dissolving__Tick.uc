Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.Dissolving.Tick'
function Tick()
{
	local float DeltaTime;

	newd = DrawScale3D;
	__NFUN_185__(newd.Z, __NFUN_171__(DeltaTime, DissolveRate));
	__NFUN_185__(newd.X, __NFUN_171__(__NFUN_171__(DeltaTime, DissolveRate), 0.5000000));
	__NFUN_185__(newd.Y, __NFUN_171__(__NFUN_171__(DeltaTime, DissolveRate), 0.5000000));
	// End:0x85
	if(__NFUN_176__(newd.Z, MinDissolveSize))
	{
		newd.Z = MinDissolveSize;
	}
	SetDrawScale3D(newd);
	return;
}
